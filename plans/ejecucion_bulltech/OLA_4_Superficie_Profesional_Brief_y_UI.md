# 🩺 Ola 4 — API Clínica, Brief Austero de 2 Páginas & Proyección Flutter (`WP-M13` a `WP-M15`)

> [!NOTE]
> **Parte de [`plans/ejecucion_bulltech/`](./README.md).**  
> Expone el motor multimodal de forma controlada detrás de flags apagadas, genera el **Brief Clínico Austero de 2 páginas** (cero RPG, citas primarias visibles) para médicos y psicólogos sin tocar los 17 baselines dorados de PDF, y proyecta en Flutter los **subtítulos funcionales** de los roles (*Alquimista/Sanador/Erudito/Practicante*) + la **Ingesta Progresiva de 4 Capas** con confirmación humana obligatoria.  
> **Separación estricta de carriles (`D-3794`):** `WP-M13` y `WP-M14` tocan `backend/`; `WP-M15` toca exclusivamente `frontend/`.

---

## 📑 Tabla de Contenidos
- [WP-M13 — Router `/api/clinical-bridge/*` + Audit Log + Feature Flags Apagadas](#wp-m13--router-apiclinical-bridge--audit-log--feature-flags-apagadas)
- [WP-M14 — Plantilla PDF Austera: *Brief Clínico Profesional* (2 Páginas, Cero RPG)](#wp-m14--plantilla-pdf-austera-brief-clínico-profesional-2-páginas-cero-rpg)
- [WP-M15 — Flutter: Subtítulos Funcionales de Gremios + Ingesta Multimodal Progresiva (4 Capas)](#wp-m15--flutter-subtítulos-funcionales-de-gremios--ingesta-multimodal-progresiva-4-capas)

---

## 🌐 WP-M13 — Router `/api/clinical-bridge/*` + Audit Log + Feature Flags Apagadas

- **Carril:** `backend/` · **Dependencias:** `WP-M12` · **Hooks:** `RIGOR_PATHS` (endpoints con PHI/auth + migración audit log)
- **Perilla recomendada:** `Gemini Neon · High` o `Orchestrator (Neon)` *(VS Code: `Claude Opus · /effort high`)*

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `backend/app/main.py` (sección `include_router`), `backend/app/routers/genotech.py` (como patrón de router limpio detrás de flag), `backend/app/services/runtime_flags.py`, `backend/app/services/genomic_context_service.py` y `backend/app/clinical_bridge/orchestrator.py`.

### Objetivo Único (WP-M13)
Exponer la API REST de la nueva capa multimodal en `backend/app/routers/clinical_bridge.py` (registrada en `backend/app/main.py` bajo `/api/clinical-bridge`) completamente protegida por `CLINICAL_BRIDGE_ENABLED` (**apagada por defecto**):
1. Endpoints estrictamente autenticados (jamás anónimos para datos del usuario):
   - `GET /api/clinical-bridge/status`: devuelve `{"enabled": bool, "genomic_enabled": bool, "kb_version": str}` (misma semántica que `/api/genotech/hub` para que Flutter distinga "apagado" de "vacío").
   - `POST /api/clinical-bridge/evaluate`: recibe `{observations: list[ClinicalObservation], exposures: list[ExposureRecord], include_stored_genomics: bool}` → ejecuta `clinical_bridge.orchestrator.evaluate(...)` y devuelve `IntegratedReportContract` determinista.
   - `POST /api/clinical-bridge/genomic-context` y `DELETE /api/clinical-bridge/genomic-context`: delega a `genomic_context_service` (solo si `CLINICAL_BRIDGE_ENABLED` **y** `GENOMIC_CONTEXT_ENABLED` están encendidas en serie), exigiendo `consent_version` explícito.
   - `GET /api/clinical-bridge/genomic-context/gene-graph-overlay`: proyección educativa solo-lectura sobre `gene_graph.json` (`educational_overlay_only: True`).
2. **Audit Log hospitalario mínimo:** registrar en `audit_logger.py` (o tabla dedicada sin escribir PHI en claro en logs de texto ni en Sentry) todo evento `clinical_bridge_evaluate` y `genomic_context_write/delete` con `actor_id`, `action`, `timestamp` y `payload_sha256`.
3. Prefijar todos los modelos Pydantic de request/response con `ClinicalBridge*` para no colisionar nombres en el esquema OpenAPI (lección documentada en `genotech.py:195`).
4. Tests en `backend/tests/test_clinical_bridge_router.py`.

### Alcance Cerrado
- Solo `backend/app/routers/clinical_bridge.py`, registro mínimo en `backend/app/main.py` y tests en `backend/tests/test_clinical_bridge_router.py`.
- NO tocar `frontend/` en este commit (`D-3794`).
- NO encender `CLINICAL_BRIDGE_ENABLED` en `LANZAMIENTO_ENCENDIDAS`.

### Requisitos de Pruebas (CLAUDE.md §22)
1. Test-First (RED → GREEN):
   - Flag apagada: `/status` responde `200` con `enabled: false`; `/evaluate` y `/genomic-context` responden `404` (no filtran superficie apagada).
   - Flag encendida sin auth: responde `401`.
   - Flag encendida con auth: `/evaluate` ejecuta el Benchmark 3 (psicometría + `QTc` + *washout*) y devuelve el contrato completo con alertas trazables.
   - Control negativo: enviar un `ECG` con `confirmed_by_human: false` responde `422` en el borde Pydantic.
   - Verificar que el log/audit emitido no contiene en claro los valores clínicos ni alelos (scrubbing PHI).
2. Prueba de Rojo (sabotaje del guard de flag o de auth → fallo confirmado → restaurado).
3. Corre `pytest backend/tests/test_clinical_bridge_router.py backend/tests/characterization/test_sealed_launch_flag_posture.py -v` y `python tools/test_scope.py`.
4. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md`.
5. Commit quirúrgico; NO hagas `git push`.
```

---

## 📄 WP-M14 — Plantilla PDF Austera: *Brief Clínico Profesional* (2 Páginas, Cero RPG)

- **Carril:** `backend/` · **Dependencias:** `WP-M13` · **Hooks:** Nuevo artefacto en `html_pdf/` (SIN tocar los 17 baselines dorados existentes)
- **Perilla recomendada:** `Orchestrator (Neon)` o `Gemini Hydrogen · Extra`

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `backend/app/ai/html_pdf/canonical_renderer.py`, `backend/app/ai/html_pdf/_template_strings.py`, `backend/app/services/pdf_artifact.py` y `backend/app/clinical_bridge/contracts.py`.

### Objetivo Único (WP-M14)
Crear una **nueva plantilla HTML→PDF completamente independiente y austera** (`Clinical Brief — 2 páginas`) destinada a ser llevada por el paciente a consulta o leída en 60 segundos por un médico, psiquiatra o psicólogo, **sin tocar ninguno de los templates ni los 17 baselines dorados del informe nutracéutico actual**:
1. Nueva plantilla `backend/app/ai/html_pdf/templates/clinical_brief_pro.html` + generador `backend/app/ai/html_pdf/clinical_brief_builder.py` (bilingüe ES/EN desde diccionario dedicado, cero strings hardcodeados).
2. **Estética y contenido estrictamente clínicos (Non-Device CDSS):**
   - **CERO vocabulario RPG** (ni *Alquimista*, ni *Sanador*, ni *XP*, ni *Grado*, ni *Mystery Box*, ni emojis).
   - **Página 1 — Seguridad y Resumen Ejecutivo Clínico:** Encabezado de trazabilidad (fecha, versión de KB/CPIC, sello explícito *"Herramienta de apoyo a la decisión — No constituye diagnóstico ni prescripción médica"*), tabla de **Alertas Críticas / Hard Stops / Carga `QTc` / Lavado (*Washout*)**, tabla de **Farmacogenómica y Fenoconversión (`Gen × Fármaco × Nutracéutico`)** con grado `CPIC`/`GRADE` y `PMID`/fuente FDA visible en cada fila.
   - **Página 2 — Contexto Multimodal, Descarte Somático y Siguiente Capa:** Estado de frescura (observaciones vigentes vs. caducadas por TTL), bloque **Descarte Somático para Psicología/Psiquiatría** (escalas `PHQ-9`/`GAD-7`/`MDQ` vs. imitadores orgánicos medidos y faltantes), capa de terreno/cofactores separada estrictamente en `Evidencia A/B` vs. `Exploratorio C`, y **Brecha de Información (2–4 estudios sugeridos de mayor VOI)** + lista de preguntas concretas para el profesional tratante.
3. Endpoint `POST /api/clinical-bridge/brief-pdf` en `routers/clinical_bridge.py` (detrás de `CLINICAL_BRIDGE_ENABLED`), devolviendo stream/bytes o ruta gestionada vía `pdf_artifact.py` (jamás dentro de `app/static/` ni `pdf_blob` en Neon).
4. Tests en `backend/tests/test_clinical_brief_pdf.py`.

### Alcance Cerrado
- NO editar las plantillas PDF existentes ni regenerar los 17 baselines dorados de `bull.tech`.
- NO tocar `frontend/`.

### Requisitos de Pruebas (CLAUDE.md §22)
1. Test-First (RED → GREEN):
   - Render HTML determinista en **ES y EN** sobre el Benchmark 1 (`GIAB` fenoconversión) y Benchmark 3 (psicometría + `QTc` + *washout*).
   - Test de contenido real (no solo forma): en ES aparecen los títulos españoles y los PMIDs/fuentes; en EN aparecen los títulos ingleses; el HTML resultante contiene **0** términos prohibidos (`Alquimista`, `Mystery Box`, `XP`, `receta médica`, `prescribimos`).
   - Test de seguridad de almacenamiento: ningún archivo generado cae en `app/static/`.
   - Control negativo: el aviso legal no-diagnóstico/no-prescripción siempre está presente; si se quita, el test falla.
2. Prueba de Rojo (sabotaje del filtro de idioma o del aviso legal → fallo verificado → restaurado).
3. Corre `pytest backend/tests/test_clinical_brief_pdf.py -v` y `python tools/test_scope.py` (confirmar que los 17 dorados previos siguen intactos).
4. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md`.
5. Commit quirúrgico; NO hagas `git push`.
```

---

## 📱 WP-M15 — Flutter: Subtítulos Funcionales de Gremios + Ingesta Multimodal Progresiva (4 Capas)

- **Carril:** `frontend/` · **Dependencias:** `WP-M13`, `WP-M14` · **Hooks:** Carril visual/Flutter (`D-2746`: captura primero para lo visual + tests de comportamiento para contratos/confirmación humana)
- **Perilla recomendada:** `Gemini Hydrogen · High` *(VS Code: `Claude Sonnet · /effort high`)*

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md` (en especial §22 sobre capa visual `D-2746`), `frontend/AGENTS.md`, `docs/architecture/CRITERIO_UX.md`, `frontend/lib/l10n/app_es.arb`, `frontend/lib/l10n/app_en.arb`, y cómo consume flags `/api/genotech/hub` en `frontend/lib/`.

### Objetivo Único (WP-M15 — CARRIL FRONTEND EXCLUSIVO)
Ejecutar dos mejoras limpias en Flutter sin romper el alma gamificada de `laboratorio.bio`:
1. **Subtítulos Funcionales Bilingües (ES + EN en ARB):**
   - Mantener los nombres icónicos de las 4 Sendas/Roles (*Alquimista*, *Sanador*, *Erudito*, *Practicante*) añadiendo en sus tarjetas de onboarding/perfil/gremios el **descriptor profesional claro** vía claves ARB bilingües (cero literales hardcodeados):
     - Alquimista → *"Formulación, Bioprocesos y Control de Calidad (CoA)"* / *"Formulation, Bioprocesses & Quality Control (CoA)"*
     - Sanador → *"Práctica Clínica, Psicología y Acompañamiento"* / *"Clinical Practice, Psychology & Care"*
     - Erudito → *"Curación de Evidencia y Bioinformática"* / *"Evidence Curation & Bioinformatics"*
     - Practicante → *"Monitoreo Biométrico y Bio-optimización"* / *"Biometric Tracking & Bio-optimization"*
2. **Consola de Ingesta Multimodal Progresiva (4 Capas) — Detrás de `CLINICAL_BRIDGE_ENABLED`:**
   - Nueva pantalla/flujo limpio en `frontend/lib/screens/clinical_bridge/` que consulta `GET /api/clinical-bridge/status` al entrar: **si `enabled == false`, no renderiza ningún botón muerto** (regla `F-011`).
   - Cuando está encendida, guía al usuario/profesional en 4 capas progresivas (Capa 0 Basal → Capa 1 Panel Sanguíneo → Capa 2 Profundización: `ECG QTc`, Psicometría `PHQ-9`/`GAD-7`/`MDQ`, Fármacos/Lavado → Capa 3 `GenomicContext` JSON mínimo con modal de consentimiento explícito).
   - **Tarjeta obligatoria de confirmación humana para `ECG QTc` y dosis:** el botón de enviar permanece deshabilitado hasta que el usuario marque explícitamente la confirmación de lectura (*«Confirmo que el QTc de X ms coincide con mi informe»*).
   - Botón de descarga del **Brief Clínico Austero (2 pág.)** (`/api/clinical-bridge/brief-pdf`).
3. Widget tests + `flutter analyze` + capturas móvil (claro y oscuro) evaluadas contra `CRITERIO_UX.md`.

### Alcance Cerrado
- Tocar EXCLUSIVAMENTE `frontend/` (`lib/`, `l10n/`, `test/`). **NO tocar `backend/` ni `tools/`** (regla de carriles `D-3794`).
- Respetar el sistema i18n (`python tools/i18n_harness/scan_hardcoded_literals.py` en 0 literales nuevos).

### Requisitos de Pruebas
1. Widget tests en `frontend/test/screens/clinical_bridge_screen_test.dart`:
   - Con `status.enabled == false`, la superficie no expone controles muertos.
   - Con `status.enabled == true`, intentar enviar un `ECG QTc` sin marcar el checkbox de confirmación humana mantiene bloqueado el submit; al marcarlo, habilita y envía `confirmed_by_human: true`.
   - Verificar render bilingüe ES y EN de los 4 subtítulos funcionales.
2. Ejecutar `flutter analyze`, `flutter test frontend/test/screens/clinical_bridge_screen_test.dart` y capturas móvil (claro/oscuro) según `AGENTS.md` §Visual layer.
3. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md`.
4. Commit quirúrgico solo de `frontend/` (+ ledger); NO hagas `git push`.
```

[⬆️ Volver al inicio](#-tabla-de-contenidos)
