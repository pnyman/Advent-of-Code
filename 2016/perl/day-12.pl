use v5.40.0;
use Path::Tiny;

my @input = map { [split /\s+/] } path('../input/day-12.txt')->lines;

sub perform_instructions ($instructions, $registers, $pos) {
    my $instruction = $instructions->[$pos];
    my $instr = $instruction->[0];
    my $sec = $instruction->[1];

    if ($instr eq 'cpy') {
        $registers->{$instruction->[2]} =
            $sec =~ /^-?\d+$/ ? $sec : $registers->{$sec};
    }
    elsif ($instr eq 'inc') {
        $registers->{$sec}++;
    }
    elsif ($instr eq 'dec') {
        $registers->{$sec}--;
    }
    elsif ($instr eq 'jnz') {
        my $val = $sec =~ /^-?\d+$/ ? $sec : $registers->{$sec};
        if ($val != 0) {
            $pos += $instruction->[2] - 1;
        }
    }

    $pos;
}

my $registers = {a => 0, b => 0, c => 0, d => 0};
my $pos = 0;
while ($pos < @input) {
    $pos = perform_instructions(\@input, $registers, $pos);
    $pos++;
}
say $registers->{a};

$registers = {a => 0, b => 0, c => 1, d => 0};
$pos = 0;
while ($pos < @input) {
    $pos = perform_instructions(\@input, $registers, $pos);
    $pos++;
}
say $registers->{a};
