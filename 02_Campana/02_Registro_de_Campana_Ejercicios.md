# Registro de Campaña — Progreso y XP

> [!IMPORTANT]
> Este archivo registra el progreso real. El inventario, orden de ejecución y horas viven exclusivamente en [`PLAN_MAESTRO.md`](../PLAN_MAESTRO.md); no se duplican aquí para evitar divergencias.

## Estado actual

| Campo | Valor |
|---|---|
| Rango actual | III — Arquitecto de Flujos 🛡️ *(Rango II Completo ✅)* |
| XP actual | 2695 / 5345 *(tabla de dificultad: R1 695 + R2 950 + R3 1050)* |
| Último ejercicio cerrado | `R3-BOSS-01` — ☠ El Cliente que Cambia de Idea (refactor *paired-end* + *fail-fast* en SLURM + Apptainer, commit `5a22ba5`, 2026-12-25) |
| Próximo ejercicio | `R3-ROCKY-01` parte servidor (`sshd`, 50 XP opcional sin Rocky); `R3-NFCORE-01` PR #14611 en espera de review/merge; **Semana 15 (`R4-SCRNA-001`)** |
| Siguiente bloque | Semana 15 Día 1 (pendiente persistencia real de lista de espera en `MVP-010`) |

> El orden cronológico lo define el calendario del Plan Maestro, no la numeración del ticket. Por eso el primer ejercicio fue `R1-XUB-002`.

## Tablero de campaña

| Rango | Unidades | XP al cerrar | Estado |
|---|---:|---:|---|
| I — Aprendiz de Terminal | 15 ejercicios + 1 jefe | 695 | **COMPLETO (695 / 695 XP)** ✅ |
| II — Domador de Secuencias | 11 ejercicios + 1 jefe | 950 | **COMPLETO (950 / 950 XP)** ✅ |
| III — Arquitecto de Flujos | 11 ejercicios + 1 jefe | 1100 | En curso (1050 / 1100 XP) — falta `R3-ROCKY-01` opcional (50 XP) y merge de PR #14611 |
| IV — Guardián Cloud & Single-Cell Genomics | 10 ejercicios + 1 jefe | 1100 | Bloqueado hasta Rango III |
| V — Cazador Multi-Ómico & El Dragón | 10 ejercicios + 1 jefe | 1500 | Bloqueado hasta Rango IV |
| **Total** | **57 ejercicios + 5 jefes** | **5,345** | — |

## Bitácora de progreso

