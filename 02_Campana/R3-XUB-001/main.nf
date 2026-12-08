nextflow.enable.dsl = 2

process FASTQC {
    conda "bioconda::fastqc=0.12.1"
    publishDir "${projectDir}/results/fastqc", mode: 'copy'
    input:
    path reads

    output:
    path "*_fastqc.html"
    path "*_fastqc.zip"

    script:
    """
    fastqc ${reads}
    """
}

workflow {
    reads_ch = Channel.fromPath("${projectDir}/../../data/raw/ecoli_reads.fastq.gz")
    FASTQC(reads_ch)
}
