process SAMTOOLS {

    container 'staphb/samtools:latest'

    publishDir "${params.outdir}/samtools", mode: 'copy'

    input:
    tuple val(sample_id), path(sam)

    output:
    tuple val(sample_id),
          path("${sample_id}.sorted.bam"),
          path("${sample_id}.sorted.bam.bai")

    script:
    """
    samtools view -Sb ${sam} > ${sample_id}.bam

    samtools sort \
        ${sample_id}.bam \
        -o ${sample_id}.sorted.bam

    samtools index \
        ${sample_id}.sorted.bam
    """
}