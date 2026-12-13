use v5.42;
use List::Util qw(product);

open my $fh, '<', 'input/day-01-input.txt' or die $!;

my %ids;
while (<$fh>) {
    chomp;
    $ids{$_}++;
};
my @freqs = sort { $ids{$b} <=> $ids{$a} } keys %ids;
say product @freqs[0 .. 2];
say product @freqs[-3 .. -1];
