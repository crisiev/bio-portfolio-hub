# 🧪 Entornos Reproducibles Conda/Mamba (`envs/`)

Especificaciones modulares por entorno para evitar conflictos de dependencias (`Java 17 vs 21/25`, `R vs Python`):

- [`../environment.yml`](../environment.yml) (`bio-env`): Entorno principal NGS (Python 3.11, OpenJDK 17, FastQC, fastp, BWA, STAR, samtools `>=1.19`, bcftools, GATK4, SnpEff/SnpSift 5.2, Salmon, MultiQC).
- [`./nf-env.yml`](./nf-env.yml) (`nf-env`): Orquestación reproducible (Nextflow DSL2, OpenJDK 25, `nf-core`, `nf-test`, `mosdepth`).
- [`./r-bioinfo.yml`](./r-bioinfo.yml) (`r-bioinfo`): Expresión diferencial y gráficos en R/Bioconductor (`DESeq2`, `tximport`, `ggplot2`).
