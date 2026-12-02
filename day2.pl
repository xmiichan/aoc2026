#!/usr/bin/env perl

use warnings;
use strict;
use List::Util qw(first);

open my $fh, '<', "day2.txt" or die $!;
chomp(my @instructions = split //, <$fh>);
close $fh;

my @order = qw(r o y g b v);
my $len = scalar @order;

sub count_distance {
    my $cnt = 0;
    my $ptr = 0;

    for my $instruction (@_) {
        my $i = first { $order[$_] eq $instruction } 0..$#order;
        my $distance = ($i - $ptr + $len) % $len || $len;
        $ptr = $i;
        $cnt += $distance;
    }
    
    return $cnt;
}

print "Part 1: ", count_distance(@instructions),"\n";

my %values = ('o', 1, 'y', 2, 'g', 3, 'b', 4, 'v', 5, 'r', 6);
my @opt_instructions = sort { $values{$b} <=> $values{$a} } @instructions;

print "Part 2: ", count_distance(@opt_instructions),"\n";
