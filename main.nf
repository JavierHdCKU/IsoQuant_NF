#!/usr/bin/env nextflow

// IsoQuant_NF - main pipeline

params.input = params.input ?: '.'
params.outdir = params.outdir ?: 'results'
params.script = params.script ?: 'scripts/run_isoquant.sh'

workflow {
    Channel.fromPath(params.input)
        .ifEmpty { error "No input files found at: ${params.input}" }
        .set { inputs }

    run_user_script(inputs)

    emit: run_user_script
}

process run_user_script {
    tag { sample -> sample.getSimpleName() }
    cpus 1
    memory '4 GB'
    time '2h'

    input:
    path sample from inputs

    output:
    path "${params.outdir}/*"

    script:
    """
    mkdir -p ${params.outdir}
    echo "Running user script on: ${sample}"
    bash ${params.script} --input ${sample} --outdir ${params.outdir}
    """
}
