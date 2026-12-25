
process FASTQC {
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
    reads_ch = Channel.fromPath(params.samplesheet, checkIfExists: true)
        .splitCsv(header: true)
        .map { row ->
            if (!row.sample?.trim()) {
                error "ERROR en samplesheet: fila sin nombre de muestra (sample)."
            }
            def f1_path = row.fastq_1 ?: row.fastq
            if (!f1_path?.trim()) {
                error "ERROR en samplesheet: muestra '${row.sample}' no tiene fastq/fastq_1."
            }
            def f1 = file("${projectDir}/${f1_path.trim()}", checkIfExists: true)
            def has_r2 = row.fastq_2?.trim()
            def meta = [id: row.sample.trim(), group: row.group?.trim(), single_end: !has_r2]
            def reads = has_r2 ? [f1, file("${projectDir}/${row.fastq_2.trim()}", checkIfExists: true)] : [f1]
            return [meta, reads]
        }
    FASTQC(reads_ch)
    MULTIQC( FASTQC.out.map { meta, files -> files }.flatten().collect() )
}
