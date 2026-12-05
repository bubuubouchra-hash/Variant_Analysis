process pileup {

    container 'community.wave.seqera.io/library/bcftools:1.25--642ca8fc61ec2de8'

    publishDir "${params.outdir}/variants", mode: 'copy'

    input:
    path bam
    path bai
    path reference

    output:
    path "variants.bcf"

    script:
    """
    bcftools mpileup \
        -f ${reference} \
        -Ob \
        -o variants.bcf \
        ${bam}
    """
}

process my_call {

    container 'community.wave.seqera.io/library/bcftools:1.25--642ca8fc61ec2de8'

    publishDir "${params.outdir}/variants", mode: 'copy'

    input:
    path bcf

    output:
    path "variants.vcf"

    script:
    """
    bcftools call \
        -mv \
        -Ov \
        -o variants.vcf \
        ${bcf}
    """
}