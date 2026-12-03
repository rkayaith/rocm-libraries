import sys, re
rows = []
for l in open(sys.argv[1]):
    if ',PASSED,' in l or ',FAILED,' in l:
        f = l.split(',')
        st = 'PASSED' if ',PASSED,' in l else 'FAILED'
        i = f.index(st)
        name = f[i - 1]
        tags = [t for t in name.split('_') if re.match(r'^(MT\d|PGR|NTA|MIWT|WG\d|EPS)', t)]
        rows.append((float(f[i + 1]), st, ' '.join(tags), f[2]))
for r in sorted(rows):
    print(f'{r[0]:8.2f} {r[1]} {r[2]} {r[3]}')
