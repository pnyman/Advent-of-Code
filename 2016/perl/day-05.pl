use v5.42.0;
use Digest::MD5 qw(md5_hex);

sub part1 {
    my $password = '';
    my $n = 0;
    while (length $password < 8) {
        my $checksum = md5_hex('ugkcyxxp' . ++$n);
        $password .= substr($checksum, 5, 1) if $checksum =~ /^00000/;
    }
    $password;
}

sub part2 {
    my @pw = ('X') x 8;
    my $n = 0;
    while (scalar grep /X/, @pw) {
        my $checksum = md5_hex('ugkcyxxp' . ++$n);
        next if $checksum !~ /^00000/;
        my $i = substr($checksum, 5, 1);
        my $p = $i =~ /[0-7]/ ? 1 : 0;
        $pw[$i] = substr($checksum, 6, 1) if $p and $pw[$i] eq 'X';
    }
    join '', @pw;
}

# part1;
# part2;

use Test::More;
is part1, 'd4cd2ee1';
is part2, 'f2c730e5';
 done_testing();
