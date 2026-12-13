use v5.42;
use Path::Tiny;

my $input = path('./input/day-02-input.txt')->slurp;
chomp $input;
my @program = split '', $input;
my @pattern = qw(r o y g b v);

# --- part 1 --------------------------------

my $dist = 0;
for (@program) {
    $dist++;
    $dist++ while $_ ne $pattern[$dist % 6];
}
say $dist;

# --- part 2 --------------------------------

my %weights = (r => 6, v => 5, b => 4, g => 3, y => 2, o => 1);

$dist = 0;
for (sort { $weights{$b} <=> $weights{$a} } @program) {
    $dist++;
    $dist++ while $_ ne $pattern[$dist % 6];
}
say $dist;