| Código | Fecha de cierre | XP | Evidencia verificable | Cicatriz / aprendizaje |
|---|---|---:|---|---|
| `R1-XUB-002` | 2026-07-31 | 25 | Miniforge3 + `mamba` + entorno `bio-env` (Python 3.11, Biopython, pandas, pytest, ruff) y canales `channel_priority: strict` | Evita conflictos ABI aislando cada stack en su propio entorno Conda/mamba |
| `R1-XUB-003` | 2026-07-31 | 10 | Carpetas `data/{raw,processed,reference}` y descarga verificada de `ecoli_test.fasta` (U00096.3) | Verificar existencia y tamaño real por CLI antes de procesar |
| `R1-XUB-004` | 2026-08-01 | 25 | Inspección FASTQ en stream (`zcat`, `head`, `zless -S`) y corrección de compresión gzip real (`file`) | Validar *magic bytes* antes de confiar en la extensión `.gz` |
| `R1-XUB-005` | 2026-08-01 | 25 | Extracción de cabeceras/secuencias con `awk 'NR%4==1/2'` y filtrado/conteo con `grep` y `wc -c` | FASTQ usa 4 líneas por lectura; descontar `\n` al medir longitudes |
| `R1-ROSA-01` | 2026-08-04 | 10 | Script `scratch/rosalind_warmup.py`: `transcribe_dna()` y `reverse_complement()` (`maketrans` + `[::-1]`) | Comprobación cruzada con stream Unix `tr` + `rev` |
| `R1-ROSA-02` | 2026-08-04 | 25 | Script `scratch/rosalind_warmup.py`: `calculate_gc()` y `hamming_distance()` con `zip()` | Comparación base a base y control de sesgo GC |
| `R1-XUB-010` | 2026-08-04 | 25 | Protección `chmod -R a-w data/raw/` verificada con intento de escritura (`Permission denied`) | Inmutabilidad de datos crudos para trazabilidad |
| `R1-ROSA-03` | 2026-08-06 | 25 | Traducción ARN a Proteína con tabla de codones y búsqueda de motivos `find_motif` | Manejo de codón de parada (Stop '*') y offsets de posición 1-indexed vs 0-indexed |
| `R1-XUB-006` | 2026-08-06 | 25 | Script Python `fasta_n50.py`: parsear FASTA, acumular sumas y calcular N50/L50 | N50 es la longitud de contig donde el 50% del ensamblaje está contenido; L50 es el conteo mínimo de contigs |
| `R1-XUB-001` | 2026-08-07 | 50 | FastQC/MultiQC en `scratch/qc_test` y dictamen bioinformáticos sobre Phred Q30 | Distinguir artefactos de %GC/primers vs fallos reales de la celdilla de flujo Illumina |
| `R1-XUB-007` | 2026-08-07 | 50 | Script `clean_metadata.py`: estandarización `.str.lower()`, filtrado `dropna` y `groupby` | Preparación de samplesheets sin nulos ni incoherencias de texto para pipelines NGS |
| `R1-XUB-008` | 2026-08-07 | 25 | Claves SSH `WSL-AlmaLinux` y `PowerShell-Windows11` vinculadas en GitHub | Autenticación criptográfica ed25519 activa para push directo sin passwords |
| `R1-XUB-009` | 2026-08-09 | 50 | Paquete `src/seq_stats/`, CLI `cli.py` y suite `pytest` verificada en verde (`4 passed`) | La separación de la interfaz CLI respecto a la lógica pura permite la reutilización e inmunidad de tests |
| `R1-XUB-012` | 2026-08-09 | 25 | Perfil `crisiev/crisiev` activo en GitHub con badges, métricas y repos destacados | El Profile README es la tarjeta de presentación #1 evaluada por reclutadores técnicos en 2026 |
| `R1-XUB-011` | 2026-08-09 | 50 | Script `scripts/auto_qc.sh` e integración con `scripts/audit_qc.py` parseando JSON | La combinación de orquestación Shell con parsing CPython permite crear pipelines autónomos con decisión de paso/fallo |
| `R1-BOSS-01` | 2026-08-10 | 250 | Clean Architecture `src/seq_stats/`, `pytest.ini`, `environment.yml` declarativo y commit `a993d83` | La victoria en la auditoría hostil depende de la reproducibilidad 1-click y la suite de pruebas unitarias al 100% |
| `R2-XUB-001` | 2026-08-10 | 50 | Trimming Phred Q20 (`l>=20`) con `fastp` v1.3.6 y reportes `fastp_ecoli.{html,json}` | Separar limpieza de lecturas del alineamiento con umbrales explícitos |
| `R2-XUB-002` | 2026-08-10 | 25 | Descarga e indexación del genoma de referencia *E. coli* con Transformada de Burrows-Wheeler (`bwa index`) | Conocer la estructura interna del FM-index evita errores críticos de despliegue en HPC al alinear FASTQs masivos |
| `R2-XUB-003` | 2026-08-11 | 50 | Alineamiento NGS con `bwa mem`, conversión a BAM y QC de mapeo con `samtools flagstat` | Manejar la conversión texto-binario (SAM/BAM) es fundamental para evitar cuellos de botella de I/O en bioinformática |
| `R2-XUB-004` | 2026-08-12 | 100 | Alineamiento RNA-seq 2-Pass con `STAR`, indexación con anotación GTF e igualación de nomenclaturas con `sed` | Los alineadores con capacidad de empalme (*spliced aligners*) requieren sincronización exacta entre la cabecera FASTA y la primera columna del GTF |
| `R2-XUB-005` | 2026-08-12 | 50 | Indexación espacial `.bai`, inspección de cabeceras SAM/BAM (`@HD`, `@SQ`) y filtrado bitwise con `samtools view -F 4 -q 30` | El filtrado bitwise por banderas y MAPQ es el paso estandarizado para limpiar alineamientos antes del llamamiento de variantes y cuantificación |
| `R2-XUB-006` | 2026-08-12 | 100 | Pipeline GATK Best Practices: `.dict` / `MarkDuplicates` / `HaplotypeCaller` (Modo gVCF) | El BAM clínico exige orden `SO:coordinate` y `@RG` obligatorios; GATK aborta si los metadatos o las carpetas de output no existen. |
| `R2-XUB-007` | 2026-08-12 | 50 | Filtrado de VCF (Hard Filtering) y estadísticas bayesianas con `bcftools filter` | El `PERCENT_DUPLICATION` fue 0% por ser un dataset de prueba. La sintaxis de corte (QUAL < 30) elimina falsos positivos en variantes. |
| `R2-XUB-008` | 2026-09-03 | 100 | Anotación biológica con SnpEff y filtrado SnpSift | La predicción de impacto HIGH/MODERATE contextualiza la relevancia funcional de mutaciones en genomas anotados. |
| `R2-XUB-009` | 2026-09-04 | 50 | Cuantificación transcriptómica con Salmon (Piscem/SSHash) y colapso de abundancias | La cuantificación sin alineamiento reduce órdenes de magnitud el uso de memoria y tiempo en RNA-seq masivo. |
| `R2-XUB-010` | 2026-09-08 | 100 | Expresión diferencial DESeq2, VST, PCA, Volcano Plot, Dispersión y MA-Plot | El modelo Binomial Negativo con encogimiento Bayesiano de LFC y dispersión evita falsos positivos por sobredispersión biológica. |
| `R2-XUB-011` | 2026-09-08 | 25 | Agregación MultiQC multicapa y auditoría de métricas como cliente/auditor | La consolidación transversal de métricas detecta sesgos de biblioteca, tasas de mapeo y anomalías antes de emitir informes. |
| `R2-BOSS-01` | 2026-12-03 | 250 | ☠ Los Datos Malditos: rescate FASTQ (`awk`), `samtools -S`, `AddOrReplaceReadGroups`, `HaplotypeCaller`, `bcftools` (`INFO/DP`) y RCA | El 40% del trabajo real es depurar datos rotos sin congelarse; validar integridad y cabeceras antes de lanzar pipelines pesados. |
| `R3-XUB-001` | 2026-12-08 | 50 | Primer pipeline Nextflow DSL2: un proceso, conda por proceso y `publishDir` | Un pipeline reproducible declara su entorno junto al proceso, no en rutas absolutas. |
| `R3-XUB-002` | 2026-12-10 | 100 | Canales Nextflow: samplesheet, meta map, `collect`, `params`, `-resume`, reportes y recursos por proceso | La caché se rompe por script, inputs o entorno; los recursos y `--outdir` no la invalidan. |
| `R3-XUB-003` | 2026-12-12 | 100 | Commit `80f0940`: `params`, perfiles (`standard`, `conda`, `test`), `conf/test.config`, `errorStrategy` con reintento `[137,139,143]` y memoria escalada por `task.attempt` | Reintentar solo en códigos de memoria/terminación evita ocultar errores de lógica. |
| `R3-XUB-004` | 2026-12-12 | 50 | Commit `2a83ee9`: `Dockerfile` sobre `mambaorg/micromamba:1.5.10` con `fastqc=0.12.1`, `multiqc=1.25` y `procps-ng`; imagen local `ngs-tools:1.0` | Fijar versión completa (ej. `1.25.2`) evita deriva silenciosa del parche. |
| `R3-XUB-005` | 2026-12-12 | 50 | Commit `2a83ee9`: `conf/docker.config` (`-u $(id -u):$(id -g)`) y perfil `docker` en `nextflow.config` *(sin bitácora de ejecución con `-profile docker`)* | Correr como UID del usuario evita archivos propiedad de `root` en `work/` y `results/`. |
| `R3-XUB-006` | 2026-12-19 | 50 | Commit `e15dc26` + `conf/apptainer.config` + `.sif` desde `docker-daemon://` (554 MB) + corrida `-profile apptainer` (4/4 tareas, `diff` idéntico `ctrl_1`) | Verificar siempre el `.sif` con `sha256sum`, no solo `ls`; un archivo puede quedar en 0 bytes. |
| `R3-ROCKY-02` | 2026-12-22 | 100 | SLURM `22.05.11` local en `AlmaLinux-9`: `munge` (`Success (0)`), `sinfo` (`idle`), `srun` (`job 1`), `sbatch` + Apptainer (`job 2`, `COMPLETED`, `0:0`), `scancel 3` (`0:15`) | EPEL no creó el usuario `slurm`; `proctrack/linuxproc` evita fricción con `cgroup v2` en WSL. |
| `R3-NFCORE-01` | 2026-12-24 | 100 | PR [`nf-core/modules#14611`](https://github.com/nf-core/modules/pull/14611) abierto (`+3 -8`, `size/s`), `nf-test` 4/4 `PASSED` (`apptainer`), `labeler` en verde *(en espera de review/merge)* | Reemplazar escrituras en `${moduleDir}/tests/` por `collectFile` mantiene limpio el árbol fuente. |
| `R3-ROCKY-03` | 2026-12-24 | 100 | Commit `7647d16` (`conf/slurm.config` + `nextflow.config`); corrida `-profile slurm,apptainer` **4/4 `COMPLETED`** (`job IDs` 4–7), `report.html`/`timeline.html`/`trace.txt`, `-resume` **4/4 `cached`** | `Slurm accounting storage is disabled` en WSL; `-with-trace` garantiza telemetría real (`peak_rss`, `realtime`, I/O). |
| `R3-ROCKY-04` | 2026-12-24 | 100 | Proyección real en Python desde `trace.txt`: 100 muestras `$0.0227` / 1,000 muestras `$0.2273` (`+20%` contingencia); calibración RAM `0.5 GB -> 0.25 GB` | En tareas ligeras la vCPU domina el costo; nunca cotizar por costo de nube sino por valor de negocio. |
| `R3-BOSS-01` | 2026-12-25 | 250 | ☠ El Cliente que Cambia de Idea: commit `5a22ba5` (`main.nf` + `samplesheet_pe.csv` + `samplesheet_bad.csv`); fail-fast (0 jobs SLURM), SE retrocompatible `slurm (4)`, PE smoke test `slurm (2)` + `multiqc_report.html` (`4.6M`) | `tuple val(meta), path(reads)` absorbe *paired-end* sin tocar procesos; el cambio en `meta` invalida caché legítimamente y el alcance extra se re-cotiza. |

**XP total actual:** 2695 / 5345  
**Rango:** III — Arquitecto de Flujos 🛡️ (Rango I: 695/695 ✅ · Rango II: 950/950 ✅ · Rango III: 1050/1100 en curso)

Al cerrar cada ejercicio, actualiza esta fila, la sección **Estado Vivo** del Plan Maestro, la bitácora mensual y el commit quirúrgico correspondiente.
