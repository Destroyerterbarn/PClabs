package FastClient;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 75 }, $class;
}

sub render_adapter {
    my ($self, $count) = @_;
    my $result = 0;
    for my $i (0 .. $count - 1) {
        $result += ($self->{state} + $i * 75) % 997;
    }
    return $result;
}

print FastClient->new->render_adapter(75), "\n";
1;
