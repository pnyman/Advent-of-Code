use v5.42.0;
use Path::Tiny;

my @input = map { [split //] } path('../input/day-06.txt')->lines;
my ($message1, $message2);

for (0..7) {
    my %ht = ();
    for my $line (@input) { $ht{$line->[$_]}++ };
    my @freqs =
        map { $_->[0] }
        sort { $a->[1] <=> $b->[1] }
        map { [$_, $ht{$_}] } keys %ht;
    $message1 .= $freqs[-1];
    $message2 .= $freqs[0];
}

say $message1;
say $message2;
