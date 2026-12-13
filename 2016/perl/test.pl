use v5.41.0;
use Data::Dump qw(dump);


sub foo ($h) {
    $h->{a} = 3;
}

my %ht = (a => 1, b => 2);
dump %ht;
foo(\%ht);
dump %ht;
say $ht{a};
