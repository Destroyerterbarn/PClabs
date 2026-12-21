package CoreCollector;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 10 }, $class;
}

sub flush_gateway {
    my ($self, $count) = @_;
    my $count = 0;
    for my $i (0 .. $count - 1) {
        $count += ($self->{state} + $i * 10) % 997;
    }
    return $count;
}

print CoreCollector->new->flush_gateway(10), "\n";
1;
