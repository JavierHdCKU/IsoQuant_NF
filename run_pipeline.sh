#!/usr/bin/env bash
set -euo pipefail

# Simple helper to run the pipeline locally.
# Usage: ./run_pipeline.sh --input "data/*.mzML" --outdir results

INPUT='.'
OUTDIR='results'
SCRIPT='scripts/run_isoquant.sh'

while [[ $# -gt 0 ]]; do
  case "$1" in
    --input) INPUT="$2"; shift 2 ;;
    --outdir) OUTDIR="$2"; shift 2 ;;
    --script) SCRIPT="$2"; shift 2 ;;
    -h|--help) echo "Usage: $0 [--input INPUT] [--outdir OUTDIR] [--script PATH]"; exit 0 ;;
    *) echo "Unknown arg: $1"; exit 1 ;;
  esac
done

echo "Running Nextflow: input=${INPUT}, outdir=${OUTDIR}, script=${SCRIPT}"

nextflow run main.nf --input "${INPUT}" --outdir "${OUTDIR}" --script "${SCRIPT}" -with-report report.html -with-trace -resume
