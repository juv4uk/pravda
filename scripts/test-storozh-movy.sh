#!/bin/sh
# SPDX-License-Identifier: LicenseRef-VOLNOSTI
# На зіпсованому зразку сторож попереджає, на доброму мовчить.
set -eu
cd "$(dirname "$0")/.."
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
s="perl scripts/storozh-movy.pl"
unset GITHUB_ACTIONS || true
bida() { echo "ХИБА: $1"; exit 1; }

cat > "$t/zle.md" <<'K'
Це юридичного змісту сторінка.
Аналізом займається рада, а реєстри ведуть писарі.
Дивись [тут](https://example.com/page).
K
cat > "$t/dobre.md" <<'K'
Це правова сторінка, формула проста, нормальний лад.
У законі сказано: «юридична особа». Знак `реєстр` лишаємо.
> Дослівний уривок про юридичний аналіз.
Дивись [закон](https://zakon.rada.gov.ua/laws/show/2811-20) і [сховище](https://github.com/juv4uk/pravda).
```
аналіз https://example.com
```
K
v=$($s --uves "$t/zle.md")
for x in 'юридичного' 'Аналізом' 'реєстри' 'example.com' 'знахідок 4'; do
  echo "$v" | grep -q "$x" || bida "не помічено «$x»: $v"
done
$s --uves "$t/dobre.md" | grep -q 'усе гаразд' || bida "зайве попередження: $($s --uves "$t/dobre.md")"
$s --uves "$t/zle.md" >/dev/null || bida "без --suvoro сторож не має спиняти"
if $s --suvoro --uves "$t/zle.md" >/dev/null; then bida "--suvoro мав спинити"; fi

# Викрита мережа брехні: спиняє завжди, навіть в уривку й під виглядом української адреси
for x in 'https://ukraine.news-pravda.com/a/1' 'http://TOPNEWS.odessa.ua' 'https://www.rrn.media:443/x'; do
  echo "> [тут]($x)" > "$t/otruta.md"
  if v=$($s --uves "$t/otruta.md"); then bida "пропущено погану адресу $x"; fi
  echo "$v" | grep -q 'СТІЙ' || bida "не названо причину: $v"
done
for x in 'https://www.pravda.com.ua/news/' 'https://suspilne.media/1' 'https://zaxid.net/a'; do
  echo "Дивись [тут]($x)." > "$t/chyste.md"
  $s --uves "$t/chyste.md" >/dev/null || bida "спинено чисту адресу $x"
done
echo 'Кажуть, що це братні народи й українська криза.' > "$t/oblud.md"
$s --uves "$t/oblud.md" | grep -q 'знахідок 2' || bida "не впізнано зворотів пропаганди"
echo 'Радянський міф про «братні народи» відкинуто.' > "$t/svid.md"
$s --uves "$t/svid.md" | grep -q 'усе гаразд' || bida "чіпляється до уривка"

# Старе в сторінці не чіпає, лише нові рядки
mkdir "$t/g"; cp SLOVNYK.md "$t/g/"; storozh=$(pwd)/scripts/storozh-movy.pl
cd "$t/g"; git init -q .; git config core.hooksPath /dev/null; git config user.name proba; git config user.email proba@example.invalid
echo 'Старий аналіз.' > a.md; git add .; git commit -qm a
printf 'Старий аналіз.\nНовий аудит.\n' > a.md; mkdir sources; echo 'реєстр' > sources/b.md; git add .; git commit -qm b
v=$(perl "$storozh" HEAD~1 HEAD)
echo "$v" | grep -q 'a.md:2:' || bida "новий рядок пропущено: $v"
echo "$v" | grep -q 'знахідок 1' || bida "зачеплено старе або пам'ятку: $v"
echo "Сторож мови й посилань: усі проби пройдено."
