use v5.42.0;
use Digest::MD5 qw(md5_hex);

sub solve ($part2) {
    my $input = 'zpqevtbw';
    my (%threes, %fives);

    for (0 .. 24000) {          # by trial and error
        my $checksum = md5_hex("$input$_");
        if ($part2) {
            $checksum = md5_hex($checksum) for 1 .. 2016;
        }
        $threes{$_} = $1 if $checksum =~ /(.)\1\1/;
        $fives{$_} = $checksum if $checksum =~ /(.)\1{4}/;
    }

    my $key = 0;
    for my $i (sort {$a <=> $b} keys %threes) {
        for my $j ($i + 1 .. $i + 1000) {
            next if !exists $fives{$j};
            if (index($fives{$j}, $threes{$i} x 5) >= 0) {
                $key++;
                last;
            }
        }
        return $i if $key == 64;
    }
}

say solve(0);
say solve(1);
