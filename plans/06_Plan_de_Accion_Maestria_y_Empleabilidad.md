# 🗺️ 06 — Plan de Acción Secuencial, Delta de Habilidades y Estrategia Irrefutable de Empleabilidad

> [!NOTE]
> **Parte 6 de 7 de la Suite [`plans/`](./README.md).**  
> Baja toda la arquitectura anterior a un **plan ejecutable fase por fase** conectado directamente desde tu posición real de hoy (**Rango II, Semana 9, 137.5 h, previo a `R2-BOSS-01`**), integrando las habilidades **fuera del `PLAN_MAESTRO.md` original**, la **Prueba de Trabajo Asimétrica** para entrar a trabajar aunque no cumplas el 100% del perfil, y una cadencia semanal sostenible que proteja tu entusiasmo.

---

## 📑 Tabla de Contenidos
- [1. Dónde Estás Hoy vs. Hacia Dónde Vas (Mapa de Convergencia)](#1-dónde-estás-hoy-vs-hacia-dónde-vas-mapa-de-convergencia)
- [2. El Delta Exacto de Habilidades (Dentro vs. Fuera de `empleoBio`)](#2-el-delta-exacto-de-habilidades-dentro-vs-fuera-de-empleobio)
- [3. Roadmap Ejecutable en 5 Fases (Fase 0 a Fase 4)](#3-roadmap-ejecutable-en-5-fases-fase-0-a-fase-4)
- [4. Prueba de Trabajo Asimétrica: Cómo Entrar a Trabajar sin Cumplir el 100% del Perfil](#4-prueba-de-trabajo-asimétrica-cómo-entrar-a-trabajar-sin-cumplir-el-100-del-perfil)
- [5. Cadencia Semanal Sostenible y Operación a Doble Velocidad (Anti-Burnout)](#5-cadencia-semanal-sostenible-y-operación-a-doble-velocidad-anti-burnout)
- [6. Checklist Maestro de Hitos Verificables](#6-checklist-maestro-de-hitos-verificables)

---

## 📍 1. Dónde Estás Hoy vs. Hacia Dónde Vas (Mapa de Convergencia)

- **Punto de partida medido (actualizado 2026-12-04):** Rango III (`Arquitecto de Flujos`), **1500 XP**, **149.5 h acumuladas**, `seq_stats` (P1) cerrado, pipeline NGS completado en *E. coli* + **`R2-BOSS-01` derrotado ✅ (2026-12-03)**; siguiente unidad: `nf-core` Slack (1h) → **`R3-XUB-001` (Primer Nextflow DSL2)**. En paralelo, `bull.tech` (`laboratorio.bio`) tiene su versión comercial v1 madura y sellada (`BETA-0..6`, `G1..G12`, `V0..V8`).
- **Doble horizonte simultáneo (sin que uno destruya al otro):**
  1. **Horizonte Corto (Meses 1–4 — Liquidez y Credenciales):** Cerrar `Rango II` + `Rango III` (`Nextflow + Docker + CI/CD + PharmCAT` validado contra `GIAB/GeT-RM`) + abrir postulaciones activas a puestos remotos de **Bioinformático Junior / Bioinformatics Software Engineer** (USD 2,000–3,500/mes) mientras construyes `biocore-etl`.
  2. **Horizonte Medio-Largo (Meses 5–15 — Perfil Mid/Senior Híbrido + Ecosistema `laboratorio.bio`):** Dominar `Cloud AWS + scRNA-seq + R/Bioconductor + Ontologías Clínicas (LOINC/RxNorm/FHIR/ChEMBL/CPIC) + Servidor Rocky Linux`, aspirando a roles de **Clinical Bioinformatics / Pharmacogenomics / Biomedical Data Engineer** (USD 4,000–8,000+/mes camino a USD 10k+) y desplegando tu **Nodo Puente de Gremios** + tu propio análisis `30x WGS`.

---

## 🧭 2. El Delta Exacto de Habilidades (Dentro vs. Fuera de `empleoBio`)

Tu [`../PLAN_MAESTRO.md`](../PLAN_MAESTRO.md) cubre el corazón de un Bioinformático clásico. Esta tabla integra **el delta externo exacto** que te abre las puertas a farma, medicina de precisión, informática clínica y PhDs:

| Bloque de Competencia | Ya cubierto en `empleoBio` (`PLAN_MAESTRO.md`) | Delta NUEVO a incorporar (fuera del plan original) | En qué fase se domina |
|---|---|---|---|
| **Genómica & Farmacogenómica** | `FastQC`, `fastp`, `BWA`, `STAR`, `samtools`, `GATK HaplotypeCaller`, `bcftools`, `SnpEff`, `Salmon`, `DESeq2`. | **`PharmCAT`**, **`Cyrius`/`Aldy`** (variación de copias `CYP2D6`), tablas **`CPIC`/`PharmVar`**, validación contra **`GIAB`/`GeT-RM`**, frecuencias **`1000 Genomes PEL/CLM`** y transferibilidad de **`PRS`**. | Fase 0 y Fase 1 |
| **Ontologías e Interoperabilidad Clínica** | *(No cubierto en el plan original)* | **`LOINC`**, **`UCUM`** (conversión rigurosa de unidades), **`RxNorm` + `ATC` + `CIMA`**, **`SNOMED CT`**, **`HL7 FHIR R4`** (`Observation`, `MedicationStatement`, `DiagnosticReport`, `Genomics Reporting`). | Fase 1 y Fase 2 |
| **Ingeniería de Datos Biomédicos** | `Python`, `pandas`, `Biopython`, `SQL` básico. | **`DuckDB` + `Apache Parquet` + `Polars` + `Pandera`** + **`Biolink Model`** (compilación de Knowledge Graph reproducible con provenance) + **`OpenFDA`/`DailyMed`/`ChEMBL`/`Open Targets`/`Reactome`/`LiverTox`/`LOTUS`**. | Fase 1 |
| **Pipelines, Contenedores y Servidores** | `Nextflow DSL2`, `Docker`, `Apptainer`, `SLURM`, `GitHub Actions`, `AWS S3/Batch`, `Seqera Platform`. | **`PostgreSQL 17` en Docker + `RLS`**, **`Redis`/`Arq`** (colas asíncronas), **`ZFS RAID1` + `NUT` + `restic/GPG`**, **`Cloudflare Tunnels` + `Tailscale`**, **`Prometheus`/`Grafana`**, **`Terraform`** básico. | Fase 0, 2 y 3 |
| **Clínica, Seguridad y Regulación** | `R4-CLIN-001` (anonimización `HIPAA`/`GDPR`), `LUKS`/`GPG`. | Principios de **Non-Device CDSS vs. SaMD (`IEC 62304`)**, algoritmo de **fenoconversión `CYP`**, carga **`QTc`**, *washout* farmacocinético por vida media, escalas **`PHQ-9`/`GAD-7`/`MDQ`/`ISI`**, escalas de evidencia **`GRADE`/`CPIC`**, curación por pares tipo **`CIViC`**. | Fase 2 y Fase 3 |
| **Multi-ómica, Estadística y ML** | `Scanpy` (`scRNA-seq`), `R/Bioconductor` (`ComplexHeatmap`, `clusterProfiler`), `scikit-learn` (`ROC/AUC` sin fuga de datos). | Calibración estadística de biomarcadores sanguíneos, manejo de cofactores y evaluación crítica de vanguardias (`ApoB`/`Lp(a)`/`VO2max`/`p-tau217` vs. humo comercial). | Fase 3 y Fase 4 |

---

## 🗓️ 3. Roadmap Ejecutable en 5 Fases (Fase 0 a Fase 4)

Cada fase tiene un **entregable concreto que puedes enseñar a un empleador el mismo día que la terminas** (cero fases "solo teoría"):

### Fase 0 — Cierre del Cimiento Contratable y Primer Motor Genómico (`Semanas 9–14`)
- **Foco principal (`empleoBio` Rangos II–III):**
  1. Derrotar **`R2-BOSS-01` (☠ Los Datos Malditos)** y cerrar formalmente Rango II.
  2. Completar Rango III (**Nextflow DSL2 + Docker + Apptainer + SLURM + GitHub Actions CI + PR en `nf-core`**).
  3. **Giro estratégico de alto ROI en tu Proyecto P3 (`ngs-nextflow` / `biocore-pgx`):** en vez de dejarlo solo en *E. coli*, añade un subworkflow / perfil humano en `GRCh38` que tome **`GIAB NA12878 / HG002`**, corra **`PharmCAT`** (documentando y probando la rama `Cyrius` para `CYP2D6`) y ejecute un test automatizado de concordancia contra la verdad **`GeT-RM`**.
- **Hito de salida:** Primer repositorio de portafolio bioinformático de nivel clínica/industria en verde en GitHub Actions + **inicio de postulaciones activas a vacantes junior remotas** (en paralelo con Fase 1).

### Fase 1 — El Compilador de Conocimiento Biomédico (`biocore-etl`, Anillo 2 · `Meses 4–6`)
- **Foco principal (Reemplazar la curación artesanal + rescatar Interlab):**
  1. Crear el repositorio limpio en inglés **`biocore-etl`** (escrito 100% a mano en Python modular, `Polars`, `DuckDB`, `Parquet`, `Pydantic`, `pytest`).
  2. Construir **5 conectores ETL reproducibles y cacheados** (siguiendo el patrón de `tools/farmacos_es_en/construir.py`):
     - `loinc_ucum`: normaliza tus **851 pruebas de Interlab** ([`02_Ontologia_Multimodal_y_Expansion_KB.md`](./02_Ontologia_Multimodal_y_Expansion_KB.md)) en sus 4 cubetas (`modifiable_target`, `therapeutic_drug_monitoring`, `hard_stop_context`, `parametric_panel`) + códigos `LOINC` de escalas psicométricas (`PHQ-9`, `GAD-7`, `MDQ`, `ISI`).
     - `rxnorm_openfda_cima`: catálogo real de fármacos ES/EN + alertas regulatorias y contraindicaciones oficiales.
     - `chembl_reactome`: afinidades cuantitativas ($K_i$/$IC_{50}$) y vías moleculares canónicas `Reactome` (resolviendo las 1,651 vías sin normalizar).
     - `cpic_clinvar`: tablas oficiales `CPIC 1A/1B/2A` + lista `ACMG SF` accionable.
     - `livertox_lotus`: hepatotoxicidad real (`LiverTox`) + fitoquímica/alcaloides con `InChIKey`/`SMILES` (`LOTUS`/`COCONUT`).
  3. Generar artefacto inmutable `biocore_kb_v0.1.duckdb` + `build_manifest.json` + reporte automático de cobertura.
- **Hito de salida:** Segundo repositorio estrella en GitHub que demuestra ingeniería de datos biomédicos de nivel Mid/Senior ante PhDs y equipos de farma/healthtech.

### Fase 2 — Los 5 Contratos Tipados y el Motor Clínico Determinista (`biocore-cds`, Anillo 2 · `Meses 6–8`)
- **Foco principal (Práctica deliberada en TDD con los 4 Pacientes Benchmark):**
  1. Programar a mano en **`biocore-cds`** los 5 contratos especificados en [`03_Contratos_Tipados_y_Motor_Clinico.md`](./03_Contratos_Tipados_y_Motor_Clinico.md): `ClinicalObservation`, `ExposureRecord`, `GenomicContext`, `EvidenceAssertion` y `IntegratedReportContract`.
  2. Implementar con TDD estricto (`Red-Green-Refactor`) los **4 algoritmos puros**:
     - Fenoconversión `Gen × Fármaco × Nutracéutico/Botánico`.
     - Carga acumulada `QTc` + cálculo de lavado (*washout*) por $5 \times t_{1/2}$.
     - Descarte somático estructurado para psicólogos y psiquiatras.
     - Selector fenotipo-primero + motor de recomendación de siguiente capa (*Value-of-Information*).
  3. Validar todo el motor de punta a punta contra el **Banco de 4 Pacientes Benchmark** (`GIAB/GeT-RM`, `Personal Genome Project`, `1000 Genomes PEL/CLM`, `Gemelo Digital Sintético`).
  4. **En paralelo (`empleoBio` Rango IV):** completar `AWS S3/Batch + IAM + scRNA-seq (Scanpy) + R4-CLIN-001 (anonimización HIPAA/GDPR)` y desplegar `biocore-pgx` en `AWS Batch` Spot con benchmark real de tiempo y costo.
- **Hito de salida:** Motor clínico determinista probado, cero caja negra, listo para integrarse detrás de una feature flag **y** para procesar tu propia secuenciación personal `30x WGS`.

### Fase 3 — Proyección Dual en `laboratorio.bio`, Servidor Propio y Comunidad Universitaria (`Meses 8–12`)
- **Foco principal (Convertir `laboratorio.bio` en Nodo Puente real sin perder el alma):**
  1. **En `bull.tech` (`laboratorio.bio`):**
     - Integrar `biocore-cds` detrás de `runtime_flag` (consumiendo solo JSON/`FHIR` limpio + `GenomicContext` de ~20 KB cifrado).
     - Añadir subtítulos funcionales a los roles (*Alquimista*, *Sanador*, *Erudito*, *Practicante*) y crear el nuevo reporte **Brief Clínico Austero de 2 páginas** para médicos y psicólogos (sin romper los 17 PDFs sellados existentes).
     - Lanzar el piloto de **Curación Universitaria por Pares** (estilo `CIViC`/`PharmGKB`) con un primer grupo de estudiantes/docentes sobre fitoterapia/etnofarmacología verificada por `PubMed`/`LiverTox`.
  2. **En Infraestructura:**
     - Migrar producción web fuera de `Render Free` a un servidor sin *cold-start* + `PostgreSQL 17` unificado + colas `Redis/Arq`.
     - Montar el **Servidor Rocky Linux 9** (propio o financiado como proyecto de tesis universitaria según [`../01_Estrategia/10_Propuesta_Servidor_Universitario_y_Estrategia_Tesis.md`](../01_Estrategia/10_Propuesta_Servidor_Universitario_y_Estrategia_Tesis.md)) con `ZFS RAID1`, `SLURM`, `Tailscale`, `Cloudflare Tunnels` y backups `restic/GPG`.
  3. **Uso Personal:** hacerte tu propia **`30x WGS`** (siguiendo el checklist 2026 de [`04_Genomica_Personal_Benchmarks_y_Vanguardias.md`](./04_Genomica_Personal_Benchmarks_y_Vanguardias.md)), descargar y cifrar tus crudos localmente, y correr **tu propio pipeline ya validado** sobre tu genoma + tus exámenes de Interlab + `ECG`.
- **Hito de salida:** Ecosistema vivo operando como puente B2B/B2C/C2C + primer grupo de usuarios profesionales (psicólogos/médicos/estudiantes) + tu propio mapa molecular personal en operación.

### Fase 4 — Multi-ómica, Tesis de Alto Impacto y Escala Senior (`Meses 12–18`)
- **Foco principal (`empleoBio` Rango V + Diferenciales + Carrera Senior):**
  1. Cerrar Rango V (`R/Bioconductor`, `ComplexHeatmap`, `clusterProfiler`, `P5 blood-biomarker-dx` con ML validado sin fuga de datos + `🐉 EL DRAGÓN` en inglés).
  2. Fundir tu proyecto de titulación universitaria con el **Servidor Híbrido + Plataforma Computacional Biomédica (`biocore-pgx` + `biocore-etl`)**, dejando métricas públicas de ahorro y precisión.
  3. Explorar el **Anexo C** (`RDKit`, `Boltz-2`/`DiffDock`, `OpenMM`) estrictamente como carril de **I+D, publicación o educación visual en `GenoTech`** (nunca como clínica directa).

---

## 🧲 4. Prueba de Trabajo Asimétrica: Cómo Entrar a Trabajar sin Cumplir el 100% del Perfil

Los equipos serios (PhDs, Staff Engineers, directores de bioinformática) saben que nadie cumple el 100% de una oferta laboral. Lo que los hace contratarte rápido es ver **3 pruebas de trabajo que un candidato promedio no puede fingir**:

### Activo 1 — El Repo Reproducible con Verdad Clínica (`biocore-pgx`)
- Un extraño lo clona y con un solo comando (`nextflow run main.nf -profile docker,test`) reproduce los diplotipos `CPIC` de `NA12878/HG002` y pasa el test de concordancia contra **`GeT-RM`**.
- El `README.md` (100% en inglés) incluye diagrama de arquitectura, explicación del problema `CYP2D6`/`CYP2D7`, análisis de frecuencias en cohortes latinoamericanas (`PEL`/`CLM`) y tabla de benchmarking (CPU, RAM, tiempo y costo USD en `AWS Batch`).

### Activo 2 — El Compilador de Conocimiento Biomédico (`biocore-etl` + `biocore-cds`)
- Demuestra que dominas **ontologías reales de la industria** (`LOINC`, `UCUM`, `RxNorm`, `OpenFDA`, `ChEMBL`, `CPIC`, `LiverTox`, `HL7 FHIR`) y arquitectura moderna de datos (`DuckDB`, `Parquet`, `Pydantic`, `pytest` con pruebas diferenciales y controles negativos).
- **Por qué convence a un PhD:** prueba que no trabajas con "prompts mágicos" ni datos sucios, sino con trazabilidad, provenance y grados de evidencia explícitos.

### Activo 3 — El *System Design Case Study* de `laboratorio.bio` (2 páginas EN/ES)
- En vez de enseñar solo capturas de pantalla de la app, publicas un documento técnico de arquitectura de sistemas explicando:
  - Cómo resolviste la normalización de 930 aliases de laboratorio, un grafo génico de 1,210 nodos, un motor de interacciones `CYP450`/Fase II y un optimizador Set-Cover en producción real (FastAPI + Flutter + PostgreSQL + CI/CD).
  - **Tus decisiones críticas anti-humo:** por qué rechazaste `IgG` alimentaria, por qué separaste `route_reach` entre oral/tópico/aroma, por qué el genotipo no dispara suplementos sin fenotipo (`ACMG`), y por qué separaste la gamificación de comunidad del *Brief Clínico* auditable.
- **Efecto en entrevista:** te posiciona automáticamente como **"arquitecto con criterio científico que ya llevó software complejo a producción"**, muy por encima de un recién graduado estándar.

---

## 🔋 5. Cadencia Semanal Sostenible y Operación a Doble Velocidad (Anti-Burnout)

Tu realidad operativa exige **velocidad de mercado sin sacrificar maestría personal**. Por eso la ejecución corre a **Doble Velocidad**:
1. **Carril Producto Público (`bull.tech` — Velocidad Agéntica Gobernada):** No escribes a mano 15,000 líneas de infraestructura y conectores ETL; **diriges y auditas** los **18 Work Packages atomizados (`WP-M01` a `WP-M18`)** de [`ejecucion_bulltech/README.md`](./ejecucion_bulltech/README.md). Cada `WP` exige TDD, prueba de rojo, fuentes oficiales y trazabilidad `D-NNN`, demostrando rigor arquitectónico irreplicable ante PhDs, universidad y reclutadores.
2. **Carril Maestría y Entrevistas (`empleoBio` — Práctica Manual Deliberada):** En tus bloques de estudio tecleas a mano tus ejercicios troncales (`R2-BOSS-01` → Rango III `Nextflow/Docker/PharmCAT` → Rango IV–V) y replicarás a mano los algoritmos clave (fenoconversión, parser `PharmCAT`, consultas `DuckDB`) para responder cualquier *live coding* o entrevista técnica sin depender de un agente.

Aplica la regla **70 / 20 / 10** sobre tus ~15–18 horas semanales productivas (ajustable según tu ritmo):

- **70% (~11–12 h/sem) — Avance Core Combinado:**
  - *Bloques de estudio manual (`empleoBio`):* avanzar linealmente en `R2-BOSS-01` → Rango III (`Nextflow + Docker + PharmCAT`).
  - *Ventanas de orquestación agéntica (`bull.tech`):* lanzar y auditar **1 a 2 Work Packages por semana** de [`ejecucion_bulltech/`](./ejecucion_bulltech/README.md) siguiendo estrictamente el orden del DAG (`OLA 1` → `OLA 2` → `OLA 3` → `OLA 4` → `OLA 5`).
- **20% (~3–4 h/sem) — Auditoría Crítica y Asimilación Técnica:**
  - Leer el `git diff` y los tests de cada `WP` que completaron tus agentes en `bull.tech`, entender cada fórmula/fuente (`CPIC`, `LOINC`, `RxNorm`, `QTc`, *washout*) y registrar tus notas de aprendizaje en `empleoBio`.
- **10% (~1.5–2 h/sem) — Lectura de Vanguardia, BioSocial y Salud Personal:**
  - Leer 1 guía `CPIC` o paper real (`PubMed`), participar en `nf-core Slack`/`Biocord`/`r/bioinformatics` en inglés, y aplicar en tu propia vida los pilares Nivel S (entrenamiento Zona 2/fuerza, sueño/luz, seguimiento de tus exámenes).

---

## ✅ 6. Checklist Maestro de Hitos Verificables

Usa esta lista como tablero de control trimestral (sin marcar nada sin evidencia observable en Git o logs):

- [x] **Hito 0 (`empleoBio` Rango II):** `R2-BOSS-01` completado y registrado en [`../PLAN_MAESTRO.md`](../PLAN_MAESTRO.md) (2026-12-03).
- [ ] **Hito 1 (`biocore-pgx` / Rango III):** Pipeline `Nextflow DSL2 + Docker + CI verde` corriendo `GIAB NA12878/HG002` + `PharmCAT` con test automatizado contra verdad **`GeT-RM`** + PR abierto/aceptado en `nf-core`.
- [ ] **Hito 2 (Postulación Activa v1):** CV en inglés actualizado + GitHub Profile README + 10–15 postulaciones semanales a vacantes bioinformáticas remotas.
- [ ] **Hito 3 (`biocore-etl` v0.1):** Compilador `Python + DuckDB + Parquet` integrando `LOINC` (rescate de Interlab 851) + `RxNorm/OpenFDA/CIMA` + `CPIC` + `ChEMBL` + `LiverTox` con `build_manifest.json` auditable.
- [ ] **Hito 4 (`biocore-cds` v0.1):** Los 5 contratos tipados (`Pydantic v2`) y los 4 algoritmos deterministas (fenoconversión, `QTc`/washout, descarte somático para psicólogos, fenotipo-primero) pasando al 100% en `pytest` sobre los **4 Pacientes Benchmark**.
- [ ] **Hito 5 (Cloud + Case Study):** `biocore-pgx` desplegado en `AWS Batch` Spot (`Rango IV`) con benchmark real de costo/tiempo + *System Design Case Study* de `laboratorio.bio` publicado en inglés.
- [ ] **Hito 6 (Infraestructura + Puente `laboratorio.bio`):** `laboratorio.bio` migrado de `Render Free` a servidor siempre encendido + feature flag con `biocore-cds` + plantilla *Brief Clínico 2 páginas* + piloto de curación universitaria por pares.
- [ ] **Hito 7 (Genoma Personal `30x WGS` + Servidor Rocky Linux 9):** Tu propia `30x WGS` respaldada en almacenamiento cifrado local (`LUKS`/`GPG`), procesada 100% offline con tu propio pipeline validado, y propuesta de servidor/tesis encaminada.

[⬆️ Volver al inicio](#-tabla-de-contenidos)
