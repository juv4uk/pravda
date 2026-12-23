#!/usr/bin/env python3
"""Звіряє дослівні уривки сторінок із текстами пам'яток у sources/.

Уривком вважає слова в похилому письмі та лапках (*«…»*) і цитати рядками «> …».
Кожну частину між трьома крапками шукає в текстах, не зважаючи на великі літери,
розділові знаки та давні накреслення. Лише повідомляє: рішення лишає людині,
бо переклад сучасною мовою теж не збіжиться.

    python scripts/zvirka-uryvkiv.py [сторінка.md …]
"""
import glob, os, re, subprocess, sys, unicodedata

os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
sys.stdout.reconfigure(encoding='utf-8')
ZAMINA = [('ѯ', 'кс'), ('ε', 'е'), ('ω', 'о'), ('ѡ', 'о'), ('ү', 'у'), ('φ', 'ф'), ('ѳ', 'ф'), ('ѣ', 'е'), ('ђ', 'е'),
          ('є', 'е'), ('ѕ', 'з'), ('ѧ', 'я'), ('ł', 'l'), ('і', 'и'), ('i', 'и'), ('ы', 'и'), ('ъ', ''), ('ь', '')]


def zvedy(s):
    s = ''.join(c for c in unicodedata.normalize('NFKD', s.lower()) if not unicodedata.combining(c))
    s = re.sub(r'\[([^\]]*)\]', r'\1', s)
    s = re.sub(r'(?<=[а-яѣεω])[zn]|[zn](?=[а-яѣεω])|(?<![a-z])[zn](?![a-z])', lambda m: {'z': 'з', 'n': 'н'}[m[0]], s)
    for a, b in ZAMINA:
        s = s.replace(a, b)
    return re.sub(r'[\W_\d]+', '', s)


def main():
    pamiatky = [zvedy(open(f, encoding='utf-8', errors='replace').read()) for f in glob.glob('sources/primary/**/*.txt', recursive=True)]
    storinky = sys.argv[1:] or [f for f in subprocess.run(['git', '-c', 'core.quotepath=off', 'ls-files', '*.md'], capture_output=True).stdout.decode('utf-8').split('\n')
                                if f and not re.match(r'(sources|scratch|davni-rozvidky)/', f)]
    usoho = 0
    for f in storinky:
        t = open(f, encoding='utf-8').read()
        ni = []
        for m in re.finditer(r'\*«([^»]{12,})»\*|\*"([^"\n]{12,})"\*|(?m:^\s*>\s*«([^»]{12,})»)', t):
            for c in re.split(r'\.{3}|…', next(x for x in m.groups() if x)):
                n = zvedy(c)
                if len(n) >= 12 and not any(n in p for p in pamiatky):
                    ni.append((t.count('\n', 0, m.start()) + 1, ' '.join(c.split())[:160]))
        if ni:
            usoho += len(ni)
            print(f'\n{f}: не знайдено {len(ni)}')
            for r, c in ni:
                print(f'  рядок {r}: {c}')
    print(f'\nРазом не знайдено в пам\'ятках: {usoho}')


main()
