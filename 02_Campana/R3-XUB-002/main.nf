params.samplesheet = "${projectDir}/samplesheet.csv"
params.outdir      = "${projectDir}/results"

process FASTQC {
    conda "bioconda::fastqc=0.12.1"
    publishDir "${params.outdir}/fastqc", mode: 'copy'

    input:
    tuple val(meta), path(reads)

    output:
    tuple val(meta), path("*_fastqc.{html,zip}")

    script:
    """
    fastqc ${reads}
    """
}

process MULTIQC {
    conda "bioconda::multiqc=1.25"
    publishDir "${params.outdir}/multiqc", mode: 'copy'

    input:
    path reports

    output:
    path "multiqc_report.html"

    script:
    """
    multiqc .
    """
}

workflow {
    reads_ch = Channel.fromPath(params.samplesheet)
        .splitCsv(header:true)
        .map { row -> [ [id: row.sample, group: row.group], file("${projectDir}/${row.fastq}", checkIfExists: true) ] }
    FASTQC(reads_ch)
    MULTIQC( FASTQC.out.map { meta, files -> files }.flatten().collect() )
}
