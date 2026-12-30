# run9.py <programs dir> <list> <result file> <deadline s> <flag sets, split by |> <compiler name=path ...> : runs each program with each compiler.
# A program is right if it prints its `expect`. Marks: WORSE = right with base, v6 or v8 and wrong with new, or it ran with base and does not build with new, FIXED = wrong with base and right with new.
import sys, os, subprocess, threading, queue, time, shutil, tempfile
progs, lst, res, deadline = sys.argv[1], sys.argv[2], sys.argv[3], float(sys.argv[4]) + time.time()
sets, comps = sys.argv[5].split('|'), [c.split('=') for c in sys.argv[6:]]
q = queue.Queue(); n = 0
for l in open(lst):
    for s in sets:
        if l.strip(): q.put((l.strip(), s)); n += 1
rows, lock, top = [], threading.Lock(), tempfile.mkdtemp()
def run(v, src, d, fl, exp):
    env = dict(os.environ, VTMP=d + '/t', VCACHE=d + '/c', VMODULES=d + '/m')
    for k in ('VTMP', 'VCACHE', 'VMODULES'): os.makedirs(env[k], exist_ok=True)
    b = d + '/bin'
    if os.path.exists(b): os.remove(b)
    try: p = subprocess.run([v, *fl, '-o', b, '.'], cwd=src, env=env, stdin=subprocess.DEVNULL, capture_output=True, text=True, errors='replace', timeout=120)
    except subprocess.TimeoutExpired: return 'HANG', ''
    e = p.stdout + p.stderr
    if p.returncode != 0 or not os.path.exists(b): return ('CERR' if 'C compil' in e or 'C error' in e else 'VERR'), e
    try: r = subprocess.run([b], cwd=src, stdin=subprocess.DEVNULL, capture_output=True, text=True, errors='replace', timeout=20)
    except subprocess.TimeoutExpired: return 'RHANG', ''
    return ('ok' if r.returncode == 0 and r.stdout == exp else 'WRONG'), f'rc={r.returncode}\n{r.stdout}{r.stderr}'
def why(e):
    l = [x.strip() for x in e.split('\n') if 'error:' in x and 'tcc could' not in x and 'C compilation' not in x and 'type checker' not in x]
    return (l[0] if l else ' '.join(e.split()))[:170]
def worker(w):
    while time.time() < deadline:
        try: p, s = q.get_nowait()
        except queue.Empty: return
        exp = open(f'{progs}/{p}/expect').read(); o = {}; t = {}
        for c, v in comps: o[c], t[c] = run(v, f'{progs}/{p}', f'{top}/{w}/{c}', [] if s == 'default' else s.split(), exp)
        new = o['new'] == 'ok'
        m = 'WORSE' if not new and ('ok' in (o.get('base'), o.get('v6'), o.get('v8')) or (o.get('base') == 'WRONG' and o['new'] != 'WRONG')) else 'FIXED' if new and o.get('base', 'ok') != 'ok' else 'right' if new else 'wrong'
        r = f"{m} {p} [{s}] " + ' '.join(f'{c}={o[c]}' for c, _ in comps)
        if not new: r += ''.join(f'\n    {c}: {why(t[c])}' for c, _ in comps if c in ('base', 'v8', 'new'))
        with lock: rows.append(r)
ths = [threading.Thread(target=worker, args=(i,)) for i in range(4)]
[x.start() for x in ths]; [x.join() for x in ths]
rows.sort(); open(res, 'w').write('\n'.join(rows) + '\n'); shutil.rmtree(top, True)
from collections import Counter
print(f'listed {n}, done {len(rows)}:', dict(Counter(r.split()[0] for r in rows)))
sys.exit(1 if any(r.startswith('WORSE') for r in rows) else 0)
