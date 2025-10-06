include { FASTQC } from '../modules/fastqc.nf'
include { SALMON_INDEX } from '../modules/salmon_index.nf'
include { SALMON_QUANT } from '../modules/salmon_quant.nf'
include { MULTIQC } from '../modules/multiqc.nf'

workflow RNASEQ_MINIMAL {
  take:
    READS
    TRANSCRIPTOME

  main:
    INDEX = SALMON_INDEX( TRANSCRIPTOME )
    qc_results = READS | map { sid, r1, r2 -> FASTQC( tuple(sid, [r1, r2]) ) }
    quants     = READS | map { sid, r1, r2 -> SALMON_QUANT( tuple(sid, r1, r2), INDEX.index ) }
    mqc = MULTIQC( qc_results.collect() )
    QUANT_TABLE = quants.map { sid, qsf -> [sid, qsf] }

  emit:
    QUANT_TABLE
    mqc.report
}
