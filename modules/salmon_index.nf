process SALMON_INDEX {
  tag "${fasta.simpleName}"
  container 'nfcore/salmon:1.10.3'
  cpus 4
  memory '8 GB'
  input:
    path fasta
  output:
    path "salmon_index", emit: index
  script:
  """
  mkdir -p salmon_index
  salmon index -t ${fasta} -i salmon_index
  """
}
