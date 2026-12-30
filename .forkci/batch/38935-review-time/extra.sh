#!/usr/bin/env bash
# Compile time of the base and of the three patches together, on the same sources (base/). Both are built with -prod by gcc; the runs alternate.
root=$PWD; export root
(cd base && "$BASEV" -prod -cc gcc -o "$root/base/ob" cmd/v) > "$RESULT/build-ob.log" 2>&1 & b=$!
(cd new && "$NEWV" -prod -cc gcc -o "$root/new/on" cmd/v) > "$RESULT/build-on.log" 2>&1 & n=$!
wait $b || { echo "BUILD of the base FAILED"; tail -5 "$RESULT/build-ob.log"; exit 1; }
wait $n || { echo "BUILD with the patches FAILED"; tail -5 "$RESULT/build-on.log"; exit 1; }
cp new/on base/on; echo "compilers $(base/ob version) and $(base/on version) after $SECONDS s"
cat > time.py <<'P'
import os, resource, statistics, subprocess, time
root = os.environ['root']
head = '''type Id = int
fn (i Id) str() string { return 'Id(${int(i)})' }
type Val = f64 | Id
fn wrap[T](x T) []T { return [x] }
fn dict[T](x T) map[string]T { return {'k': x} }
fn list(n int) []Id { return [Id(n)] }
'''
body = ''.join(f'fn f{i}() {{\n\tprintln(wrap(Id({i})))\n\tx := dict(Id({i}))\n\tprintln(x)\n\tprintln(list({i}))\n\tprintln(Val(Id({i})))\n\tprintln(\'${{list({i}).clone()}}\')\n}}\n' for i in range(600))
os.makedirs(f'{root}/gen', exist_ok=True)
open(f'{root}/gen/prints.v', 'w').write(head + body + 'fn main() {\n' + ''.join(f'\tf{i}()\n' for i in range(600)) + '}\n')
def run(c, prog):
    env = dict(os.environ, VTMP=f'{root}/tmp_{c}', VCACHE=f'{root}/cache_{c}', VCOLORS='never')
    os.makedirs(env['VTMP'], exist_ok=True)
    a = resource.getrusage(resource.RUSAGE_CHILDREN); t = time.perf_counter()
    r = subprocess.run([f'./{c}', '-enable-globals', '-nocache', '-o', f'{root}/x_{c}.c', prog], cwd=f'{root}/base', env=env, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    w = time.perf_counter() - t; b = resource.getrusage(resource.RUSAGE_CHILDREN)
    return w * 1000, (b.ru_utime + b.ru_stime - a.ru_utime - a.ru_stime) * 1000, r.returncode
for prog, n in (('examples/hello_world.v', 21), ('cmd/v', 11), ('cmd/tools/vdoctor.v', 15), ('examples/viewer', 11), (f'{root}/gen/prints.v', 15)):
    res = {'ob': [], 'on': []}
    for c in res: run(c, prog)
    for i in range(n):
        for c in (('ob', 'on') if i % 2 else ('on', 'ob')): res[c].append(run(c, prog))
    m = {c: [statistics.median(x[k] for x in r) for k in (0, 1)] + [min(x[1] for x in r)] for c, r in res.items()}
    o, p = m['ob'], m['on']
    print(f"TIME {prog.replace(root, '')} rc={sorted({x[2] for r in res.values() for x in r})} "
        + ' '.join(f'{name} {o[k]:.0f}>{p[k]:.0f} ({(p[k] / o[k] - 1) * 100:+.1f}%)' for k, name in enumerate(('wall', 'cpu', 'cpu-min'))), flush=True)
P
timeout 1500 python3 -I time.py 2>&1 | tee "$RESULT/time.txt"; r=${PIPESTATUS[0]}; echo "took $SECONDS s"; exit "$r"
