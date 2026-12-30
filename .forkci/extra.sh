# 1: the program of the issue with master and with the two pull requests. 2: the capture matrix on master.
here=$(cd "$(dirname "$0")" && pwd); export RESULT; export CASES=$here/probes/matrix; S=$here/probes/scripts; root=$PWD
t0=$SECONDS; own() { (cd "$1" && ./v -d ownership -gc none -prealloc -o "$1/v_own" cmd/v) || echo "own build failed: $1"; }
for p in 36481 36412; do cp -r new "$root/pr$p"; (cd "$root/pr$p" && patch -p1 -s --no-backup-if-mismatch < "$S/pr$p.diff" && git diff --stat) || echo "PATCH FAILED $p"; done
own "$root/base" & own "$root/pr36481" & own "$root/pr36412" & wait
echo "compilers built after $((SECONDS-t0))s"
export SHOW='x_issue x_control x_loopvar once_interp once_owned after_interp x_argument'
b=$root/base/v_own
bash "$S/matrix.sh" master_ownership "$b" -ownership & bash "$S/matrix.sh" master_autofree "$b" -autofree &
bash "$S/matrix.sh" pr36481_ownership "$root/pr36481/v_own" -ownership & bash "$S/matrix.sh" pr36412_ownership "$root/pr36412/v_own" -ownership & wait
echo "matrices after $((SECONDS-t0))s"
for m in ownership autofree; do d=$(mktemp -d); mkdir "$d/i"; cp "$here/probes/issue/main.v" "$d/i/"; VTMP=$d VCACHE=$d/c "$b" -$m -gc none -printfn main__work -o "$d/o.c" "$d/i/main.v" > "$RESULT/c_$m.txt" 2>&1; grep -a 'closure_create_with_data_and_drop' "$d/o.c" | tail -3 >> "$RESULT/c_$m.txt"; done
# One program for each question about the checker: is the result of a call owned, alone and in a loop?
for n in loop_fncall twice_fncall loopmut_fncall once_fncall; do for p in "" -no-parallel; do d=$(mktemp -d); mkdir "$d/i"; cp "$CASES/common.v" "$CASES/$n.v" "$d/i/"
  printf "module main\n\nfn main() {\n\tcase_$n(1)\n}\n" > "$d/i/main.v"; VTMP=$d VCACHE=$d/c "$b" -ownership -gc none $p -nocolor -o "$d/o.c" "$d/i" > "$d/log" 2>&1; echo "ALONE $n [$p] rc=$? $(grep -a -m1 ': error: ' "$d/log" | sed 's/.*: error: //' | cut -c1-120)"; done; done
# A module with value semantics, whose bodies are not checked.
for a in total row made; do d=$(mktemp -d); (VTMP=$d VCACHE=$d/c "$b" -ownership -gc none -cc clang -cflags "-fsanitize=address" -g -path "$here/probes/sem/modules|@vlib" -o "$d/prog" "$here/probes/sem/app_$a" > "$d/log" 2>&1 && ASAN_OPTIONS=detect_leaks=0 "$d/prog" > "$d/log" 2>&1; echo "SEMANTICS $a rc=$? $(grep -aE -m1 'ERROR|^ok|error:' "$d/log" | cut -c1-120)") & done; wait
echo "done after $((SECONDS-t0))s"
