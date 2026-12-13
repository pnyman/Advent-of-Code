use v5.42.0;
use Path::Tiny;

my @input = map { [split /\s+/, s/^\s+//r] } path('../input/day-03.txt')->lines;

sub is_triangle ($sides) {
    $sides->[0] + $sides->[1] > $sides->[2] and
    $sides->[0] + $sides->[2] > $sides->[1] and
    $sides->[1] + $sides->[2] > $sides->[0];
}

say scalar grep { is_triangle $_ } @input;

my $count = 0;
for (my $row = 0; $row <= @input - 3; $row += 3) {
    $count += grep {
        is_triangle [$input[$row][$_], $input[$row+1][$_], $input[$row+2][$_]]
    } 0 .. 2;
}
say $count;
