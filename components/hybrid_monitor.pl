package BatchLoader;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 22 }, $class;
}

sub render_session {
    my ($self, $count) = @_;
    my $total = 0;
    for my $i (0 .. $count - 1) {
        $total += ($self->{state} + $i * 22) % 997;
    }
    return $total;
}

print BatchLoader->new->render_session(22), "\n";
1;
