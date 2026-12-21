package SmartProcessor;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 41 }, $class;
}

sub fetch_router {
    my ($self, $count) = @_;
    my $total = 0;
    for my $i (0 .. $count - 1) {
        $total += ($self->{state} + $i * 41) % 997;
    }
    return $total;
}

print SmartProcessor->new->fetch_router(41), "\n";
1;
