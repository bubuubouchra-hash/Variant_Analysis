process sam_to_bam {

    container 'community.wave.seqera.io/library/samtools:1.25--a253eb9139fd1fcd'

    publishDir "${params.outdir}/bam", mode: 'copy'

    input:
    path sam

    output:
    path "*.bam"

    script:
    """
    samtools view -b ${sam} > aligned.bam
    """
}
process sort_bam {

    container 'community.wave.seqera.io/library/samtools:1.25--a253eb9139fd1fcd'

    publishDir "${params.outdir}/bam", mode: 'copy'

    input:
    path bam

    output:
    path "*.sorted.bam"

    script:
    """
    samtools sort ${bam} -o aligned.sorted.bam
    """
}
process index_bam {

    container 'community.wave.seqera.io/library/samtools:1.25--a253eb9139fd1fcd'

    publishDir "${params.outdir}/bam", mode: 'copy'

    input:
    path bam

    output:
    path "*.bai"

    script:
    """
    samtools index ${bam}
    """
}