# 🧬 Ola 3 — Pipeline Genómico Reproducible, 4 Benchmarks & Puente Flag-Gated (`WP-M10` a `WP-M12`)

> [!NOTE]
> **Parte de [`plans/ejecucion_bulltech/`](./README.md).**  
> Conecta el mundo bioinformático puro (`Nextflow DSL2 + Docker + PharmCAT + Cyrius`) con los motores ya maduros de `bull.tech` (`cyp_profile_index.py`, `pleiotropic_optimizer.py`, `poly_pharmacy_engine.py`, `gene_graph.json`) **sin romper un solo sello heredado**, validando todo contra el **Banco de 4 Pacientes Benchmark** (`GIAB/GeT-RM`, `PGP`, `1000 Genomes PEL/CLM`, Gemelo Digital Sintético).

---

## 📑 Tabla de Contenidos
- [WP-M10 — Pipeline `biocore-pgx` (`Nextflow DSL2 + Docker + PharmCAT/Cyrius` + Test `GeT-RM`)](#wp-m10--pipeline-biocore-pgx-nextflow-dsl2--docker--pharmcatcyrius--test-get-rm)
- [WP-M11 — Banco de 4 Pacientes Benchmark y Regresión End-to-End](#wp-m11--banco-de-4-pacientes-benchmark-y-regresión-end-to-end)
- [WP-M12 — Puente Flag-Gated hacia Motores Maduros de `bull.tech` (SACRED)](#wp-m12--puente-flag-gated-hacia-motores-maduros-de-bulltech-sacred)

---

## 🧬 WP-M10 — Pipeline `biocore-pgx` (`Nextflow DSL2 + Docker + PharmCAT/Cyrius` + Test `GeT-RM`)

- **Carril:** `tools/pgx_pipeline/` (o repo independiente `biocore-pgx` en GitHub) · **Dependencias:** `WP-M05`
- **Perilla recomendada:** `Orchestrator (Neon)` o `Claude Opus · /effort high`

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva — en repo dedicado `biocore-pgx` o en `bull.tech/tools/pgx_pipeline/`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `backend/app/clinical_bridge/contracts.py` (para cumplir 100% el esquema `GenomicContext`).

### Objetivo Único (WP-M10)
Construir un pipeline bioinformático reproducible y contenerizado (**Nextflow DSL2 + Docker + GitHub Actions CI**) en `tools/pgx_pipeline/` (diseñado para poder extraerse como repo público `biocore-pgx`) que transforme archivos genómicos (`VCF` / opcionalmente `BAM/CRAM` en `GRCh38`) en el JSON mínimo validado **`GenomicContext` (~20 KB)** sin exponer el genoma completo:
1. `main.nf` + `nextflow.config` (perfiles: `docker`, `apptainer`, `test`, `awsbatch`) con módulos DSL2 separados:
   - `PREPROCESS_VCF`: normalización de variantes (`bcftools norm`, filtrado por región BED de genes `CPIC` + lista `ACMG SF` + controles `DP >= 20`, `GQ >= 30`, verificación estricta de build `GRCh38`).
   - `CALL_CYP2D6_CNV` (opcional cuando hay `BAM`/`CRAM`): interfaz limpia para **`Cyrius` / `Aldy`**; cuando solo entra `VCF` sin `BAM`, marca explícitamente `CYP2D6` con `cnv_verified = False` y advertencia de limitación de copias.
   - `RUN_PHARMCAT`: ejecución oficial de **PharmCAT** para diplotipos estrella y mapeo a guías `CPIC`.
   - `EMIT_GENOMIC_CONTEXT`: script Python (`scripts/emit_genomic_context.py`, ≤ 250 líneas) que transforma las salidas de `PharmCAT` + `Cyrius` + anotación `ClinVar` en el contrato Pydantic `GenomicContext` + `qc_summary.json`.
2. `Dockerfile` reproducible (sin `latest` sin fijar; versiones pinneadas).
3. `tests/test_getrm_concordance.py`: test de verdad absoluta contra un subset fixture real de **`GIAB NA12878` (`HG001`) / `HG002`** verificado frente a los diplotipos consensuados por el consorcio **`GeT-RM` (CDC)** (`CYP2C19`, `CYP2C9`, `VKORC1`, `SLCO1B1`, `TPMT`, `UGT1A1`, `CYP3A5`).
4. `README.md` profesional en **inglés** explicando arquitectura, reto `CYP2D6`/`CYP2D7`, ancestría LATAM (`PEL`/`CLM`), y comandos exactos para correr en 1 línea.

### Alcance Cerrado
- NO tocar ningún archivo de `backend/app/` ni `frontend/`.
- NO subir archivos pesados (`FASTQ`, `BAM`, `VCF` completos) a Git — solo subsets mínimos de prueba (< 500 KB) y un `scripts/download_public_benchmarks.sh` para descargar `GIAB`/`1000G` bajo demanda.

### Requisitos de Pruebas (CLAUDE.md §22)
1. Test-First (`tests/test_getrm_concordance.py`):
   - El JSON emitido por `emit_genomic_context.py` valida 100% contra el contrato `GenomicContext` de `WP-M05`.
   - Concordancia verificada contra los alelos `GeT-RM` esperados para el subset de prueba de `NA12878` / `HG002`.
   - Control negativo: un `VCF` en `GRCh37` o con `DP < 20` en un locus clave no produce llamada de alta confianza (marca `Indeterminate` o falla con error explícito).
   - Prueba de tamaño/privacidad: el output pesa < 128 KB y no contiene líneas `VCF` crudas.
2. Prueba de Rojo (sabotear un diplotipo esperado en el parser → verificar fallo en concordancia `GeT-RM` → restaurar).
3. Verificar `nextflow run main.nf -profile test` (o `pytest` sobre `emit_genomic_context.py` + dry-run si Docker no está activo en esa sesión, declarando explícitamente qué se corrió).
4. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md`.
5. Commit quirúrgico; NO hagas `git push`.
```

---

## 🧪 WP-M11 — Banco de 4 Pacientes Benchmark y Regresión End-to-End

- **Carril:** `backend/tests/` · **Dependencias:** `WP-M06`, `WP-M07`, `WP-M08`, `WP-M09`, `WP-M10`
- **Perilla recomendada:** `Orchestrator (Neon)` o `Gemini Neon · High`

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `backend/app/clinical_bridge/orchestrator.py`, `backend/app/clinical_bridge/contracts.py` y `_archivacion/_pivote_biomarcadores/data/interlab_catalogo_851.json`.

### Objetivo Único (WP-M11)
Construir el **Banco Oficial de 4 Pacientes Benchmark Reproducibles** (100% sintéticos o derivados de truth-sets públicos sin PHI) en `backend/tests/fixtures/clinical_benchmarks/` + una suite end-to-end en `backend/tests/test_clinical_bridge_benchmarks.py` que garantice que el motor integral completo funciona sin regresiones en los 4 perfiles reales del sistema:
1. **`benchmark_01_giab_pgx_phenoconversion.json`:** Perfil `NA12878`/`GeT-RM` (`CYP2D6 IM`, `SLCO1B1` riesgo reducido) + sangre (`ApoB` 145, `LDL` alto) + `simvastatina` + `tamoxifeno` + `berberine`. Debe disparar: alerta `CPIC` de miopatía por estatina, fenoconversión `CYP2D6` por berberina, veto automático de berberina, y cero instrucciones de suspender fármacos `Rx`.
2. **`benchmark_02_pgp_messy_multimodal.json`:** Perfil inspirado en voluntario real de `Personal Genome Project` con datos incompletos, 2 observaciones caducadas por TTL (`K+` hace 60 d, `PHQ-9` hace 90 d) y 1 marcador `enganoso_solo` (`LDL` calculado sin `ApoB`). Debe disparar: auditoría de frescura `stale`, sugerencia `VOI` de `ApoB`/`Lp(a)` y cero falsos bloqueos por datos faltantes donde no aplica.
3. **`benchmark_03_latam_psych_qtc_washout.json`:** Perfil cohorte LATAM (`PEL`/`CLM`) + `PHQ-9=16` + `MDQ` positivo + `TSH=8.4` + `ferritina=11` + `K+=3.4` + `ECG QTc=462 ms` (`confirmed_by_human=True`) + fluoxetina suspendida hace 7 días. Debe disparar: 2 imitadores somáticos detectados (`TSH`, `ferritina`), bandera `MDQ` de derivación psiquiátrica, *washout* incompleto de fluoxetina, riesgo crítico de `QTc` y bloqueo de compuestos serotoninérgicos/prolongadores de `QT`.
4. **`benchmark_04_digital_twin_preventive.json`:** Gemelo Digital Sintético de 42+ biomarcadores estilo Interlab (incluyendo `Cistatina C`, `ApoB`, `Lp(a)`, `HOMA-IR`, `K+`, `Na+`, `ECG QTc=412 ms`, `DEXA`, `VO2max`) + `HFE C282Y` homocigoto + `ferritina=480` + `MTHFR TT` con `homocisteina=7.0` óptima. Debe disparar: **veto absoluto de hierro** + derivación a hematología (`HFE`), **cero** recomendación de metilfolato (homocisteína óptima), y valoración de reserva funcional (`VO2max`/`DEXA`).

### Alcance Cerrado
- Solo crear fixtures JSON anonimizados/sintéticos en `backend/tests/fixtures/clinical_benchmarks/` y `backend/tests/test_clinical_bridge_benchmarks.py`.
- Verificar explícitamente que ningún fixture contiene nombres reales, cédulas, correos ni datos personales reales (0 PHI).

### Requisitos de Pruebas (CLAUDE.md §22)
1. Cada uno de los 4 benchmarks debe tener aserciones **diferenciales** (cambiar 1 variable clave del fixture y verificar que el resultado del orquestador cambia en la dirección clínicamente esperada) + **control negativo** (no se disparan alertas de otro dominio sin disparador).
2. Ejecutar Prueba de Rojo sobre al menos 2 benchmarks (sabotaje de una regla en el orquestador → rojo verificado → restaurado).
3. Corre `pytest backend/tests/test_clinical_bridge_benchmarks.py -v` y `python tools/test_scope.py`.
4. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md`.
5. Commit quirúrgico; NO hagas `git push`.
```

---

## 🔌 WP-M12 — Puente Flag-Gated hacia Motores Maduros de `bull.tech` (SACRED)

- **Carril:** `backend/` · **Dependencias:** `WP-M11` · **Hooks:** **`CLAUDE_ONLY_PATHS` (SACRED)** — requiere modelo frontera puro (`ALLOW-CLINICAL-INFERENCE` si el hook lo exige y revisión extrema)
- **Perilla recomendada:** `Gemini Neon · Extra` *(VS Code: `Claude Opus · /effort xhigh` o `Claude Fable · /effort xhigh`)*

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md` (en especial §22 y §24), `docs/SYSTEM_BEHAVIOR_SEALED.md`, `backend/app/ai/cyp_profile_index.py`, `backend/app/ai/pleiotropic_optimizer.py`, `backend/app/ai/poly_pharmacy_engine.py`, `backend/app/services/runtime_flags.py` y `backend/app/clinical_bridge/orchestrator.py`.

### Objetivo Único (WP-M12 — CIRUGÍA DE PRECISIÓN SACRED)
Conectar el nuevo `clinical_bridge` a los motores maduros de `bull.tech` **de forma 100% aditiva y detrás de feature flag (`CLINICAL_BRIDGE_ENABLED`, nace apagada)**:
1. **Con flag APAGADA (estado por defecto en producción):** comportamiento **byte-idéntico** al sistema sellado actual (0 cambios en los 17 baselines dorados de PDF, 0 cambios en protocolos heredados).
2. **Con flag ENCENDIDA (y solo si el usuario tiene `GenomicContext` / `ExposureRecord` / observaciones multimodales cargadas):**
   - `cyp_profile_index.py`: parámetro opcional `genomic_context=None`; cuando llega, integra alertas de fenoconversión de `phenoconversion_engine.py` sin romper ninguna llamada existente.
   - `pleiotropic_optimizer.py`: parámetro opcional `clinical_bridge_vetoes: frozenset[str] = frozenset()`; poda del set de candidatos cualquier molécula vetada por `HFE`, fenoconversión severa o `hard_stop_context` **antes** del algoritmo Set-Cover (y registra trazabilidad en metadata de descarte).
   - `poly_pharmacy_engine.py`: parámetro opcional `clinical_bridge_risk_flags=None`; si existe carga `QTc` elevada o fenoconversión múltiple, reduce el `saturation_threshold` respetando `absolute_minimum_limit`.
   - `genotech_codex_service.py`: **NO MODIFICAR** (`J7` intacto). En su lugar, crear una función pura de proyección solo-lectura en `backend/app/clinical_bridge/gene_graph_overlay.py` que recibe `GenomicContext` + `gene_graph.json` y devuelve qué nodos del grafo educativo tienen variantes presentes en el archivo (etiquetado explícitamente `educational_overlay_only = True`).

### Alcance Cerrado (CRÍTICO)
- Ediciones estrictamente quirúrgicas (`edit_file`) en `cyp_profile_index.py`, `pleiotropic_optimizer.py`, `poly_pharmacy_engine.py` y `runtime_flags.py`.
- NO tocar `genotech.py`, `genotech_codex_service.py`, `nutraceuticals_unified.json`, `dosing_engine.py`, ni `frontend/`.
- NO encender `CLINICAL_BRIDGE_ENABLED` en `LANZAMIENTO_ENCENDIDAS`.

### Requisitos de Pruebas (CLAUDE.md §22)
1. Test-First en `backend/tests/test_clinical_bridge_legacy_integration.py`:
   - **Test de no-regresión absoluta (flag OFF):** correr casos estándar del optimizador y `cyp_profile_index` con flag OFF → resultado idéntico al baseline sin pasar los nuevos parámetros.
   - **Test diferencial (flag ON):** con `HFE` + ferritina alta en `clinical_bridge_vetoes`, `iron` queda podado antes del Set-Cover; con `berberine` vetada por fenoconversión `CYP2D6` + `tamoxifeno`, `berberine` no aparece en el protocolo final.
   - **Test de overlay educativo (`gene_graph_overlay.py`):** devuelve intersección exacta con `gene_graph.json`, lleva `educational_overlay_only == True` y jamás añade campo `function` ni afirmación diagnóstica.
2. Prueba de Rojo (sabotaje de la poda de vetos en `pleiotropic_optimizer.py` → rojo verificado → restaurado).
3. Corre `python tools/test_scope.py` y ejecuta el scope completo que recomiende (más `test_sealed_launch_flag_posture.py` y `test_sealed_cyp450_from_kb.py`). Declara nivel, cifra de tests y riesgo residual.
4. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md` y verifica si `commit-msg` requiere `ALLOW-CLINICAL-INFERENCE` + firma de modelo frontera.
5. Commit quirúrgico; NO hagas `git push`.
```

[⬆️ Volver al inicio](#-tabla-de-contenidos)
