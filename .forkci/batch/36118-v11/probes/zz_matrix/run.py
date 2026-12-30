# run.py <cells dir> <cell list> <result prefix> <deadline s> [flags,...] : runs the cells with both compilers.
import sys, os, subprocess, threading, queue, time, re, shutil
cells_dir, lst, res, deadline = sys.argv[1], sys.argv[2], sys.argv[3], float(sys.argv[4]) + time.time()
flags = sys.argv[5].split('|') if len(sys.argv) > 5 else []
BASEV, NEWV = os.environ['BASEV'], os.environ['NEWV']
cells = [l.strip() for l in open(lst) if l.strip()]
q = queue.Queue(); [q.put(c) for c in cells]
lock = threading.Lock(); rows = []; det = open(res + '.detail.txt', 'w')
UNEW = {'st', 'ar', 'ge', 'sc'}
def norm(s): return re.sub(r'0x[0-9a-f]+', '0xP', re.sub(r'/[^ :\n]*/(c|u|lib|main\.v)\b', '/X', re.sub(r'Z(an|ime|ny|alue|awMessage|ncoder|awHtml)', lambda m: {'an':'Ban','ime':'Time','ny':'Any','alue':'Value','awMessage':'RawMessage','ncoder':'Encoder','awHtml':'RawHtml'}[m[1]], s)))
def go(v, d, w, tag, fl=()):
    env = dict(os.environ, VTMP=f'/tmp/mx{w}/{tag}/t', VCACHE=f'/tmp/mx{w}/{tag}/c', VMODULES=f'/tmp/mx{w}/{tag}/m')
    for k in ('VTMP', 'VCACHE', 'VMODULES'): os.makedirs(env[k], exist_ok=True)
    b = f'/tmp/mx{w}/{tag}/bin'
    if os.path.exists(b): os.remove(b)
    try: p = subprocess.run([v, *fl, '-o', b, '.'], cwd=d, env=env, stdin=subprocess.DEVNULL, capture_output=True, text=True, errors='replace', timeout=120)
    except subprocess.TimeoutExpired: return 'HANG', ''
    if p.returncode != 0 or not os.path.exists(b):
        e = p.stdout + p.stderr
        k = 'CERR' if 'C compil' in e or 'C error' in e else ('CRASH' if p.returncode < 0 or p.returncode > 128 or 'panic' in e or 'signal' in e else 'VERR')
        return k, e
    try: r = subprocess.run([b], cwd=d, stdin=subprocess.DEVNULL, capture_output=True, text=True, errors='replace', timeout=20)
    except subprocess.TimeoutExpired: return 'RHANG', ''
    return 'ran', f'rc={r.returncode}\n{r.stdout}' + ('--stderr--\n' + '\n'.join(l for l in r.stderr.split('\n') if 'panic' in l or 'cast' in l) if r.returncode else '')
def verdict(x, exp):
    if x[0] != 'ran': return x[0]
    return 'ok' if norm(x[1]) == norm(exp[1]) else 'WRONG'
def worker(w):
    while time.time() < deadline:
        try: c = q.get_nowait()
        except queue.Empty: return
        d = f'{cells_dir}/{c}'; t = c.split('__')[1] if '__' in c else 'st'
        ub = go(BASEV, d + '/u', w, 'b'); cn = go(NEWV, d + '/c', w, 'n')
        if flags:
            out = [f'{c}', verdict(cn, ub) if ub[0] == 'ran' else 'U-' + ub[0]]; dd = ''
            for f in flags:
                x = go(NEWV, d + '/c', w, 'f' + re.sub(r'\W', '', f), f.split())
                out.append(f"[{f}]{verdict(x, cn) if cn[0] == 'ran' else x[0]}")
                if out[-1].split(']')[1] != ('ok' if cn[0] == 'ran' else cn[0]): dd += f'== {c} {f}\n{x[1][:1500]}\n-- default\n{cn[1][:600]}\n'
            with lock: rows.append(' '.join(out)); det.write(dd)
            continue
        cb = go(BASEV, d + '/c', w, 'b')
        if ub[0] == 'ran': vb, vn = verdict(cb, ub), verdict(cn, ub); u = 'u:ran'
        else: vb, vn = cb[0], cn[0]; u = 'u:' + ub[0]
        un = go(NEWV, d + '/u', w, 'n') if t in UNEW or c.startswith('x_') else None
        us = '-' if un is None else ('same' if un[0] == ub[0] and (un[0] != 'ran' or un[1] == ub[1]) else 'UDIFF')
        k = 'FIXED' if vb != 'ok' and vn == 'ok' else 'REGRESSION' if vb == 'ok' and vn != 'ok' else 'fine' if vn == 'ok' else 'STILL'
        if ub[0] != 'ran': k = 'unsupported' if vb == vn else 'unsupported-changed'
        with lock:
            rows.append(f'{k} {c} base={vb} new={vn} {u} unew={us}')
            if k not in ('fine', 'unsupported') or us == 'UDIFF' or c.startswith('y_need') or (c.startswith('y_') and k == 'unsupported'):
                det.write(f'===== {rows[-1]}\n-- expected\n{norm(ub[1])[:700]}\n-- base\n{norm(cb[1])[:900]}\n-- new\n{norm(cn[1])[:1100]}\n' + (f'-- unew\n{un[1][:700]}\n' if us == 'UDIFF' else '')); det.flush()
ths = [threading.Thread(target=worker, args=(i,)) for i in range(int(os.environ.get('MXJOBS', '4')))]
[t.start() for t in ths]; [t.join() for t in ths]
rows.sort(); open(res + '.txt', 'w').write('\n'.join(rows) + '\n')
from collections import Counter
print(res.split('/')[-1], 'cells', len(cells), 'run', len(rows), Counter(r.split()[0] for r in rows) if not flags else '')
