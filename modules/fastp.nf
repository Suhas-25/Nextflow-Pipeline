process FASTP {

    container 'staphb/fastp:latest'

    publishDir "${params.outdir}/fastp",
        mode: 'copy',
        saveAs: { filename ->
            if (
                filename.endsWith(".fastq.gz") ||
                filename.endsWith(".html") ||
                filename.endsWith(".json")
            )
                return filename
            else
                return null
        }

    input:
    tuple val(sample_id), path(reads)

    output:
    tuple val(sample_id),
          path("${sample_id}_trim_R1.fastq.gz"),
          path("${sample_id}_trim_R2.fastq.gz")

    script:
    """
    fastp \
        -i ${reads[0]} \
        -I ${reads[1]} \
        -o ${sample_id}_trim_R1.fastq.gz \
        -O ${sample_id}_trim_R2.fastq.gz \
        -h ${sample_id}_fastp.html \
        -j ${sample_id}_fastp.json
    """
}