#!/usr/bin/perl
# ETPrime GIF check: measures one loop (sum of frame delays) and file size.
# Usage: perl gif-check.pl "/path/to/file.gif"
# Targets (designer rule): loop 8–12 minutes, file 8–12 MB.
use strict;
use warnings;

my $path = shift or die "Usage: perl gif-check.pl <file.gif>\n";
open(my $fh, '<:raw', $path) or die "Cannot open $path: $!\n";
local $/; my $d = <$fh>; close $fh;
my $len = length $d;
die "Not a GIF file\n" unless substr($d, 0, 3) eq 'GIF';

my ($w, $h, $packed) = unpack('v v C', substr($d, 6, 5));
my $p = 13;
$p += 3 * (2 ** (($packed & 7) + 1)) if $packed & 0x80;    # global colour table

my ($frames, $cs_total, $zero_delay, $loops, $pending) = (0, 0, 0, undef, undef);
my $skip_subblocks = sub { while ($p < $len) { my $n = ord substr($d, $p++, 1); last if $n == 0; $p += $n } };

while ($p < $len) {
    my $b = ord substr($d, $p++, 1);
    if ($b == 0x21) {                                       # extension
        my $label = ord substr($d, $p++, 1);
        if ($label == 0xF9) {                               # graphic control extension
            my $bs = ord substr($d, $p, 1);
            $pending = unpack('v', substr($d, $p + 2, 2));
            $p += 1 + $bs; $skip_subblocks->();
        } elsif ($label == 0xFF) {                          # application extension
            my $bs = ord substr($d, $p, 1);
            my $app = substr($d, $p + 1, 11);
            $p += 1 + $bs;
            if ($app eq 'NETSCAPE2.0' || $app eq 'ANIMEXTS1.0') {
                my $n = ord substr($d, $p, 1);
                $loops = unpack('v', substr($d, $p + 2, 2)) if $n >= 3;
            }
            $skip_subblocks->();
        } else { $skip_subblocks->() }
    } elsif ($b == 0x2C) {                                  # image descriptor = one frame
        $frames++;
        my $delay = defined $pending ? $pending : 0;
        $zero_delay++ if $delay < 2;
        $cs_total += $delay; $pending = undef;
        my $ipk = ord substr($d, $p + 8, 1);
        $p += 9;
        $p += 3 * (2 ** (($ipk & 7) + 1)) if $ipk & 0x80;  # local colour table
        $p += 1;                                            # LZW minimum code size
        $skip_subblocks->();
    } elsif ($b == 0x3B) { last }                           # trailer
    else { last }
}

my $secs = $cs_total / 100;
my $mb   = $len / 1_000_000;
my $mib  = $len / 1_048_576;
my $loop_ok = ($secs >= 480 && $secs <= 720) ? 'PASS' : 'FAIL';
my $size_ok = ($mb >= 8 && $mb <= 12) ? 'PASS' : 'FAIL';

printf "File:            %s\n", $path;
printf "Dimensions:      %d x %d px\n", $w, $h;
printf "Frames:          %d\n", $frames;
printf "Loop duration:   %.2f s = %d min %05.2f s  (target 8-12 min) %s\n", $secs, int($secs / 60), $secs - 60 * int($secs / 60), $loop_ok;
printf "File size:       %d bytes = %.2f MB (%.2f MiB)  (target 8-12 MB) %s\n", $len, $mb, $mib, $size_ok;
printf "Loop setting:    %s\n", !defined $loops ? 'plays once (no loop extension)' : $loops == 0 ? 'loops forever' : "loops $loops times";
printf "Note:            %d frame(s) have a delay under 0.02 s; many viewers play those at 0.1 s, so real playback can run longer.\n", $zero_delay if $zero_delay;
