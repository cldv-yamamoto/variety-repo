#!/usr/bin/env perl
use strict;
use warnings;

my %count;
while (my $line = <DATA>) {
    if ($line =~ /^(\S+) \S+ \S+ \[[^\]]+\] "(\w+) (\S+)[^"]*" (\d{3})/) {
        $count{$4}++;
    }
}
printf "%s: %d\n", $_, $count{$_} for sort keys %count;

__DATA__
10.0.0.1 - - [24/Dec/2026:03:00:00 +0900] "GET /index.html HTTP/1.1" 200 512
10.0.0.2 - - [24/Dec/2026:03:00:01 +0900] "GET /missing HTTP/1.1" 404 128
10.0.0.1 - - [24/Dec/2026:03:00:02 +0900] "POST /api HTTP/1.1" 200 64
