process FASTQC {
  tag "${sample_id}"
  container 'nfcore/fastqc:3.3.2'
  cpus 1
  memory '2 GB'
  input:
    tuple val(sample_id), path(reads)
  output:
    path "fastqc/${sample_id}", emit: qc_html
  script:
  """
  mkdir -p fastqc/${sample_id}
  fastqc --threads ${task.cpus} -o fastqc/${sample_id} ${reads}
  """
}
