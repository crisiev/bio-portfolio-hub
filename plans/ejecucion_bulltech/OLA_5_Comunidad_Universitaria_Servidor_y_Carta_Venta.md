# 🏛️ Ola 5 — Curación Universitaria por Pares, Infraestructura Híbrida & Carta de Venta PhD (`WP-M16` a `WP-M18`)

> [!NOTE]
> **Parte de [`plans/ejecucion_bulltech/`](./README.md).**  
> Cierra el círculo completo de tu visión: **(1)** habilita a tu comunidad universitaria (UNEMI y gremios) a curar evidencia científica real tipo `CIViC`/`PharmGKB` con verificación automática de `PMID`/`DOI`, **(2)** estandariza tu infraestructura para salir de `Render Free + SQLite dev` hacia `PostgreSQL 17 + Redis/Arq + DuckDB + MinIO + Rocky Linux 9 / AWS Batch`, y **(3)** genera la **Carta de Presentación Técnica (Case Study EN/ES + Audit Pack)** lista para PhDs, docentes, laboratorios y reclutadores internacionales.

---

## 📑 Tabla de Contenidos
- [WP-M16 — Flujo de Curación Universitaria por Pares (`CIViC`-style + Verificador `EuropePMC`)](#wp-m16--flujo-de-curación-universitaria-por-pares-civic-style--verificador-europepmc)
- [WP-M17 — Infraestructura de Datos & Servidor Híbrido (`Docker Compose PG17+Redis+MinIO` + Blueprint Rocky/AWS)](#wp-m17--infraestructura-de-datos--servidor-híbrido-docker-compose-pg17redisminio--blueprint-rockyaws)
- [WP-M18 — *System Design Case Study* Bilingüe (EN/ES) & Audit Pack para PhDs y Reclutadores](#wp-m18--system-design-case-study-bilingüe-enes--audit-pack-para-phds-y-reclutadores)

---

## 🎓 WP-M16 — Flujo de Curación Universitaria por Pares (`CIViC`-style + Verificador `EuropePMC`)

- **Carril:** `backend/` + `tools/` · **Dependencias:** `WP-M05`, `WP-M13` · **Hooks:** `RIGOR_PATHS` (migración SQL + flag apagada)
- **Perilla recomendada:** `Orchestrator (Neon)` o `Gemini Neon · High`

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `backend/app/clinical_bridge/contracts.py` (`EvidenceAssertion`), `backend/app/services/runtime_flags.py`, `backend/app/services/xp_ledger.py` y los últimos 5 archivos de `backend/migrations/`.

### Objetivo Único (WP-M16)
Construir el sistema de **Curación Científica Universitaria por Pares** (inspirado en `CIViC` y `PharmGKB`) detrás de una nueva flag `UNI_CURATION_ENABLED` (**apagada por defecto**), para que estudiantes de biotecnología/farmacia/medicina y docentes puedan proponer evidencia verificada (fitoterapia, etnofarmacología andino-amazónica, biomarcadores, interacciones) **sin jamás permitir pseudociencia ni texto sin cita real**:
1. Nueva migración SQL `backend/migrations/<NNN>_evidence_curation.sql` (compatible Postgres + SQLite): tabla `evidence_submissions` (`id`, `author_user_id`, `author_orcid`, `assertion_json`, `pmid_or_doi`, `source_verified_meta`, `status` [`draft`/`pending_peer_review`/`approved_peer_1`/`verified`/`rejected`], `reviewer_1_id`, `reviewer_2_id`, `rejection_reason`, `created_at`, `verified_at`).
2. `backend/app/services/evidence_curation_service.py`:
   - Valida cada envío contra el contrato `EvidenceAssertion` (`subject_id`, `predicate`, `object_id`, `evidence_framework`, `evidence_grade`, `source_id`).
   - **Verificador automático de fuente primaria (`EuropePMC REST API`):** antes de pasar a `pending_peer_review`, comprueba que el `PMID` o `DOI` existe realmente y guarda título/año/revista en `source_verified_meta` (con modo injectable/mock en tests). **Un `PMID` inventado o inexistente se rechaza con HTTP 422.**
   - **Regla anti-autovalidación (doble firma):** `reviewer_1_id != author_user_id` y `reviewer_2_id not in {author_user_id, reviewer_1_id}`. Solo tras la firma del segundo revisor (rol `docente`/`curador_senior`) pasa a `verified` y emite XP en `xp_ledger.py` + constancia citable de autoría.
   - **Aislamiento estricto:** ninguna fila en `pending_peer_review` o `rejected` puede contaminar el runtime clínico (`kb_reader.py`).
3. Router `backend/app/routers/curation.py` registrado bajo `/api/curation` en `backend/app/main.py` (gated por `UNI_CURATION_ENABLED`).
4. Tests en `backend/tests/test_evidence_curation.py`.

### Alcance Cerrado
- Solo `backend/` (migración, repositorio, servicio, router, `runtime_flags.py`, `main.py`, tests). NO tocar `frontend/` ni `nutraceuticals_unified.json`.
- NO encender `UNI_CURATION_ENABLED` en `LANZAMIENTO_ENCENDIDAS`.

### Requisitos de Pruebas (CLAUDE.md §22)
1. Test-First (RED → GREEN):
   - **Control negativo 1 (`PMID` falso):** envío con `PMID` inexistente en verificador → rechazado (`422`), nunca llega a `pending_peer_review`.
   - **Control negativo 2 (auto-revisión):** el mismo usuario que creó la ficha intenta aprobarse como `reviewer_1` o `reviewer_2` → rechazado (`403`).
   - **Test diferencial de promoción:** flujo completo `author` → `reviewer_1` → `reviewer_2` cambia `status` a `verified` y expone la ficha en el listado de evidencia verificada + registro de autoría/ORCID; con una sola firma sigue fuera de `verified`.
   - **Gate de flag:** con `UNI_CURATION_ENABLED` apagada, el router devuelve `404` / `enabled: false`.
2. Prueba de Rojo (sabotaje de la regla `reviewer_1 != author` → fallo verificado → restaurado).
3. Corre `pytest backend/tests/test_evidence_curation.py backend/tests/characterization/test_sealed_launch_flag_posture.py -v` y `python tools/test_scope.py`.
4. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md` y actualiza `SOURCES_OF_TRUTH.md`.
5. Commit quirúrgico; NO hagas `git push`.
```

---

## 🖥️ WP-M17 — Infraestructura de Datos & Servidor Híbrido (`Docker Compose PG17+Redis+MinIO` + Blueprint Rocky/AWS)

- **Carril:** `infra/` + raíz `docker-compose*.yml` + `docs/runbooks/` · **Dependencias:** `WP-M13` · **Hooks:** `RIGOR_PATHS` si toca `render.yaml` (NO tocar `render.yaml` en este WP salvo necesidad explícita)
- **Perilla recomendada:** `Gemini Neon · High` o `Orchestrator (Neon)`

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `docker-compose.yml`, `backend/Dockerfile`, `render.yaml` y `docs/runbooks/` (lista los runbooks existentes antes de escribir uno nuevo).

### Objetivo Único (WP-M17)
Preparar la infraestructura profesional de `bull.tech` para eliminar la brecha SQLite↔Postgres en local, desacoplar tareas largas en colas asíncronas y dejar listo el despliegue en un **servidor Linux propio/universitario (`Rocky Linux 9`) o VPS dedicado** (sin romper el deploy actual en Render):
1. Crear `docker-compose.pro.yml` (aditivo, sin romper el `docker-compose.yml` actual) levantando el stack completo de producción en local o VPS:
   - `postgres:17-alpine` (OLTP real con healthcheck y volumen persistente; elimina divergencias SQLite↔Postgres).
   - `redis:7-alpine` (cola asíncrona de trabajos).
   - `minio/minio` (almacenamiento S3-compatible local cifrado para PDFs y artefactos temporales con política de expiración).
   - `api` (`FastAPI` conectada a Postgres 17 + montaje solo-lectura de `biocore_kb*.duckdb`).
   - `worker` (esqueleto limpio de worker asíncrono `Arq`/`Redis` en `backend/app/workers/clinical_worker.py` para desacoplar jobs pesados de la petición HTTP).
   - `caddy` (reverse proxy con TLS automático y cabeceras de seguridad).
2. Crear runbook operativo completo en `docs/runbooks/HYBRID_SERVER_ROCKY_AND_AWS_BATCH.md` cubriendo con comandos exactos verificables:
   - Hardening de **Rocky Linux 9** (`SELinux enforcing`, `firewalld`, `LUKS`, `ZFS RAID1`, `NUT` para UPS, `Cloudflare Zero-Trust Tunnel` sin puertos públicos, `Tailscale` para `SSH`/`SLURM`/`Grafana`, backups `restic + GPG`).
   - Arquitectura **AWS Batch Spot + S3 KMS** para `biocore-pgx` (subida por URL prefirmada → ejecución efímera → webhook `HMAC-SHA256` con solo `GenomicContext` de ~20 KB → expiración automática del crudo en S3 + alarmas FinOps de presupuesto).
   - Plan paso a paso de migración sin downtime desde `Render Free` a VPS dedicado (eliminando el cold-start de 53 s y el timeout de shutdown de 30 s).
3. Test de validación en `backend/tests/test_infra_pro_compose.py` (valida sintaxis YAML de `docker-compose.pro.yml`, ausencia de secretos hardcodeados en texto plano, presencia de healthchecks y que `clinical_worker.py` importa y registra tareas limpiamente).

### Alcance Cerrado
- NO modificar `render.yaml`, ni credenciales, ni `frontend/`.
- Jamás escribir contraseñas reales en `docker-compose.pro.yml` (solo variables `${VAR:?required}` documentadas en `.env.pro.example`).

### Requisitos de Pruebas
1. Test-First (`backend/tests/test_infra_pro_compose.py`):
   - Verifica estructura YAML, variables parametrizadas (control negativo: falla si hay passwords literales), healthchecks en `postgres` y `redis`, y smoke import del worker.
   - Si Docker está disponible en el host, corre `docker compose -f docker-compose.pro.yml config --quiet` para validación nativa.
2. Prueba de Rojo (introducir temporalmente un secreto literal o quitar healthcheck → fallo verificado → restaurado).
3. Corre `pytest backend/tests/test_infra_pro_compose.py -v` y `python tools/test_scope.py`.
4. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md`.
5. Commit quirúrgico; NO hagas `git push`.
```

---

## 🏆 WP-M18 — *System Design Case Study* Bilingüe (EN/ES) & Audit Pack para PhDs y Reclutadores

- **Carril:** `docs/` · **Dependencias:** `WP-M11`, `WP-M14`, `WP-M16`, `WP-M17`
- **Perilla recomendada:** `Gemini Neon · Medium` o `Gemini Neon · High` *(VS Code: `Claude Opus · /effort medium`)*

### PROMPT ATOMIZADO (Copiar y pegar en ventana nueva dentro de `bull.tech`)

```markdown
Lee primero: `AGENTS.md`, `CLAUDE.md`, `backend/app/data_access/SOURCES_OF_TRUTH.md`, `docs/SYSTEM_BEHAVIOR_SEALED.md`, `tools/biocore_etl/out/build_manifest.json` (si ya fue generado), y los resultados reales medidos de `pytest` y cobertura en el repo.

### Objetivo Único (WP-M18)
Generar la **Carta de Presentación Técnica Irrefutable** de Christian para PhDs, profesores universitarios, laboratorios, clínicas y reclutadores internacionales de bioinformática/healthtech, basada **100% en métricas empíricamente medidas en el código (cero claims sin verificar)**:
1. `docs/architecture/SYSTEM_DESIGN_CASE_STUDY_EN.md` (en inglés técnico impecable, ≤ 350 líneas — listo para enlazar en CV, LinkedIn, GitHub y correos a PhDs/PIs).
2. `docs/architecture/SYSTEM_DESIGN_CASE_STUDY_ES.md` (espejo en español — listo para decanato, docentes UNEMI, médicos y laboratorios en LATAM).
3. Qué DEBE contener cada versión (con cifras reales ejecutadas en el momento de escribir, nunca inventadas):
   - **Problema que resuelve:** Por qué las plataformas de bienestar fallan (curación artesanal, horóscopo de SNPs, caja negra de LLMs, ceguera ante fármacos reales) y cómo `laboratorio.bio` resuelve esto como **Nodo Puente** entre laboratorios, profesionales avalados, academia y usuarios.
   - **Arquitectura de Datos y Ontologías:** Separación `OLTP (PostgreSQL)` + `OLAP/Knowledge Graph (DuckDB/Parquet/Biolink)` + `Object Storage (S3/MinIO)`; adopción de `LOINC`, `UCUM`, `RxNorm`, `ATC`, `CIMA`, `OpenFDA`, `CPIC`, `ChEMBL`, `Reactome`, `LiverTox`, `HL7 FHIR`.
   - **Motores Clínicos Deterministas (Non-Device CDSS):** Fenoconversión `Gen × Fármaco × Nutracéutico`, carga `QTc` + lavado $5 \times t_{1/2}$, descarte somático para psicólogos, selección fenotipo-primero, optimizador Set-Cover y aislamiento total entre comunidad gamificada y *Brief Clínico* auditable.
   - **Pipeline Bioinformático y Validación (`biocore-pgx`):** `Nextflow DSL2 + Docker + PharmCAT/Cyrius` con concordancia medida contra `GIAB/GeT-RM`, análisis de reto `CYP2D6` y sesgo de ancestría en poblaciones latinoamericanas (`PEL`/`CLM`).
   - **Ingeniería de Calidad y Madurez Epistemológica:** Estrategia TDD con pruebas diferenciales, controles negativos y pruebas de rojo; gobernanza `DECISION_LOG`/`FINDINGS_LOG`; lista explícita de lo que el sistema **rechaza por rigor científico** (`IgG` alimentaria, `MTHFR` aislado como diagnóstico, docking 3D *in silico* en clínica, prescripción en B2C, pseudociencia).
4. Script reproductor de métricas `tools/generate_audit_pack_stats.py` que imprime desde código/tests/manifiestos las cifras exactas citadas en el Case Study (para que nunca queden stale).

### Alcance Cerrado
- Solo `docs/architecture/SYSTEM_DESIGN_CASE_STUDY_EN.md`, `docs/architecture/SYSTEM_DESIGN_CASE_STUDY_ES.md` y `tools/generate_audit_pack_stats.py`.
- REGLA DE HIERRO: **Ninguna cifra puede escribirse de memoria.** Cada número (moléculas, nodos del grafo, pruebas Interlab clasificadas, fármacos `RxNorm`, tests en verde, líneas de cobertura) debe salir del output real de `tools/generate_audit_pack_stats.py` ejecutado en esta sesión.
- Cero siglas inventadas; cero referencias a `_plans/`.

### Requisitos de Verificación
1. Ejecutar `python tools/generate_audit_pack_stats.py` y comprobar que 100% de las cifras de ambos Case Studies coinciden con la salida real.
2. Verificar enlaces relativos internos (0 links rotos).
3. Registra `D-NNN` en `docs/decisions/DECISION_LOG.md`.
4. Commit quirúrgico; NO hagas `git push`.
```

[⬆️ Volver al inicio](#-tabla-de-contenidos)
