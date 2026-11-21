# 📐 03 — Contratos Tipados, Motor Clínico Determinista y Especificación TDD

> [!NOTE]
> **Parte 3 de 7 de la Suite [`plans/`](./README.md).**  
> Especifica los **5 contratos de datos tipados** (compatibles con `Pydantic v2` y `HL7 FHIR R4`), los **4 algoritmos clínicos deterministas** que conforman `biocore-cds`, la **ingesta progresiva en 4 capas (*Value-of-Information*)** y el **banco de pruebas TDD** que escribirás a mano para dominar el dominio sin acoplar a ciegas a `bull.tech`.

---

## 📑 Tabla de Contenidos
- [1. Filosofía del Motor: Determinismo Auditable, Cero Caja Negra](#1-filosofía-del-motor-determinismo-auditable-cero-caja-negra)
- [2. Los 5 Contratos Tipados Fundacionales (Especificación de Esquema)](#2-los-5-contratos-tipados-fundacionales-especificación-de-esquema)
- [3. Los 4 Algoritmos Centrales de `biocore-cds`](#3-los-4-algoritmos-centrales-de-biocore-cds)
- [4. Ingesta Progresiva en 4 Capas (*Value-of-Information*)](#4-ingesta-progresiva-en-4-capas-value-of-information)
- [5. Integración Exacta con los Motores Maduros de `bull.tech`](#5-integración-exacta-con-los-motores-maduros-de-bulltech)
- [6. Especificación de Pruebas TDD (Red-Green-Refactor para Escribir a Mano)](#6-especificación-de-pruebas-tdd-red-green-refactor-para-escribir-a-mano)

---

## 🧭 1. Filosofía del Motor: Determinismo Auditable, Cero Caja Negra

Para que este motor sirva simultáneamente como **uso personal confiable**, **copiloto B2B para profesionales avalados (Non-Device CDSS)** y **prueba irrefutable ante PhDs/ingenieros senior**, se rige por tres leyes de software:

1. **Separación estricta Datos vs. Motor vs. Explicación:**
   - **Datos (`biocore-etl`):** DuckDB/Parquet versionado con provenance (`LOINC`, `RxNorm`, `CPIC`, `ChEMBL`, `LiverTox`).
   - **Motor (`biocore-cds`):** Python puro + `Pydantic v2`, **100% determinista**, sin llamadas de red ni LLMs en el camino crítico. Dado el mismo expediente + la misma versión de KB, produce exactamente el mismo hash de salida.
   - **Capa de Lenguaje / Asistencia (opcional):** Un LLM solo se usa fuera del cálculo para **(a)** extraer datos de PDFs/fotos de `ECG`/laboratorio que **un humano confirma explícitamente** y **(b)** traducir el JSON determinista ya validado a lenguaje claro para el paciente.
2. **Inmutabilidad de evidencia:** Ninguna regla dispara una alerta o recomendación sin adjuntar su `evidence_grade`, su `source_id` (`PMID`/`CPIC`/`FDA`) y la regla exacta que la activó.
3. **Respeto a los límites de archivo:** Cada submódulo en `src/domain/` o `src/services/` se mantiene por debajo de **200–300 líneas** (ver [`../CONVENCIONES.md`](../CONVENCIONES.md)).

---

## 📦 2. Los 5 Contratos Tipados Fundacionales (Especificación de Esquema)

Estos son los **5 esquemas** que construirás a mano en Python (`Pydantic v2` + JSON Schema exportable) para representar cualquier paciente, estudio o afirmación biomédica con interoperabilidad hacia `HL7 FHIR R4`.

### Contrato 1 — `ClinicalObservation` (La entrada multimodal universal)
Unifica sangre, orina, hallazgos de imagen (`FibroScan`, `CAC`, `DEXA`, `ETT`), electrofisiología (`ECG QTc`, `MAPA`), función respiratoria (`VO2max`, espirometría), psicometría (`PHQ-9`, `GAD-7`, `MDQ`) y wearables (`HRV`, `CGM`).

| Campo | Tipo | Obligatorio | Invariantes / Reglas de validación |
|---|---|---|---|
| `observation_id` | `str` (UUID) | Sí | Identificador único de medición. |
| `code_system` | `Literal["LOINC","SNOMED","LOCAL_CANONICAL"]` | Sí | Priorizar `LOINC` para laboratorios y escalas psicométricas. |
| `code` | `str` | Sí | Ej. `2093-3` (colesterol), `44261-6` (`PHQ-9` total), `8636-3` (`QTc`). |
| `canonical_id` | `str` | Sí | Compatibilidad con `bull.tech` (ej. `apob`, `potasio`, `qtc_ms`, `phq9_score`). |
| `modality` | `Literal["blood","urine","stool","imaging_finding","electrophysiology","functional","psychometry","wearable"]` | Sí | Permite aplicar TTL y reglas por modalidad. |
| `value_numeric` | `Optional[float]` | Condicional | Obligatorio si `value_type == "quantitative"`. |
| `value_coded` | `Optional[str]` | Condicional | Obligatorio si es hallazgo cualitativo/categórico (ej. `esteatosis_grado_2`, `h_pylori_positivo`). |
| `unit_ucum` | `Optional[str]` | Condicional | Unidad canónica `UCUM` (`mg/dL`, `mmol/L`, `ms`, `mL/min/1.73m2`, `kPa`). |
| `collected_at` | `datetime` (UTC) | Sí | Nunca fecha futura. |
| `ttl_days` | `int` | Sí | Calculado por capa: `K+`/`Na+`/`PA` (15–30 d), metabólico/renal (90 d), `ECG QTc` (180 d), `DEXA`/`CAC` (365–1095 d), psicometría (14–30 d). |
| `clinical_role` | `Literal["modifiable_target","therapeutic_drug_monitoring","hard_stop_context","somatic_mimic_screen","functional_reserve"]` | Sí | Evita que un marcador tumoral o autoinmune termine en el optimizador nutracéutico. |
| `biomarker_tier` | `Literal["vanguardia","vigente","enganoso_solo","deprecado"]` | Sí | Si es `enganoso_solo`, el motor verifica `requires_companion`. |
| `confirmed_by_human` | `bool` | Sí | Obligatorio `True` para datos extraídos por OCR/Vision (especialmente `QTc` y dosis). |

### Contrato 2 — `ExposureRecord` (Fármacos, nutracéuticos, botánicos y sustancias)
Modela toda molécula exógena en el mismo plano farmacocinético para detectar colisiones y calcular lavados reales.

| Campo | Tipo | Obligatorio | Invariantes / Reglas de validación |
|---|---|---|---|
| `exposure_id` | `str` | Sí | Identificador único del registro. |
| `substance_id` | `str` | Sí | `RxCUI` (fármacos) o `InChIKey`/`molecule_id` (nutracéuticos/botánicos). |
| `atc_code` | `Optional[str]` | No | Código terapéutico OMS (clave puente con `CIMA` y `drug_reference.json`). |
| `substance_class` | `Literal["rx_drug","otc","nutraceutical","botanical_standardized","botanical_unstandardized","controlled_alkaloid"]` | Sí | Si es `botanical_unstandardized`, el motor marca incertidumbre de concentración (variación hasta 10x). |
| `offering_class` | `Literal["sellable","reference","educational","cautionary"]` | Sí | Invariante de `bull.tech`: todo `rx_drug` es estrictamente `"reference"`. |
| `route` | `Literal["oral","topical","inhalation","sublingual","parenteral"]` | Sí | Alimenta el filtro `route_reach` para no cruzar efectos tópicos/aromáticos con séricos sin evidencia. |
| `dose_value` & `dose_unit` | `Optional[float]`, `Optional[str]` | No | Nunca inferido si el usuario no lo declara. |
| `status` | `Literal["active","recently_stopped","planned_for_clinician_review"]` | Sí | `recently_stopped` activa el cálculo matemático de *washout*. |
| `last_dose_at` | `Optional[datetime]` | Condicional | Requerido si `status == "recently_stopped"`. |
| `effective_half_life_hours` | `Optional[float]` | Condicional | Debe incluir **metabolitos activos** (ej. fluoxetina + norfluoxetina ≈ 168–360 h, no solo 48 h). |

### Contrato 3 — `GenomicContext` (El puente de ~20 KB entre `empleoBio` y `bull.tech`)
Nunca contiene secuencias crudas (`FASTQ`/`BAM`) ni genomas completos; solo el resumen farmacogenómico y accionable validado con métricas de control de calidad.

| Campo | Tipo | Obligatorio | Invariantes / Reglas de validación |
|---|---|---|---|
| `context_version` | `str` | Sí | Versión semántica del contrato (ej. `"1.0.0"`). |
| `genome_build` | `Literal["GRCh38"]` | Sí | Rechazar coordenadas sin build explícito o `GRCh37` sin *liftover* validado. |
| `assay_type` | `Literal["wgs_30x","wes","pgx_panel","microarray"]` | Sí | **Regla crítica:** si `assay_type == "microarray"`, los genes con variación de número de copias (`CYP2D6`, `HLA`) se marcan obligatoriamente `confidence = "low_cnv_blind"`. |
| `pipeline_provenance` | `dict` | Sí | Versiones exactas de `PharmCAT`, `Cyrius/Aldy`, `CPIC`, `ClinVar` y fecha de corrida. |
| `pgx_diplotypes` | `list[PgxDiplotype]` | Sí | Cada ítem: `gene` (`HGNC`), `diplotype` (ej. `*1/*4`), `activity_score` (opcional), `phenotype` (`PM`/`IM`/`NM`/`RM`/`UM`/`Indeterminate`), `qc_min_dp` ($\ge 20$), `qc_min_gq` ($\ge 30$), `caller` (`pharmcat`/`cyrius`). |
| `actionable_variants` | `list[ActionableVariant]` | Sí | Solo variantes `ClinVar` `Pathogenic`/`Likely_pathogenic` de lista `ACMG SF` (ej. `HFE`, `LDLR`, `APOB`, `PCSK9`, `KCNQ1`, `BRCA1/2`) con `hgvs_c`, `hgvs_p`, `zygosity`, `clinvar_stars` ($\ge 2$). |
| `nutrigenetic_modifiers` | `list[GeneticModifier]` | Sí | Variantes de efecto menor (`MTHFR`, `GC`, `CYP2R1`, `FADS1`, `BCO1`, `APOE`, `COMT`) etiquetadas explícitamente `trigger_policy = "phenotype_gated_only"`. |
| `inferred_ancestry_group` | `Optional[str]` | No | Necesario para advertir calibración o pérdida de transferibilidad si en el futuro se consultan puntuaciones `PRS` en población latinoamericana (`AMR`). |

### Contrato 4 — `EvidenceAssertion` (El contrato del grafo compilado y de la curación universitaria)
Ninguna arista del conocimiento (ni automática del ETL ni curada por estudiantes universitarios) existe sin este envoltorio:

| Campo | Tipo | Obligatorio | Invariantes / Reglas de validación |
|---|---|---|---|
| `assertion_id` | `str` | Sí | Hash determinista de `(subject, predicate, object, source_id)`. |
| `subject_id` & `subject_type` | `str`, Biolink enum | Sí | Ej. `RxCUI:36437` (sertralina) o `HGNC:2625` (`CYP2D6`). |
| `predicate` | Biolink enum | Sí | `inhibits`, `induces`, `substrate_of`, `prolongs_qtc`, `depletes_nutrient`, `modulates_biomarker`, `contraindicated_with`. |
| `object_id` & `object_type` | `str`, Biolink enum | Sí | Destino canónico (gen, fármaco, biomarcador `LOINC`, vía `Reactome`). |
| `potency_or_effect` | `Optional[dict]` | No | Ej. `{"metric": "Ki_nM", "value": 12.4}` o `{"metric": "ldl_pct_change", "value": -55.0}`. |
| `evidence_framework` | `Literal["CPIC","GRADE","LIVERTOX","FDA_LABEL","PRECLINICAL"]` | Sí | Nunca mezclar niveles de marcos distintos en la misma escala. |
| `evidence_grade` | `str` | Sí | `CPIC`: `1A/1B/2A/2B/3/4` · `GRADE`: `High/Moderate/Low/VeryLow` · `LiverTox`: `A/B/C/D/E`. |
| `source_id` | `str` | Sí | `PMID:...`, `DOI:...`, `FDA_SPL:...`, `CPIC:...` (verificado por script contra API real). |
| `review_status` | `Literal["etl_official","peer_reviewed_human","pending_review"]` | Sí | Solo `etl_official` y `peer_reviewed_human` entran al runtime clínico. |

### Contrato 5 — `IntegratedReportContract` (La salida integral multipropósito)
Una sola salida JSON estructurada de la que se derivan **dos vistas limpias**: la **Vista Educativa/Comunidad** (para el usuario) y el **Brief Clínico Austero de 2 páginas** (para el médico, psiquiatra o psicólogo, sin elementos RPG).

- `patient_snapshot`: edad, sexo biológico, fecha del cálculo, versiones exactas del motor y de las fuentes (`CPIC`, `OpenFDA`, `LOINC`).
- `data_freshness_audit`: lista de observaciones **vigentes** vs. **caducadas por TTL** (un `K+` de hace 60 días se marca `stale` y no autoriza despeje cardíaco).
- `critical_alerts_and_hard_stops`: valores críticos, marcadores `hard_stop_context`, riesgo de `QTc` acumulado, colisiones `washout`, derivaciones urgentes por especialidad.
- `pharmacogenomics_and_phenoconversion`: diplotipos relevantes, tabla `Gen × Fármaco × Nutracéutico/Botánico`, advertencias `CPIC 1A/1B` listas para revisión médica.
- `somatic_psychometry_crosswalk`: cruce entre escalas (`PHQ-9`/`GAD-7`/`MDQ`/`ISI`) y descartes orgánicos (`TSH`, ferritina, `B12`, vitamina D, `hs-CRP`, apnea) — diseñado específicamente para psicólogos y psiquiatras.
- `terrain_and_cofactor_layer`: intervenciones de fisiología basal (`VO2max`, músculo, sueño) y cofactores/nutracéuticos **estrictamente separados por nivel de evidencia** (`A/B` vs. `C Exploratorio`), filtrados por las colisiones previas.
- `next_best_information`: los 2–4 estudios de la siguiente capa con mayor **Valor de Información** según los hallazgos actuales.

---

## ⚙️ 3. Los 4 Algoritmos Centrales de `biocore-cds`

### Algoritmo 1 — Motor de Fenoconversión (`Gen × Fármaco × Nutracéutico/Botánico`)
Extiende la lógica que ya tienes en `bull.tech/backend/app/ai/cyp_profile_index.py` (donde hoy todos los usuarios son tratados como metabolizadores normales `*1/*1`):
1. Toma el `activity_score` genético basal del gen (`CYP2D6`, `CYP2C19`, `CYP2C9`, `CYP3A4/5`, `UGT1A1`, `COMT`).
   - Ejemplo estándar `CPIC` para `CYP2D6`: `AS = 0` (`PM`), `0 < AS < 1.25` (`IM`), `1.25 ≤ AS ≤ 2.25` (`NM`), `AS > 2.25` (`UM`).
2. Aplica el multiplicador de **fenoconversión por inhibidores/inductores concomitantes** (modelo validado clínicamente, p. ej. metodología de ajuste por inhibidor fuerte/moderado):
   - Inhibidor **fuerte** activo (fármaco como fluoxetina/paroxetina/bupropión o compuesto potente como piperina/goldenseal sobre su vía): multiplica `AS × 0.0` (convierte a `PM` funcional).
   - Inhibidor **moderado** activo (ej. berberina sobre `CYP2D6`/`CYP2C9`, curcumina sobre `UGT1A1`, EGCG/quercetina sobre `COMT`): multiplica `AS × 0.5` (un `IM` con `AS = 1.0` cae a `0.5` → riesgo de acumulación severa).
   - Inductor **fuerte** (ej. hipérico/*St. John's Wort*, rifampicina, carbamazepina sobre `CYP3A4`/`P-gp`): eleva aclaramiento → alerta de **pérdida de eficacia terapéutica** (fallo de anticonceptivos, anticoagulantes, inmunosupresores).
3. **Acción automática:** si el usuario toma un sustrato `Rx` afectado, el motor **veta** el nutracéutico/botánico causante de fenoconversión antes de que entre al optimizador Set-Cover y genera una alerta de prioridad máxima para el médico.

### Algoritmo 2 — Score de Carga `QTc` y Lavado (*Washout*) por Vida Media
1. **Cálculo de lavado real:** Si `ExposureRecord.status == "recently_stopped"`, calcula horas transcurridas desde `last_dose_at`. Regla farmacocinética estándar: se requieren **5 vidas medias efectivas** ($5 \times t_{1/2}$) para eliminar ~97% del fármaco **y su metabolito activo principal** (para `IMAO` irreversibles, además se añaden 14 días fijos para resíntesis enzimática de `MAO`). Si `horas_transcurridas < 5 * t_half`, el fármaco sigue marcándose **farmacológicamente presente**.
2. **Carga acumulada de `QTc` (Riesgo de *Torsades de Pointes*):**
   Evalúa simultáneamente 5 factores:
   - `QTc` basal en `ECG` (fórmula Fridericia preferida sobre Bazett si FC > 80 o < 60 lpm; bandera amarilla ≥ 450 ms en varones / ≥ 460 ms en mujeres; bandera roja crítica ≥ 500 ms o aumento > 60 ms).
   - Electrolitos vigentes (TTL ≤ 30 días): `K+ < 3.8 mEq/L` o `Mg2+` bajo.
   - Número de agentes concomitantes con riesgo `QT` conocido (antipsicóticos, citalopram/escitalopram, macrólidos, metadona, ondansetrón, ibogaína).
   - Presencia de `PM` en la vía de aclaramiento de ese agente (ej. `CYP2D6 PM`).
   - Presencia de bradicardia o cardiopatía estructural (`ETT`).

### Algoritmo 3 — Descarte Somático Estructurado para Psicólogos y Psiquiatras
Cuando existe una escala psicométrica elevada (`PHQ-9 ≥ 10`, `GAD-7 ≥ 10`, `ISI ≥ 15`) o queja neurocognitiva:
1. Verifica automáticamente una **matriz de 8 imitadores orgánicos tratables**:
   - Tiroides (`TSH`, `T4 libre`, `anti-TPO`)
   - Reservas de hierro (`ferritina` + `hs-CRP` + saturación de transferrina — detecta ferropenia sin anemia)
   - Eje metilación/mielina (`vitamina B12`, `ácido metilmalónico`, `folato`, `homocisteína`)
   - Eje metabólico-inflamatorio (`HbA1c`, `HOMA-IR`, `hs-CRP`, `25-OH Vitamina D`)
   - Calcio sérico (`hipercalcemia` imita depresión/fatiga)
   - Función hepática/renal y electrolitos
   - Cribado de apnea del sueño / arquitectura del sueño
   - Uso/abstinencia de sustancias (`AUDIT`/`DAST-10`) y fármacos depresógenos.
2. Verifica banderas de **derivación psiquiátrica/urgente inmediata**: ítem 9 de `PHQ-9 > 0` (protocolo de crisis), `MDQ` positivo (cribado de espectro bipolar — alerta crítica antes de antidepresivos en monoterapia o cualquier compuesto serotoninérgico), antecedentes de psicosis.
3. Si el paciente ya usa psicofármacos o el psiquiatra evalúa iniciarlos, adjunta el resumen **`CPIC` de psiquiatría (`CYP2D6` + `CYP2C19` + `HLA-A/B`)**.

### Algoritmo 4 — Selector Fenotipo-Primero (*Phenotype-Gated Modifier*)
- **Invariante inviolable:** El genotipo en `nutrigenetic_modifiers` **nunca** crea una intervención si el biomarcador sérico correspondiente está óptimo o ausente.
- Solo interviene en dos escenarios:
  1. **Veto duro independiente del objetivo:** `HFE` patogénico + ferritina/saturación elevadas → veto absoluto de hierro y vitamina C alta con comidas ricas en hierro + derivación hematológica.
  2. **Desempate de forma química cuando el biomarcador SÍ está alterado:** homocisteína elevada + `MTHFR` → prioriza `5-MTHF` + riboflavina (`B2`) + colina/betaína (y declara explícitamente el consenso `ACMG` de que el marcador clínico es la homocisteína, no el genotipo solo).

---

## 🎯 4. Ingesta Progresiva en 4 Capas (*Value-of-Information*)

Tu software pregunta solo lo necesario en cada etapa y recomienda el siguiente examen con mayor retorno diagnóstico/preventivo por dólar:

| Capa | Costo aprox. | Qué recolecta | Qué entrega inmediatamente | Regla que dispara la siguiente capa |
|---|---|---|---|---|
| **Capa 0 — Basal** | USD 0 (5 min) | Edad, sexo biológico, cintura/estatura, presión arterial, lista de medicamentos/suplementos, sueño, ejercicio, objetivo + `PHQ-9`/`GAD-7` opcional. | Interacciones fármaco-suplemento inmediatas, alertas de hábitos y **orden sugerida mínima de Capa 1** (10–15 exámenes). | Siempre recomendable como chequeo basal anual. |
| **Capa 1 — Panel Basal Inteligente** | USD 60–120 | Hemograma, glucosa + insulina (`HOMA-IR`), `HbA1c`, perfil lipídico + **`ApoB`**, `ALT/AST/GGT`, creatinina + **`Cistatina C`**, `TSH/T4L`, **`hs-CRP`**, ferritina + hierro, `25-OH Vit D`, `B12`, **`K+`/`Na+`**, orina con **`uACR`**. | Mapa metabólico/orgánico completo, descarte de imitadores somáticos y plan basal de terreno/cofactores. | Cada alteración abre **solo su rama** de Capa 2. |
| **Capa 2 — Profundización Dirigida** | Variable según rama | • Cardio: `Lp(a)` (1 vez/vida), `CAC` o Eco-Doppler.<br/>• Hígado/Metabólico: Ecografía / `FibroScan`, `CGM` 14 días.<br/>• Psico/Fatiga: `anti-TPO`, `MMA`, `MDQ`, Polisomnografía.<br/>• Fármacos/Riesgo cardíaco: `ECG 12D (QTc)`, `ETT`, panel `PGx`. | Estrategia de precisión y *Brief Clínico* listo para especialista (cardiólogo, endocrinólogo, hematólogo, psiquiatra, psicólogo). | Interés en prevención vitalicia o polifarmacia compleja. |
| **Capa 3 — Activos Vitalicios** | USD 250–600 (1 sola vez) | **`30x WGS`** (re-anotable año tras año) + **`DEXA`** + **`VO2max`** medido. | Capa permanente `CPIC`/`ACMG`, composición corporal real y techo cardiorrespiratorio medido. | Re-anotación automática cuando salen nuevas guías `CPIC`/`ClinVar`. |

---

## 🔌 5. Integración Exacta con los Motores Maduros de `bull.tech`

Cuando `biocore-cds` esté maduro y validado en el Anillo 2, se conecta a `bull.tech` sin romper ni uno solo de los sellos existentes (`docs/SYSTEM_BEHAVIOR_SEALED.md`):

1. `genomic_context_service.py` (nuevo servicio separado de `genotech.py`, detrás de `runtime_flag`): guarda únicamente el `GenomicContext` (~20 KB) cifrado con `FIELD_ENCRYPTION_KEY`.
2. `cyp_profile_index.py`: recibe opcionalmente `pgx_diplotypes` para escalar alertas por fenoconversión sin romper la firma actual cuando no hay genotipo.
3. `pleiotropic_optimizer.py` y `poly_pharmacy_engine.py`: consumen la lista de vetos (`HFE`, fenoconversión severa, carga `QTc`, `hard_stop_context`) para podar candidatos antes del Set-Cover y ajustar el límite de carga simultánea.
4. `gene_graph.json` (`GenoTech` Códex): proyecta opcionalmente un modo de estudio personal (*solo lectura*, respetando el sello `J7`) que ilumina qué nodos de los 1,210 del grafo aparecen en tu archivo genómico.
5. `html_pdf/`: **solo aquí** se crea una nueva plantilla minimalista de 2 páginas (`clinical_brief_pro.html`) para médicos y psicólogos, sin tocar las 17 plantillas selladas actuales.

---

## 🧪 6. Especificación de Pruebas TDD (Red-Green-Refactor para Escribir a Mano)

Siguiendo [`../AGENTS.md`](../AGENTS.md) §2 y §3, tú escribirás estas pruebas primero (RED), comprobarás que fallan, y luego programarás el código mínimo en `src/` hasta verlas en verde (GREEN). **Todo test requiere prueba diferencial + control negativo** (nunca un falso verde):

1. **`test_contract_validation.py`:**
   - Rechaza `ClinicalObservation` con `collected_at` en el futuro o `modality == "electrophysiology"` sin `confirmed_by_human=True`.
   - Rechaza `GenomicContext` con `genome_build != "GRCh38"` o `assay_type == "microarray"` que declare alta confianza en `CYP2D6`.
   - Rechaza `EvidenceAssertion` sin `source_id` válido o con `review_status == "pending_review"` intentando entrar al motor clínico.
2. **`test_ttl_freshness.py`:**
   - Un potasio (`K+`) de hace 45 días se marca `stale=True` y bloquea cualquier evaluación de seguridad eléctrica; el mismo valor de hace 5 días pasa como `fresh=True`.
   - Un `GenomicContext` de hace 5 años sigue `fresh=True` (TTL vitalicio), pero señala aviso si `cpic_guideline_version` quedó desactualizada.
3. **`test_phenoconversion_engine.py`:**
   - **Diferencial:** `CYP2D6 *1/*4` (`IM`, `AS=1.0`) + fármaco sustrato (`tamoxifeno` o `metoprolol`) **sin** berberina → alerta nivel `moderate`; al añadir `berberine` (inhibidor moderado `CYP2D6`), `AS` cae a `0.5` → se dispara fenoconversión severa y `berberine` queda vetada del protocolo.
   - **Control negativo:** `CYP2D6 *1/*1` (`NM`) con suplemento sin interacción `CYP2D6` (ej. magnesio glicinato) → 0 alertas de fenoconversión.
4. **`test_washout_and_qtc.py`:**
   - Fluoxetina suspendida hace 7 días (`effective_half_life_hours=240`) → sigue activa (`washout_complete=False`) y dispara alerta crítica ante cualquier `IMAO` o compuesto serotoninérgico; a los 55 días (>5 vidas medias) → `washout_complete=True`.
   - `QTc = 462 ms` + `K+ = 3.4 mEq/L` + `citalopram` → nivel `critical_qtc_risk` + derivación cardiológica/psiquiátrica.
5. **`test_somatic_psychometry_crosswalk.py`:**
   - `PHQ-9 = 16` + `TSH = 8.4` + `ferritina = 11` → emite bandera de **dos imitadores somáticos tratables** y sugerencia de evaluación médica antes de atribuir origen puramente psicológico.
   - `MDQ` positivo → bloquea recomendación de agentes serotoninérgicos/estimulantes y emite bandera de interconsulta psiquiátrica.
6. **`test_phenotype_gated_genetics.py`:**
   - `MTHFR C677T (TT)` con `homocisteina = 7.2 µmol/L` (óptima) → **0** recomendaciones disparadas por el genotipo.
   - `MTHFR C677T (TT)` con `homocisteina = 17.5 µmol/L` (elevada) → sugiere `5-MTHF` + `B2` + colina con nota explícita del consenso `ACMG`.
   - `HFE C282Y` homocigoto + `ferritina = 480 ng/mL` → **veto absoluto** de hierro y derivación a hematología.

[⬆️ Volver al inicio](#-tabla-de-contenidos)
