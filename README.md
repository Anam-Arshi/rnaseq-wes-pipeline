# rnaseq-wes-pipeline
Minimal Nextflow DSL2 pipeline: FastQC → Salmon index/quant → MultiQC; reports use tximport + DESeq2.
Run locally (WSL2/Linux): `nextflow run . -profile standard,docker`
