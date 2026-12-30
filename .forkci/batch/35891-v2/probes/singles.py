# singles.py <base v> <new v> <result dir> : every form alone, for every kind. The control is built by the base compiler.
import sys, os, re, shutil, subprocess, tempfile, collections
from concurrent.futures import ThreadPoolExecutor
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import kinds as K
basev, newv, res = sys.argv[1:4]
top = tempfile.mkdtemp(); done = {}
def run(exe, files, cache):
    d = tempfile.mkdtemp(dir=top); c = os.path.join(top, 'cache_' + cache); os.makedirs(c, exist_ok=True)
    for p, t in files.items():
        f = os.path.join(d, p); os.makedirs(os.path.dirname(f), exist_ok=True); open(f, 'w', encoding='utf8').write(t)
    try:
        r = subprocess.run([exe, '-enable-globals', 'run', '.'], cwd=d, capture_output=True, text=True, errors='replace', timeout=150, stdin=subprocess.DEVNULL, env=dict(os.environ, VCACHE=c, VTMP=c))
        rc, out, err = r.returncode, r.stdout, r.stderr
    except subprocess.TimeoutExpired: rc, out, err = 'timeout', '', ''
    shutil.rmtree(d, ignore_errors=True)
    n = lambda s: re.sub(r'\[[^\]\n]*?(\w+\.v:)', r'[\1', s.replace(d, '.'))
    errs = '' if rc == 0 else ' | '.join(l.strip() for l in n(out + '\n' + err).splitlines() if 'error' in l)[:400]
    return (rc, n(out) if rc == 0 else '', errs)
def one(a):
    kind, form = a; s = K.single_sites(form)
    if kind == 'own_global':
        files = K.project(s, K.GLOBAL, False); return a, None, run(basev, files, 'b'), run(newv, files, 'n')
    ctl = run(basev, K.project(s, K.NAMES[kind], True), 'c')
    files = K.project(s, K.NAMES[kind], False); return a, ctl, run(basev, files, 'b'), run(newv, files, 'n')
def batch(kind): # all forms in one program: when it is right, every form is right
    s = K.batch_sites(() if kind in ('fn', 'fnst', 'cint', 'fngen') else K.KNOWN)
    return kind, run(basev, K.project(s, K.NAMES[kind], True), 'c'), run(newv, K.project(s, K.NAMES[kind], False), 'n')
with ThreadPoolExecutor(4) as ex: bad = [k for k, c, w in ex.map(batch, K.NAMES) if c[0] != 0 or c != w]
print('combined program right for:', [k for k in K.NAMES if k not in bad], 'kinds to split:', bad, flush=True)
jobs = [(k, f) for k in [*bad, 'own_global'] for f in K.FORMS] + [(k, f) for k in K.NAMES if k not in bad for f in K.KNOWN]
n = collections.Counter(); finished = collections.Counter(); log = open(os.path.join(res, 'singles.txt'), 'w')
with ThreadPoolExecutor(5) as ex:
    for (k, f), ctl, b, w in ex.map(one, jobs):
        if ctl is None: v = 'same as base' if b == w else 'DIFFERS FROM BASE'
        elif ctl[0] != 0: v = 'control fails' + ('' if b[0] == w[0] else ', base and new differ')
        else: v = 'ok' if w == ctl else 'BAD'
        n[(k, v, 'base ok' if ctl and b == ctl else '')] += 1
        finished[k] += 1
        if finished[k] == sum(j[0] == k for j in jobs): print('finished', k, finished[k], 'forms:', {x[1]: c for x, c in n.items() if x[0] == k}, flush=True)
        if v not in ('ok', 'same as base'): log.write(f'{v} {k} {f}\n  ctl  {ctl}\n  base {b}\n  new  {w}\n'); log.flush()
with open(os.path.join(res, 'summary-Linux-singles.txt'), 'w') as o:
    for x in sorted(n.items()): o.write(f'SINGLES {x[0]} {x[1]}\n'); print('SINGLES', *x)
shutil.rmtree(top, ignore_errors=True)
