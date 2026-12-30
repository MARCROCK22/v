#!/usr/bin/env bash
# For the patches about values stored behind a pointer. The config gives PICK (which programs to compare) and NEAR (test folders).
# 1. the compiler built by itself; 2. rc, messages and C of every program, test and module of the repository that has the form of
# PICK, with both compilers; 3. the tests among them whose C changed; 4. the tests of NEAR.
root=$PWD; w=$root/xwork; mkdir -p "$w" "$RESULT/cdiff"; source new/.forkci/config; unset CI GITHUB_JOB GITHUB_ACTIONS
export VJOBS=4 root w RESULT; bad=0
cp "$NEWV" new/on; cp "$BASEV" new/ob

echo "--- self-build"
if (cd new && ./on -o v2 cmd/v && ./v2 -o v3 cmd/v && ./v3 run examples/hello_world.v) > "$w/self.log" 2>&1; then echo "SELFBUILD-3 ok after $SECONDS s"
else echo "SELFBUILD-3 FAILED"; tail -5 "$w/self.log"; bad=1; fi

if [ -n "${REPEAT:-}" ]; then
  echo "--- the programs $REPEAT with -autofree, 30 times with each compiler; the second compiler is built first"
  # Hang or queue? In b27 three programs reached the limit of 180 s, one of them with the base. `-autofree` builds a second compiler for
  # each VMODULES, one at a time (cmd/v/toolcache.v), and the runner gave each program its own.
  export NEWV BASEV
  again() { d=$w/again/$1.$2.$3; p=$root/new/.forkci/probes/$2; mkdir -p "$d/src" "$d/tmp" "$w/vm.$1"; cp "$p/main.v" "$d/src/"; v=$BASEV; [ "$1" = new ] && v=$NEWV
    cd "$d/src" || exit 1; s=$(date +%s%N)
    GITHUB_JOB=quick VMODULES=$w/vm.$1 VTMP=$d/tmp VCACHE=$d/cache timeout -k 5 "$4" "$v" -autofree run . > "$d/out" 2> "$d/err" < /dev/null; rc=$?
    t=wrong; cmp -s "$d/out" "$p/expect" && t=right; echo "$1 $2 rc=$rc $t $((($(date +%s%N) - s) / 1000000))"; rm -rf "$d"; }
  export -f again; first=${REPEAT%% *}
  for x in base new; do again $x "$first" 0 600 | sed 's/^/FIRST /'; done
  for n in $(seq 30); do for p in $REPEAT; do echo "base $p $n 60"; echo "new $p $n 60"; done; done | xargs -P 4 -L 1 bash -c 'again "$@"' _ > "$w/again.txt"
  awk '{k=$1" "$2" "$3" "$4; c[k]++; if ($5>m[k]) m[k]=$5} END {for (k in c) print "REPEAT " c[k] " x " k ", slowest " m[k] " ms"}' "$w/again.txt" | sort -k4
  echo "HUNG $(grep -c 'rc=124' "$w/again.txt") of $(wc -l < "$w/again.txt") after $SECONDS s"; grep -q '^new .*rc=124' "$w/again.txt" && bad=1
fi

echo "--- existing code with the form '$PICK', both compilers on the same files"
cat > "$w/pick.py" <<'P'
import os, random, re, sys
form, wanted, control = sys.argv[1], [], []
def names(s):
    # Names that can be stored behind a pointer: `mut` parameters and loop variables, captures.
    n = set(re.findall(r'\bmut (\w+) (?:in |[\[\w&?.!])', s))
    for c in re.findall(r'\bfn \[([^\]]*)\]', s): n |= {x.split()[-1] for x in c.split(',') if x.split()}
    return n
def fits(s):
    if form == 'formut': return re.search(r'\bmut \w+ in |\bfn \[\s*[a-z]', s)
    n = names(s)
    if form == 'multi':
        for l in s.split('\n'):
            if ':=' not in l: continue
            left, right = l.split(':=', 1)
            if ',' in left and ',' in right and n & {x.strip('() \t') for x in right.split(',')}: return True
        return False
    if form == 'sizeof':
        n |= set(re.findall(r'[(,] *(\w+) \[\w+\]', s)); n |= set(re.findall(r'[(,] *(\w+) [\w.]*[A-Z]\w*', s))
        return n & set(re.findall(r'sizeof\(\(*(\w+)\)', s))
    if form == 'str': return n & set(re.findall(r'\b(\w+)\)*\.str\(\)', s))
    sys.exit('bad form')
def read(p): return open(p, errors='replace').read()
for top in ('vlib', 'examples', 'cmd', 'tutorials', 'bench'):
    for p, ds, fs in os.walk(top):
        ds[:] = [d for d in ds if d not in ('testdata', 'node_modules')]
        if re.match(r'vlib/v/(checker|parser|scanner)/tests', p): continue
        for f in fs:
            q = os.path.join(p, f)
            if not f.endswith(('.v', '.vsh', '.vv')): continue
            if not fits(read(q)):
                if f.endswith('_test.v') and '/tests' in p: control.append(('file', q))
                continue
            if f.endswith(('_test.v', '.vsh', '.vv')): wanted.append(('file', q)); continue
            group = [read(os.path.join(p, g)) for g in os.listdir(p) if g.endswith('.v') and not g.endswith('_test.v')]
            m = re.search(r'^module (\w+)', read(q), re.M)
            if m and m.group(1) != 'main': wanted.append(('module', p))
            elif len([1 for s in group if re.search(r'^(pub )?fn main\(', s, re.M)]) == 1 and len(group) > 1: wanted.append(('file', p))
            else: wanted.append(('file', q))
