# 🧬 Diccionario Maestro de NGS, CLI y Sutilezas Técnicas

> [!IMPORTANT]
> **Base de Conocimiento Personal & Repaso Continuo**  
> Este documento centraliza todos los conceptos de bajo nivel, parámetros de terminal, física de algoritmos, banderas de herramientas (`STAR`, `samtools`, `GATK`) y sutilezas de producción abordados a lo largo de La Campaña.  
> *Consúltalo cada vez que encuentres una bandera desconocida, prepares una entrevista técnica o depures un pipeline.*

---

## 📑 Tabla de Contenidos
- [1. Genómica Fundamental, Splicing y Estrategias de Secuenciación](#1-genómica-fundamental-splicing-y-estrategias-de-secuenciación)
- [2. Formatos de Anotación y Conflicto de Bases de Datos](#2-formatos-de-anotación-y-conflicto-de-bases-de-datos)
- [3. Alineamiento de Transcriptómica (STAR) y Física de Algoritmos](#3-alineamiento-de-transcriptómica-star-y-física-de-algoritmos)
- [4. Manipulación Binaria con `samtools` y Anatomía SAM/BAM](#4-manipulación-binaria-con-samtools-y-anatomía-sambam)
- [5. Llamado de Variantes (Variant Calling) y Formato VCF](#5-llamado-de-variantes-variant-calling-y-formato-vcf)
- [6. Control de Calidad de ARN, Hebra Específica y Cómputo HPC](#6-control-de-calidad-de-arn-hebra-específica-y-cómputo-hpc)

---

## 🔬 1. Genómica Fundamental, Splicing y Estrategias de Secuenciación

### Exón (*Exon*)
*   **Qué es:** Región del genoma eucariota que permanece dentro de la molécula madura de ARN mensajero (ARNm) tras el proceso de corte y empalme (*splicing*). Codifica para aminoácidos o forma parte de las regiones no traducidas reguladoras ($5'\text{-UTR}$ y $3'\text{-UTR}$).

### Intrón (*Intron*)
*   **Qué es:** Secuencia no codificante intercalada entre dos exones. Es transcripta a pre-ARNm en el núcleo celular pero es escindida y degradada por la maquinaria del *spliceosoma*.
*   **Impacto Bioinformático:** En el ADN de referencia, dos exones contiguos en el ARNm pueden estar separados por intrones de $1,000$ a más de $100,000 \text{ bp}$.

### Uniones de Ayuste (*Splice Junctions*)
*   **Qué es:** El punto exacto de empalme biológico donde termina el borde de un exón (sitio dador de ayuste, típicamente `GT`) y comienza el siguiente exón (sitio aceptor de ayuste, típicamente `AG`).
*   **Splicing Canónico vs No Canónico:** 
    *   *Canónico ($>98\%$):* Secuencias dinucleótidas `GT/AG` o `GC/AG`.
    *   *No canónico ($<1\%$):* Secuencias raras como `AT/AC`.

### WGS (*Whole Genome Sequencing* — Secuenciación de Genoma Completo)
*   **Qué es:** Secuenciación sin sesgo de todo el material genético de un organismo (exones, intrones, promotores, regiones intergénicas). En humanos abarca $\approx 3.2 \times 10^9 \text{ bp}$.
*   **Ventaja:** Detecta variantes estructurales (SVs), deleciones masivas, duplicaciones y variantes en regiones regulatorias no codificantes.

### WES (*Whole Exome Sequencing* — Secuenciación de Exoma Completo)
*   **Qué es:** Secuenciación dirigida exclusivamente al exoma ($\approx 1.5–2\%$ del genoma humano, $\approx 30–40 \text{ Mb}$). Utiliza sondas de captura de oligonucleótidos (hibridación) antes de secuenciar.
*   **Ventaja:** Concentra la profundidad de cobertura ($100\text{X}–200\text{X}$) a una fracción del costo de WGS, cubriendo el $85\%$ de las mutaciones causantes de enfermedades genéticas monogénicas conocidas.

---

## 📑 2. Formatos de Anotación y Conflicto de Bases de Datos

### Formato GTF (*Gene Transfer Format* — `.gtf`)
*   **Estructura:** Formato de texto plano delimitado por tabulaciones con 9 columnas fijas:
    $$\text{seqname} \quad \text{source} \quad \text{feature} \quad \text{start} \quad \text{end} \quad \text{score} \quad \text{strand} \quad \text{frame} \quad \text{attributes}$$
*   **Sintaxis de la Columna 9:** Clave-valor delimitada por comillas y terminada en punto y coma:
    ```text
    gene_id "b3922"; transcript_id "AAC76904"; exon_number "1";
    ```
*   **Uso:** Es el formato estándar y preferido por alineadores como `STAR` y cuantificadores como `featureCounts`.

### Formato GFF3 (*Generic Feature Format v3* — `.gff3`)
*   **Estructura:** Similar al GTF, pero su novena columna utiliza una jerarquía basada en signos de igual (`=`) y relaciones explícitas de parentesco:
    ```text
    ID=exon:AAC76904-1;Parent=transcript:AAC76904;gene_id=b3922
    ```

### La Triada de Bases de Datos (Discordancia de Nomenclatura)
El error `#1` en bioinformática es la incompatibilidad de nombres de cromosomas entre el FASTA y el GTF:

| Estándar / Consorcio | Estilo de Nombre (Humano) | Estilo de Nombre (*E. coli*) | Ejemplo en Columna 1 de GTF |
| :--- | :--- | :--- | :--- |
| **NCBI RefSeq** | Códigos de acceso con versión (`NC_000001.11`) | `NC_000913.3` | `NC_000913.3  ena  exon...` |
| **Ensembl** | Números enteros limpios (`1`, `2`, `X`, `MT`) | `Chromosome` | `Chromosome  ena  exon...` |
| **UCSC Genome Browser** | Prefijo `chr` obligatorio (`chr1`, `chrX`, `chrM`) | `chr` | `chr1  hg38  exon...` |

> [!WARNING]
> **Regla de Compatibilidad Absoluta:**  
> La primera columna de la anotación (`GTF/GFF3`) debe coincidir **carácter por carácter** con la primera palabra de la cabecera del FASTA (hasta el primer espacio). Si el FASTA dice `>NC_000913.3 E. coli...`, el GTF debe empezar por `NC_000913.3`.  
> *Comando de corrección rápida:* `sed -i 's/^Chromosome\t/NC_000913.3\t/' anotacion.gtf`

---

## ⚡ 3. Alineamiento de Transcriptómica (STAR) y Física de Algoritmos

### Alineamiento Ayustado (*Spliced Alignment*) vs No Ayustado (*Unspliced*)
*   **Unspliced Aligners (`bwa mem`, `bowtie2`):** Asumen que el ADN genómico es continuo. Si una lectura cruza un intrón de $5,000 \text{ bp}$, la penalizan severamente y la descartan como desmapeada (*unmapped*).
*   **Spliced / Splice-Aware Aligners (`STAR`, `HISAT2`):** Diseñados para ARN. Permiten que los dos extremos de una misma lectura de $150 \text{ bp}$ se mapeen en exones separados por kilobases en el genoma de referencia.

### MMP (*Maximal Mapped Prefix* / *Seeds*)
*   **Algoritmo de STAR:** En lugar de buscar la lectura completa, STAR busca la coincidencia exacta más larga posible (*Maximal Mapped Prefix*) desde el inicio de la lectura. Cuando encuentra el final de un exón y la coincidencia se rompe, busca un segundo MMP independiente para el resto de la lectura en el siguiente exón y conecta ambos fragmentos sobre la unión de ayuste (*splice junction*).

### Modo 2-Pass (`--twopassMode Basic`)
*   **Pasada 1 (1st Pass):** Mapea las lecturas usando las uniones conocidas descritas en el archivo `.gtf`. Detecta empalmes no reportados previamente (*Novel Splice Junctions*).
*   **Re-indexación Dinámica:** Inserta dinámicamente las uniones nóveles en el índice del genoma cargado en memoria RAM.
*   **Pasada 2 (2nd Pass):** Vuelve a alinear todas las lecturas con el índice enriquecido, logrando la máxima sensibilidad para detectar isoformas de ayuste alternativo y mutaciones somáticas en ARN.

### Parámetros Críticos de STAR
*   `--genomeSAindexNbases <int>`: Define la longitud del arreglo de sufijos. Se calcula como:
    $$\text{genomeSAindexNbases} = \min\left(14, \; \frac{\log_2(\text{Tamaño Genoma en bp})}{2} - 1\right)$$
    *(Humano = `14`, E. coli / bacterias = `10` u `11`)*.
*   `--sjdbOverhang <int>`: Tamaño de la ventana de contexto alrededor de las uniones de ayuste. Equivale a:
    $$\text{sjdbOverhang} = \text{Longitud de Lectura (Read Length)} - 1$$
    *(Lecturas de 100 bp = `99`, Lecturas de 150 bp = `149`)*.
*   `--runThreadN <int>`: Cantidad de hilos / núcleos de CPU en paralelo.
*   `--outFilterMatchNminOverLread <float>`: Proporción mínima de bases de la lectura que deben alinearse (por defecto `0.66`). Si las lecturas son sintéticas o ultra-cortas ($<30\text{ bp}$), este filtro las descarta como `unmapped: too short`.

---

## 🗃️ 4. Manipulación Binaria con `samtools` y Anatomía SAM/BAM

### Formatos SAM vs BAM vs CRAM
*   **SAM (*Sequence Alignment Map*):** Formato de texto plano delimitado por tabulaciones. Pesado e ineficiente para I/O.
*   **BAM (*Binary Alignment Map*):** Versión binaria comprimida con BGZF (*Blocked GNU Zip Format*) del SAM. Estándar de la industria.
*   **CRAM:** Formato comprimido basado en referencia (almacena solo las diferencias contra el genoma de referencia, reduciendo el tamaño en un $60–70\%$ adicional frente a BAM).

### Ordenamiento: Coordenada vs Nombre
*   **`SO:coordinate` (Por Coordenada):** Las lecturas se ordenan según su posición numérica a lo largo del cromosoma (Cromosoma 1: Base 100, Base 150, Base 1000...). **Obligatorio para:** crear índices `.bai`, visualización en IGV y llamado de variantes en GATK.
*   **`SO:queryname` (Por Nombre):** Las lecturas se ordenan alfabéticamente por su identificador (`@READ_001_R1`, `@READ_001_R2`). **Obligatorio para:** cuantificación de expresión en pares (`HTSeq-count`) y conversión de BAM a FASTQ (`samtools fastq`).

### Índice Espacial `.bai` (*BAM Index*)
*   **Mecanismo:** Archivo binario adjunto (`sample.bam.bai`) que divide el genoma en intervalos binarios (*binning index*). Permite que herramientas como IGV o GATK extraigan lecturas de una región genómica específica en tiempo constante $O(1)$ sin descomprimir el archivo completo.

### Cabeceras SAM/BAM
*   `@HD` (*Header Line*): Declara la versión del formato SAM (`VN:1.4`) y el tipo de ordenamiento (`SO:coordinate`).
*   `@SQ` (*Sequence Dictionary*): Lista de todos los contigs/cromosomas de referencia con su nombre (`SN`) y longitud exacta en pares de bases (`LN`).
*   `@PG` (*Program*): Registra la cadena de comandos exacta, versión y software que generó o modificó el archivo (trazabilidad auditada).

### Banderas Bitwise (SAM Flags)
La columna 2 de un archivo SAM/BAM almacena un entero que resulta de la suma lógica de bits de estado:

| Decimal | Hexadecimal | Significado Biológico |
| :--- | :--- | :--- |
| **`1`** | `0x1` | Secuenciado en pares (*Paired-End*). |
| **`2`** | `0x2` | Alineado en par apropiado (*Mapped in Proper Pair*). |
| **`4`** | `0x4` | La lectura **NO alineó** (*Unmapped*). |
| **`8`** | `0x8` | La pareja (mate) no alineó (*Mate Unmapped*). |
| **`16`** | `0x10` | Alineado a la hebra reversa (*Reverse Strand*). |
| **`32`** | `0x20` | La pareja alineó a la hebra reversa. |
| **`64`** | `0x40` | Primer segmento del par (*First in Pair / R1*). |
| **`128`** | `0x80` | Segundo segmento del par (*Second in Pair / R2*). |
| **`256`** | `0x100` | Alineamiento secundario (lectura multi-mapeada). |
| **`1024`** | `0x400` | Duplicado óptico o de PCR (*PCR Duplicate*). |

*   **Filtros en `samtools view`:**
    *   `-f <int>` (INCLUDE): Retiene **únicamente** lecturas con ese bit encendido (ej. `-f 2` = solo pares propios).
    *   `-F <int>` (EXCLUDE): Descarta **todas** las lecturas con ese bit encendido (ej. `-F 4` = descarta desmapeadas; `-F 1024` = descarta duplicados).
    *   `-q <int>` (MAPQ): Filtra por calidad mínima de mapeo (ej. `-q 30`).

### Métricas y Diagnósticos con `samtools`
*   `samtools flagstat sample.bam`: Reporta el resumen de lecturas totales, pares mapeados, duplicados y tasa de mapeo en porcentaje.
*   `samtools idxstats sample.bam`: Consulta el `.bai` y devuelve en milisegundos una tabla de 4 columnas: `Cromosoma`, `Longitud`, `Lecturas Mapeadas`, `Lecturas Desmapeadas`.

---

## 🧬 5. Llamado de Variantes (Variant Calling) y Formato VCF

### GATK HaplotypeCaller (*Genome Analysis Toolkit*)
*   **Mecanismo:** Descarta los alineamientos directos individuales en regiones sospechosas y realiza un **re-ensamblado local de *de novo*** mediante grafos de Bruijn. Determina los haplotipos más probables utilizando un modelo bayesiano de probabilidad de emisión de pares de bases (*PairHMM*).
*   **Aplicación:** Es el estándar de oro (*Gold Standard*) de la industria clínica para detección de SNPs e Indels de alta fidelidad.

### `bcftools`
*   **Qué es:** Suite ultrarrápida escrita en C para manipular, consultar, filtrar (`bcftools filter -i 'QUAL>30 && DP>10'`) y normalizar archivos de variantes en formatos VCF y BCF (su versión binaria indexada).

### *Data Wrangling* en Bioinformática
*   **Qué es:** El proceso artesanal y programático de limpiar, reformatear, imputar datos faltantes y sincronizar metadatos y secuencias usando `sed`, `awk`, `grep` y `pandas` antes de alimentar pipelines downstream.

---

## 🧪 6. Control de Calidad de ARN, Hebra Específica y Cómputo HPC

### Protocolo químico dUTP y Hebra Específica (*Strandedness*)
*   **Problema:** En el ARN celular, dos genes solapados pueden transcribirse en hebras opuestas (Forward vs Reverse). Los protocolos antiguos perdían esta orientación al sintetizar ADNc bicatenario.
*   **Protocolo dUTP:** Incorpora nucleótidos dUTP durante la síntesis de la segunda cadena de ADNc, marcándola para ser degradada enzimáticamente antes de la amplificación.
*   **Tipos de Librería:**
    *   `Unstranded`: No preserva información de hebra.
    *   `Forward / Sense`: La lectura 1 proviene de la misma hebra que el transcrito.
    *   `Reverse / Antisense / dUTP` (*Estándar moderno de Illumina*): La lectura 1 proviene de la hebra opuesta.

### `RSeQC`
*   **Qué es:** Paquete de herramientas en Python para auditar la calidad biológica de un alineamiento RNA-seq.
*   **`infer_experiment.py`:** Módulo crítico de RSeQC que analiza un subconjunto de lecturas contra un archivo BED de referencia y reporta automáticamente si la librería es *Unstranded*, *Forward* o *Reverse*.

### SLURM (*Simple Linux Utility for Resource Management*)
*   **Qué es:** El gestor de colas y orquestador de recursos de supercómputo (HPC). Permite solicitar nodos con cientos de gigabytes de RAM y múltiples GPUs mediante directivas de cabecera `#SBATCH` (ej. `#SBATCH --mem=64G`, `#SBATCH --cpus-per-task=16`).

---

*Documento de consulta técnica permanente. Se actualiza con las nuevas herramientas y banderas dominadas en cada semana de La Campaña.*
