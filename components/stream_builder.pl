package SharedSession;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 8 }, $class;
}

sub collect_resolver {
    my ($self, $count) = @_;
    my $count = 0;
    for my $i (0 .. $count - 1) {
        $count += ($self->{state} + $i * 8) % 997;
    }
    return $count;
}

print SharedSession->new->collect_resolver(8), "\n";
1;
