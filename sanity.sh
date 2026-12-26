#!/bin/bash

set -e

for dockerfile in "dockerfiles"/Dockerfile.*; do
  name="${dockerfile##*Dockerfile.}"
  echo "Processing target: ${name}"
  bash build.sh "${name}"
done

cd tests
bash langutils.sh
bash simulation.sh
bash synthesis.sh
bash nextpnr.sh
bash programmer.sh
bash checklibs.sh
