# IsoQuant_NF

This repository is a minimal Nextflow pipeline scaffold for running an IsoQuant script.

What's included:

- `main.nf` - pipeline entrypoint with a single process that calls a user script.
- `nextflow.config` - basic local configuration.
- `scripts/run_isoquant.sh` - wrapper to call your script (place your script in `scripts/`).
- `envs/environment.yml` - conda environment with common deps.
- `run_pipeline.sh` - convenience runner that calls Nextflow with common flags.

Getting started
1. Place your IsoQuant script in `scripts/`. Name it `isoquant.py` or update the `--script` parameter.
2. (optional) Create conda env:

```bash
mamba env create -f envs/environment.yml
mamba activate isoquant-env
```

3. Run the pipeline locally:

```bash
./run_pipeline.sh --input "path/to/input/*" --outdir results --script scripts/isoquant.py
```

Pushing to GitHub

1. Initialize git and commit:

```bash
git init
git add .
git commit -m "Initial scaffold for IsoQuant_NF"
```

2. Create a GitHub repository (visit https://github.com/new) and follow the instructions to push:

```bash
git remote add origin git@github.com:<user>/<repo>.git
git branch -M main
git push -u origin main
```

Next steps I can do for you
- Add GitHub Actions CI to run a quick pipeline lint or lightweight test.
- Add Docker/Singularity support and a `Dockerfile` or `singularity.def`.
- Initialize git locally and create a remote GitHub repository for you (I will need the repo name and whether it should be private/public and a license).
