#!/usr/bin/env perl
# SPDX-License-Identifier: LicenseRef-VOLNOSTI
# Сторож мови й посилань. Дивиться на нові рядки сторінок і попереджає про
# слово, для якого SLOVNYK.md має питомий відповідник, і про посилання поза
# українськими сторінками. Нічого не міняє.
# Окремо ловить посилання на викриті мережі брехні (pohani-adresy.txt): така
# знахідка спиняє зміну завжди. І звороти пропаганди (obludni-slova.txt).
#
#   perl scripts/storozh-movy.pl                 нові рядки, ще не засвідчені
#   perl scripts/storozh-movy.pl ВІД ДО          нові рядки між двома записами
#   perl scripts/storozh-movy.pl --uves СТОРІНКА уся сторінка
#   --suvoro  додати, щоб знахідка спиняла зміну (вихід 1)
use strict; use warnings; use utf8;
use open qw(:std :encoding(UTF-8));
use Encode qw(decode);
use FindBin qw($RealBin);

my @arg = map { decode('UTF-8', $_) } @ARGV;
my $suvoro = grep { $_ eq '--suvoro' } @arg; @arg = grep { $_ ne '--suvoro' } @arg;
my $uves   = grep { $_ eq '--uves' } @arg;   @arg = grep { $_ ne '--uves' } @arg;

# Пам'ятки, відкладені розвідки, сам словник, текст ВОЛЬНОСТЕЙ і перелік виправлень авторства
my $poza = qr{^(sources/|davni-rozvidky/|scratch/|SLOVNYK\.md|LICENSE|VOLNOSTI\.md|(docs/)?AUTHORSHIP-)};
my $svoi = qr{^(([a-z0-9-]+\.)*ua|uk\.(wikipedia|wikisource|wiktionary)\.org|slovnyk\.me|kovrkv\.org)$}i;

