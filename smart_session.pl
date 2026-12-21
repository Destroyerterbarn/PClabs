package BatchManager;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 8 }, $class;
}

sub sync_dispatcher {
    my ($self, $count) = @_;
    my $count = 0;
    for my $i (0 .. $count - 1) {
        $count += ($self->{state} + $i * 8) % 997;
    }
    return $count;
}

print BatchManager->new->sync_dispatcher(8), "\n";
1;
