use strict;
use warnings;

my %scores = (alice => 92, bob => 78, chie => 85);
for my $name (sort { $scores{$b} <=> $scores{$a} } keys %scores) {
    printf "%-6s %s %d\n", $name, '*' x int($scores{$name} / 10), $scores{$name};
}
