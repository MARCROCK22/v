#!/usr/bin/env python3
# lines.py <base compiler> <new compiler> <work dir> <program folder>... : each statement of `main` that prints as a program of its own, with
# both compilers, so that one that does not compile does not hide the others. `expect` gives the right line, if there is one for each.
import os, re, shutil, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
base, new, work, *dirs = sys.argv[1:]
def statements(body):
    out, cur, depth = [], [], 0
    for l in body.split('\n'):
        if not l.strip(): continue
        cur.append(l); code = re.sub(r"'[^']*'", '', l)
        depth += sum(code.count(c) for c in '([{') - sum(code.count(c) for c in ')]}')
        if depth == 0: out.append('\n'.join(cur)); cur = []
    return out
jobs = []
for d in dirs:
    src = open(d + '/main.v').read(); i = src.index('fn main() {\n') + len('fn main() {\n'); j = src.rindex('}')
    st = statements(src[i:j]); prints = [k for k, s in enumerate(st) if 'println(' in s]
    want = open(d + '/expect').read().split('\n')[:-1] if os.path.exists(d + '/expect') else []
    simple = len(want) == len(prints)
    for n, k in enumerate(prints):
        body = '\n'.join(s for m, s in enumerate(st) if m == k or m not in prints)
        jobs.append((d, n, st[k].strip(), src[:i] + body + '\n}\n', want[n] if simple else None))
def run(job):
    d, n, text, src, want = job; res = []
    for tag, v in (('b', base), ('n', new)):
        w = f'{work}/lines/{os.path.basename(d.rstrip("/"))}-{n}-{tag}'; shutil.copytree(d, w); os.makedirs(w + '-c')
        open(w + '/main.v', 'w').write(src)
        try: p = subprocess.run([v, 'run', '.'], cwd=w, env=dict(os.environ, VTMP=w + '-c', VCACHE=w + '-c'), stdin=subprocess.DEVNULL, capture_output=True, text=True, timeout=90)
        except subprocess.TimeoutExpired: res.append('TIMEOUT'); continue
        e = [l.strip() for l in p.stderr.split('\n') if 'error:' in l and 'could not be used' not in l]
        res.append(p.stdout.strip().replace('\n', ' / ') if p.returncode == 0 else 'ERR ' + (e or [p.stderr.strip()[-120:]])[0][:150])
    b, n2 = res; ok = [r == want for r in res] if want is not None else [None, None]
    c = 'right' if all(ok) else 'FIXED' if ok[1] else 'REGRESSED' if ok[0] else 'same' if b == n2 or b[:3] == n2[:3] == 'ERR' else 'CHANGED'
    if want is None and b == n2: c = 'same'
    return c, os.path.basename(d.rstrip('/')), n, ' '.join(text.split())[:110], want, b, n2
with ThreadPoolExecutor(os.cpu_count() or 4) as ex: rows = list(ex.map(run, jobs))
count = {}
for r in rows: count[r[0]] = count.get(r[0], 0) + 1
print('LINES', len(rows), count)
for r in rows:
    if r[0] not in ('right', 'FIXED'): print('LINE', r[0], f'{r[1]}#{r[2]}', r[3], '| want', r[4], '| base', r[5], '| new', r[6])
