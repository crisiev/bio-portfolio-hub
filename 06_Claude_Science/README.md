# 🔬 Claude Science — Apéndices de Práctica Científica

> [!IMPORTANT]
> **Carril lateral de profundidad científica** integrado con La Campaña.
> Claude Science amplifica la interpretación biológica de los ejercicios troncales — no los reemplaza.
> Creado: 17 septiembre 2026 · Estado: Activo desde Rango II.

---

## 📋 Índice de Apéndices

| Código | Apéndice | Timing | Horas | Rango | Estado |
|:---|:---|:---|:---:|:---|:---|
| AP-1 | [Literature Mining & Revisión Sistemática](#ap-1-literature-mining--revisión-sistemática) | Post R2-BOSS-01 | 3–4 h | II→III | `[ ]` Pendiente |
| AP-2 | [Deep VCF Annotation con Bases Científicas](#ap-2-deep-vcf-annotation-con-bases-científicas) | Semana 10–11 | 4–5 h | III | `[ ]` Pendiente |
| AP-3 | [Laboratorio de Estructura Molecular & Visualización 3D](#ap-3-laboratorio-de-estructura-molecular) | Rango IV–V / Electivos CADD | 6–8 h | IV+ | `[ ]` Pendiente |
| AP-4 | [Conector Genotipo↔Fenotipo para Bull.Tech](#ap-4-conector-genotipofenotipo-para-bulltech) | Rango V / MVP | 8–10 h | V | `[ ]` Pendiente |
| AP-5 | [Simulacro de Entrevista Científica con Artefactos](#ap-5-simulacro-de-entrevista-científica) | Rango V (El Dragón) | 8–10 h | V | `[ ]` Pendiente |

---

## 🔑 Acceso a Claude Science

- **URL:** [claude.com/science](https://claude.com/science) (requiere cuenta Pro activa)
- **Plataforma:** App de escritorio para macOS/Linux, o interfaz web
- **Autenticación:** Misma cuenta Pro de Anthropic (`cjalcivar@gmail.com`)

---

## AP-1: Literature Mining & Revisión Sistemática

**Cuándo:** Inmediato (post `R2-BOSS-01`)
**Refuerza:** `R2-XUB-008` (SnpEff), `R2-XUB-010` (DESeq2), interpretación biológica general

### Objetivo
Usar los conectores de PubMed, bioRxiv y ClinicalTrials.gov de Claude Science para contextualizar biológicamente los resultados de variant calling y expresión diferencial ya obtenidos en Rango II.

### Tarea Concreta
1. Tomar el archivo `high_impact_table.tsv` (output de SnpSift del ejercicio `R2-XUB-008`)
2. Consultar en Claude Science: *"De las variantes HIGH impact en genes de E. coli K-12, ¿cuáles tienen literatura publicada sobre resistencia a antibióticos o fitness bacteriano?"*
3. Tomar los DEGs del análisis DESeq2 (`thrA`, `thrB` sobreexpresados; `thrC`, `yaaX` reprimidos)
4. Consultar: *"¿Qué papel juega el operón treonina (thrLABC) en la adaptación metabólica de E. coli bajo estrés nutricional? Resume la evidencia con PMIDs verificables."*

### Entregable
`AP-1_Literature_Mining/variant_impact_review.md` — Mini-review con citas verificadas y artefactos auditables.

### Valor de Empleabilidad
> Los reclutadores de biotech valoran *interpretation over execution*. Demostrar que no solo corres pipelines sino que **interpretas biológicamente** los resultados es lo que separa a un junior sólido de un operador de scripts.

---

## AP-2: Deep VCF Annotation con Bases Científicas

**Cuándo:** Semana 10–11 (inicio Rango III)
**Refuerza:** `R2-XUB-006` (GATK), `R2-XUB-007` (bcftools), `R2-XUB-008` (SnpEff) + Electivo `R5-STR-001`

### Objetivo
Cruzar el VCF filtrado contra ClinVar, gnomAD, OMIM, PharmGKB y CPIC usando los 60+ conectores de Claude Science.

### Tarea Concreta
1. Descargar el VCF de control público HG002 (GIAB/NIST) ya planificado en la Hoja de Ruta ADN
2. Filtrar variantes en genes farmacogenómicos: `CYP2D6`, `CYP2C19`, `CYP3A4`, `MTHFR`, `COMT`
3. Generar reporte estilo clínico-educativo con: variantes identificadas, frecuencias gnomAD, clasificación ClinVar, guías CPIC y predicción de metabolizador

### Entregable
`AP-2_VCF_Deep_Annotation/pharmacogenomic_report_HG002.md`

### Conexión Directa
Alimenta la Capa 1 (Genotipo) de la [Hoja de Ruta ADN Personal](../05_Aprendizaje/Bioinformatica/HOJA_DE_RUTA_ADN_PERSONAL_Y_MOTOR_BIOMARCADORES.md).

### Conectores Clave de Claude Science Utilizados
`ClinVar` · `gnomAD` · `dbSNP` · `PharmGKB` · `CPIC` · `UniProt` · `PubMed`

---

## AP-3: Laboratorio de Estructura Molecular

**Cuándo:** Rango IV–V o al activar Electivos CADD (`R5-STR-002`, `R5-STR-003`)
**Refuerza:** DiffDock/Boltz-2, OpenMM/GROMACS, Capa 3 del Motor Integrado

### Objetivo
Visualizar y analizar el impacto estructural 3D de variantes farmacogenómicas usando el renderizador molecular nativo de Claude Science y la integración con NVIDIA BioNeMo (Boltz-2, OpenFold3).

### Tarea Concreta
1. Modelar la estructura de MTHFR wild-type vs. mutante C677T
2. Comparar la cavidad catalítica con superposición estructural
3. Calcular RMSD/RMSF entre conformaciones
4. Evaluar el impacto en la afinidad por el sustrato (5,10-metileno-THF)

### Entregable
`AP-3_Structural_Biology/MTHFR_C677T_analysis/` con modelos PDB, capturas 3D y análisis cuantitativo.

### Conectores Clave
`PDB/RCSB` · `AlphaFold DB` · `NVIDIA BioNeMo` · `InterPro` · `UniProt`

---

## AP-4: Conector Genotipo↔Fenotipo para Bull.Tech

**Cuándo:** Rango V (Semanas 20–25) o en paralelo con MVP Sprint 1
**Refuerza:** El Puente Arquitectónico empleoBio ↔ Bull.Tech

### Objetivo
Prototipar la lógica del Optimizador Pleiotrópico: dado un VCF + panel de biomarcadores sanguíneos, generar recomendaciones con explicabilidad causal (XAI).

### Tarea Concreta
Caso de estudio completo:
- **Input Genotipo:** MTHFR C677T (TT), CYP2D6*4 (metabolizador intermedio)
- **Input Fenotipo:** Homocisteína 18 µmol/L, HOMA-IR 2.8, hs-CRP 3.2 mg/L
- **Output esperado:** Grafo causal de vías afectadas (metilación → homocisteína → mTOR/AMPK) + intervenciones basadas en evidencia con nivel CPIC + explicación mecanística al paciente

### Entregable
`AP-4_Genotype_Phenotype/optimizer_prototype/` — Prototipo del motor con artefactos auditables.

### Conectores Clave
`ClinVar` · `PharmGKB` · `CPIC` · `Reactome` · `Gene Ontology` · `HMDB` · `ChEBI` · `Open Targets` · `PubMed`

---

## AP-5: Simulacro de Entrevista Científica

**Cuándo:** Rango V (`R5-ALL-006` Pitch 60s + `R5-BOSS-01` El Dragón)
**Refuerza:** Empleabilidad directa y capacidad de defensa técnica

### Objetivo
Preparar un caso de estudio end-to-end en Claude Science y presentarlo como take-home assignment de entrevista técnica.

### Tarea Concreta
*"Dado este dataset de scRNA-seq de tumor, identifique subpoblaciones celulares, marcadores diferenciales y posibles targets terapéuticos. Entregue código reproducible y un reporte narrativo con trazabilidad completa."*

### Entregable
`AP-5_Interview_Case_Study/scrnaseq_case/` con:
- Pipeline Nextflow reproducible
- Jupyter notebook con análisis Scanpy
- Reporte narrativo con citas verificadas
- Artefacto auditable de Claude Science con toda la trazabilidad

### Valor de Empleabilidad
> **Diferenciador máximo.** Ningún otro junior en el mercado llega a la entrevista con un caso resuelto end-to-end con trazabilidad completa, reproducibilidad 1-click y análisis biológico profundo respaldado por 60+ bases de datos científicas.

---

## 📊 Conectores de Claude Science Relevantes para empleoBio

| Categoría | Conectores | Apéndices |
|:---|:---|:---|
| **Variantes & Genética** | ClinVar, gnomAD, dbSNP, GWAS Catalog, ClinGen, CIViC | AP-1, AP-2, AP-4 |
| **Farmacogenómica** | PharmGKB, CPIC, Open Targets, ChEMBL | AP-2, AP-4 |
| **Proteínas & Estructura** | UniProt, PDB/RCSB, AlphaFold DB, InterPro, STRING | AP-3 |
| **Expresión & Regulación** | GEO, GTEx, ENCODE, Human Protein Atlas | AP-1, AP-5 |
| **Rutas Metabólicas** | Reactome, Gene Ontology, KEGG, ChEBI, Rhea | AP-4 |
| **Literatura** | PubMed, Europe PMC, bioRxiv, medRxiv, OpenAlex | AP-1, AP-2 |
| **Cómputo** | NVIDIA BioNeMo (Boltz-2), Modal, Slurm/SSH | AP-3 |
| **Oncología** | cBioPortal, DepMap, ClinicalTrials.gov | AP-5 |

---

## 📏 Reglas Operativas

1. **Claude Science amplifica, no reemplaza.** La Campaña sigue siendo la línea troncal.
2. **Cada apéndice genera un entregable auditable** para el portafolio de GitHub.
3. **Las ~30h extra se distribuyen sobre los mismos ejercicios** que ya vas a hacer — son capas de profundidad, no trabajo adicional.
4. **Christian escribe a mano.** Claude Science es el workbench de exploración; el código final se transcribe manualmente según AGENTS.md §2.
5. **Toda afirmación científica requiere PMID/DOI verificable.** El Reviewer Agent de Claude Science audita citas, pero Christian verifica manualmente al menos 3 por sesión.

---

*Documento vivo. Se actualiza al cerrar cada apéndice.*
