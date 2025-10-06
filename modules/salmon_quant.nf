process SALMON_QUANT {
  tag "${sample_id}"
  container 'nfcore/salmon:1.10.3'
  cpus 4
  memory '8 GB'
  input:
    tuple val(sample_id), path(read1), path(read2)
    path index
  output:
    tuple val(sample_id), path("${sample_id}/quant.sf"), emit: quant
    path "${sample_id}", emit: all_files
  script:
  """
  salmon quant -i ${index} \
    -l A -1 ${read1} -2 ${read2} \
    -p ${task.cpus} \
    -o ${sample_id}
  """
}
