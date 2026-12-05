process BWA_INDEX {

    container 'community.wave.seqera.io/library/bwa:0.7.19--5f6c9601d4d7a45a'

    publishDir "${params.outdir}/reference", mode: 'copy'

    input:
    path reference

    output:
    tuple path(reference), path("${reference.name}*")

    script:
    """
    bwa index ${reference}
    """
}

process BWA_MEM {

    container 'community.wave.seqera.io/library/bwa:0.7.19--5f6c9601d4d7a45a'

    publishDir "${params.outdir}/alignment", mode: 'copy'

    input:
    path reads
    tuple path(reference), path(index)

    output:
    path "aligned.sam"

    script:
    """
    bwa mem ${reference} ${reads} > aligned.sam
    """
}