package AtomicContext;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 7 }, $class;
}

sub fetch_context {
    my ($self, $count) = @_;
    my $result = 0;
    for my $i (0 .. $count - 1) {
        $result += ($self->{state} + $i * 7) % 997;
    }
    return $result;
}

print AtomicContext->new->fetch_context(7), "\n";
1;
