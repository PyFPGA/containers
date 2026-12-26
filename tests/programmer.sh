#!/bin/bash

set -e

# There is no board in CI: only check that the tool runs and knows the boards used in the tests

DOCKER="docker run --rm --user $(id -u):$(id -g) ghcr.io/pyfpga/programmer"

$DOCKER openFPGALoader -V

BOARDS=$($DOCKER openFPGALoader --list-boards)
for board in ice40_generic orangeCrab tangnano9k; do
  grep -w "$board" <<< "$BOARDS"
done

echo "Test passed"
