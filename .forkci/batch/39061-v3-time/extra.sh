#!/usr/bin/env bash
# Time of the base compiler and of the patched one for programs that the patch makes start again, and for two that do not.
# Both are built with -prod by gcc, both work on the sources of base/, and the runs alternate.
root=$PWD; export root
(cd base && "$BASEV" -prod -cc gcc -o "$root/base/ob" cmd/v) > "$RESULT/build-ob.log" 2>&1 & b=$!
(cd new && "$NEWV" -prod -cc gcc -o "$root/new/on" cmd/v) > "$RESULT/build-on.log" 2>&1 & n=$!
wait $b || { echo "BUILD of the base FAILED"; tail -5 "$RESULT/build-ob.log"; exit 1; }
wait $n || { echo "BUILD with the patch FAILED"; tail -5 "$RESULT/build-on.log"; exit 1; }
cp new/on base/on; echo "compilers $(base/ob version) and $(base/on version) after $SECONDS s"
cat > time.py <<'P'
import os, resource, statistics, subprocess, sys, time
root = os.environ['root']
def run(c, mode, prog):
    env = dict(os.environ, VTMP=f'{root}/tmp_{c}', VCACHE=f'{root}/cache_{c}', VCOLORS='never', V3_CACHE_TRACE='1')
    os.makedirs(env['VTMP'], exist_ok=True)
    args = {'check': ['-check'], 'c': ['-nocache', '-o', f'{root}/x_{c}.c'], 'build': ['-o', f'{root}/x_{c}']}[mode]
    a = resource.getrusage(resource.RUSAGE_CHILDREN); t = time.perf_counter()
    r = subprocess.run([f'./{c}', '-enable-globals', *args, prog], cwd=f'{root}/base', env=env, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    w = time.perf_counter() - t; b = resource.getrusage(resource.RUSAGE_CHILDREN)
    return w * 1000, (b.ru_utime + b.ru_stime - a.ru_utime - a.ru_stime) * 1000, r.returncode, b'imports take the names of parsed modules' in r.stdout
progs = [('examples/hello_world.v', 21, 'check c build'), ('cmd/tools/vdoctor.v', 21, 'check c build'), ('examples/gg/additive.v', 21, 'check c build'),
    ('examples/clock', 21, 'check c build'), ('examples/viewer', 15, 'check c build'), ('vlib/gg/color_test.v', 15, 'check c'), ('cmd/tools/vmcp', 9, 'check c')]
for prog, n, modes in progs:
    for mode in modes.split():
        res = {'ob': [], 'on': []}
        for c in res: run(c, mode, prog)
        for i in range(n):
            for c in (('ob', 'on') if i % 2 else ('on', 'ob')): res[c].append(run(c, mode, prog))
        m = {c: [statistics.median(x[k] for x in r) for k in (0, 1)] + [min(x[1] for x in r)] for c, r in res.items()}
        o, p = m['ob'], m['on']
        print(f"TIME {prog} {mode} again={any(x[3] for x in res['on'])} rc={ {x[2] for r in res.values() for x in r} } "
            + ' '.join(f'{name} {o[k]:.0f}>{p[k]:.0f} ({(p[k] / o[k] - 1) * 100:+.0f}%)' for k, name in enumerate(('wall', 'cpu', 'cpu-min'))), flush=True)
P
timeout 1500 python3 -I time.py 2>&1 | tee "$RESULT/time.txt"; r=${PIPESTATUS[0]}; echo "took $SECONDS s"; exit "$r"
