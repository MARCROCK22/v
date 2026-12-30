#!/usr/bin/env bash
# Compile time of a program with 3000 printed containers, on the base and with the patches. The first version of this item (b96) did not
# compile that program: its functions had the names f32 and f64. Both compilers are built with -prod by gcc; the runs alternate.
root=$PWD; export root
(cd base && "$BASEV" -prod -cc gcc -o "$root/base/ob" cmd/v) > "$RESULT/build-ob.log" 2>&1 & b=$!
(cd new && "$NEWV" -prod -cc gcc -o "$root/new/on" cmd/v) > "$RESULT/build-on.log" 2>&1 & n=$!
wait $b || { echo "BUILD of the base FAILED"; tail -5 "$RESULT/build-ob.log"; exit 1; }
wait $n || { echo "BUILD with the patches FAILED"; tail -5 "$RESULT/build-on.log"; exit 1; }
cp new/on base/on; echo "compilers $(base/ob version) and $(base/on version) after $SECONDS s"
cat > time.py <<'P'
import os, resource, statistics, subprocess, sys, time
root = os.environ['root']
plain = '''fn wrap[T](x T) []T {
	return [x]
}

fn dict[T](x T) map[string]T {
	return {
		'k': x
	}
}

fn list(n int) []Id {
	return [Id(n)]
}

'''
with_str = "type Id = int\n\nfn (i Id) str() string {\n\treturn 'Id(${int(i)})'\n}\n\ntype Val = f64 | Id\n\n" + plain
without = 'type Id = int\n\ntype Val = f64 | Id\n\n' + plain
body = ''.join(f"fn show_{i}() {{\n\tprintln(wrap(Id({i})))\n\tx := dict(Id({i}))\n\tprintln(x)\n\tprintln(list({i}))\n\tprintln(Val(Id({i})))\n\tprintln('${{list({i}).clone()}}')\n}}\n\n" for i in range(600))
main = 'fn main() {\n' + ''.join(f'\tshow_{i}()\n' for i in range(600)) + '}\n'
progs = {'prints_with_str': with_str + body + main, 'prints_without_str': without + body + main}
def run(c, prog):
    env = dict(os.environ, VTMP=f'{root}/tmp_{c}', VCACHE=f'{root}/cache_{c}', VCOLORS='never')
    os.makedirs(env['VTMP'], exist_ok=True)
    a = resource.getrusage(resource.RUSAGE_CHILDREN); t = time.perf_counter()
    r = subprocess.run([f'./{c}', '-enable-globals', '-nocache', '-o', f'{root}/x_{c}.c', prog], cwd=f'{root}/base', env=env, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, errors='replace')
    w = time.perf_counter() - t; b = resource.getrusage(resource.RUSAGE_CHILDREN)
    return w * 1000, (b.ru_utime + b.ru_stime - a.ru_utime - a.ru_stime) * 1000, r
os.makedirs(f'{root}/gen', exist_ok=True)
failed = 0
for name, text in progs.items():
    prog = f'{root}/gen/{name}.v'
    with open(prog, 'w') as f: f.write(text)
    bad = 0
    for c in ('ob', 'on'):
        r = run(c, prog)[2]
        if r.returncode:
            bad = failed = 1; print(f'TIME {name}: {c} does not compile it, nothing is measured\n' + r.stdout[:1500], flush=True)
    if bad: continue
    res = {'ob': [], 'on': []}
    for i in range(21):
        for c in (('ob', 'on') if i % 2 else ('on', 'ob')): res[c].append(run(c, prog))
    m = {c: [statistics.median(x[k] for x in r) for k in (0, 1)] + [min(x[1] for x in r)] for c, r in res.items()}
    o, p = m['ob'], m['on']
    print(f'TIME {name} rc={sorted({x[2].returncode for r in res.values() for x in r})} '
        + ' '.join(f'{k2} {o[k]:.0f}>{p[k]:.0f} ({(p[k] / o[k] - 1) * 100:+.1f}%)' for k, k2 in enumerate(('wall', 'cpu', 'cpu-min'))), flush=True)
sys.exit(failed)
P
timeout 900 python3 -I time.py 2>&1 | tee "$RESULT/time.txt"; r=${PIPESTATUS[0]}; echo "took $SECONDS s"; exit "$r"