sub chytaj { my $f = shift; open my $h, '<', $f or die "Не можу прочитати $f: $!\n"; my @r = <$h>; s/\r?\n$// for @r; return @r }

# Відмінкові закінчення: щоб «форма» не чіпляла «формулу»
sub vzirets {
    my $s = lc shift; my $k;
    if    ($s =~ s/увати$//) { $k = 'увати|ую|уєш|ує|уємо|ують|ував|увала|увало|ували|увано|овано|ован\w{1,4}|ування\w{0,2}|уванн\w{1,3}' }
    elsif ($s =~ s/ий$//)    { $k = 'ий|ого|ому|им|ім|а|ої|ій|у|ою|е|і|их|ими|о' }
    elsif ($s =~ s/ія$/і/)   { $k = 'я|ї|ю|єю|й|ям|ями|ях' }
    elsif ($s =~ s/ій$/і/)   { $k = 'й|я|ю|єві|єм|ї|їв|ям|ями|ях' }
    elsif ($s =~ s/я$//)     { $k = 'я|і|ю|ею|ь|ям|ями|ях' }
    elsif ($s =~ s/а$//)     { $k = 'а|и|і|у|ою|о||ам|ами|ах' }
    elsif ($s =~ s/ь$//)     { $k = 'ь|і|ю|лю|ллю|ей|ям|ями|ях' }
    else                     { $k = '|а|у|ові|ом|ем|і|и|е|ів|ам|ами|ах' }
    return qr/(?<![\w'’-])(\Q$s\E(?:$k))(?![\w'’])/i;
}
my @pary;
for (chytaj('SLOVNYK.md')) {
    next unless /^\|\s*([^|]+?)\s*\|\s*([^|]+?)\s*\|/; my ($z, $p) = ($1, $2);
    next if $z =~ /^(Замість|-+)$/ or $z =~ /\(/;    # пара з умовою потребує людського ока
    push @pary, [vzirets($_), $p] for split /\s*,\s*/, $z;
}
die "У SLOVNYK.md не знайдено жодної пари\n" unless @pary;

my %pohani = map { lc $_ => 1 } grep { /^[^#\s]/ } chytaj("$RealBin/pohani-adresy.txt");
die "pohani-adresy.txt порожній\n" unless %pohani;
# Адреса погана, коли вона сама або будь-яка вища над нею є в переліку
sub pohana { my $h = lc shift; $h =~ s/[:.]+\d*$//; while ($h =~ /\./) { return 1 if $pohani{$h}; $h =~ s/^[^.]*\.// } return 0 }
my @obludni;
for (chytaj("$RealBin/obludni-slova.txt")) {
    next if /^\s*(#|$)/; my ($z, $p) = split /\s*\t\s*/, $_, 2; push @obludni, [qr/(?<![\w'’-])($z)/i, $p];
}

my %novi;    # сторінка => { рядок => 1 }, або undef, коли дивимося всю
if ($uves) { $novi{$_} = undef for @arg }
else {
    my @mezha = @arg ? @arg : ('HEAD');
    open my $d, '-|', 'git', '-c', 'core.quotepath=off', 'diff', '--no-ext-diff', '-U0', @mezha, '--', '*.md' or die "git: $!\n";
    my $f;
    while (<$d>) {
        s/\r?\n$//;
        if (m{^\+\+\+ (?:b/)?(.+?)\t?$}) { $f = $1 eq '/dev/null' ? undef : $1 }
        elsif ($f && /^@@ \S+ \+(\d+)(?:,(\d+))? @@/) { $novi{$f}{$_} = 1 for $1 .. $1 + ($2 // 1) - 1 }
    }
    close $d or die "git diff не вдався\n";
}

my $n = 0; my $otruta = 0;
sub kazhy {
    my ($f, $r, $t) = @_; $n++;
    print $ENV{GITHUB_ACTIONS} ? "::warning file=$f,line=$r\::$t\n" : "$f:$r: $t\n";
}
for my $f (sort keys %novi) {
    next unless -f $f; my $lyshe_adresy = !$uves && $f =~ $poza;
    my ($r, $kod) = (0, 0);
    for my $l (chytaj($f)) {
        $r++;
        # Погану адресу шукаємо всюди: і в уривках, і в знаках програм, і в пам'ятках
        if (!defined $novi{$f} || $novi{$f}{$r}) {
            while ($l =~ m{https?://(?:[^/\s@]*@)?([^/\s)>"\]?#]+)}gi) {
                next unless pohana(my $h = $1); $otruta++;
                kazhy($f, $r, "СТІЙ: $h належить до викритої мережі брехні, див. scripts/pohani-adresy.txt");
            }
        }
        next if $lyshe_adresy;
        if ($l =~ /^\s*(```|~~~)/) { $kod = !$kod; next }
        next if $kod or $l =~ /^\s*>/;                    # знаки програм і дослівні уривки
        next if defined $novi{$f} && !$novi{$f}{$r};
        while ($l =~ m{https?://([^/\s)>"\]]+)([^\s)>"\]]*)}g) {
            my ($h, $sh) = ($1, $2); $h =~ s/^www\.//;
            next if pohana($h) or $h =~ $svoi or ($h eq 'github.com' && $sh =~ m{^/(juv4uk|AHAPXICT)\b}i);
            kazhy($f, $r, "посилання поза українськими сторінками: $h");
        }
        my $s = $l; $s =~ s/`[^`]*`/ /g; $s =~ s/«[^»]*»/ /g; $s =~ s/"[^"]*"/ /g;
        $s =~ s{\]\([^)]*\)}{] }g; $s =~ s{https?://\S+}{ }g; $s =~ s/[\w.-]+\.(md|lisp|sens|pl|sh|yml)\b/ /g;
        for my $p (@obludni) { while ($s =~ /$p->[0]/g) { kazhy($f, $r, "«$1» — зворот пропаганди: $p->[1]") } }
        for my $p (@pary) { while ($s =~ /$p->[0]/g) { kazhy($f, $r, "«$1» — у словнику є своє: $p->[1]") } }
    }
}
print $n ? "Сторож: знахідок $n. Дивись SLOVNYK.md.\n" : "Сторож: усе гаразд.\n";
exit($otruta || ($suvoro && $n) ? 1 : 0);
