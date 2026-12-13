use v5.42.0;

sub is_open_space ($x, $y) {
    my $code = sprintf "%b", $x*$x + 3*$x + 2*$x*$y + $y + $y*$y + 1362;
    $code =~ tr/1// % 2 == 0;
}

my %visited;
my @q = ([1, 1, 0]);
my ($part1, $part2) = (0, 0);

while (1) {
    my ($x, $y, $steps) = @{ shift @q };
    $part1 = $steps if $x == 31 and $y == 39;
    $part2 = %visited if !$part2 and $steps > 50;
    say "$part1 $part2" and last if $part1 and $part2;
    next if $visited{"$x,$y"};
    $visited{"$x,$y"}++;
    for my $next ([$x-1, $y], [$x+1, $y], [$x, $y-1], [$x, $y+1]) {
        my ($nx, $ny) = $next->@*;
        push @q, [$nx, $ny, $steps + 1] if $nx >= 0 and $ny >= 0
            and is_open_space($nx, $ny) and !$visited{"$nx,$ny"};
    }
}

# 82 138
