# Registro de Campaña — Progreso y XP

> [!IMPORTANT]
> Este archivo registra el progreso real. El inventario, orden de ejecución y horas viven exclusivamente en [`PLAN_MAESTRO.md`](../PLAN_MAESTRO.md); no se duplican aquí para evitar divergencias.

## Estado actual

| Campo | Valor |
|---|---|
| Rango actual | III — Arquitecto de Flujos 🛡️ *(Rango II Completo ✅)* |
| XP actual | 1600 |
| Último ejercicio cerrado | `R3-XUB-006` — Apptainer para HPC (2026-12-19). Pendiente de registrar fila y XP: `R3-XUB-003`, `R3-XUB-004`, `R3-XUB-005` (commits del 2026-12-12) |
| Próximo ejercicio | Completar `R3-ROCKY-01` (servidor propio con `sshd`) y `R3-ROCKY-02` (SLURM); diferido: `nf-core` Slack (1 h) |
| Siguiente bloque | Semana 12 Día 2 |
| Conciliación pendiente | Esta tabla tiene XP inconsistente: cabecera 1600, pie 1500, suma de filas 1430; el tablero muestra Rango III en 0 / 825 aunque hay 2 filas R3 (100 XP). Faltan filas de Rango I (`R1-XUB-002`, `003`, `004`, `005`, `R1-ROSA-01`, `R1-ROSA-02`, `R1-XUB-010`) y de Rango II (`R2-XUB-001`). Ver bitácora del 2026-12-22 |

> El orden cronológico lo define el calendario del Plan Maestro, no la numeración del ticket. Por eso el primer ejercicio fue `R1-XUB-002`.

## Tablero de campaña

| Rango | Unidades | XP al cerrar | Estado |
|---|---:|---:|---|
| I — Aprendiz de Terminal | 15 ejercicios + 1 jefe | 600 | **COMPLETO (600 / 600 XP)** ✅ |
| II — Domador de Secuencias | 11 ejercicios + 1 jefe | 650 | **COMPLETO (650 / 650 XP)** ✅ |
| III — Arquitecto de Flujos | 11 ejercicios + 1 jefe | 825 | En curso (0 / 825 XP) |
| IV — Guardián Cloud & Single-Cell Genomics | 10 ejercicios + 1 jefe | 875 | Bloqueado hasta Rango III |
| V — Cazador Multi-Ómico & El Dragón | 10 ejercicios + 1 jefe | 900 | Bloqueado hasta Rango IV |
| **Total** | **57 ejercicios + 5 jefes** | **3,850** | — |

## Bitácora de progreso

