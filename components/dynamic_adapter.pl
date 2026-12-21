package SecureBuffer;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 73 }, $class;
}

sub resolve_dispatcher {
    my ($self, $count) = @_;
    my $result = 0;
    for my $i (0 .. $count - 1) {
        $result += ($self->{state} + $i * 73) % 997;
    }
    return $result;
}

print SecureBuffer->new->resolve_dispatcher(73), "\n";
1;
