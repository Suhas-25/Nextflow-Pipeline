# 🧬 LSDV Nextflow Pipeline

A modular **Nextflow DSL2** pipeline for **Illumina Whole Genome Sequencing (WGS)** analysis of **Lumpy Skin Disease Virus (LSDV)**.

The pipeline is built using **Docker containers** for reproducibility and follows a modular architecture where each analysis step is implemented as an independent Nextflow process.

---

# Pipeline Workflow

```
Input FASTQ (Paired-End)
        │
        ▼
+------------------+
|      FASTP       |
| Quality Control  |
| Adapter Trimming |
+------------------+
        │
        ▼
+------------------+
|       BWA        |
| Read Alignment   |
+------------------+
        │
        ▼
+------------------+
|    SAMTOOLS      |
| SAM → BAM        |
| Sort & Index BAM |
+------------------+
        │
        ▼
+------------------+
|    BCFTOOLS      |
| Variant Calling  |
+------------------+
        │
        ▼
Compressed VCF

Future Modules
--------------
Consensus Genome
SnpEff Annotation
Pipeline Report
```

---

# Current Features

- Modular Nextflow DSL2 workflow
- Docker-based execution
- Automatic paired-end FASTQ detection
- Read quality filtering using Fastp
- Read alignment using BWA-MEM
- BAM conversion, sorting and indexing using SAMtools
- Variant calling using BCFtools
- Organized output directories
- Resume capability using Nextflow cache

---

# Directory Structure

```
LSDV-Nextflow-Pipeline/
│
├── main.nf
├── nextflow.config
├── README.md
├── .gitignore
│
├── modules/
│   ├── fastp.nf
│   ├── bwa.nf
│   ├── samtools.nf
│   └── bcftools.nf
│
├── data/
│
├── reference/
│   └── lsdv_reference.fasta
│
├── results/
│
├── work/
│
└── docs/
```

---

# Software Used

| Step | Tool |
|------|------|
| Quality Control | Fastp |
| Alignment | BWA-MEM |
| BAM Processing | SAMtools |
| Variant Calling | BCFtools |
| Workflow Manager | Nextflow DSL2 |
| Containers | Docker |

---

# Requirements

- Linux
- Java 17+
- Nextflow
- Docker

---

# Input

Paired-end FASTQ files

```
Sample_R1_001.fastq.gz
Sample_R2_001.fastq.gz
```

Reference genome

```
reference/lsdv_reference.fasta
```

---

# Configuration

Pipeline parameters are stored in

```
nextflow.config
```

Example

```groovy
params {

    input     = "data/*_{R1,R2}_001.fastq.gz"

    reference = "reference/lsdv_reference.fasta"

    outdir    = "results"

}

docker {

    enabled = true

}
```

---

# Running the Pipeline

Execute

```bash
nextflow run main.nf
```

Resume after interruption

```bash
nextflow run main.nf -resume
```

---

# Output Structure

```
results/

├── fastp/
│
├── bwa/
│
├── samtools/
│
└── bcftools/
```

Each module publishes only its final outputs while intermediate files remain inside the Nextflow work directory.

---

# Modules

## FASTP

- Adapter trimming
- Quality filtering
- HTML report generation
- JSON report generation

Output

- Trimmed FASTQ
- HTML report
- JSON report

---

## BWA

- Reference indexing
- Read alignment
- Generates SAM file

Output

- SAM alignment

---

## SAMTOOLS

- Convert SAM to BAM
- Sort BAM
- Create BAM index

Output

- Sorted BAM
- BAM Index (.bai)

---

## BCFTOOLS

- mpileup
- Variant calling
- Compress VCF
- Index VCF

Output

- VCF (.vcf.gz)
- VCF Index (.csi)

---

# Learning Objectives

This project was developed to understand

- Nextflow DSL2
- Modular workflow design
- Channels
- Process communication
- Docker integration
- Bioinformatics workflow development
- Reproducible analysis pipelines

---

# Planned Improvements

- Consensus genome generation
- SnpEff annotation
- MultiQC report
- Multi-sample processing
- Separate reference indexing module
- Automatic reference caching
- Parameter validation
- Pipeline documentation
- GitHub Actions CI
- nf-core style project structure

---





