nextflow.enable.dsl=2

include { RNASEQ_MINIMAL } from './subworkflows/rnaseq_minimal.nf'

workflow {
  reads_ch = Channel
    .fromFilePairs( params.reads, flat: true )
    .map { sid, files -> 
      def r1 = files.find { it.name =~ /R1/ }
      def r2 = files.find { it.name =~ /R2/ }
      tuple(sid, r1, r2)
    }

  transcriptome_ch = Channel.of( file(params.transcriptome_fasta) )

  results = RNASEQ_MINIMAL( READS: reads_ch, TRANSCRIPTOME: transcriptome_ch )

  results.QUANT_TABLE.view()
}
