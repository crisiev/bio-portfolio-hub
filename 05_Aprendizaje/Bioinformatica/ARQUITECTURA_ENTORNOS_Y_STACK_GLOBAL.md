# 🏗️ ARQUITECTURA DE ENTORNOS & STACK GLOBAL (RANGOS I–V)

> [!IMPORTANT]
> **Referencia Técnica de Infraestructura:** Documentación canónica de los 4 entornos virtuales de Conda/Mamba en WSL (AlmaLinux), diseñados para soportar todo el ciclo formativo de 25 semanas sin conflictos de dependencias (*Dependency Hell*).

---

## 📑 Tabla de Contenidos
- [1. Filosofía de Aislamiento Modular](#1-filosofía-de-aislamiento-modular)
- [2. Mapa de los 4 Entornos](#2-mapa-de-los-4-entornos)
- [3. Matriz de Herramientas vs Entorno](#3-matriz-de-herramientas-vs-entorno)
- [4. Resolución Histórica de Conflictos (Java 17 vs 21)](#4-resolución-histórica-de-conflictos-java-17-vs-21)
- [5. Guía Operativa Diaria (Cheat Sheet)](#5-guía-operativa-diaria-cheat-sheet)

---

## 🧭 1. Filosofía de Aislamiento Modular

En bioinformática de producción, **un entorno monolítico único es matemáticamente imposible** debido a dependencias C/C++, versiones rígidas de Java (JVM) e interoperabilidad R/Python. 

La solución profesional adoptada consiste en **4 entornos atómicos especializados**:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                       MATRIZ DE ENTORNOS CONDALINUX                         │
│                                                                             │
│  [bio-env]      ──► Caballo de batalla: NGS, Variant Calling, Python, CLI.  │
│  [r-bioinfo]    ──► Laboratorio Estadístico: DESeq2, tximport, Bioconductor.│
│  [sc-env]       ──► Single-Cell Genomics: Scanpy, scvi-tools, AnnData.      │
│  [nf-env]       ──► Orquestador de Flujos: Nextflow DSL2, nf-core tools.    │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## 🗂️ 2. Mapa de los 4 Entornos

### 1. `bio-env` (Caballo de Batalla Principal)
- **Propósito:** Pipeline NGS de extremo a extremo (DNA/RNA), manipulación de secuencias, llamadas de variantes, anotación genómica y scripting general.
- **Runtimes:** Python 3.11, OpenJDK 17 (`17.0.18`).
- **Paquetes Core:**
  - *Calidad & Trimming:* `fastqc`, `fastp`, `trimmomatic`, `multiqc`.
  - *Alineamiento & Formatos:* `bwa=0.7.19`, `star=2.7.10b`, `samtools>=1.19` *(⚠️ pendiente actualizar desde `0.1.19` en WSL para compatibilidad con contenedores Nextflow)*, `bcftools=1.24`.
  - *Variant Calling & Anotación:* `gatk4` (4.6.x), `snpeff=5.2`, `snpsift=5.2`.
  - *Cuantificación RNA-seq:* `salmon`.
  - *Scripting & Datos:* `biopython`, `pandas`, `numpy`, `scipy`, `matplotlib`, `seaborn`, `scikit-learn`.

### 2. `r-bioinfo` (Laboratorio Estadístico & Bioconductor)
- **Propósito:** Modelado estadístico riguroso de conteos de RNA-seq, análisis de expresión diferencial, encogimiento Bayesiano de LFC y visualización de calidad de publicación.
- **Runtimes:** R 4.4.x.
- **Paquetes Core:**
  - *Expresión Diferencial:* `bioconductor-deseq2`, `bioconductor-tximport`, `bioconductor-apeglm`.
  - *Visualización & Data Wrangling:* `r-tidyverse`, `r-ggplot2`, `r-pheatmap`.
  - *Enriquecimiento (Rango V):* `bioconductor-clusterprofiler`, `bioconductor-complexheatmap`.

### 3. `sc-env` (Single-Cell Genomics & Machine Learning)
- **Propósito:** Análisis de transcriptómica célula por célula (scRNA-seq), reducción dimensional (PCA/UMAP), clustering de Leiden y modelos probabilísticos celulares.
- **Runtimes:** Python 3.12.
- **Paquetes Core:**
  - *Single-Cell Core:* `scanpy`, `anndata`, `scvi-tools`, `leidenalg`.

### 4. `nf-env` (Orquestador de Producción)
- **Propósito:** Orquestación y ejecución de flujos de trabajo reproducibles en HPC/Cloud. No contiene herramientas de análisis directo (salvo utilidades de validación/cobertura en pruebas locales); lanza cada proceso en contenedores Docker/Apptainer o micro-entornos.
- **Runtimes:** OpenJDK `25.0.2` (medido en WSL).
- **Paquetes Core (verificados en WSL + [`envs/nf-env.yml`](../../envs/nf-env.yml)):**
  - *Pipelines & QA:* `nextflow=26.04.6`, `nf-core=4.1.0`, `nf-test=0.9.5`, `mosdepth>=0.3.8` (QC de cobertura clínica para Rango III).
  - *Nota de infraestructura (Semana 11):* Falta habilitar integración de Docker Desktop con WSL2 (`docker`) e instalar `apptainer` en AlmaLinux-9.

---

## 📊 3. Matriz de Herramientas vs Entorno

| Herramienta | Entorno Activo | Rango(s) | Función Principal |
|:---|:---|:---|:---|
| `bwa`, `samtools` | `bio-env` | I, II | Alineamiento genómico y manejo de BAM |
| `gatk4` (HaplotypeCaller) | `bio-env` | II | Variant calling bajo Best Practices |
| `snpEff`, `SnpSift` (v5.2) | `bio-env` | II | Anotación de impacto funcional en VCF |
| `salmon` | `bio-env` | II | Quasi-mapping y cuantificación transcriptómica |
| `DESeq2`, `tximport` | `r-bioinfo` | II, V | Expresión diferencial (GLM Binomial Negativo) |
| `nextflow` | `nf-env` | III, IV, V | Orquestación de pipelines reproducibles |
| `scanpy`, `scvi-tools` | `sc-env` | IV, V | Análisis de scRNA-seq |
| `scikit-learn` | `bio-env` | V | Machine Learning para biomarcadores |

---

## ⚙️ 4. Resolución Histórica de Conflictos (Java 17 vs 21)

Durante la configuración de la Semana 8 se detectó un conflicto crítico:
- `gatk4` exige estrictamente `openjdk >=17, <18` (Java 17).
- `snpeff=5.3.0a` fue compilado con `class file version 65.0` (Java 21), generando `java.lang.UnsupportedClassVersionError` en Java 17.

### La Solución Definitiva:
Se fijó `snpeff=5.2` y `snpsift=5.2` en `bio-env`. La versión 5.2 es compatible con Java 17, permitiendo que GATK4 y SnpEff convivan pacíficamente en el mismo entorno sin romper ninguna dependencia.

---

## 💻 5. Guía Operativa Diaria (Cheat Sheet)

```bash
# Ver lista de entornos disponibles
conda env list

# 1. Para trabajar en NGS, Variant Calling y Anotación (Días 1 y 2):
conda activate bio-env

# 2. Para trabajar en R / DESeq2 y gráficos (Día 3):
conda activate r-bioinfo

# 3. Para trabajar en Single-Cell (Rango IV):
conda activate sc-env

# 4. Para lanzar pipelines con Nextflow (Rango III+):
conda activate nf-env
```
