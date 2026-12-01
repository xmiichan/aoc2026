#!/usr/bin/env perl

use warnings;
use strict;
use List::Util qw(product);

open my $fh, '<', "day1.txt" or die $!;
chomp(my @nums = <$fh>);
close $fh;

my %count;
$count{$_}++ for @nums;
my @keys = sort { $count{$b} <=> $count{$a} } keys(%count);
my @top_3 = @keys[0..2];
my @bot_3 = @keys[-3..-1];

print product(@top_3), "\n";
print product(@bot_3), "\n"; 

