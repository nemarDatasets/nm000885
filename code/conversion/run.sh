#!/usr/bin/env bash
# Re-run the BIDS conversion of dryad_10_5061_dryad_gxd2547xn from sourcedata/dryad_10.5061_dryad.gxd2547xn/ (converter commit a592a70c51).
# The release files are not in this repository: download them from https://doi.org/10.5061/dryad.gxd2547xn. census_measure.json is not included either.
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at sourcedata/dryad_10.5061_dryad.gxd2547xn/ instead of the campaign path
# (<PATH_TO_DATA>). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id dryad_10_5061_dryad_gxd2547xn --source "$ROOT/sourcedata/dryad_10.5061_dryad.gxd2547xn" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/dryad_10_5061_dryad_gxd2547xn.json" --commit a592a70c51
