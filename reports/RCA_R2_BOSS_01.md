# 🩺 Root Cause Analysis (RCA) — `R2-BOSS-01`: Los Datos Malditos

- **Fecha:** 2026-12-03
- **Responsable:** Christian (Bioinformática / Rango II)
- **Entorno:** WSL AlmaLinux-9 (`bio-env`) · `bwa 0.7.19`, `samtools 0.1.19`, `fastp 1.3.6`, `gatk4 4.6.2.0`, `bcftools`

---

## 1. Resumen Ejecutivo

Se recibió un dataset bacteriano (*E. coli*, `NC_000913.3`) con fallos silenciosos y bloqueantes que impedían ejecutar el pipeline de llamado de variantes. Mediante triage forense en streaming (`awk`, `samtools`, `bcftools`), se aislaron y corrigieron 5 anomalías críticas, logrando recuperar el 100% de las lecturas válidas y emitir un VCF clínico limpio (`boss_clean_variants.vcf.gz`) con 2 SNPs reales validados (`QUAL >= 30`, `INFO/DP >= 10`).

---

## 2. Hallazgos, Causa Raíz y Remediación

| # | Síntoma / Error | Causa Raíz | Remediación Aplicada |
|---|---|---|---|
| **1** | `fastp` reportó `ERROR: sequence and quality have different length` en `@READ_20_CORRUPT/1` y descartó silenciosamente las lecturas 21–49 (`total reads: 19`). | Lectura truncada (50 nt vs 30 caracteres Phred) provocó aborto temprano de lectura del stream sin fallo de salida. | Filtrado en streaming con `awk` (`NR%4==0`, validando `length(s) == length(q)`), descartando solo 1 lectura corrupta y rescatando las 48 sanas (`sample_repaired.fastq.gz`). |
| **2** | `samtools view -b -` falló con `invalid BAM binary header`. | `samtools 0.1.19` asume entrada binaria BAM por defecto; `bwa mem` emite texto plano SAM. | Inclusión explícita de la bandera `-S` (`samtools view -bS -`). |
| **3** | `client_raw_alignment.bam` tenía `@HD SO:unsorted` y carecía de etiquetas `@RG`. | Alineamiento previo sin parámetros de Read Group ni ordenamiento por coordenadas; GATK aborta sin `@RG` y sin índice `.bai`. | Rescate en un solo pase con `gatk AddOrReplaceReadGroups` (`-SO coordinate --CREATE_INDEX true`) y en el alineamiento final con `bwa mem -R '@RG\t...'`. |
| **4** | `samtools flagstat` mostró `0 + 0 mapped (0.00%)` sobre el BAM inicial. | Las lecturas de prueba contenían un k-mero sintético repetitivo inexistente en `NC_000913.3`. | Validación temprana con `flagstat` antes de lanzar `HaplotypeCaller`, evitando cómputo inútil. |
| **5** | `bcftools filter -i 'QUAL>=30 && DP>=10'` falló con `ambiguous filtering expression`. | El VCF de GATK define `DP` tanto en `INFO` (profundidad del sitio) como en `FORMAT` (profundidad por muestra). | Desambiguación explícita usando `INFO/DP>=10`. |

---

## 3. Evidencia Final Validada

- **Alineamiento:** `60 + 0 mapped (100.00%)` en `data/processed/boss_fight/real_mutated_sorted.bam`
- **Variantes detectadas (`boss_clean_variants.vcf.gz`):**
  - `NC_000913.3:251` (`G → A`, transición, `QUAL = 1598.06`, `DP = 36`, `MQ = 60`)
  - `NC_000913.3:321` (`T → A`, transversión, `QUAL = 1329.06`, `DP = 30`, `MQ = 60`)
- **`bcftools stats`:** `number of SNPs: 2`, `TSTV: 1 ts, 1 tv (ratio 1.00)`.

- **Evidencia hallazgo #1 (antes):** [`boss_fastp_cursed.json`](boss_fastp_cursed.json) · [`.html`](boss_fastp_cursed.html) — `fastp` sobre `sample_cursed.fastq.gz`: solo 19 lecturas procesadas, sin error de salida.
- **Evidencia hallazgo #1 (después):** [`boss_fastp.json`](boss_fastp.json) · [`.html`](boss_fastp.html) — `fastp` sobre `sample_repaired.fastq.gz`: 48/48 lecturas pasan el filtro.
