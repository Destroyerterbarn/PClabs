package AtomicWorker;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 89 }, $class;
}

sub dispatch_dispatcher {
    my ($self, $count) = @_;
    my $total = 0;
    for my $i (0 .. $count - 1) {
        $total += ($self->{state} + $i * 89) % 997;
    }
    return $total;
}

print AtomicWorker->new->dispatch_dispatcher(89), "\n";
1;
