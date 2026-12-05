process FASTQC {

    container 'community.wave.seqera.io/library/fastqc:0.13.0--2c4c602b2f8488b1'

    publishDir "${params.outdir}/fastqc", mode: 'copy'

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
