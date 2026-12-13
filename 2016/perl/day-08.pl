use v5.42.0;
use Path::Tiny;

sub transpose (@m) {
    my @tr;
    for my $row (0 .. @m - 1) {
        for my $col (0 .. @{$m[$row]} - 1) {
            $tr[$col][$row] = $m[$row][$col]; }}
    @tr; }

sub rotate ($screen, $axis, $nr, $amount) {
    my @screen = $axis eq 'row' ? @$screen : transpose @$screen;
    for (1 .. $amount) {
        unshift $screen[$nr]->@*, $screen[$nr][-1];
        pop $screen[$nr]->@*; }
    $axis eq 'row' ? @screen : transpose @screen; }

sub insert_spaces ($row) {
    my ($i, $s);
    for my $bit (@$row) {
        $s .= $bit eq 0 ? ' ' : $bit;
        $s .= ' ' if ++$i % 5 == 0 and $i < @$row; }
    $s; }

my @row = (0) x 50;
my @screen;
push @screen, [@row] for 1..6;
my @input = map { chomp; [split /\s+/] } path('../input/day-08.txt')->lines;

for my $line (@input) {
    if ($line->[0] eq 'rect') {
        my @dims = split /x/, $line->[1];
        for my $r (0 .. $dims[1] - 1) {
            for my $c (0 .. $dims[0] - 1) {
                $screen[$r][$c] = 1; }}}
    else {
        @screen = rotate(\@screen, $line->[1], substr($line->[2], 2), $line->[4]); }}

my $part1 = 0;
$part1 += grep /1/, @$_ for @screen;
say $part1;
say insert_spaces($_) for @screen;
