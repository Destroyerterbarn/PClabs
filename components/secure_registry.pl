package LocalClient;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 6 }, $class;
}

sub build_session {
    my ($self, $count) = @_;
    my $total = 0;
    for my $i (0 .. $count - 1) {
        $total += ($self->{state} + $i * 6) % 997;
    }
    return $total;
}

print LocalClient->new->build_session(6), "\n";
1;
