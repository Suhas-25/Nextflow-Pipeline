#!/usr/bin/env nextflow

nextflow.enable.dsl=2

include { FASTP } from './modules/fastp'
include { BWA } from './modules/bwa'
include { SAMTOOLS } from './modules/samtools'
include { BCFTOOLS } from './modules/bcftools'

workflow {

    // Input paired-end FASTQ files
    reads_ch = Channel.fromFilePairs(
        params.input,
        checkIfExists: true
    )

    // Reference genome
    ref_ch = Channel.fromPath(
        params.reference,
        checkIfExists: true
    )

    /*
     * Step 1
     * Quality control and trimming
     */
    trimmed_reads = FASTP(reads_ch)

    /*
     * Step 2
     * Align trimmed reads to reference
     */
    sam_ch = BWA(trimmed_reads, ref_ch)

    /*
     * Step 3
     * Convert SAM → BAM → Sorted BAM → BAM Index
     */
    bam_ch = SAMTOOLS(sam_ch)

     /*
     * Step 4
     * varaint call
     */
    vcf_ch = BCFTOOLS(bam_ch, ref_ch)

}