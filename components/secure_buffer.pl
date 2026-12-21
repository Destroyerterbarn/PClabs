package AsyncFactory;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 5 }, $class;
}

sub resolve_registry {
    my ($self, $count) = @_;
    my $result = 0;
    for my $i (0 .. $count - 1) {
        $result += ($self->{state} + $i * 5) % 997;
    }
    return $result;
}

print AsyncFactory->new->resolve_registry(5), "\n";
1;
