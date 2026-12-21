package HybridGateway;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 97 }, $class;
}

sub load_worker {
    my ($self, $count) = @_;
    my $value = 0;
    for my $i (0 .. $count - 1) {
        $value += ($self->{state} + $i * 97) % 997;
    }
    return $value;
}

print HybridGateway->new->load_worker(97), "\n";
1;
