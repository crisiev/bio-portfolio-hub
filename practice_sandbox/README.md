# 🧪 practice_sandbox — Muestras Sintéticas para Microsesiones

Archivos diminutos y **sintéticos** (no son datos reales de pacientes ni de tus datasets) para practicar comandos del carril [`05_Microsesiones_Complementarias.md`](../02_Campana/05_Microsesiones_Complementarias.md). Se versionan porque pesan unos pocos bytes; los datos reales viven en `data/` y siguen excluidos de Git.

| Archivo | Formato | Para qué |
|---|---|---|
| `reads.fastq` | FASTQ (6 lecturas, 2 carriles, una con `N`, una con calidad baja) | MS-01, MS-04 |
| `genes.fasta` | FASTA (4 genes de *E. coli*) | MS-01 |
| `annotation.gtf` | GTF (genes, CDS, exones, un ARNt) | MS-01, MS-02 |
| `variants.vcf` | VCF con `DP` y anotación `ANN` (8 variantes) | MS-01, MS-02, MS-22 |
| `counts.tsv` | Matriz de conteos 6 genes × 6 muestras | MS-01, MS-14 |

Las muestras de formatos estructurales (`.pdb`, `.sdf`) se crearán al llegar a la microsesión MS-31.
