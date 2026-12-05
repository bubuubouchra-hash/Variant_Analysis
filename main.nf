#!/usr/bin/env nextflow

nextflow.enable.dsl = 2

include { FASTQC } from './modules/fastqc'
include { BWA_INDEX; BWA_MEM } from './modules/bwa'
include {sam_to_bam;sort_bam;index_bam} from './modules/samtools'
include {pileup;my_call} from './modules/bcftools'
workflow {

    reads = Channel.fromPath(params.input)
    reference = Channel.fromPath(params.reference)
    FASTQC(reads)
    indexed_reference = BWA_INDEX(reference)
    sam=BWA_MEM(reads, indexed_reference)
    bam=sam_to_bam(sam)
    sorted_bam=sort_bam(bam)
    bai=index_bam(sorted_bam)
    bcf=pileup(sorted_bam,bai,reference)
    my_call(bcf)

}