| Código | Fecha de cierre | XP | Evidencia verificable | Cicatriz / aprendizaje |
|---|---|---:|---|---|
| `R1-ROSA-03` | 2026-08-06 | 25 | Traducción ARN a Proteína con tabla de codones y búsqueda de motivos `find_motif` | Manejo de codón de parada (Stop '*') y offsets de posición 1-indexed vs 0-indexed |
| `R1-XUB-006` | 2026-08-06 | 25 | Script Python `fasta_n50.py`: parsear FASTA, acumular sumas y calcular N50/L50 | N50 es la longitud de contig donde el 50% del ensamblaje está contenido; L50 es el conteo mínimo de contigs |
| `R1-XUB-001` | 2026-08-07 | 50 | FastQC/MultiQC en `scratch/qc_test` y dictamen bioinformáticos sobre Phred Q30 | Distinguir artefactos de %GC/primers vs fallos reales de la celdilla de flujo Illumina |
| `R1-XUB-007` | 2026-08-07 | 50 | Script `clean_metadata.py`: estandarización `.str.lower()`, filtrado `dropna` y `groupby` | Preparación de samplesheets sin nulos ni incoherencias de texto para pipelines NGS |
| `R1-XUB-008` | 2026-08-07 | 25 | Claves SSH `WSL-AlmaLinux` y `PowerShell-Windows11` vinculadas en GitHub | Autenticación criptográfica ed25519 activa para push directo sin passwords |
| `R1-XUB-009` | 2026-08-09 | 50 | Paquete `src/seq_stats/`, CLI `cli.py` y suite `pytest` verificada en verde (`4 passed`) | La separación de la interfaz CLI respecto a la lógica pura permite la reutilización e inmunidad de tests |
| `R1-XUB-012` | 2026-08-09 | 25 | Perfil `crisiev/crisiev` activo en GitHub con badges, métricas y repos destacados | El Profile README es la tarjeta de presentación #1 evaluada por reclutadores técnicos en 2026 |
| `R1-XUB-011` | 2026-08-09 | 50 | Script `scripts/auto_qc.sh` e integración con `scripts/audit_qc.py` parseando JSON | La combinación de orquestación Shell con parsing CPython permite crear pipelines autónomos con decisión de paso/fallo |
| `R1-BOSS-01` | 2026-08-10 | 250 | Clean Architecture `src/seq_stats/`, `pytest.ini`, `environment.yml` declarativo y commit `a993d83` | La victoria en la auditoría hostil depende de la reproducibilidad 1-click y la suite de pruebas unitarias al 100% |
| `R2-XUB-002` | 2026-08-10 | 25 | Descarga e indexación del genoma de referencia *E. coli* con Transformada de Burrows-Wheeler (`bwa index`) | Conocer la estructura interna del FM-index evita errores críticos de despliegue en HPC al alinear FASTQs masivos |
| `R2-XUB-003` | 2026-08-11 | 55 | Alineamiento NGS con `bwa mem`, conversión a BAM y QC de mapeo con `samtools flagstat` | Manejar la conversión texto-binario (SAM/BAM) es fundamental para evitar cuellos de botella de I/O en bioinformática |
| `R2-XUB-004` | 2026-08-12 | 50 | Alineamiento RNA-seq 2-Pass con `STAR`, indexación con anotación GTF e igualación de nomenclaturas con `sed` | Los alineadores con capacidad de empalme (*spliced aligners*) requieren sincronización exacta entre la cabecera FASTA y la primera columna del GTF |
| `R2-XUB-005` | 2026-08-12 | 50 | Indexación espacial `.bai`, inspección de cabeceras SAM/BAM (`@HD`, `@SQ`) y filtrado bitwise con `samtools view -F 4 -q 30` | El filtrado bitwise por banderas y MAPQ es el paso estandarizado para limpiar alineamientos antes del llamamiento de variantes y cuantificación |
| `R2-XUB-006` | 2026-08-12 | 100 | Pipeline GATK Best Practices: `.dict` / `MarkDuplicates` / `HaplotypeCaller` (Modo gVCF) | El BAM clínico exige orden `SO:coordinate` y `@RG` obligatorios; GATK aborta si los metadatos o las carpetas de output no existen. |
| `R2-XUB-007` | 2026-08-12 | 50 | Filtrado de VCF (Hard Filtering) y estadísticas bayesianas con `bcftools filter` | El `PERCENT_DUPLICATION` fue 0% por ser un dataset de prueba. La sintaxis de corte (QUAL < 30) elimina falsos positivos en variantes. |
| `R2-XUB-008` | 2026-09-03 | 50 | Anotación biológica con SnpEff y filtrado SnpSift | La predicción de impacto HIGH/MODERATE contextualiza la relevancia funcional de mutaciones en genomas anotados. |
| `R2-XUB-009` | 2026-09-04 | 50 | Cuantificación transcriptómica con Salmon (Piscem/SSHash) y colapso de abundancias | La cuantificación sin alineamiento reduce órdenes de magnitud el uso de memoria y tiempo en RNA-seq masivo. |
| `R2-XUB-010` | 2026-09-08 | 50 | Expresión diferencial DESeq2, VST, PCA, Volcano Plot, Dispersión y MA-Plot | El modelo Binomial Negativo con encogimiento Bayesiano de LFC y dispersión evita falsos positivos por sobredispersión biológica. |
| `R2-XUB-011` | 2026-09-08 | 25 | Agregación MultiQC multicapa y auditoría de métricas como cliente/auditor | La consolidación transversal de métricas detecta sesgos de biblioteca, tasas de mapeo y anomalías antes de emitir informes. |
| `R2-BOSS-01` | 2026-12-03 | 275 | ☠ Los Datos Malditos: rescate FASTQ (`awk`), `samtools -S`, `AddOrReplaceReadGroups`, `HaplotypeCaller`, `bcftools` (`INFO/DP`) y RCA | El 40% del trabajo real es depurar datos rotos sin congelarse; validar integridad y cabeceras antes de lanzar pipelines pesados. |
| `R3-XUB-001` | 2026-12-08 | 50 | Primer pipeline Nextflow DSL2: un proceso, conda por proceso y `publishDir` | Un pipeline reproducible declara su entorno junto al proceso, no en rutas absolutas. |
| `R3-XUB-002` | 2026-12-10 | 50 | Canales Nextflow: samplesheet, meta map, `collect`, `params`, `-resume`, reportes y recursos por proceso | La caché se rompe por script, inputs o entorno; los recursos y `--outdir` no la invalidan. |

**XP total actual:** 1500  
**Rango:** III — Arquitecto de Flujos 🛡️ (Rango II Completo ✅)

Al cerrar cada ejercicio, actualiza esta fila, la sección **Estado Vivo** del Plan Maestro, la bitácora mensual y el commit quirúrgico correspondiente.
