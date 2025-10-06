process MULTIQC {
  container 'nfcore/multiqc:1.21'
  cpus 1
  memory '2 GB'
  input:
    path(qc_dirs)
  output:
    path "multiqc_report.html", emit: report
    path "multiqc_data", emit: data
  script:
  """
  multiqc -o . ${qc_dirs.join(' ')}
  """
}
