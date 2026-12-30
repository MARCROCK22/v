#!/usr/bin/env bash
# review of 38936-v4: the times of both compilers, both built with -prod
root=$PWD; o=$RESULT/extra-review4.txt; : > "$o"; T0=$SECONDS
say() { echo "$*" | tee -a "$o"; }
step() { say "== $* ($((SECONDS - T0)) s)"; }
step "both compilers with -prod"
d=$root/xt; mkdir -p "$d"
for w in base new; do (cd "$root/$w" && VTMP=$d/t VCACHE=$d/c "$BASEV" -prod -cc gcc -o "$PWD/vt" cmd/v) > "$d/$w.log" 2>&1 || { say "BUILD $w failed"; tail -5 "$d/$w.log" >> "$o"; }; done
cp "$root/base/vt" "$root/base/vt1"; cp "$root/new/vt" "$root/base/vt2"
gen() { # <folder> <conditions> <constants> <condition> : functions in files of 100
  g=$d/$1; mkdir -p "$g/shape"; { echo 'module shape'; echo; echo 'pub const size = 5'; for i in $(seq "$3"); do echo "pub const c_$i = $i"; done; } > "$g/shape/shape.v"
  { echo 'module main'; echo; echo 'const own = 5'; echo; echo 'fn main() {'; echo '	mut n := 0'; for i in $(seq "$2"); do echo "	n += f_$i(n)"; done; echo '	println(n)'; echo '}'; } > "$g/a.v"
  f=; for i in $(seq "$2"); do if [ $((i % 100)) = 1 ]; then f=$g/p_$i.v; printf 'module main\n\nimport shape\n\nfn use_%s() int {\n\treturn shape.size\n}\n\n' "$i" > "$f"; fi
    printf 'fn f_%s(n int) int {\n\t$if %s {\n\t\treturn n + 1\n\t} $else {\n\t\treturn n + 2\n\t}\n}\n\n' "$i" "$4" >> "$f"; done; printf "Module {\n\tname: 'repro'\n}\n" > "$g/v.mod"; }
gen imported_3000 3000 4000 'shape.size == 5'; gen own_3000 3000 4000 'own == 5'; gen imported_300 300 4000 'shape.size == 5'; gen imported_string_3000 3000 4000 "'a' == 'b' || shape.size < 6"
meas() { # <name> <folder to start in> <input>
  : > "$d/times"; for i in 1 2 3 4 5 6 7; do for w in vt1 vt2; do s=$(date +%s%N); (cd "$2" && VTMP=$d/t VCACHE=$d/c "$root/base/$w" -o "$d/$w.c" "$3") > "$d/$w.err" 2>&1 || echo "$w $1 failed: $(head -c 200 "$d/$w.err")" >> "$o"; echo "$w $(( ($(date +%s%N) - s) / 1000000 ))" >> "$d/times"; done; done
  for w in vt1 vt2; do say "TIME $1 $w (vt1 = base, vt2 = patched): median $(grep "^$w " "$d/times" | awk '{print $2}' | sort -n | sed -n 4p) ms of $(grep "^$w " "$d/times" | awk '{print $2}' | sort -n | tr '\n' ' ')"; done; }
gen own_arithmetic_3000 3000 4000 'own + 1 == 6'
g=$d/chain_400; mkdir -p "$g/shape"; printf 'module shape\n\npub const size = 5\n' > "$g/shape/shape.v"; printf "Module {\n\tname: 'repro'\n}\n" > "$g/v.mod"
{ printf 'module main\n\nimport shape\n\nfn main() {\n\t$if shape.size == 1000 {\n\t\tprintln(0)\n\t}'; for i in $(seq 400); do printf ' $else $if shape.size == %s {\n\t\tprintln(%s)\n\t}' $((1000 + i)) "$i"; done; printf ' $else {\n\t\tprintln(1)\n\t}\n}\n'; } > "$g/main.v"
meas cmd/v "$root/base" cmd/v; for g in imported_3000 own_3000 imported_300 imported_string_3000 own_arithmetic_3000 chain_400; do meas "$g" "$d/$g" .; done
step end; exit 0
