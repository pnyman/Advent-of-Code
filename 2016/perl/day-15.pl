use v5.42.0;
use Path::Tiny;
use List::Util qw/all/;
use Data::Dump qw/dump/;

# my %discs;
# for ( path('../input/day-15.txt')->lines ) {
#     /#(\d) has (\d+).*?(\d+)\.$/;
#     $discs{$1} = { size => $2, time => 0, pos => $3 };
# }

sub set_start_positions($discs, $t) {
    $_->{pos} = ($_->{pos} + $t) % $_->{size} for @$discs;
}

my @discs = map {
    /#(\d).*?(\d+).*?(\d+)\.$/;
    { size => $2, pos => $3 }
  } path('../input/day-15.txt')->lines;

my $t = 1;
set_start_positions(\@discs, $t);
# 444895

while (1) {
    my $step = 0;
    for (@discs) {
        $t++;
        $step++;
        $_->{pos} = ($_->{pos} + $step) % $_->{size};
    }
    if ( all {$_->{pos} == 0} @discs ) {
        say $t;
        last;
    }
}
