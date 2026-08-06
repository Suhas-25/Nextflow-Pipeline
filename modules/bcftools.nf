process BCFTOOLS {

    container 'biocontainers/bcftools:v1.9-1-deb_cv1'

    publishDir "${params.outdir}/bcftools", mode: 'copy'

    input:
    tuple val(sample_id), path(bam), path(bai)
    path reference

    output:
    tuple val(sample_id), path("${sample_id}.vcf.gz"), path("${sample_id}.vcf.gz.csi")

    script:
    """
    bcftools mpileup \
        -Ou \
        -f ${reference} \
        ${bam} | \
    bcftools call \
        -mv \
        -Oz \
        -o ${sample_id}.vcf.gz

    bcftools index ${sample_id}.vcf.gz
    """
}