wanted = sorted(set(wanted) - {('file', 'cmd/v')}); random.Random(1).shuffle(wanted)
control = random.Random(2).sample(sorted(control), 150) if len(wanted) < 300 else []  # files without the form: their C must not change
for k, q in [('file', 'cmd/v')] + wanted + control: print(k, q)
P
cd new || exit 1
: > "$w/list"; [ -z "$PICK" ] || python3 -I "$w/pick.py" "$PICK" > "$w/list" || bad=1
one() { kind=$1; f=$2; k=$(echo "$f" | tr / _); d=$w/c/$k; mkdir -p "$d/b" "$d/n"; o=-enable-globals; [ "$kind" = module ] && o="$o -shared"
  VCOLORS=never VTMP=$d/b VCACHE=$d/b timeout 170 ./ob $o -no-parallel -nocache -o "$d/b.c" "$f" > "$d/b.log" 2>&1; r1=$?
  VCOLORS=never VTMP=$d/n VCACHE=$d/n timeout 170 ./on $o -no-parallel -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1; r2=$?
  for x in b n; do [ ! -f "$d/$x.c" ] || sed -E -i "s#new/o[bn]\b#new/oX#g; s#\b[0-9a-f]{7,40}\b#HASH#g; s#$d/$x#DIR#g" "$d/$x.c"; sed -E -i "s#new/o[bn]\b#new/oX#g; s#$d/$x#DIR#g" "$d/$x.log"; done
  r=same; [ $r1 = 0 ] || r=same-refused; [ $r1 = $r2 ] || r=DIFFERENT-RC
  if [ $r1 = $r2 ] && [ $r1 != 0 ] && ! cmp -s "$d/b.log" "$d/n.log"; then r=DIFFERENT-MESSAGE; diff "$d/b.log" "$d/n.log" | head -40 > "$RESULT/cdiff/$k.msg"; fi
  if [ $r1 = 0 ] && [ $r2 = 0 ] && ! cmp -s "$d/b.c" "$d/n.c"; then r=DIFFERENT-C; diff "$d/b.c" "$d/n.c" | head -80 > "$RESULT/cdiff/$k.diff"; fi
  echo "$r rc=$r1/$r2 $kind $f"; [ $r1 = $r2 ] || tail -12 "$d/n.log" > "$RESULT/cdiff/$k.err"
  : > "$d/b.c"; : > "$d/n.c"; }
export -f one
timeout 1200 xargs -r -P 4 -L 1 bash -c 'one $0 $1' < "$w/list" | sort > "$RESULT/cdiff.txt"
echo "programs $(wc -l < "$w/list") done $(wc -l < "$RESULT/cdiff.txt") after $SECONDS s"; awk '{print $1, $3}' "$RESULT/cdiff.txt" | sort | uniq -c
grep -v '^same' "$RESULT/cdiff.txt" | head -80; grep ' cmd/v$' "$RESULT/cdiff.txt"
grep -q '^DIFFERENT-RC rc=0/' "$RESULT/cdiff.txt" && { bad=1; echo "NEW REFUSALS"; for f in "$RESULT"/cdiff/*.err; do echo "== $f"; cat "$f"; done | head -120; }

echo "--- tests whose C changed"
grep '^DIFFERENT-C ' "$RESULT/cdiff.txt" | awk '{print $4}' | grep '_test\.v$' | head -60 > "$w/changed"
while read -r f; do for c in ob on; do timeout 300 ./$c -silent test "$f" > "$w/$c.log" 2>&1; eval "r_$c=$?"; done
  echo "CHANGED-TEST base=$r_ob new=$r_on $f"; [ $r_on = 0 ] || [ $r_ob != 0 ] || { bad=1; grep -aE 'assert|error:|panic' "$w/on.log" | head -5 | cut -c1-220; }
done < "$w/changed"
echo "after $SECONDS s"

echo "--- the tests near the change"
export VTEST_HIDE_OK=1 VTEST_TIMEOUT=600 VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
timeout 2400 "$NEWV" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1
sort -u "$VTEST_FAILED_LIST" > "$w/near-list"; unset VTEST_FAILED_LIST
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  timeout 600 "$NEWV" -silent test "$f" > "$w/n.log" 2>&1; rn=$?; rb=absent
  [ ! -f "../base/$f" ] || { (cd ../base && timeout 600 "$BASEV" -silent test "$f") > "$w/b.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING
  echo "NEAR-FAIL-$k new=$rn base=$rb $f"; grep -aE 'assert|error:|panic|expected|found' "$w/n.log" | head -8 | cut -c1-220
  [ $k = NEW ] && { bad=1; cp "$w/n.log" "$RESULT/near-new-$(basename "$f").log"; }
done < "$w/near-list"
echo "after $SECONDS s"; exit $bad
