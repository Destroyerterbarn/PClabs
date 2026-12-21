package LocalCollector;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 84 }, $class;
}

sub collect_session {
    my ($self, $count) = @_;
    my $result = 0;
    for my $i (0 .. $count - 1) {
        $result += ($self->{state} + $i * 84) % 997;
    }
    return $result;
}

print LocalCollector->new->collect_session(84), "\n";
1;
