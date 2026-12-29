#!/usr/bin/env bash
# Review of 38921: the generated C of many programs, base against patched, with the same sources.
# Runs only on the runner. $root/cd/ holds nothing but the scratch folders that cdiff.sh makes.
root=$PWD; R=$RESULT; export VJOBS=4; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"
step() { echo; echo "=== $* ($SECONDS s)"; }
step "two compilers built the same way, both placed in base/"
(cd base && ./v -cc gcc -cflags -O2 -o "$root/base/vfast" cmd/v > "$R/build_b.log" 2>&1; echo "base rc=$?") &
(cd new && ./v -cc gcc -cflags -O2 -o "$root/new/vfast" cmd/v > "$R/build_n.log" 2>&1; echo "new rc=$?") &
wait; cp new/vfast base/vfasn; base/vfast version; base/vfasn version
BH=$(base/vfast version | awk '{print $NF}'); NH=$(base/vfasn version | awk '{print $NF}'); export BH NH R root
cat > "$root/cdiff.sh" <<'X'
line=$1; f=${line##*@}; fl=${line%@*}; k=$(echo "$line" | tr '/ @' ____); d=$root/cd/$k; mkdir -p "$d"; trap 'rm -r "$d"' EXIT; cd "$root/base"
case "$f" in *.v) vf=$(sed -n 's#^// vtest vflags: ##p' "$f" | head -1);; *) vf=;; esac
gen() { VTMP=$d timeout 60 "$root/base/$1" $fl $vf -o "$2" "$f" > "$2.log" 2>&1 < /dev/null; echo $? > "$2.rc"; [ -f "$2" ] && sed -i -e "s/$NH/$BH/g" -e 's/vfasn/vfast/g' "$2"; }
gen vfast "$d/b.c"; gen vfasn "$d/n.c"
if cmp -s "$d/b.c" "$d/n.c" && cmp -s "$d/b.c.rc" "$d/n.c.rc"; then echo "same $line"; exit; fi
if [ ! -f "$d/b.c" ] && [ ! -f "$d/n.c" ]; then echo "nobuild $line $(head -c 150 "$d/b.c.log" | tr '\n' ' ')"; exit; fi
if cmp -s <(sort "$d/b.c") <(sort "$d/n.c"); then echo "order $line"; exit; fi
gen vfast "$d/b2.c"; cmp -s "$d/b.c" "$d/b2.c" || { echo "unstable-on-base $line $(diff "$d/b.c" "$d/n.c" | grep -c '^[<>]')"; diff "$d/b.c" "$d/n.c" | head -40 > "$R/unstable_$k.diff"; exit; }
echo "DIFF $line rc=$(cat "$d/b.c.rc")/$(cat "$d/n.c.rc")"; diff "$d/b.c" "$d/n.c" | head -200 > "$R/cdiff_$k.diff"
X
(cd base
 { echo cmd/v; ls -d cmd/tools/*.v cmd/tools/vdoc examples/*.v examples/veb/* examples/{gg,tetris,2048,flappylearning,sokol,game_of_life,graphs,clock,term.ui,mcp,jsonrpc,websocket,sync_pool,viewer} 2>/dev/null | grep -vE '\.html$|_test\.v$'
 } | sort -u | sed 's/^/@/'
 find vlib/v/tests/{generics,comptime,interfaces,options,sumtypes,aliases,structs,fns,enums,maps,arrays,pointers,casts,conditions,operators} -name '*_test.v' -not -path '*/testdata/*' 2>/dev/null | LC_ALL=C sort | sed 's/^/@/'
 ls vlib/v/tests/ownership*_test.v | sed 's/^/@/'
 { ls vlib/v/tests/autofree*_test.v; find vlib/v/tests/{generics,interfaces} -name '*_test.v' -not -path '*/testdata/*' | LC_ALL=C sort | awk 'NR%4==0'; echo cmd/v; } | sed 's/^/-autofree@/'
 ls vlib/v/tests/autofree*_test.v | awk 'NR%4==0' | sed 's/^/-ownership -autofree -gc none@/'
 find vlib -name '*_test.v' -not -path 'vlib/v/*' -not -path '*/testdata/*' | LC_ALL=C sort | sed 's/^/@/'
 find vlib/v/tests -maxdepth 1 -name '*_test.v' | LC_ALL=C sort | sed 's/^/@/') > "$root/list.txt"
step "generated C of $(wc -l < list.txt) programs"
timeout 1900 xargs -d '\n' -P 4 -n 1 bash "$root/cdiff.sh" < list.txt > "$R/cdiff.txt" 2>/dev/null
echo "compared $(wc -l < "$R/cdiff.txt")"; cut -d' ' -f1 "$R/cdiff.txt" | sort | uniq -c; grep -E '^(DIFF|unstable)' "$R/cdiff.txt" | head -80; tail -1 "$R/cdiff.txt"
step "programs whose C differs: run with both"
grep '^DIFF @' "$R/cdiff.txt" | sed 's/^DIFF @//; s/ rc=.*//' | grep '_test.v$' | head -60 | while read -r f; do
  (cd base; $noci timeout 60 ./vfast "$f" > /dev/null 2>&1 < /dev/null; a=$?; $noci timeout 60 ./vfasn "$f" > "$R/run_n.log" 2>&1 < /dev/null; b=$?; echo "RUN $f base=$a patched=$b"; [ $a = $b ] || tail -15 "$R/run_n.log")
done
step end; exit 0
