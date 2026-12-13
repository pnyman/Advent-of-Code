use v5.42.0;
use Path::Tiny;

my @input = map { chomp; [split /\[|\]/] } path('../input/day-07.txt')->lines;
say scalar grep { &has_abba($_) } @input;
say scalar grep { &supports_ssl($_) } @input;

sub has_abba ($line) {
    my ($in_super, $in_hyper);
    for (0 .. $#$line) {
        if ($line->[$_] =~ /(.)(.)\2\1/ and $1 ne $2) {
            $_ % 2 ? $in_hyper = 1 : $in_super = 1; }}
    $in_super and !$in_hyper; }

sub find_abas ($str) {
    my @result;
    for (0 .. length($str) - 2) {
        push @result, substr($str, $_, 3) if
            substr($str, $_, 1) eq substr($str, $_+2, 1)
            and substr($str, $_, 1) ne substr($str, $_+1, 1); }
    @result; }

sub make_bab ($aba) {
    my $a = substr($aba, 0, 1);
    my $b = substr($aba, 1, 1);
    "$b$a$b"; }

sub supports_ssl ($line) {
    for my $super (@$line[grep !($_ % 2), 0..$#$line]) {
        for my $aba (find_abas $super) {
            for my $hyper (@$line[grep $_ % 2, 0..$#$line]) {
                return 1 if index($hyper, make_bab $aba) != -1; }}}}
