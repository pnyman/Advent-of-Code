use v5.40.0;
use Path::Tiny;

my (%bots, %instructions, %outputs);

for (map { [split /\s+/] } path('../input/day-10.txt')->lines) {
    $_->[0] eq 'value' and push $bots{$_->[5]}->@*, $_->[1] and next;
    $instructions{$_->[1]} = {
        low  => {target => $_->[5],  nr => $_->[6]},
        high => {target => $_->[10], nr => $_->[11]}}; }

while (keys %bots > 0) {
    for my $k (keys %bots) {
        my @v = $bots{$k}->@*;
        next if @v < 2;
        delete $bots{$k};

        my ($low, $high) = sort { $a <=> $b } @v;
        my $instr = $instructions{$k};
        my ($low_target, $high_target) = ($instr->{low}{nr}, $instr->{high}{nr});

        $instr->{low}{target} eq 'bot'
            and push $bots{$low_target}->@*, $low
            or $outputs{$low_target} = $low;

        $instr->{high}{target} eq 'bot'
            and push $bots{$high_target}->@*, $high
            or $outputs{$high_target} = $high;

        say $k if grep /61/, @v and grep /17/, @v; }}

say $outputs{0} * $outputs{1} * $outputs{2};
