use v5.42.0;
use Path::Tiny;

my @input = map { [split //] } path('../input/day-02.txt')->lines;
my @keypad1 = ([1, 2, 3], [4, 5, 6], [7, 8, 9]);
my @keypad2 = ([0, 0, 1, 0, 0],
               [0, 2, 3, 4, 0],
               [5, 6, 7, 8, 9],
               [0, 'A', 'B', 'C', 0],
               [0, 0, 'D', 0, 0]);

sub part1 {
    my ($row, $col) = (1, 1);
    my $code = '';
    for my $line (@input) {
        for (@$line) {
            $col++ if /R/ and $col < 2;
            $col-- if /L/ and $col > 0;
            $row++ if /D/ and $row < 2;
            $row-- if /U/ and $row > 0;
        }
        $code .= $keypad1[$row][$col];
    }
    $code;
}

sub part2 {
    my ($row, $col) = (2, 0);
    my $code = '';
    for my $line (@input) {
        for (@$line) {
            $col++ if /R/ and $col < 4 and $keypad2[$row][$col+1];
            $col-- if /L/ and $col > 0 and $keypad2[$row][$col-1];
            $row++ if /D/ and $row < 4 and $keypad2[$row+1][$col];
            $row-- if /U/ and $row > 0 and $keypad2[$row-1][$col];
        }
        $code .= $keypad2[$row][$col];
    }
    $code;
}

say part1;
say part2;
