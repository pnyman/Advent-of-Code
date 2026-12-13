use v5.42;
use Path::Tiny;
use Data::Dump;

my @input = path('./input/day-03-input.txt')->lines({ chomp => 1 });
my @grid = map [split ''], @input;
my $max = @grid - 1;

# --- part 1 --------------------------------

my $squares = 0;

for my $row (0 .. $max) {
    for my $col (0 .. $max) {
        next if $grid[$row]->[$col] ne '#';
        for my $succ ($col + 1 .. $max) {
            next if $grid[$row]->[$succ] ne '#';
            my $dist = $succ - $col;
            next if $row + $dist > $max || $col + $dist > $max;
            $squares++ if $grid[$row + $dist]->[$col] eq '#'
                && $grid[$row + $dist]->[$succ] eq '#'; }}}

say $squares;

# --- part 2 --------------------------------

for my $row (0 .. $max) {
    for my $col (0 .. $max) {
        next if $grid[$row]->[$col] ne '#';
        for my $row_succ ($row + 1 .. $max) {
            for my $col_succ ($col + 1 .. $max) {
                next if $grid[$row_succ]->[$col_succ] ne '#';
                my $dx = $col_succ - $col;
                my $dy = $row_succ - $row;
                next if $row + $dx > $max || $row_succ + $dx > $max
                    || $col - $dy < 0 || $col_succ - $dy < 0;
                $squares++ if
                    $grid[$row_succ + $dx]->[$col_succ - $dy] eq '#'
                    && $grid[$row + $dx]->[$col - $dy] eq '#'; }}}}

say $squares;
