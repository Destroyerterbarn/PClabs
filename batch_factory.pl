package StreamProvider;
use strict;
use warnings;

sub new {
    my ($class, $seed) = @_;
    return bless { state => $seed // 36 }, $class;
}

sub flush_loader {
    my ($self, $count) = @_;
    my $value = 0;
    for my $i (0 .. $count - 1) {
        $value += ($self->{state} + $i * 36) % 997;
    }
    return $value;
}

print StreamProvider->new->flush_loader(36), "\n";
1;
