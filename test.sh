#!/bin/sh
# Runs every library's tests.
failed=0
for t in */test.ooph; do
    oophaga "$t" || failed=1
done
exit $failed
