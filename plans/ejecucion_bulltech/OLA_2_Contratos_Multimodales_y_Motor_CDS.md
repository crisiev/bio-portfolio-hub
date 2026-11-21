# 🧠 Ola 2 — Contratos Multimodales Tipados & Motor Clínico Determinista (`WP-M05` a `WP-M09`)

> [!NOTE]
> **Parte de [`plans/ejecucion_bulltech/`](./README.md).**  
> Materializa dentro de `bull.tech/backend/app/` el núcleo determinista `biocore-cds` completamente aislado de los motores heredados (cero riesgo de regresión en producción), siguiendo estrictamente la especificación de [`../03_Contratos_Tipados_y_Motor_Clinico.md`](../03_Contratos_Tipados_y_Motor_Clinico.md).  
> **Todos los motores de esta Ola son 100% Python puro + Pydantic v2 + DuckDB/slices — CERO llamadas a LLMs en la lógica de cálculo.**

---

## 📑 Tabla de Contenidos
- [WP-M05 — Los 5 Contratos Tipados Pydantic/FHIR + Adaptador de Lectura DuckDB](#wp-m05--los-5-contratos-tipados-pydanticfhir--adaptador-de-lectura-duckdb)
- [WP-M06 — Servicio `genomic_context_service.py` + Migración SQL Cifrada (`097+`)](#wp-m06--servicio-genomic_context_servicepy--migración-sql-cifrada-097)
- [WP-M07 — Motor de Fenoconversión (`Gen × Fármaco × Nutracéutico/Botánico`)](#wp-m07--motor-de-fenoconversión-gen--fármaco--nutracéuticobotánico)
- [WP-M08 — Motor de Carga `QTc`, Lavado (*Washout*) $5 \times t_{1/2}$ e Incompatibilidad Inter-Botánica](#wp-m08--motor-de-carga-qtc-lavado-washout-5-times-t_12-e-incompatibilidad-inter-botánica)
- [WP-M09 — Motor de Descarte Somático (Psicólogos), Selector Fenotipo-Primero y Siguiente Capa (VOI)](#wp-m09--motor-de-descarte-somático-psicólogos-selector-fenotipo-primero-y-siguiente-capa-voi)

---

## 📐 WP-M05 — Los 5 Contratos Tipados Pydantic/FHIR + Adaptador de Lectura DuckDB

- **Carril:** `backend/` · **Dependencias:** Ola 1 (`WP-M01`..`WP-M04`) · **Hooks:** Contratos núcleo (requiere frontera)
- **Perilla recomendada:** `Gemini Neon · Extra` *(VS Code: `Claude Opus · /effort xhigh`)*

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `backend/AGENTS.md`, `backend/app/domain/models.py`, `backend/app/ai/offering_policy.py` y `backend/app/ai/biomarker_registry_loader.py`.

### Objetivo Único (WP-M05)
Crear el paquete modular `backend/app/clinical_bridge/` con los **5 contratos Pydantic v2 tipados** (exportables a JSON Schema y mapeables a `HL7 FHIR R4` `Observation` / `MedicationStatement` / `DiagnosticReport`) más el adaptador de lectura de solo lectura sobre los artefactos compilados por `tools/biocore_etl/`:
1. `backend/app/clinical_bridge/contracts.py` (≤ 300 líneas):
   - `ClinicalObservation` (modalidades: `blood`, `urine`, `stool`, `imaging_finding`, `electrophysiology`, `functional`, `psychometry`, `wearable`; códigos `LOINC`/`SNOMED`/`LOCAL_CANONICAL`; `unit_ucum`; `collected_at`; `ttl_days`; `clinical_role`; `biomarker_tier`; `confirmed_by_human`).
   - `ExposureRecord` (`substance_id`, `atc_code`, `substance_class`, `offering_class`, `route`, `status` [`active`/`recently_stopped`/`planned_for_clinician_review`], `last_dose_at`, `effective_half_life_hours`).
   - `GenomicContext` (`context_version`, `genome_build == "GRCh38"`, `assay_type`, `pipeline_provenance`, `pgx_diplotypes[]`, `actionable_variants[]`, `nutrigenetic_modifiers[]`, `inferred_ancestry_group`).
   - `EvidenceAssertion` (`assertion_id`, `subject_id`, `predicate`, `object_id`, `potency_or_effect`, `evidence_framework`, `evidence_grade`, `source_id`, `review_status`).
   - `IntegratedReportContract` (salida multipropósito con `data_freshness_audit`, `critical_alerts_and_hard_stops`, `pharmacogenomics_and_phenoconversion`, `somatic_psychometry_crosswalk`, `terrain_and_cofactor_layer`, `next_best_information`).
2. `backend/app/clinical_bridge/freshness.py` (≤ 150 líneas): evaluador puro de caducidad por `ttl_days` (electrolitos/PA 15–30 d, metabólico/renal 90 d, `ECG QTc` 180 d con invalidación si se añadió fármaco con riesgo `QT`, genoma vitalicio con aviso si versión `CPIC` cambió).
3. `backend/app/clinical_bridge/kb_reader.py` (≤ 200 líneas): lector cacheado de solo lectura sobre DuckDB/Parquet (con fallback limpio a fixtures/slices en entorno sin DuckDB compilado, reportando explícitamente su estado — nunca fallo silencioso).
4. `backend/tests/test_clinical_bridge_contracts.py`.

### Alcance Cerrado (Qué SÍ y Qué NO tocar)
- SÍ crear archivos únicamente dentro de `backend/app/clinical_bridge/` y `backend/tests/test_clinical_bridge_contracts.py`.
- NO modificar ningún módulo existente de `backend/app/ai/`, `routers/` ni `frontend/`. Cero referencias a `_plans/` en comentarios.

### Requisitos de Pruebas (CLAUDE.md §22)
1. Test-First (RED antes de implementar):
   - Rechaza `ClinicalObservation` con fecha futura, o `modality == "electrophysiology"` sin `confirmed_by_human=True`.
   - Rechaza `ExposureRecord` con `substance_class == "rx_drug"` si `offering_class != "reference"`.
   - Rechaza `GenomicContext` con `genome_build != "GRCh38"`, o `assay_type == "microarray"` que declare `confidence == "high"` en `CYP2D6`/`HLA`.
   - Test diferencial de `freshness.py`: `potasio` de hace 45 días → `stale=True`; de hace 5 días → `fresh=True`; `ECG QTc` de hace 60 días pero con fármaco `QT` iniciado hace 10 días → `invalidated_by_new_exposure=True`.
   - Control negativo: un `EvidenceAssertion` con `review_status == "pending_review"` es rechazado por el filtro de runtime clínico.
2. Ejecuta Prueba de Rojo (sabotaje manual → fallo verificado → restaurado).
3. Corre `pytest backend/tests/test_clinical_bridge_contracts.py -v` y `python tools/test_scope.py`.
4. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md` y documenta el nuevo paquete en `backend/app/data_access/SOURCES_OF_TRUTH.md`.
5. Commit quirúrgico; NO hagas `git push`.
```

---

## 🔐 WP-M06 — Servicio `genomic_context_service.py` + Migración SQL Cifrada (`097+`)

- **Carril:** `backend/` · **Dependencias:** `WP-M05` · **Hooks:** `RIGOR_PATHS` (migración SQL + cifrado PHI)
- **Perilla recomendada:** `Gemini Neon · High` *(VS Code: `Claude Opus · /effort high`)*

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `backend/app/core/config.py` (ubica `FIELD_ENCRYPTION_KEY`), `backend/app/services/runtime_flags.py`, `backend/app/services/genotech_codex_service.py` (solo para respetar su límite `J7`), `backend/app/data_access/user_repository.py` y los últimos 5 archivos de `backend/migrations/` para confirmar el siguiente número correlativo exacto (no asumas `097` sin verificar en disco).

### Objetivo Único (WP-M06)
Implementar el almacenamiento seguro, cifrado y con consentimiento explícito del contrato mínimo `GenomicContext` (~20 KB máximo), garantizando el principio **Zero Raw Genome in Web DB** (jamás persiste `FASTQ`, `BAM` ni `VCF` completos):
1. Nueva migración SQL `backend/migrations/<NNN>_genomic_context.sql` compatible con **PostgreSQL y SQLite** (mismo patrón que migraciones 084–096): tabla `user_genomic_contexts` (`id`, `user_id`, `context_version`, `genome_build`, `assay_type`, `encrypted_payload`, `payload_sha256`, `consent_version`, `consented_at`, `created_at`, `updated_at`, `deleted_at`).
2. `backend/app/data_access/genomic_context_repository.py`: CRUD + borrado duro compatible con `UserService.execute_account_deletion()` (RGPD/LOPDP Art. 17).
3. `backend/app/services/genomic_context_service.py`:
   - Cifrado autenticado (`Fernet` / `AES-GCM` derivado de `FIELD_ENCRYPTION_KEY`); falla cerrado (error explícito) si en producción falta la llave — nunca guarda en texto plano en producción.
   - Límite duro de tamaño de payload (ej. `MAX_PAYLOAD_BYTES = 128_000`) y rechazo explícito de encabezados `##fileformat=VCF` o secuencias `FASTQ` crudas.
   - Controlado por nueva flag `GENOMIC_CONTEXT_ENABLED` en `runtime_flags.py` (**nace apagada y no sembrada**, respetando `test_sealed_launch_flag_posture.py`).
4. Tests en `backend/tests/test_genomic_context_service.py`.

### Alcance Cerrado (Qué SÍ y Qué NO tocar)
- NO tocar `genotech.py`, `genotech_codex_service.py`, `nutraceuticals_unified.json` ni `frontend/`.
- NO encender `GENOMIC_CONTEXT_ENABLED` en `LANZAMIENTO_ENCENDIDAS`.

### Requisitos de Pruebas (CLAUDE.md §22)
1. Test-First (RED → GREEN):
   - Guardar un `GenomicContext` válido con consentimiento → en la columna SQL `encrypted_payload` **NO aparece en texto plano** ningún gen/alelo (ej. `"CYP2D6"`, `"*4"`, `"HFE"`) y al leer por el servicio se recupera idéntico.
   - Test diferencial de flag: con `GENOMIC_CONTEXT_ENABLED` apagada, lectura devuelve `None` y escritura levanta `404`/`FeatureDisabledError`; encendida, opera normalmente.
   - Control negativo 1: intentar guardar un string con `##fileformat=VCF` o > 128 KB es rechazado antes de tocar BD.
   - Control negativo 2: intentar guardar sin consentimiento explícito falla con error de dominio.
   - Test de borrado LOPDP/RGPD: al borrar la cuenta/contexto, desaparece de la tabla y retorna `None`.
2. Prueba de Rojo (sabotaje de cifrado o gate de flag → fallo verificado → restaurado).
3. Corre `pytest backend/tests/test_genomic_context_service.py backend/tests/characterization/test_sealed_launch_flag_posture.py -v` y `python tools/test_scope.py`.
4. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md` y actualiza `SOURCES_OF_TRUTH.md`.
5. Commit quirúrgico; NO hagas `git push`.
```

---

## ⚗️ WP-M07 — Motor de Fenoconversión (`Gen × Fármaco × Nutracéutico/Botánico`)

- **Carril:** `backend/` · **Dependencias:** `WP-M05`, `WP-M06` · **Hooks:** **SACRED** (lógica de seguridad farmacocinética — requiere frontera pura sin offload)
- **Perilla recomendada:** `Gemini Neon · Extra` *(VS Code: `Claude Opus · /effort xhigh`)*

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `backend/app/clinical_bridge/contracts.py`, `backend/app/clinical_bridge/kb_reader.py`, `backend/app/ai/cyp_profile_index.py` y `backend/app/data/seed/drug_reference.json`.

### Objetivo Único (WP-M07)
Implementar el motor determinista de **Fenoconversión Triple-Capa (`Gen × Fármaco × Nutracéutico/Botánico`)** en `backend/app/clinical_bridge/phenoconversion_engine.py` (≤ 300 líneas).

### Reglas Farmacológicas Exactas a Implementar (Cero Heurísticas de LLM)
1. Partir del fenotipo genético basal del paciente por enzima (`CYP2D6`, `CYP2C19`, `CYP2C9`, `CYP3A4/5`, `UGT1A1`, `COMT`, `P-gp/ABCB1`):
   - Si existe `GenomicContext` con `qc` válido, usar su `activity_score` (`AS`) y fenotipo basal (`PM`, `IM`, `NM`, `RM`, `UM`).
   - Si `assay_type == "microarray"` en `CYP2D6`, emitir `confidence = "low_cnv_blind"` y advertencia de limitación de número de copias.
   - Si no hay genotipo, asumir `NM` basal pero etiquetar `baseline_assumed_nm = True`.
2. Aplicar moduladores concomitantes (`ExposureRecord` activos o en *washout* incompleto) con potencia verificada (`strong` / `moderate` — **nunca disparar alertas por inhibidores débiles sin evidencia in vivo**, respetando el principio de `D-149` en `cyp_profile_index.py`):
   - Inhibidor **fuerte** en vía → `effective_AS = 0.0` (fenoconversión a `PM` funcional).
   - Inhibidor **moderado** en vía → `effective_AS = baseline_AS * 0.5` (ej. `IM` con `AS=1.0` cae a `0.5` → riesgo de acumulación severa).
   - Inductor **fuerte** en vía (ej. hipérico / rifampicina / carbamazepina) → alerta de **pérdida de eficacia terapéutica** (se separa estrictamente de inhibición; nunca mezclar sentidos opuestos).
3. Cruzar la enzima fenoconvertida contra todos los sustratos activos (`rx_drug`, `nutraceutical`, `controlled_alkaloid`):
   - Producir `PhenoconversionAlert` con: `enzyme`, `baseline_phenotype`, `effective_phenotype`, `culprit_exposures[]`, `affected_substrates[]`, `severity` (`critical`/`high`/`moderate`), `recommended_veto_ids[]` (solo puede vetar nutracéuticos/suplementos del catálogo — **jamás instruir al paciente suspender un fármaco `Rx` por su cuenta**; para `Rx` emite alerta obligatoria para el médico tratante), `evidence_grade`, `source_ids[]`.
4. Tests en `backend/tests/test_phenoconversion_engine.py`.

### Alcance Cerrado
- Solo crear `backend/app/clinical_bridge/phenoconversion_engine.py` y `backend/tests/test_phenoconversion_engine.py`.
- NO editar `cyp_profile_index.py` ni `pleiotropic_optimizer.py` todavía (eso es `WP-M12`).

### Requisitos de Pruebas (CLAUDE.md §22)
1. Test-First (RED → GREEN):
   - **Diferencial 1 (fenoconversión por nutracéutico):** `CYP2D6 *1/*4` (`IM`, `AS=1.0`) + `tamoxifeno` (sustrato `Rx`) sin berberina vs. añadiendo `berberine` (inhibidor moderado `CYP2D6`) → sube severidad, `effective_AS` cae a `0.5`, `berberine` entra en `recommended_veto_ids` y `tamoxifeno` NO se manda suspender sino que emite alerta de revisión médica.
   - **Diferencial 2 (inducción vs. inhibición):** `st_johns_wort` (inductor fuerte `CYP3A4`/`P-gp`) + anticoagulante/anticonceptivo → alerta de **pérdida de eficacia** (sentido `induce`, distinto de `inhibe`).
   - **Control negativo 1:** `CYP2D6 *1/*1` (`NM`) + `magnesium_glycinate` (sin interacción `CYP2D6`) → 0 alertas.
   - **Control negativo 2:** inhibidor etiquetado `weak` → 0 alertas (evita fatiga de alarmas `D-149`).
   - **Guardarraíl `microarray`:** `CYP2D6` reportado desde microarray lleva `confidence == "low_cnv_blind"`.
2. Prueba de Rojo (sabotaje de multiplicador `0.5` o del veto → rojo verificado → restaurado).
3. Corre `pytest backend/tests/test_phenoconversion_engine.py -v` y `python tools/test_scope.py`.
4. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md`.
5. Commit quirúrgico; NO hagas `git push`.
```

---

## ❤️‍🩹 WP-M08 — Motor de Carga `QTc`, Lavado (*Washout*) $5 \times t_{1/2}$ e Incompatibilidad Inter-Botánica

- **Carril:** `backend/` · **Dependencias:** `WP-M05` · **Hooks:** **SACRED** (prevención de arritmia fatal / síndrome serotoninérgico — requiere frontera pura sin offload)
- **Perilla recomendada:** `Gemini Neon · Extra` *(VS Code: `Claude Opus · /effort xhigh`)*

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `backend/app/clinical_bridge/contracts.py`, `backend/app/clinical_bridge/freshness.py` y `backend/app/ai/ethnobotanical_gate.py`.

### Objetivo Único (WP-M08)
Implementar `backend/app/clinical_bridge/safety_kinetics_engine.py` (≤ 300 líneas), un motor puro y auditable que resuelve tres problemas clínicos de alta letalidad:
1. **Calculadora de Lavado (*Washout*) Farmacocinético Real:**
   - Para todo `ExposureRecord` con `status == "recently_stopped"`, calcula `hours_elapsed` desde `last_dose_at` y evalúa si `hours_elapsed >= 5 * effective_half_life_hours` (~97% eliminación incluyendo metabolito activo: ej. fluoxetina + norfluoxetina ≥ 168–360 h).
   - Para inhibidores irreversibles de `MAO` (`phenelzine`, `tranylcypromine`, `isocarboxazid`), añade obligatoriamente **336 horas (14 días)** de resíntesis enzimática tras la eliminación.
   - Si el lavado está incompleto, el fármaco sigue considerándose **farmacológicamente activo** para todas las comprobaciones de interacción (`ISRS/IRSN/IMAO/litio`).
2. **Evaluador de Carga Acumulada de `QTc` (Riesgo de *Torsades de Pointes*):**
   - Exige `ECG` con `confirmed_by_human == True` y `freshness == fresh`; calcula y compara fórmula de Fridericia (preferida si FC < 60 o > 80 lpm) si se provee `QT` + `RR`/`HR`.
   - Evalúa simultáneamente: `QTc` basal (umbral amarillo ≥ 450 ms varón / ≥ 460 ms mujer; crítico ≥ 500 ms), electrolitos vigentes (`K+ < 3.8 mEq/L` o `Mg2+` bajo — si `K+` está caducado > 30 días, emite `stale_electrolytes_warning` en vez de asumir normalidad!), número de agentes con `qt_prolongation_signal == True`, y `CYP2D6 PM` si hay sustrato `hERG`/`QT`.
3. **Tabla de Incompatibilidad Inter-Botánica y Serotoninérgica (estrictamente reducción de daños, cero "desbloqueo" de consumo):**
   - Emite alertas críticas documentadas para combinaciones de alto riesgo (ej. `5-MeO-DMT` + `IMAO`/harmina = riesgo extremo; litio + triptaminas/psicodélicos = riesgo de convulsiones; `Kambó` + depleción electrolítica reciente < 72 h con agentes arritmogénicos; `ibogaína` + cualquier prolongador de `QTc` o `CYP2D6 PM`).
   - Jamás devuelve "apto para consumir" ni dosis de brebajes artesanales; devuelve únicamente `risk_level`, `blocking_factors[]`, `stale_data_warnings[]` y `specialist_referral`.
4. Tests en `backend/tests/test_safety_kinetics_engine.py`.

### Alcance Cerrado
- Solo crear `backend/app/clinical_bridge/safety_kinetics_engine.py` y `backend/tests/test_safety_kinetics_engine.py`.
- NO modificar `ethnobotanical_gate.py` ni ningún archivo de `frontend/`.

### Requisitos de Pruebas (CLAUDE.md §22)
1. Test-First (RED → GREEN):
   - **Diferencial *washout*:** fluoxetina (`effective_half_life_hours=240`) suspendida hace 7 días → `washout_complete == False` y dispara bandera roja ante `IMAO`; suspendida hace 55 días → `washout_complete == True`.
   - **Diferencial `QTc` + electrolitos:** `QTc=462 ms` + `K+=3.4` (fresco) + `citalopram` → `critical_qtc_risk`; mismo caso con `QTc=410 ms`, `K+=4.3` y sin fármacos `QT` → `low_risk`.
   - **Test anti-stale:** `K+=4.2` tomado hace 60 días NO se acepta como despeje electrolítico — emite `stale_electrolytes_warning`.
   - **Control negativo:** `ECG` con `confirmed_by_human=False` es rechazado antes de calcular riesgo.
2. Prueba de Rojo (sabotaje de la regla de 5 vidas medias o del chequeo de `K+` caducado → rojo verificado → restaurado).
3. Corre `pytest backend/tests/test_safety_kinetics_engine.py -v` y `python tools/test_scope.py`.
4. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md`.
5. Commit quirúrgico; NO hagas `git push`.
```

---

## 🧩 WP-M09 — Motor de Descarte Somático (Psicólogos), Selector Fenotipo-Primero y Siguiente Capa (VOI)

- **Carril:** `backend/` · **Dependencias:** `WP-M05` · **Hooks:** Lógica clínica nueva (requiere frontera)
- **Perilla recomendada:** `Gemini Neon · High` *(VS Code: `Claude Opus · /effort high`)*

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `backend/app/clinical_bridge/contracts.py`, `backend/app/clinical_bridge/freshness.py` y `backend/app/data/seed/content/genotech_articles/article_genotech_genotype_is_not_a_diagnosis.json`.

### Objetivo Único (WP-M09)
Crear tres módulos pequeños (≤ 250 líneas cada uno) y 100% deterministas dentro de `backend/app/clinical_bridge/`:
1. `somatic_psychometry.py` (**Puente para Psicólogos y Psiquiatras**):
   - Recibe escalas validadas (`PHQ-9`, `GAD-7`, `MDQ`, `ISI`, `AUDIT`, `DAST-10`, `PCL-5`) + observaciones de laboratorio.
   - Si `PHQ-9 >= 10`, `GAD-7 >= 10` o `ISI >= 15`, cruza automáticamente la **matriz de 8 imitadores somáticos tratables**: tiroides (`TSH`, `T4 libre`, `anti-TPO`), hierro (`ferritina` + `hs-CRP` + saturación de transferrina — detecta ferropenia sin anemia), `B12`/ácido metilmalónico/folato, `25-OH Vit D`, metabolismo (`HbA1c`/`HOMA-IR`), calcio sérico, inflamación (`hs-CRP`) y cribado de apnea/sueño. Reporta cuáles están **alterados** y cuáles **nunca se midieron** (`untested_somatic_mimics[]`).
   - Banderas rojas inmediatas: ítem 9 de `PHQ-9 > 0` → `crisis_referral_banner`; `MDQ` positivo → `bipolar_spectrum_screen_positive` (alerta de valoración psiquiátrica antes de cualquier antidepresivo en monoterapia o compuesto serotoninérgico).
2. `phenotype_gated_genetics.py` (**Selector Fenotipo-Primero**):
   - Implementa la regla estricta: ningún `nutrigenetic_modifier` (`MTHFR`, `GC`, `CYP2R1`, `FADS1`, `BCO1`, `APOE`, `COMT`) dispara una intervención si su biomarcador sanguíneo está óptimo o ausente.
   - Sí aplica **vetos duros** en `actionable_variants` (`HFE` + ferritina/TSAT altas → veto absoluto de hierro + derivación hematología; `LDLR`/`PCSK9` + `ApoB` alta → declaración explícita de que supera el techo nutracéutico + derivación cardiología preventiva).
   - Cuando el biomarcador SÍ está alterado (ej. homocisteína elevada + `MTHFR`), emite desempate de forma química (`5-MTHF`, riboflavina, colina) adjuntando la nota de disenso `ACMG` (PMID `23288205` / `32533132`).
3. `voi_planner.py` (**Planificador Progresivo Value-of-Information en 4 Capas**):
   - Dada la foto actual del usuario (Capa 0, 1, 2 o 3), calcula los **2 a 4 estudios siguientes con mayor valor de información** (ej. si tiene `LDL` calculado alto sin `ApoB`/`Lp(a)` → sugiere `ApoB` + `Lp(a)` una vez en la vida; si `ALT`/`HOMA-IR` elevados → `FibroScan`/ecografía; si `PHQ-9` alto sin `TSH`/`ferritina`/`B12` → panel mínimo de descarte somático; nunca sugiere `IgG` alimentaria).
4. `orchestrator.py`: ensambla `WP-M05`..`WP-M09` produciendo un `IntegratedReportContract` determinista completo.
5. Tests en `backend/tests/test_somatic_voi_and_orchestrator.py`.

### Alcance Cerrado
- Solo archivos dentro de `backend/app/clinical_bridge/` y `backend/tests/test_somatic_voi_and_orchestrator.py`.
- NO tocar motores heredados de `backend/app/ai/` ni `frontend/`.

### Requisitos de Pruebas (CLAUDE.md §22)
1. Test-First (RED → GREEN):
   - **Diferencial psicometría:** `PHQ-9=16` + `TSH=8.4` + `ferritina=11` → identifica ambos imitadores somáticos y lista los faltantes; `PHQ-9=2` con mismos laboratorios óptimos → 0 banderas somáticas de depresión.
   - **Diferencial `MDQ`:** `MDQ` positivo activa derivación psiquiátrica y bloqueo de sugerencias serotoninérgicas; `MDQ` negativo no.
   - **Diferencial fenotipo-primero:** `MTHFR TT` con `homocisteina=7.2` → 0 recomendaciones genéticas; `MTHFR TT` con `homocisteina=17.5` → desempate `5-MTHF` + nota `ACMG`.
   - **Control negativo VOI:** el planificador jamás recomienda marcadores deprecados (`IgG` alimentaria, `tiempo_sangria`).
   - **Determinismo del orquestador:** dos corridas con el mismo input producen `IntegratedReportContract` byte-idéntico (excluyendo timestamp).
2. Prueba de Rojo (sabotaje de la guarda fenotipo-primero de `MTHFR` → rojo verificado → restaurado).
3. Corre `pytest backend/tests/test_somatic_voi_and_orchestrator.py -v` y `python tools/test_scope.py`.
4. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md`.
5. Commit quirúrgico; NO hagas `git push`.
```

[⬆️ Volver al inicio](#-tabla-de-contenidos)
