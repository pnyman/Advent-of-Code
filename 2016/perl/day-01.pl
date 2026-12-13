use v5.42.0;
use Path::Tiny;
use List::Util qw(first);

sub turn ($way, $dir) {
    my @directions = qw(N E S W);
    my $idx = first { $directions[$_] eq $dir } 0..3;
    my $x = $way eq 'R' ? 1 : 3;
    $directions[($idx + $x) % 4];
}

my @input = map { split /, / } path('../input/day-01.txt')->slurp;
my %hq = (x => 0, y => 0);
my (%visited, %location);
my $dir = 'N';

for my $part (@input) {
    $dir = turn(substr($part, 0, 1), $dir);
    for (1 .. substr($part, 1)) {
        $dir eq 'E' and $hq{x}++;
        $dir eq 'W' and $hq{x}--;
        $dir eq 'N' and $hq{y}++;
        $dir eq 'S' and $hq{y}--;
        unless (%location) {
            my $key = sprintf "%s,%s", $hq{x}, $hq{y};
            exists $visited{$key} ? %location = %hq : $visited{$key}++;
        }
    }
}

say abs($hq{x}) + abs($hq{y});
say abs($location{x}) + abs($location{y});
