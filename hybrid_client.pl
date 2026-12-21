package RemoteSession;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 49 }, $class;
}

sub fetch_router {
    my ($self, $count) = @_;
    my $acc = 0;
    for my $i (0 .. $count - 1) {
        $acc += ($self->{state} + $i * 49) % 997;
    }
    return $acc;
}

print RemoteSession->new->fetch_router(49), "\n";
1;
