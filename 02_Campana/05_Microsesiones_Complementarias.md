# ⚡ Carril de Microsesiones Complementarias (1 tema/día · 30–45 min)

> [!IMPORTANT]
> **Carril paralelo a La Campaña, no un reemplazo.** Cada microsesión cierra un hueco de conocimiento de producción que el [`PLAN_MAESTRO.md`](../PLAN_MAESTRO.md) no cubre como práctica, o refuerza un ejercicio troncal con el *porqué* conceptual. **No suma al calendario de 404.5 h**; se estima en **~18–26 h** totales (35 sesiones × 30–45 min).
> Regla de [`AGENTS.md`](../AGENTS.md): el LLM guía y revisa; **tú tecleas cada comando y cada nota**.

---

## 📑 Tabla de Contenidos
- [1. Formato de cada sesión](#1-formato-de-cada-sesión)
- [2. Bloque A — Terminal y flujos de texto](#2-bloque-a--terminal-y-flujos-de-texto)
- [3. Bloque B — Workflow managers](#3-bloque-b--workflow-managers)
- [4. Bloque C — Reproducibilidad y contenedores](#4-bloque-c--reproducibilidad-y-contenedores)
- [5. Bloque D — Datos públicos y expresión diferencial](#5-bloque-d--datos-públicos-y-expresión-diferencial)
- [6. Bloque E — Criterio de calidad (QC intuition)](#6-bloque-e--criterio-de-calidad-qc-intuition)
- [7. Bloque F — Variantes y anotación funcional](#7-bloque-f--variantes-y-anotación-funcional)
- [8. Bloque G — Ingeniería de producción](#8-bloque-g--ingeniería-de-producción)
- [9. Bloque H — Descubrimiento de fármacos](#9-bloque-h--descubrimiento-de-fármacos)
- [10. Cierre de cada sesión](#10-cierre-de-cada-sesión)

---

## 🧭 1. Formato de cada sesión

1. **Concepto** — qué es y por qué se pregunta en entrevistas.
2. **Analogía** con desarrollo de software tradicional.
3. **3 ejercicios cortos** sobre archivos reales de este repo o de [`practice_sandbox/`](../practice_sandbox/README.md). Los resuelves tú; el LLM revisa.

**Orden recomendado:** A → B → C → D → E → F → G → H. Los bloques B y C van **antes o durante** el Rango III (Semanas 10–11) para llegar a `R3-XUB-001` con el modelo mental ya armado. Los bloques D y E preparan Rango V (`R5-R-003`, `R5-ALL-004`). El bloque H es de Rango V y electivos CADD.

**Estado:** `[ ]` pendiente · `[~]` en curso · `[x]` cerrada (con entrada en bitácora).

---

## 🐚 2. Bloque A — Terminal y flujos de texto

Refuerza `R1-XUB-005` y el uso real de `awk`/`sed` en `R2-XUB-004` y `R2-BOSS-01`.

| Código | Tema | Qué debes poder explicar | Ancla en el repo | Estado |
|---|---|---|---|---|
| MS-01 | `grep`, `awk`, `sed` sobre FASTQ/FASTA/GTF/VCF/TSV | Filtrar, calcular por columna y limpiar en streaming; trampas de cabecera y de líneas de calidad | `practice_sandbox/*`, `data/processed/high_impact_clean.tsv` | `[~]` |
| MS-02 | `awk` con arrays asociativos | Agrupar y contar por categoría (impacto, gen, cromosoma) sin pandas | `variants.vcf`, `annotation.gtf` | `[ ]` |
| MS-03 | Pipes de producción | `sort`, `uniq -c`, `cut`, `join`, `comm`, `xargs`, `zcat`; `set -euo pipefail` y por qué un pipe falla en silencio | `scripts/auto_qc.sh` | `[ ]` |
| MS-04 | Auditar un FASTQ roto con one-liners | Validar integridad (4 líneas por lectura, largo secuencia = largo calidad) | `R2-BOSS-01`, `reads.fastq` | `[ ]` |

---

## 🔀 3. Bloque B — Workflow managers

Complementa `R3-XUB-001` a `R3-XUB-003`. **No sustituye esos ejercicios**: da el modelo mental antes de teclear.

| Código | Tema | Qué debes poder explicar | Ancla en el repo | Estado |
|---|---|---|---|---|
| MS-05 | Modelo mental de Nextflow | `process`, `channel`, `workflow`, directorio `work/` por hash, qué hace `-resume` y cuándo lo invalida | `.nf-test.log`, `envs/nf-env.yml` | `[ ]` |
| MS-06 | nf-core | Estructura de un pipeline, módulos y subworkflows, `samplesheet`, `nf-core lint`, perfiles | `R3-NFCORE-01` | `[ ]` |
| MS-07 | Snakemake | Reglas, DAG deducido hacia atrás desde la salida, wildcards, `--cores`, `--use-conda` | Glosario `[APOYO]` | `[ ]` |
| MS-08 | Nextflow vs Snakemake | Tabla de decisión (academia vs industria, canales vs archivos, ecosistema nf-core); cuándo elegir cada uno | `GLOSARIO_FORMATOS_Y_HERRAMIENTAS.md` | `[ ]` |

---

## 📦 4. Bloque C — Reproducibilidad y contenedores

Complementa `R3-XUB-004` a `R3-XUB-006` (Semana 11).

| Código | Tema | Qué debes poder explicar | Ancla en el repo | Estado |
|---|---|---|---|---|
| MS-09 | Conda vs Mamba | Resolución de dependencias, canales `conda-forge`/`bioconda`, prioridad estricta, fijar versiones, exportar entorno | `environment.yml`, `envs/*.yml` | `[ ]` |
| MS-10 | Docker para bioinformática | Imagen, capas, caché, tags frente a digests, BioContainers | `03_Taller_MVP/Proyectos/asistente-estadistica-tesis/Dockerfile` | `[ ]` |
| MS-11 | **Por qué HPC exige Apptainer** | Demonio con root frente a proceso con tu usuario; archivo `.sif`; montajes de directorios; conversión de imagen Docker a `.sif` | `R3-XUB-006` | `[ ]` |
| MS-12 | Reproducibilidad verificable | Reportes de ejecución (`-with-report`, `-with-trace`), versiones fijadas, semillas, proveniencia de resultados | `reports/` | `[ ]` |

---

## 🗄️ 5. Bloque D — Datos públicos y expresión diferencial

Refuerza `R2-XUB-010` y prepara `R5-R-003`.

| Código | Tema | Qué debes poder explicar | Ancla en el repo | Estado |
|---|---|---|---|---|
| MS-13 | SRA, GEO y ENA | Jerarquía BioProject → BioSample → SRX → SRR; GSE/GSM; descarga con `prefetch` y `fasterq-dump`; ENA como alternativa | `04_Plan_de_Proyectos_de_Portafolio.md` | `[ ]` |
| MS-14 | Metadatos a tabla de diseño | Convertir metadatos de GEO en `coldata` limpio con `awk`/`sed`; detectar variables confundidas | `practice_sandbox/counts.tsv` | `[ ]` |
| MS-15 | Internos de DESeq2 | Fórmula de diseño, contrastes, factores de tamaño, encogimiento de LFC, filtrado independiente | `scripts/deseq2_analysis.R` | `[ ]` |
| MS-16 | edgeR frente a DESeq2 | Normalización TMM frente a razón de medianas; comparar solapamiento de genes diferenciales | `data/processed/differential_expression_results.csv` | `[ ]` |
| MS-17 | Corrección por pruebas múltiples | p-valor frente a FDR (Benjamini-Hochberg), histograma de p-valores, lectura correcta del volcano | `dispersion_plot.png`, `ma_plots_comparison.png` | `[ ]` |

---

## 🔍 6. Bloque E — Criterio de calidad (QC intuition)

El hueco más valioso del plan: el repo menciona *batch* solo como AWS Batch. Tiene que existir como concepto estadístico.

| Código | Tema | Qué debes poder explicar | Ancla en el repo | Estado |
|---|---|---|---|---|
| MS-18 | PCA con ojo técnico | Colorear por variable técnica **y** biológica; diseño confundido (todo el tratamiento en un lote = inanalizable) | `data/processed/pca_plot.png` | `[ ]` |
| MS-19 | Corrección de batch | `~ batch + condition` frente a `removeBatchEffect` y ComBat; cuándo corregir y cuándo no | `scripts/deseq2_analysis.R` | `[ ]` |
| MS-20 | Contaminación y sesgos técnicos | %GC anómalo, adaptadores, ARN ribosomal, hebra (*strandedness*), Kraken2/FastQ Screen | `reports/fastp_ecoli.html`, `multiqc_report.html` | `[ ]` |
| MS-21 | Lista de "no confíes en este p-valor" | Intercambio de muestras, valores atípicos, tamaño de biblioteca, heatmap de correlación | `R2-XUB-011` | `[ ]` |

---

## 🧬 7. Bloque F — Variantes y anotación funcional

Complementa `R2-XUB-008` y el apéndice [`AP-2`](../06_Claude_Science/README.md).

| Código | Tema | Qué debes poder explicar | Ancla en el repo | Estado |
|---|---|---|---|---|
| MS-22 | Normalizar un VCF | `bcftools norm`, alineamiento a la izquierda, multialélicos; versiones de genoma (GRCh37 frente a GRCh38) | `data/processed/variants_test.vcf` | `[ ]` |
| MS-23 | VEP | Caché local frente a REST, términos de consecuencia (Sequence Ontology), transcrito canónico/MANE, plugins | `variants_annotated.vcf` | `[ ]` |
| MS-24 | ANNOVAR y comparación | Anotación por gen, región y filtro; licencia; tabla SnpEff frente a VEP frente a ANNOVAR | `high_impact_clean.tsv` | `[ ]` |
| MS-25 | De anotación a interpretación | Guías ACMG/AMP, ClinVar, frecuencia alélica en gnomAD, nomenclatura HGVS | `AP-2_VCF_Deep_Annotation/` | `[ ]` |

---

## 🏭 8. Bloque G — Ingeniería de producción

Lo que separa un script de portafolio de un pipeline desplegable.

| Código | Tema | Qué debes poder explicar | Ancla en el repo | Estado |
|---|---|---|---|---|
| MS-26 | Pruebas de pipelines | `nf-test`, datos mínimos de prueba, qué se afirma en cada test | `.nf-test.log`, `tests/` | `[ ]` |
| MS-27 | Integración continua | GitHub Actions con `ruff` + `pytest` + lint de pipeline; `pre-commit` | `.github/`, `pytest.ini`, `.ruff_cache` | `[ ]` |
| MS-28 | Proveniencia y datos | Checksums (`md5sum`/`sha256sum`), versionado de referencias, principios FAIR, validación de `samplesheet` | `R4-ROCKY-02` | `[ ]` |
| MS-29 | Calidad regulatoria (conciencia) | Qué significa GxP (buenas prácticas regulatorias de farma), trazabilidad, validación de software, registros auditables | `CONVENCIONES.md` § 10 y § 12 | `[ ]` |

---

## 💊 9. Bloque H — Descubrimiento de fármacos

Enlaza con el Anexo C del Plan Maestro y el [`Diferencial C`](../PLAN_MAESTRO.md). Base conceptual en [`DESCUBRIMIENTO_DE_FARMACOS_PUENTE_OMICO.md`](../05_Aprendizaje/Bioinformatica/DESCUBRIMIENTO_DE_FARMACOS_PUENTE_OMICO.md).

| Código | Tema | Qué debes poder explicar | Ancla en el repo | Estado |
|---|---|---|---|---|
| MS-30 | Del dato ómico al blanco terapéutico | GWAS Catalog, Open Targets, GTEx, eQTL; por qué la evidencia genética duplica la probabilidad de éxito | Doc de puente ómico | `[ ]` |
| MS-31 | Formatos estructurales | PDB/mmCIF, SDF, SMILES: qué guarda cada uno y cómo se inspeccionan con terminal | `practice_sandbox/` (se crearán muestras) | `[ ]` |
| MS-32 | RDKit esencial | Leer moléculas, descriptores, regla de Lipinski, similitud de Tanimoto | `R5-STR-001` | `[ ]` |
| MS-33 | ChEMBL, PubChem y ADMET | Bioactividad, buscar compuestos por blanco, absorción/distribución/metabolismo/excreción/toxicidad | Glosario § 5 | `[ ]` |
| MS-34 | Transcriptómica de perturbación | Firmas de expresión, CMap/LINCS L1000, DepMap (cribados CRISPR); conectar tu DESeq2 con candidatos | `differential_expression_results.csv` | `[ ]` |
| MS-35 | Estructura predicha y docking | AlphaFold DB, docking clásico frente a generativo, por qué se valida experimentalmente | `AP-3_Structural_Biology/`, `R5-STR-002` | `[ ]` |

---

## ✅ 10. Cierre de cada sesión

Al terminar una microsesión:
1. Anota en [`04_Bitacora/`](../04_Bitacora/README.md) la entrada del día con un bloque ` ```bash ` con el recetario exacto de comandos que tecleaste.
2. Escribe tu nota conceptual en `05_Aprendizaje/<Dominio>/` con tus palabras (qué es, cómo se usa, ejemplo propio, dónde te atoraste).
3. Marca `[x]` en la tabla de arriba.
4. Commit quirúrgico: `git add <archivo>` por nombre, mensaje en inglés (`docs(learning-xubuntu): ...`).
