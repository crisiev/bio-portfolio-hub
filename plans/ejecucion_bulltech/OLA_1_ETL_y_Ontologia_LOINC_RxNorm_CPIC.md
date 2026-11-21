# ⚙️ Ola 1 — Compilador Biomédico ETL & Ontologías Oficiales (`WP-M01` a `WP-M04`)

> [!NOTE]
> **Parte de [`plans/ejecucion_bulltech/`](./README.md).**  
> Construye en `bull.tech/tools/biocore_etl/` un compilador determinista y reproducible (`Python + Polars/DuckDB + Apache Parquet`) que reemplaza la curación artesanal masiva por fuentes oficiales versionadas (`LOINC`, `UCUM`, `RxNorm`, `CIMA`, `OpenFDA`, `CPIC`, `PharmVar`, `ClinVar`, `ChEMBL`, `Reactome`, `LiverTox`, `LOTUS`).  
> **Cero impacto en runtime actual:** esta Ola solo construye la fábrica de datos en `tools/` y exporta artefactos auditables + `build_manifest.json`.

---

## 📑 Tabla de Contenidos
- [WP-M01 — Framework ETL DuckDB/Parquet + Rescate Interlab 851 → LOINC/UCUM](#wp-m01--framework-etl-duckdbparquet--rescate-interlab-851--loincucum)
- [WP-M02 — Conector ETL Farmacológico (`RxNorm` + `CIMA` + `OpenFDA` + `DailyMed`)](#wp-m02--conector-etl-farmacológico-rxnorm--cima--openfda--dailymed)
- [WP-M03 — Conector ETL Farmacogenómico y Genético (`CPIC` + `PharmVar` + `ClinVar`)](#wp-m03--conector-etl-farmacogenómico-y-genético-cpic--pharmvar--clinvar)
- [WP-M04 — Conector ETL de Dianas, Vías y Toxicología (`ChEMBL` + `Reactome` + `LiverTox` + `LOTUS`)](#wp-m04--conector-etl-de-dianas-vías-y-toxicología-chembl--reactome--livertox--lotus)

---

## 🧱 WP-M01 — Framework ETL DuckDB/Parquet + Rescate Interlab 851 → LOINC/UCUM

- **Carril:** `tools/` · **Dependencias:** Ninguna · **Hooks:** Fuera de `CLAUDE_ONLY_PATHS`
- **Perilla recomendada:** `Orchestrator (Neon)` o `Gemini Neon · High` *(VS Code: `Claude Opus · /effort high`)*

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `backend/app/data_access/SOURCES_OF_TRUTH.md`, `tools/farmacos_es_en/construir.py` (como precedente de patrón ETL con caché y simulación), `backend/app/data/seed/biomarkers/biomarker_registry.json`, `backend/app/data/seed/biomarkers/_compile_report.json` y `_archivacion/_pivote_biomarcadores/data/interlab_catalogo_851.json`.

### Objetivo Único (WP-M01)
Construir el esqueleto reproducible del compilador biomédico en `tools/biocore_etl/` (Python + DuckDB + Parquet) y su primer módulo de ontología clínica: la clasificación y mapeo auditable de las 851 pruebas de Interlab + los 155 biomarcadores actuales de `biomarker_registry.json` + las escalas psicométricas estándar (`PHQ-9`, `GAD-7`, `MDQ`, `ISI`, `AUDIT`, `DAST-10`, `PCL-5`, `MoCA`) y hallazgos no-sanguíneos clave (`ECG QTc`, `MAPA PA`, `FibroScan`, `CAC`, `DEXA`, `VO2max`, `CGM`, `Polisomnografía`) hacia `LOINC` + unidades `UCUM` + `clinical_role` + `ttl_days`.

### Alcance Cerrado (Qué SÍ y Qué NO tocar)
- SÍ crear:
  1. `tools/biocore_etl/__init__.py`, `tools/biocore_etl/common.py` (caché HTTP/local por SHA-256, verificación de checksums, escritura determinista de Parquet/DuckDB, generador de `build_manifest.json`).
  2. `tools/biocore_etl/loinc_interlab.py` con CLI `--simular` (default, no escribe) y `--escribir` (genera `tools/biocore_etl/out/observations_catalog.parquet`, `observations_catalog.duckdb` y `interlab_851_triage_report.json`).
  3. Reglas explícitas de 4 cubetas para las 851 pruebas de Interlab: `modifiable_target`, `therapeutic_drug_monitoring`, `hard_stop_context`, `parametric_panel` (ej. 120+ alergias IgE individuales agrupadas bajo esquema parametrizado `ige_especifica(alergeno)` sin fabricar 120 filas manuales).
  4. Mapeo determinista a códigos `LOINC` reales (usando tabla local de referencia o consulta cacheada a API oficial FHIR de LOINC/NLM; **todo ítem sin match verificado queda en `unmapped_for_review` con razón explícita — jamás inventar códigos LOINC**).
  5. Tests unitarios en `backend/tests/test_biocore_etl_loinc.py`.
- NO tocar: `backend/app/data/seed/biomarkers/biomarker_registry.json`, `biomarker_aliases.py`, ni ningún módulo de `backend/app/` o `frontend/`. Cero referencias a `_plans/` en comentarios de código.

### Requisitos de Diseño y Pruebas (CLAUDE.md §22)
1. Escribe PRIMERO `backend/tests/test_biocore_etl_loinc.py` (RED):
   - Test de cobertura total: la suma de las 4 cubetas + descartes explícitos iguala exactamente las 851 filas de `interlab_catalogo_851.json` (0 pruebas perdidas en silencio).
   - Test diferencial: una prueba de `FARMACOS Y DROGAS` (ej. Litio/Valproato) se clasifica como `therapeutic_drug_monitoring`; un marcador tumoral/autoinmune como `hard_stop_context` (jamás `modifiable_target`); `PHQ-9` y `ECG QTc` entran con su `modality` y `ttl_days` diferenciados.
   - Control negativo: un registro sin código `LOINC` verificado NO recibe un código fabricado — cae en `unmapped_for_review` y el validador rechaza códigos con formato inválido.
   - Test de determinismo: correr dos veces con la misma caché produce el mismo hash SHA-256 del manifiesto (excluyendo timestamp).
2. Ejecuta prueba de rojo (sabotaje temporal de 30 s en una regla de clasificación → verificar fallo → restaurar).
3. Corre `pytest backend/tests/test_biocore_etl_loinc.py -v` y `python tools/test_scope.py`.
4. Registra decisión `D-NNN` en `docs/decisions/DECISION_LOG.md` con cifras reales medidas (cuántas de 851 cayeron en cada cubeta y cuántas en `unmapped_for_review`).
5. Haz commit quirúrgico (`git add` por nombre explícito) solo de los archivos creados/editados en esta ventana. NO hagas `git push`.
```

---

## 💊 WP-M02 — Conector ETL Farmacológico (`RxNorm` + `CIMA` + `OpenFDA` + `DailyMed`)

- **Carril:** `tools/` · **Dependencias:** `WP-M01` · **Hooks:** Fuera de `CLAUDE_ONLY_PATHS`
- **Perilla recomendada:** `Orchestrator (Neon)` o `Gemini Hydrogen · Extra`

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `tools/biocore_etl/common.py`, `tools/farmacos_es_en/construir.py`, `backend/app/data/seed/drug_reference.json` y `backend/app/ai/offering_policy.py`.

### Objetivo Único (WP-M02)
Construir `tools/biocore_etl/pharma_rxnorm_openfda.py`, un conector ETL determinista que parte de las 47 clases de `drug_reference.json` + los ingredientes activos de `farmacos_es_en.json` y compila una tabla granular de fármacos en `Parquet`/`DuckDB` usando **únicamente fuentes oficiales** (`RxNav/RxNorm REST API`, `CIMA AEMPS` vía código `ATC`, y `OpenFDA Drug Label API`).

### Alcance Cerrado (Qué SÍ y Qué NO tocar)
- SÍ crear:
  1. `tools/biocore_etl/pharma_rxnorm_openfda.py` con `--simular`, `--escribir` y modo `--offline-fixtures` (para que `pytest` corra sin red usando fixtures JSON reales capturados de RxNav/CIMA/OpenFDA).
  2. Esquema compilado `drugs_reference.parquet`: `rxcui`, `atc_codes[]`, `parent_drug_class_id` (enlace a las 47 clases de `drug_reference.json`), `name_en`, `name_es` (solo vía match exacto ATC→CIMA `vtm`, nunca traducción automática), `offering_class` (invariante duro = `"reference"`), `boxed_warning_excerpt`, `contraindications_raw`, `drug_interactions_raw`, `qt_prolongation_signal` (booleano + extracto literal de etiqueta FDA donde mencione QT/Torsades), `source_urls[]`, `fetched_at`.
  3. Captura real de un set mínimo reproducible de fármacos prioritarios (≥ 30 ingredientes de alto impacto clínico: warfarina, clopidogrel, simvastatina, atorvastatina, metformina, fluoxetina, escitalopram, sertralina, citalopram, amitriptilina, haloperidol, quetiapina, litio, carbamazepina, tamoxifeno, codeína, tramadol, omeprazol, levotiroxina, azitromicina, etc.) en caché/fixtures.
  4. Tests en `backend/tests/test_biocore_etl_pharma.py`.
- NO tocar: `backend/app/data/seed/drug_reference.json`, `offering_policy.py`, ni `frontend/`. Cero referencias a `_plans/` en código.

### Requisitos de Diseño y Pruebas (CLAUDE.md §22)
1. Test-First (`backend/tests/test_biocore_etl_pharma.py`):
   - Invariante de seguridad: 100% de filas emitidas tienen `offering_class == "reference"` (ningún fármaco puede salir como `"sellable"`).
   - Test diferencial: un fármaco con mención explícita de prolongación QT/*Torsades de Pointes* en su etiqueta FDA (ej. `citalopram` o `haloperidol`) marca `qt_prolongation_signal == True` con extracto trazable; `metformina` marca `False`.
   - Control negativo: un nombre ambiguo o de combinación ATC sin resolución unívoca cae en `unresolved_drugs` con motivo escrito (jamás se rellena por heurística de texto).
   - Prueba de rojo: sabotear el invariante `offering_class` o el detector `qt_prolongation_signal` → verificar rojo → restaurar.
2. Corre `pytest backend/tests/test_biocore_etl_pharma.py -v` y `python tools/test_scope.py`.
3. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md` con recuento exacto de ingredientes resueltos vs. `unresolved_drugs`.
4. Commit quirúrgico por nombre explícito; NO hagas `git push`.
```

---

## 🧬 WP-M03 — Conector ETL Farmacogenómico y Genético (`CPIC` + `PharmVar` + `ClinVar`)

- **Carril:** `tools/` · **Dependencias:** `WP-M01`, `WP-M02` · **Hooks:** Dato clínico/farmacogenómico (requiere modelo frontera)
- **Perilla recomendada:** `Gemini Neon · High` *(VS Code: `Claude Opus · /effort high`)*

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `tools/biocore_etl/common.py`, `backend/app/ai/cyp_profile_index.py` y `backend/app/data/seed/content/genotech_articles/article_genotech_genotype_is_not_a_diagnosis.json`.

### Objetivo Único (WP-M03)
Construir `tools/biocore_etl/pgx_cpic_clinvar.py`, un conector ETL determinista que ingiere las tablas oficiales públicas de **CPIC** (GitHub `cpicpgx/cpic-data`, licencia CC0) para los genes farmacogenómicos prioritarios (`CYP2D6`, `CYP2C19`, `CYP2C9`, `VKORC1`, `SLCO1B1`, `CYP3A5`, `UGT1A1`, `DPYD`, `TPMT`, `NUDT15`, `HLA-A`, `HLA-B`) más una lista curada y versionada de variantes accionables **ACMG SF** (con referencia `ClinVar` / `HGVS`, p. ej. `HFE`, `LDLR`, `APOB`, `PCSK9`, `KCNQ1`, `SCN5A`, `BRCA1`, `BRCA2`), y compila `pgx_rules.parquet` + `actionable_genes.parquet`.

### Alcance Cerrado (Qué SÍ y Qué NO tocar)
- SÍ crear:
  1. `tools/biocore_etl/pgx_cpic_clinvar.py` con `--simular`, `--escribir` y `--offline-fixtures`.
  2. Tablas compiladas en `tools/biocore_etl/out/`:
     - `pgx_gene_drug_rules.parquet`: `gene_symbol` (`HGNC`), `drug_rxcui`, `drug_name`, `cpic_level` (`A`/`A/B`/`B`...), `pharmgkb_level`, `diplotype_phenotype` (`PM`/`IM`/`NM`/`RM`/`UM`), `activity_score_range`, `implication_text`, `recommendation_summary`, `guideline_url`, `pmids[]`, `cpic_version`.
     - `pgx_gene_metadata.parquet`: declara explícitamente por gen si tiene riesgo de `CNV`/pseudogenes (`requires_cnv_caller: bool`, `True` para `CYP2D6` y `HLA-*`) para que el motor clínico degrade confianza si un usuario sube datos de microarray.
     - `actionable_genes_acmg.parquet`: genes accionables + política explícita de `nutrigenetic_modifiers` (`MTHFR`, `GC`, `CYP2R1`, `FADS1`, `BCO1`, `APOE`, `COMT`) marcados estrictamente `trigger_policy = "phenotype_gated_only"` (nunca disparadores aislados).
  3. Tests en `backend/tests/test_biocore_etl_pgx.py`.
- NO tocar: `genotech.py`, `genotech_codex_service.py`, `nutraceuticals_unified.json` ni `frontend/`. Cero citas inventadas de PMIDs; cada `pmid` viene directamente de la tabla oficial descargada.

### Requisitos de Diseño y Pruebas (CLAUDE.md §22)
1. Test-First (`backend/tests/test_biocore_etl_pgx.py`):
   - Test diferencial: `CYP2D6` tiene `requires_cnv_caller == True`; `CYP2C9` tiene `False`.
   - Test de política epistemológica: `MTHFR` aparece exclusivamente en `nutrigenetic_modifiers` con `trigger_policy == "phenotype_gated_only"` y nunca en `actionable_genes_acmg` con `trigger_policy == "genotype_direct"`.
   - Test de integridad referencial: toda fila de `pgx_gene_drug_rules` tiene `cpic_level` no vacío, `guideline_url` válida y al menos un `pmid` o `guideline_id` proveniente del origen oficial.
   - Control negativo: un registro malformado sin `cpic_level` o con gen fuera de `HGNC` es rechazado con error explícito (nunca silenciado).
   - Prueba de rojo: sabotaje temporal → fallo confirmado → restaurado.
2. Corre `pytest backend/tests/test_biocore_etl_pgx.py -v` y `python tools/test_scope.py`.
3. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md`.
4. Commit quirúrgico por nombre explícito; NO hagas `git push`.
```

---

## 🧪 WP-M04 — Conector ETL de Dianas, Vías y Toxicología (`ChEMBL` + `Reactome` + `LiverTox` + `LOTUS`)

- **Carril:** `tools/` · **Dependencias:** `WP-M01`, `WP-M02` · **Hooks:** Fuera de `CLAUDE_ONLY_PATHS`
- **Perilla recomendada:** `Orchestrator (Neon)` o `Gemini Neon · High`

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `tools/biocore_etl/common.py`, `backend/app/ai/gene_graph.py`, `backend/app/ai/cyp_profile_index.py` y `backend/app/data/seed/nutraceuticals_unified.json` (solo inspecciona los campos `id`, `inchikey`, `pubchem_cid`, `cyp450_profile`, `enzymatic_pathways` vía script corto, sin volcar el JSON entero a contexto).

### Objetivo Único (WP-M04)
Construir `tools/biocore_etl/targets_tox_etl.py` para compilar un **Grafo de Conocimiento compatible con `Biolink Model`** en `DuckDB/Parquet` que cierre los huecos medidos de `gene_graph.py` y `cyp_profile_index.py` usando fuentes cuantitativas abiertas:
1. Enlazar las 369 moléculas del KB (por `inchikey` / `pubchem_cid`) y los fármacos de `WP-M02` (por `rxcui` / `inchikey`) contra **ChEMBL REST API** para extraer bioensayos humanos cuantitativos (`pChEMBL`, `Ki`, `IC50` en nM sobre enzimas `CYP450`, Fase II `UGT`/`COMT`/`SULT`, transportadores `ABCB1`/`ABCG2`/`SLCO1B1` y receptores clave).
2. Normalizar vías moleculares contra identificadores canónicos de **Reactome** (`R-HSA-*`), declarando en un censo qué porcentaje de las 1,651 vías en prosa queda resuelto y qué queda fuera sin inventar matches.
3. Ingerir puntajes reales de hepatotoxicidad (**LiverTox Likelihood Score `A`–`E`**) para fármacos y suplementos/hierbas (ej. té verde/EGCG, kava, ashwagandha, curcumina+piperina, valproato, amiodarona, estatinas) y estructuras verificadas (`SMILES`/`InChIKey`) de fitoquímicos/alcaloides de **LOTUS/PubChem**.
4. Ensamblar `biocore_kb_v0.1.duckdb` + `biolink_edges.parquet` + `build_manifest.json` unificando `WP-M01`..`WP-M04`.

### Alcance Cerrado (Qué SÍ y Qué NO tocar)
- SÍ crear: `tools/biocore_etl/targets_tox_etl.py`, `tools/biocore_etl/build_all.py` (orquestador de Ola 1 con `--simular`/`--escribir`/`--offline-fixtures`), y `backend/tests/test_biocore_etl_graph.py`.
- NO tocar: `nutraceuticals_unified.json`, `gene_graph.py` ni `cyp_profile_index.py`. **Regla heredada de `cyp_profile_index.py`:** un `IC50` numérico se guarda tal cual como dato cuantitativo (`ic50_nm`), pero **NO** se inventa un umbral clínico arbitrario para convertirlo en alerta dentro del ETL. **Regla anti-pseudociencia:** ninguna afirmación sin identificador químico/biológico y fuente primaria entra al grafo.

### Requisitos de Diseño y Pruebas (CLAUDE.md §22)
1. Test-First (`backend/tests/test_biocore_etl_graph.py`):
   - Test de esquema Biolink: toda arista en `biolink_edges.parquet` tiene `subject_id`, `predicate` dentro de un enum cerrado, `object_id`, `evidence_framework`, `source_id` y `fetched_at`.
   - Test diferencial: una entrada con `InChIKey` válido enlaza bioensayos humanos de `ChEMBL` con especie `"Homo sapiens"`; ensayos de rata/ratón (`Rattus norvegicus` / `Mus musculus`) se etiquetan explícitamente `evidence_framework = "PRECLINICAL"` y nunca se mezclan con evidencia clínica humana.
   - Control negativo: un registro sin `source_id` o con predicado fuera del enum Biolink falla la validación `Pandera`/Pydantic.
   - Test de consulta DuckDB: consulta SQL real de cruce `fármaco → enzima CYP ← nutracéutico` devuelve resultados en < 100 ms sobre el `.duckdb` compilado.
   - Prueba de rojo: sabotaje temporal → fallo confirmado → restaurado.
2. Corre `pytest backend/tests/test_biocore_etl_graph.py -v` y `python tools/test_scope.py`.
3. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md` con métricas medidas del grafo compilado.
4. Commit quirúrgico por nombre explícito; NO hagas `git push`.
```

[⬆️ Volver al inicio](#-tabla-de-contenidos)
