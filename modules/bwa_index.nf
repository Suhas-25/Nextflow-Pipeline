process BWA_INDEX {

    container 'staphb/bwa:latest'

    publishDir "${params.outdir}/reference", mode: 'copy'

    input:
    path reference

    output:
    path "*"

    script:
    """
    bwa index ${reference}
    """
}