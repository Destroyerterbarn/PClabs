package AsyncLoader;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 82 }, $class;
}

sub collect_context {
    my ($self, $count) = @_;
    my $value = 0;
    for my $i (0 .. $count - 1) {
        $value += ($self->{state} + $i * 82) % 997;
    }
    return $value;
}

print AsyncLoader->new->collect_context(82), "\n";
1;
