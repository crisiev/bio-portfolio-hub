# 🧬 02 — Ontología Multimodal, Rescate de Interlab y Compilador ETL de Base de Conocimiento

> [!NOTE]
> **Parte 2 de 7 de la Suite [`plans/`](./README.md).**  
> Resuelve tus dos grandes preguntas de datos: **(1)** qué pasó con el respaldo de **851 pruebas de Interlab** y cómo modelar las **7 familias de exámenes fuera de sangre**, y **(2)** cómo ampliar tu Base de Conocimiento (KB) hacia la farmacología real, toxicología y etnofarmacología rigurosa usando un **Compilador ETL determinista** en lugar de editar JSONs gigantes a mano.

---

## 📑 Tabla de Contenidos
- [1. Auditoría Empírica del Respaldo de Interlab (851 Pruebas)](#1-auditoría-empírica-del-respaldo-de-interlab-851-pruebas)
- [2. Las 7 Familias de Exámenes No-Sanguíneos (Mapa Integral)](#2-las-7-familias-de-exámenes-no-sanguíneos-mapa-integral)
- [3. Fin del JSON Artesanal: Arquitectura del Compilador Biomédico (`biocore-etl`)](#3-fin-del-json-artesanal-arquitectura-del-compilador-biomédico-biocore-etl)
- [4. Mapa de Fuentes Primarias Abiertas (Cero Costo de Licencia para Practicar)](#4-mapa-de-fuentes-primarias-abiertas-cero-costo-de-licencia-para-practicar)
- [5. Armonización con los Esquemas Reales Actuales de `bull.tech`](#5-armonización-con-los-esquemas-reales-actuales-de-bulltech)
- [6. Política de Etnofarmacología y Medicina Ancestral (Lecciones de `Hampiwasi`)](#6-política-de-etnofarmacología-y-medicina-ancestral-lecciones-de-hampiwasi)

---

## 🧪 1. Auditoría Empírica del Respaldo de Interlab (851 Pruebas)

Tus archivos originales de Interlab están intactos en `bull.tech`:
- `bull.tech/_archivacion/_pivote_biomarcadores/data/interlab_catalogo_851.json` (y `.csv`) — **851 exámenes con categoría, código y precio**.
- `bull.tech/_estudio_personal_enteogenos_y_laboratorio/interlab_complete_catalog_937.json` — scrape posterior del cotizador web.
- `bull.tech/backend/app/data/seed/biomarkers/biomarker_registry.json` — **155 biomarcadores registrados** actualmente (930 aliases en `biomarker_aliases.py`).
- `bull.tech/tools/biomarker_conformance/gap_ledger.json` — registró **74 de los 851** resueltos automáticamente en julio de 2026.

### 1.1 Clasificación de las 851 pruebas en 4 cubetas arquitectónicas

El error que debes evitar es intentar meter los 851 exámenes como "targets para recomendar suplementos". En informática clínica real, las pruebas de laboratorio cumplen **cuatro roles distintos**:

| Cubeta | Categorías reales medidas en `interlab_catalogo_851.json` | Conteo aprox. | Cómo se modela correctamente en la nueva ontología |
|---|---|---|---|
| **A. Modificables y Metabólicos (Core Actual + Vanguardia)** | `BIOQUÍMICA` (25), `ENDÓCRINOS` (49), `ELECTROLITOS, MINERALES Y GASES` (29), `HEMATOLOGÍA` (28), `ENZIMAS` (15), `PERFIL DIABETES` (10), `ORINA 24H` (28), `ORINA OCASIONAL` (22), `HECES` (27), `CORTISOL-ACTH` (6), `TOG` (5), `PRUEBAS DINÁMICAS` (11). | ~255 | Mapeo directo a **`LOINC` + `UCUM`** + `biomarker_tier` (`vanguardia`, `vigente`, `deprecado`, `enganoso_solo`) + `requires_companion`. |
| **B. Monitoreo de Fármacos y Toxicología (ORO FALTANTE)** | `FARMACOS Y DROGAS` (15: niveles terapéuticos de litio, ácido valproico, carbamazepina, digoxina, etc.) + `DROGAS Y TÓXICOS EN ORINA` (11). | 26 | **Prioridad alta de rescate.** Se enlazan por `RxNorm` al fármaco correspondiente para validar ventana terapéutica, toxicidad y lavado (*washout*) real. |
| **C. Contexto Clínico Duro y *Hard Stops* (ORO FALTANTE)** | `E. INFECCIOSAS: SEROLOGÍA Y PCR` (67), `AUTOINMUNIDAD` (16), `HEPATITIS AUTOINMUNES / VASCULITIS` (13), `MARCADORES TUMORALES` (14), `COAGULACIÓN y RIESGO TROMBÓTICO` (29), `ANTIFOSFOLÍPIDOS` (8), `PERFIL CARDÍACO` (6: troponina hs, NT-proBNP), `PERFIL NEUROLÓGICO / MIASTENIA` (9), `CELÍACA` (5), `GENÉTICA` (13), `HEMATOLOGÍA MOLECULAR` (3), `CITOMETRÍA DE FLUJO` (6), `CULTIVOS / MALDI-TOF / FILM ARRAY` (47). | ~236 | **NO son dianas nutracéuticas.** Entran como `clinical_context_flags` y **`hard_stops`**: el sistema los reconoce, entiende su fisiopatología, frena intervenciones contraindicadas (ej. inmunoestimulantes en autoinmunidad, anticoagulantes botánicos en trombofilia/coagulopatía) y enruta al especialista exacto. |
| **D. Pruebas Parametrizadas / Paneles Repetitivos** | `ALERGIAS` individuales (frutas 16, insectos 15, cereales 13, legumbres 12, mariscos 11, animales 11, condimentos 8, hongos 6, bebidas 4, lácteos 4, medicamentos 4, carnes 3, huevos 3, ocupacionales 3, hierbas 2, etc.) + `LÍQUIDOS BIOLÓGICOS` (25) + `CITOLOGÍA` (8) + `OTROS` (102). | ~334 | **Nunca 150 fichas artesanales.** Se modelan con **esquemas parametrizados** (`ige_especifica(alergeno_snomed)`, `cultivo(sitio, organismo, cim)`, `citologia(sitio, bethesda_o_hallazgo)`). |

### 1.2 Deudas ya medidas en el registro actual de biomarcadores (`bull.tech`)
De `_compile_report.json` y `VEREDICTO_DB_MOLECULAR_INTERLAB_3VIAS.md` (que debes cerrar en la migración a `biocore-etl`):
- **15 stubs solo-alias sin rango completo:** `cistatina_c`, `microalbuminuria`, `ratio_albumina_creatinina`, `colina`, `coq10`, `omega3`, `vitamina_k2`, `zonulina`, `nac`, `glutamina`, `melatonina`, `boro`, `cromo`, `molibdeno`, `niacina`.
- **17 biomarcadores diferidos de `tiering` vanguardia/deprecado:** `troponina_hs`, `nt_probnp`, `p_tau217`, `gdf15`, `pcr_hs`, `cadenas_ligeras_libres`, `crd_componentes`, `ck_mb`, `mioglobina`, `tiempo_sangria`, `t3_total`, `t4_total`, `ldl_calculado`, `vitamina_d_1_25`, `igg_alimentos`, `cortisol_aleatorio`, `amilasa`.
- **Separación de alcance por vía (`route_reach` + `functional_targets`):** mantener estricto que lo oral (`systemic_serum`), lo tópico (`dermal_local`) y lo aromático (`limbic_autonomic`) jamás sobre-declaren impacto sobre analíticas séricas sin evidencia `select_transdermal`.

---

## 🩻 2. Las 7 Familias de Exámenes No-Sanguíneos (Mapa Integral)

Para que un profesional o usuario tenga una fotografía real de su biología, la sangre es solo 1 de 8 pilares. La regla arquitectónica es **ingestar hallazgos estructurados confirmados por el usuario o clínico (nunca interpretar imágenes DICOM ni ondas brutas como diagnóstico autónomo)**, usando un único modelo `ClinicalObservation` (ver [`03_Contratos_Tipados_y_Motor_Clinico.md`](./03_Contratos_Tipados_y_Motor_Clinico.md)):

| # | Familia de Estudio | Exámenes concretos de alto valor | Variables estructuradas que ingesta tu motor | TTL orientativo |
|---|---|---|---|---|
| **1** | **Imagenología estructural y vascular** | Ecografía abdominal · **Elastografía hepática (`FibroScan`)** · **Ecocardiograma transtorácico (`ETT`)** · **Score de Calcio Coronario (`CAC`)** · Eco-Doppler carotídeo · **`DEXA`** (hueso + composición) · `TC`/`TCAR` tórax · `RMN`. | Grado de esteatosis (0–III), rigidez hepática (kPa) y CAP (dB/m), fracción de eyección (`FEVI %`), puntaje Agatston (`CAC`), grosor íntima-media (mm), T-score óseo, grasa visceral, masa magra apendicular, etiquetas de hallazgos confirmados. | 12–36 meses (según hallazgo) |
| **2** | **Electrofisiología y hemodinámica** | **`ECG` 12 derivaciones** · Holter 24–72h · **`MAPA` 24h** (presión arterial ambulatoria) · `EEG` · **Polisomnografía**. | Intervalo **`QTc`** (Bazett y Fridericia en ms), PR, QRS, frecuencia y ritmo, presión arterial sistólica/diastólica media diurna/nocturna (patrón *dipper*), índice de apnea-hipopnea (`IAH`), nadir de saturación de oxígeno (`SpO2`). | `ECG QTc`: 6 meses (invalida si cambia fármaco `QT`); `PA`: 7–30 días |
| **3** | **Fisiología respiratoria y metabólica funcional** | **Espirometría + `DLCO`** · **Ergoespirometría (`CPET` / `VO2max`)** · Calorimetría indirecta · **Monitor Continuo de Glucosa (`CGM`)** · Fuerza de agarre (*grip strength*). | `FEV1`, `FVC`, relación `FEV1/FVC`, `DLCO %`, **`VO2max` (mL/kg/min)** y umbrales `VT1`/`VT2`, tasa metabólica basal (kcal), tiempo en rango (`TIR %`), glucosa media, desviación estándar/`CV %`, fuerza en kg. | `CGM`: 14–90 días; `VO2max`/Espirometría: 6–12 meses |
| **4** | **Endoscopía, patología y microbiología** | Endoscopía digestiva alta · Colonoscopía + biopsia · **Test de aliento (`SIBO` H2/CH4, ureasa *H. pylori*)** · Cultivos + antibiograma (`MALDI-TOF`/`CIM`). | Hallazgos codificados (`SNOMED`: *H. pylori*+, atrofia vellositaria, esofagitis, pólipos), picos de H2/CH4 (ppm), perfil de sensibilidad/resistencia antimicrobiana. | 6–36 meses (cultivos: días/semanas) |
| **5** | **Genómica y diagnóstico molecular** | **`30x WGS`** · Exoma (`WES`) · Paneles farmacogenómicos (`PGx`) · Paneles hereditarios (`ACMG`) · Biopsia líquida (`cfDNA`). | Diplotipos estrella `CPIC/PharmVar`, fenotipo metabolizador (`PM`/`IM`/`NM`/`RM`/`UM`), `activity_score`, variantes patogénicas `ClinVar`/`ACMG` (`HGVS`), `DP`/`GQ`, build (`GRCh38`). | **Vitalicio** (re-anotación anual de guías) |
| **6** | **Psicometría y neuropsicología validada** | **`PHQ-9`** (depresión) · **`GAD-7`** (ansiedad) · **`MDQ`** (cribado espectro bipolar) · **`ISI`** (insomnio) · **`AUDIT` / `DAST-10`** (sustancias) · **`PCL-5`** (trauma) · `ASRS` (TDAH) · `MoCA` (cognición). | Puntuación numérica total, subescala de severidad, ítem de bandera roja (ej. ítem 9 de `PHQ-9` para derivación inmediata), fecha y evolución longitudinal ($\Delta$). | 14–30 días |
| **7** | **Biometría continua (Wearables)** | Relojes/anillos clínicos o de consumo (Garmin, Apple Watch, Oura, Polar, banda pectoral). | Media móvil 14–30 días de `HRV` nocturna (ms), frecuencia cardíaca en reposo (lpm), duración y regularidad del sueño, minutos en Zona 2 / Zona 5. | Ventana móvil 7–30 días |

---

## ⚙️ 3. Fin del JSON Artesanal: Arquitectura del Compilador Biomédico (`biocore-etl`)

Ya creaste un precedente exacto de este patrón en `bull.tech/tools/farmacos_es_en/construir.py` (donde los nombres de fármacos no se editan a mano sino que se compilan deterministamente desde `RxNorm` + `CIMA AEMPS` unidos por `ATC`). **El salto de nivel es generalizar ese patrón a toda tu Base de Conocimiento.**

### Por qué este cambio transforma tu carrera y tu software
- **Resuelve de raíz las deudas de `bull.tech`:** hoy `gene_graph.py` reporta **1,651 vías moleculares en prosa sin normalizar**, **221 transportadores con `gene: null`** y **166 entradas de `cyp450_profile` sin grado de potencia**. Con un ETL sobre `Reactome`, `ChEMBL` y `CPIC`, esos huecos se reemplazan por tablas estructuradas, tipadas y auditables.
- **Formato de almacenamiento correcto:** El compilador produce artefactos versionados en **`Apache Parquet` + `DuckDB`** (consultas analíticas en milisegundos sobre millones de bioensayos) y exporta snapshots ligeros en JSON/SQLite para que el backend FastAPI los sirva sin cargar RAM innecesaria.
- **Modelo de Grafo Estándar (`Biolink Model`):** Todas las entidades y aristas siguen el esquema abierto del NIH Translator (`Gene`, `Protein`, `Pathway`, `ChemicalEntity`, `Biomarker`, `Phenotype`, `Disease`) con predicados tipados (`inhibits`, `induces`, `substrate_of`, `treats`, `contraindicated_for`, `associated_with`) + metadatos obligatorios (`evidence_level`, `quantitative_value`, `source_version`, `pmid_or_url`).

```mermaid
flowchart LR
    subgraph SRC["Fuentes Primarias Oficiales (Versionadas y Cacheables)"]
        S1["LOINC + UCUM<br/>(Exámenes y unidades)"]
        S2["RxNorm + ATC + CIMA<br/>(Fármacos ES/EN)"]
        S3["OpenFDA + DailyMed + FAERS<br/>(Etiquetas, contraindicaciones, alertas)"]
        S4["ChEMBL + Open Targets + Reactome<br/>(Ki/IC50 reales, dianas, vías canónicas)"]
        S5["CPIC + PharmGKB + PharmVar + ClinVar<br/>(Farmacogenómica y variantes ACMG)"]
        S6["LiverTox + LOTUS/COCONUT + PubMed<br/>(Toxicidad hepática y fitoquímica real)"]
    end

    subgraph ETL["biocore-etl (Python + Polars + DuckDB + Pandera)"]
        E1["Extract & Cache local (checksums)"]
        E2["Normalize IDs (InChIKey / RxCUI / HGNC / LOINC)"]
        E3["Validate Schema & Evidence Grade"]
        E1 --> E2 --> E3
    end

    subgraph OUT["Artefactos Compilados (Inmutables por Versión)"]
        O1["biocore_kb_vX.Y.duckdb / .parquet<br/>(Consultas analíticas e investigación)"]
        O2["runtime_slices/*.json<br/>(Slices livianos para FastAPI / bull.tech)"]
        O3["build_manifest.json + coverage_report.md<br/>(Auditoría automática de provenance)"]
    end

    S1 & S2 & S3 & S4 & S5 & S6 --> E1
    E3 --> O1 & O2 & O3
```

---

## 🌐 4. Mapa de Fuentes Primarias Abiertas (Cero Costo de Licencia para Practicar)

| Dominio | Fuente oficial | Acceso técnico | Qué resuelve en tu sistema |
|---|---|---|---|
| **Laboratorios y escalas** | **LOINC** (Regenstrief) + **UCUM** | Descarga gratuita CSV/FHIR tras registro + librería de conversión `UCUM` | Unifica tus 851 pruebas de Interlab, laboratorios de otros países y escalas psicométricas (`PHQ-9`, `GAD-7`) bajo un código único universal. |
| **Identidad de fármacos** | **RxNav / RxNorm API** (NIH) + **CIMA** (AEMPS) + **WHO ATC** | API REST gratuita (sin key) + descargas bulk | Mapea marcas comerciales locales/internacionales (ej. *Glucophage*, *Lexapro*, *Zoloft*) al ingrediente activo canónico (`RxCUI`) y clase terapéutica (`ATC`). |
| **Seguridad regulatoria** | **OpenFDA API** + **DailyMed SPL** (XML/JSON) | API REST y descarga bulk pública gratuita | Contraindicaciones oficiales, *Boxed Warnings*, interacciones fármaco-fármaco, ajustes renales/hepáticos y señales de farmacovigilancia (`FAERS`). |
| **Farmacología cuantitativa** | **ChEMBL** (EMBL-EBI) + **PubChem** | Dump SQLite/PostgreSQL gratuito + API REST | Reemplaza "inhibe moderadamente" sin cita por valores experimentales reales ($K_i$, $IC_{50}$, $EC_{50}$ en nM) sobre proteínas y enzimas humanas (`CYP`, receptores, transportadores). |
| **Dianas y vías canónicas** | **Open Targets** + **Reactome** + **HGNC** | Parquet gratuito en FTP/GCP/AWS + TSV | Sustituye las 1,651 vías en prosa sin normalizar de `gene_graph.py` por identificadores canónicos de vías humanas (`R-HSA-*`) y símbolos génicos `HGNC` válidos. |
| **Farmacogenómica y genética** | **CPIC** (GitHub/TSV) + **PharmGKB** + **PharmVar** + **ClinVar** + **gnomAD** | Descarga directa abierta (revisar licencia comercial para PharmGKB/CredibleMeds al monetizar B2B) | Reglas oficiales gen-fármaco con nivel de evidencia `1A/1B/2A/2B`, definiciones de alelos estrella, patogenicidad clínica y frecuencias poblacionales (incluyendo LATAM/AMR). |
| **Toxicología y productos naturales** | **LiverTox** (NIH/NIDDK) + **LOTUS / COCONUT** + **EuropePMC** | Descarga abierta / API gratuita | Puntaje real de hepatotoxicidad clínica de fármacos **y** suplementos/hierbas (`Likelihood Score A–E`), estructuras químicas `SMILES`/`InChIKey` de alcaloides y verificación automática de `PMID`/`DOI`. |

> [!TIP]
> **Nota crítica de licencias comerciales:** Todas estas fuentes son gratuitas para aprender, investigar y construir tu portafolio open-source. Antes de cobrar en B2B comercial, verifica las licencias de redistribución de tres fuentes específicas que tienen reglas distintas: **PharmGKB** (licencia comercial si redistribuyes sus anotaciones propietarias; las guías **CPIC** en cambio son CC0/públicas), **SNOMED CT** (requiere licencia si el país no es miembro de SNOMED International) y **CredibleMeds** (su lista oficial de fármacos que prolongan `QTc` exige licencia comercial; para desarrollo abierto puedes derivar alertas `QT` desde las etiquetas oficiales `DailyMed`/`OpenFDA` + literatura `PubMed`).

---

## 🔗 5. Armonización con los Esquemas Reales Actuales de `bull.tech`

Para que no haya choque al conectar el Anillo 2 con `bull.tech`, tu mapeo de equivalencia sobre los campos ya medidos es limpio y aditivo:

- **En `nutraceuticals_unified.json`** (ya tiene `id`, `pubchem_cid`, `inchikey`, `smiles_notation`, `drugbank_id`, `unii`, `cyp450_profile`, `gene_targets`, `transporter_interactions`, `half_life_hours`, `pmids`, `evidence_pmids`):
  - La llave puente hacia `biocore-etl` ya existe: **`inchikey` + `pubchem_cid` + `unii`**.
  - Campos aditivos pendientes (del veredicto de julio): `functional_targets`, `route_reach`, `evidence_by_target`, y reemplazar progresivamente los `166` campos `cyp450_profile` sin cualificar usando datos cuantitativos de `ChEMBL` / `LiverTox` / literatura curada.
- **En `drug_reference.json`** (47 clases actuales con `id`, `drug_class`, `cyp450_profile`, `pharmacogenomics`, `associated_biomarkers`, `interacts_with_kb`, `offering_class="reference"`):
  - En lugar de ampliar a mano de 47 a 500 fármacos, `biocore-etl` generará el **índice granular por ingrediente activo (`RxCUI` / `ATC`)** enlazado a esas 47 clases padre — manteniendo el invariante duro `offering_class="reference"` en el cargador (`drug_reference_loader.py`).
- **En `biomarker_registry.json`** (155 entradas actuales con `id`, `aliases`, `category`, `reference`, `units`, `tier`, `requires_companion`, `medical_alert`, `referral_specialty`):
  - Añadir los campos puente `loinc_code`, `ucum_unit`, `clinical_role` (`modifiable_target` | `therapeutic_drug_monitoring` | `hard_stop_context` | `parametric_panel`) y `ttl_days`.

---

## 🌿 6. Política de Etnofarmacología y Medicina Ancestral (Lecciones de `Hampiwasi`)

A partir de la auditoría empírica de tu hilo *Web Scraping Hampi Wasi* y de `hampiwasi_complete_archive_20260925.json` + `ANCESTRAL_BIOMARKER_TRIAGE_PLAN_20260925.md`, la política científica innegociable queda dividida en dos zonas:

### Lo que SÍ entra al motor científico (con rigor de nivel *Nature Medicine* / *JAMA Psychiatry*)
1. **Farmacología y toxicología real de alcaloides y plantas psicoactivas/andino-amazónicas:** DMT, harmina/harmalina/tetrahidroharmina (`IMAO-A` reversibles), psilocibina/psilocina, mescalina, ibogaína/noribogaína (bloqueo de canales `hERG` y metabolización `CYP2D6`), 5-MeO-DMT, salvinorina A, péptidos de *Phyllomedusa bicolor* (Kambó), nicotina de *Nicotiana rustica* (Rapé), alcaloides tropánicos de *Datura* (toxicidad anticolinérgica severa), adaptógenos legales (guayusa, cacao, *Sceletium*/kanna, loto azul).
2. **Motor de Reducción de Daños y Seguridad Pre-Consulta (para médicos, psiquiatras y psicólogos):**
   - **Cálculo de lavado (*washout*) farmacocinético real** por vida media (ej. fluoxetina + norfluoxetina = semanas, no días; litio + psicodélicos clásicos = riesgo documentado de convulsiones).
   - **Riesgo cardíaco y electrolítico:** carga acumulada de `QTc` + `K+` + `Mg2+` + `CYP2D6` metabolizador lento (`PM`).
   - **Tabla de incompatibilidad inter-botánica** (ej. separación obligatoria tras purga/depleción electrolítica por Kambó; prohibición absoluta de `5-MeO-DMT` + `IMAO`; ventana amplia tras ibogaína).
   - **Cribado psiquiátrico y seguimiento de integración:** `MDQ` (riesgo bipolar/manía), antecedentes de psicosis, y seguimiento longitudinal post-sesión con escalas validadas (`PHQ-9`, `GAD-7`, `CEQ`) conectando con psicólogos clínicos avalados.

### Lo que queda 100% FUERA del motor científico
1. **Pseudociencia y contenido esotérico del scraping:** tarot alquímico, astrogenealogía, cirugía de cuerpo etérico, Tameana, Reiki, "corte de energía densificada", afirmaciones no falsables. El JSON scraped permanece únicamente en carpeta privada archivada como referencia sociológica de mercado (qué riesgos reales circulan en el entorno).
2. **Cero "desbloqueo" o validación de consumo de sustancias fiscalizadas en B2C:** el sistema **nunca** otorga "luz verde" ni valida dosis de brebajes artesanales (cuya concentración de alcaloides varía hasta 10x). Solo calcula **banderas rojas, incompatibilidades fisiológicas/farmacológicas y alertas de riesgo documentadas** para protección de la vida y apoyo a profesionales de salud.

[⬆️ Volver al inicio](#-tabla-de-contenidos)
