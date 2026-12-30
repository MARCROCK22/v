# leaks.py <asan log> : one line with the leaks of a case, by allocation site, without those of the test driver.
import re, sys
from collections import Counter
alloc = {'malloc','calloc','realloc','v_malloc','malloc_noscan','malloc_uninit','malloc_string_buffer','vcalloc','vcalloc_noscan','alloc_array_data_uninit','alloc_array_data','memdup','__new_array','malloc_uncollectable','memdup_noscan','v_realloc','_v_malloc'}
c = Counter()
for b in re.split(r'\n\n', open(sys.argv[1], errors='replace').read()):
    m = re.match(r'\s*(Direct|Indirect) leak of (\d+) byte\(s\) in (\d+) object', b)
    if not m: continue
    fr = re.findall(r'#\d+ 0x[0-9a-f]+ in (\S+)', b)
    if 'arguments' in fr: continue
    fr = [f for f in fr if f not in alloc]
    k = []
    for f in fr:
        k.append(f)
        if f.startswith('case_') or f == 'main' or len(k) > 3: break
    c['<'.join(k)] += int(m.group(3))
print('; '.join(f'{n}x {k}' for k, n in sorted(c.items())) if c else 'none')
