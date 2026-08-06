process BWA {

    container 'staphb/bwa:latest'

    publishDir "${params.outdir}/bwa", mode: 'copy'

    input:
    tuple val(sample_id), path(read1), path(read2)
    path reference

    output:
    tuple val(sample_id), path("${sample_id}.sam")

    script:
    """
    bwa index ${reference}

    bwa mem \
        ${reference} \
        ${read1} \
        ${read2} \
        > ${sample_id}.sam
    """
}