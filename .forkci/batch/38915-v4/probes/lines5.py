#!/usr/bin/env python3
# lines5.py <base compiler> <new compiler> <work dir> <program folder>... : a program that the new compiler gets right as a whole is counted.
# In the others, each statement of `main` that prints is a program of its own, with both compilers, without the functions `g_x` and `f_x` that
# it does not call, so that one that does not compile does not hide the others. `expect` gives the wanted lines.
import os, re, shutil, subprocess, sys, time
from concurrent.futures import ThreadPoolExecutor
base, new, work, *dirs = sys.argv[1:]; dirs = [d for d in dirs if os.path.exists(d + '/main.v')]; start = time.time(); LIMIT = float(os.environ.get('LINES_LIMIT', '600'))
def statements(body):
    out, cur, depth = [], [], 0
    for l in body.split('\n'):
        if not l.strip(): continue
        cur.append(l); code = re.sub(r"'[^']*'", '', l)
        depth += sum(code.count(c) for c in '([{') - sum(code.count(c) for c in ')]}')
        if depth == 0: out.append('\n'.join(cur)); cur = []
    return out
def compile_run(v, d, name, src=None):
    if time.time() - start > LIMIT: return 'NOT-RUN', ''
    w = f'{work}/lines/{name}'; shutil.copytree(d, w); os.makedirs(w + '-c')
    if src is not None: open(w + '/main.v', 'w').write(src)
    try: p = subprocess.run([v, 'run', '.'], cwd=w, env=dict(os.environ, VTMP=w + '-c', VCACHE=w + '-c'), stdin=subprocess.DEVNULL, capture_output=True, text=True, errors='replace', timeout=90)
    except subprocess.TimeoutExpired: return 'TIMEOUT', ''
    finally: shutil.rmtree(w + '-c', ignore_errors=True)
    e = [l.strip() for l in p.stderr.split('\n') if ('error:' in l or 'panic' in l) and 'could not be used' not in l]
    return ('ok' if p.returncode == 0 else 'ERR ' + (e or [' '.join(p.stderr.split())[-150:]])[0][:150]), p.stdout
def whole(d):
    want = open(d + '/expect').read() if os.path.exists(d + '/expect') else None
    if want is None: return d, False, 0
    r, out = compile_run(new, d, os.path.basename(d) + '-whole'); return d, r == 'ok' and out == want, want.count('\n')
def split(d):
    src = open(d + '/main.v').read(); i = src.index('fn main() {\n') + len('fn main() {\n'); j = src.rindex('}')
    st = statements(src[i:j]); prints = [k for k, s in enumerate(st) if 'println(' in s]
    want = open(d + '/expect').read().split('\n')[:-1] if os.path.exists(d + '/expect') else []
    if len(want) != len(prints): want = None
    for n, k in enumerate(prints):
        body = '\n'.join(s for m, s in enumerate(st) if m == k or m not in prints)
        head = re.sub(r'\nfn ([gf]_\w+)\[T\]\(.*?\n\}\n', lambda m: m[0] if m[1] + '(' in body else '', src[:i], flags=re.S)
        yield d, n, st[k].strip(), head + body + '\n}\n', want[n] if want else None
def run(job):
    d, n, text, src, want = job; res = []
    for tag, v in (('b', base), ('n', new)):
        r, out = compile_run(v, d, f'{os.path.basename(d)}-{n}-{tag}', src); res.append(out.strip().replace('\n', ' / ') if r == 'ok' else r)
    b, n2 = res; ok = [r == want for r in res] if want is not None else [None, None]
    c = 'NOT-RUN' if 'NOT-RUN' in res else 'right' if all(ok) else 'FIXED' if ok[1] else 'REGRESSED' if ok[0] else 'same' if b == n2 or b[:3] == n2[:3] == 'ERR' else 'CHANGED'
    return c, os.path.basename(d), n, ' '.join(text.split())[:110], want, b, n2
with ThreadPoolExecutor(os.cpu_count() or 4) as ex:
    wholes = list(ex.map(whole, [d.rstrip('/') for d in dirs])); jobs = [j for d, ok, _ in wholes if not ok for j in split(d)]
    print('LINES', sum(ok for _, ok, _ in wholes), 'programs right as a whole,', sum(n for _, ok, n in wholes if ok), 'lines; in the others', len(jobs), 'lines', flush=True)
    rows = list(ex.map(run, jobs))
count = {}
for r in rows: count[r[0]] = count.get(r[0], 0) + 1
print('LINES', len(rows), count, f'{time.time() - start:.0f} s')
for r in rows:
    if r[0] not in ('right', 'FIXED'): print('LINE', r[0], f'{r[1]}#{r[2]}', r[3], '| want', r[4], '| base', r[5], '| new', r[6])
