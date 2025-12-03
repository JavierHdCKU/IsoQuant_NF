#!/usr/bin/env bash
set -euo pipefail

usage(){
  echo "Usage: $0 --input <file|dir> --outdir <dir> [--script <script_path>]"
  echo "This wrapper calls the user's IsoQuant script. Place your script in `scripts/` and pass its path with --script or set params.script when running Nextflow."
  exit 1
}

INPUT=""
OUTDIR=""
USER_SCRIPT=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --input) INPUT="$2"; shift 2 ;;
    --outdir) OUTDIR="$2"; shift 2 ;;
    --script) USER_SCRIPT="$2"; shift 2 ;;
    -h|--help) usage ;;
    *) echo "Unknown arg: $1"; usage ;;
  esac
done

if [[ -z "$INPUT" || -z "$OUTDIR" ]]; then
  usage
fi

if [[ -z "$USER_SCRIPT" ]]; then
  # default to a python script named isoquant.py (user will replace)
  USER_SCRIPT="scripts/isoquant.py"
fi

echo "Running user script: ${USER_SCRIPT}"
mkdir -p "${OUTDIR}"

if [[ ! -x "${USER_SCRIPT}" && "${USER_SCRIPT}" == *.py ]]; then
  # run with python
  python3 "${USER_SCRIPT}" --input "${INPUT}" --outdir "${OUTDIR}"
else
  # assume executable
  bash "${USER_SCRIPT}" --input "${INPUT}" --outdir "${OUTDIR}"
fi
