# 🚀 Ejecución Agéntica `bull.tech` (`laboratorio.bio`) — Fábrica de Prompts Atomizados (Wave M)

> [!IMPORTANT]
> **Estrategia de Doble Velocidad (Pivote Operacional):**
> - **`empleoBio`** = Tu gimnasio de **práctica deliberada a mano** (para entrevistas, live-coding, Linux, Nextflow, Docker, R y dominio personal cuando tienes bloques de estudio).
> - **`bull.tech` (`laboratorio.bio`)** = Tu **producto público y carta de presentación de rigor científico**, construido a máxima velocidad mediante **Ingeniería de Software Agéntica Gobernada por Contratos** (prompts atomizados + TDD con sabotaje en rojo + fuentes primarias oficiales + logs `D-NNN` + hooks de frontera).
>
> **Por qué esto SÍ impresiona a PhDs, docentes y reclutadores:** Cualquiera genera una app superficial con IA en un fin de semana. Nadie puede replicar sin meses de diseño riguroso una plataforma con ontologías reales (`LOINC`, `RxNorm`, `CPIC`, `ChEMBL`, `LiverTox`), motores deterministas sin caja negra, trazabilidad de decisiones y pruebas diferenciales verificables.

---

## 📑 Tabla de Contenidos
- [1. Cómo Usar Esta Fábrica (Protocolo del Orquestador Humano)](#1-cómo-usar-esta-fábrica-protocolo-del-orquestador-humano)
- [2. Grafo de Dependencias de las 5 Olas (`WP-M01` a `WP-M18`)](#2-grafo-de-dependencias-de-las-5-olas-wp-m01-a-wp-m18)
- [3. Tabla Maestra de los 18 Work Packages, Carriles y Perillas](#3-tabla-maestra-de-los-18-work-packages-carriles-y-perillas)
- [4. Guardarraíles Inviolables de `bull.tech` (Recordatorio para Todo Agente)](#4-guardarraíles-inviolables-de-bulltech-recordatorio-para-todo-agente)
- [5. Paralelismo Seguro (Qué Olas Pueden Correr a la Vez y Cuáles NO)](#5-paralelismo-seguro-qué-olas-pueden-correr-a-la-vez-y-cuáles-no)

---

## 🎛️ 1. Cómo Usar Esta Fábrica (Protocolo del Orquestador Humano)

Tu rol al ejecutar esta suite en `bull.tech` es **Arquitecto Jefe y Gatekeeper**:

1. **Una ventana limpia por Work Package (`WP`):** Abre un chat nuevo en `c:\Users\BullTech\Documents\bull.tech` (Antigravity IDE o VS Code Claude Code), selecciona la **familia de modelo y perilla** indicada en la tabla de la Sección 3, y pega íntegro el bloque `PROMPT ATOMIZADO` del `WP` elegido.
2. **Nunca saltes dependencias:** Cada `WP` lista sus prerequisitos exactos. Si un `WP` anterior no está commiteado y en verde, no lances el siguiente.
3. **Audita la salida en 3 minutos (no en 3 horas):** Antes de aceptar un `WP`, exige exactamente 4 pruebas observables al agente:
   - (a) Output real de `pytest` (test diferencial + control negativo).
   - (b) Evidencia de **Prueba de Rojo** (sabotaje manual fallando y restaurado).
   - (c) `python tools/test_scope.py` (verificación de impacto sin romper sellos existentes).
   - (d) `git status` + commit quirúrgico sin cruzar carriles (`backend/` vs. `frontend/`).
4. **Control de publicación (`autoDeploy` en `main`):** Recuerda que en `bull.tech`, `git push` a `main` despliega en Render. Apila commits verificados en local (o rama de integración) y **haz `git push` solo cuando tú lo decidas** tras verificar que todas las superficies nuevas nacen tras una `runtime_flag` apagada.
5. **Espejo de práctica en `empleoBio`:** Cada semana, elige **una** pieza clave que tus agentes construyeron en `bull.tech` (por ejemplo, el algoritmo de fenoconversión o el parser `PharmCAT`) y replícala o profundízala a mano en `empleoBio` para dominar cada línea en entrevistas técnicas.

---

## 🗺️ 2. Grafo de Dependencias de las 5 Olas (`WP-M01` a `WP-M18`)

```mermaid
flowchart TB
    subgraph O1["OLA 1 — ETL & Ontología Oficial (tools/biocore_etl/)"]
        M01["WP-M01: Framework ETL DuckDB/Parquet + LOINC/UCUM (Interlab 851)"]
        M02["WP-M02: ETL Fármacos (RxNorm + CIMA + OpenFDA)"]
        M03["WP-M03: ETL Farmacogenómica & Genética (CPIC + PharmVar + ClinVar)"]
        M04["WP-M04: ETL Dianas, Vías y Toxicología (ChEMBL + Reactome + LiverTox + LOTUS)"]
        M01 --> M02 & M03 & M04
    end

    subgraph O2["OLA 2 — Contratos Multimodales & Motor Determinista (backend/)"]
        M05["WP-M05: 5 Contratos Pydantic/FHIR + Lector DuckDB/Slices"]
        M06["WP-M06: GenomicContext Service + Migración SQL Cifrada (097+)"]
        M07["WP-M07: Motor Fenoconversión (Gen x Fármaco x Nutra/Botánico)"]
        M08["WP-M08: Motor Carga QTc + Washout 5x t1/2 + Inter-Botánica"]
        M09["WP-M09: Motor Descarte Somático (Psicólogos) + Fenotipo-Primero + VOI"]
        M01 & M02 & M03 & M04 --> M05
        M05 --> M06 & M08 & M09
        M06 --> M07
    end

    subgraph O3["OLA 3 — Pipeline Genómico & Integración Segura"]
        M10["WP-M10: Pipeline Nextflow + Docker + PharmCAT/Cyrius (GIAB/GeT-RM)"]
        M11["WP-M11: Suite de 4 Pacientes Benchmark + Regresión End-to-End"]
        M12["WP-M12: Puente Flag-Gated hacia Motores Maduros de bull.tech"]
        M06 & M07 & M08 & M09 --> M11
        M10 --> M11
        M11 --> M12
    end

    subgraph O4["OLA 4 — API Clínica, Brief Austero & UI Flutter"]
        M13["WP-M13: Router /api/clinical-bridge + Runtime Flags (Apagadas)"]
        M14["WP-M14: Plantilla PDF Brief Clínico Austero (2 pág. Médicos/Psicólogos)"]
        M15["WP-M15: Flutter — Subtítulos Funcionales + Consola Multimodal 4 Capas"]
        M12 --> M13
        M13 --> M14 & M15
    end

    subgraph O5["OLA 5 — Comunidad Universitaria, Servidor & Carta de Venta"]
        M16["WP-M16: Flujo de Curación Universitaria por Pares (tipo CIViC + EuropePMC)"]
        M17["WP-M17: Infraestructura Docker Compose (PG17+Redis/Arq+MinIO) + Blueprint Rocky/AWS"]
        M18["WP-M18: System Design Case Study EN/ES + Audit Pack para PhDs y Reclutadores"]
        M05 --> M16
        M13 --> M17
        M11 & M14 & M16 & M17 --> M18
    end
```

---

## 📋 3. Tabla Maestra de los 18 Work Packages, Carriles y Perillas

| WP | Documento | Carril | Riesgo / Hooks `bull.tech` | Modelo y Perilla Recomendada (sin versión fija) |
|---|---|---|---|---|
| **WP-M01** | [`OLA_1_ETL_y_Ontologia_LOINC_RxNorm_CPIC.md`](./OLA_1_ETL_y_Ontologia_LOINC_RxNorm_CPIC.md) | `tools/` | Medio (nuevo ETL) | `Orchestrator (Neon)` o `Gemini Neon · High` (VS Code: `Claude Opus · /effort high`) |
| **WP-M02** | [`OLA_1_ETL_y_Ontologia_LOINC_RxNorm_CPIC.md`](./OLA_1_ETL_y_Ontologia_LOINC_RxNorm_CPIC.md) | `tools/` | Medio (fuentes oficiales) | `Orchestrator (Neon)` o `Gemini Hydrogen · Extra` |
| **WP-M03** | [`OLA_1_ETL_y_Ontologia_LOINC_RxNorm_CPIC.md`](./OLA_1_ETL_y_Ontologia_LOINC_RxNorm_CPIC.md) | `tools/` | Alto (dato farmacogenómico) | `Gemini Neon · High` o `Claude Opus · /effort high` |
| **WP-M04** | [`OLA_1_ETL_y_Ontologia_LOINC_RxNorm_CPIC.md`](./OLA_1_ETL_y_Ontologia_LOINC_RxNorm_CPIC.md) | `tools/` | Medio-Alto (bioensayos + toxicología) | `Orchestrator (Neon)` o `Gemini Neon · High` |
| **WP-M05** | [`OLA_2_Contratos_Multimodales_y_Motor_CDS.md`](./OLA_2_Contratos_Multimodales_y_Motor_CDS.md) | `backend/` | Alto (contratos núcleo) | `Gemini Neon · Extra` o `Claude Opus · /effort xhigh` |
| **WP-M06** | [`OLA_2_Contratos_Multimodales_y_Motor_CDS.md`](./OLA_2_Contratos_Multimodales_y_Motor_CDS.md) | `backend/` | Alto (`RIGOR_PATHS`: migración SQL + cifrado) | `Gemini Neon · High` o `Claude Opus · /effort high` |
| **WP-M07** | [`OLA_2_Contratos_Multimodales_y_Motor_CDS.md`](./OLA_2_Contratos_Multimodales_y_Motor_CDS.md) | `backend/` | **SACRED** (seguridad farmacocinética) | `Gemini Neon · Extra` o `Claude Opus · /effort xhigh` (puro, sin offload) |
| **WP-M08** | [`OLA_2_Contratos_Multimodales_y_Motor_CDS.md`](./OLA_2_Contratos_Multimodales_y_Motor_CDS.md) | `backend/` | **SACRED** (`QTc` + *washout* letal) | `Gemini Neon · Extra` o `Claude Opus · /effort xhigh` (puro, sin offload) |
| **WP-M09** | [`OLA_2_Contratos_Multimodales_y_Motor_CDS.md`](./OLA_2_Contratos_Multimodales_y_Motor_CDS.md) | `backend/` | Alto (descarte somático + psicometría) | `Gemini Neon · High` o `Claude Opus · /effort high` |
| **WP-M10** | [`OLA_3_Puente_Pipeline_Genomico_y_Benchmarks.md`](./OLA_3_Puente_Pipeline_Genomico_y_Benchmarks.md) | `tools/` o repo `biocore-pgx` | Alto (pipeline bioinformático + GeT-RM) | `Orchestrator (Neon)` o `Claude Opus · /effort high` |
| **WP-M11** | [`OLA_3_Puente_Pipeline_Genomico_y_Benchmarks.md`](./OLA_3_Puente_Pipeline_Genomico_y_Benchmarks.md) | `backend/tests/` | Alto (integración end-to-end) | `Orchestrator (Neon)` o `Gemini Neon · High` |
| **WP-M12** | [`OLA_3_Puente_Pipeline_Genomico_y_Benchmarks.md`](./OLA_3_Puente_Pipeline_Genomico_y_Benchmarks.md) | `backend/` | **SACRED** (`CLAUDE_ONLY_PATHS`: `cyp_profile_index`, `pleiotropic_optimizer`) | `Gemini Neon · Extra` o `Claude Opus · /effort xhigh` (o `Claude Fable · /effort xhigh`) |
| **WP-M13** | [`OLA_4_Superficie_Profesional_Brief_y_UI.md`](./OLA_4_Superficie_Profesional_Brief_y_UI.md) | `backend/` | Alto (`RIGOR_PATHS`: router + flags + auth) | `Gemini Neon · High` o `Orchestrator (Neon)` |
| **WP-M14** | [`OLA_4_Superficie_Profesional_Brief_y_UI.md`](./OLA_4_Superficie_Profesional_Brief_y_UI.md) | `backend/` | Medio-Alto (nueva plantilla PDF sin tocar selladas) | `Orchestrator (Neon)` o `Gemini Hydrogen · Extra` |
| **WP-M15** | [`OLA_4_Superficie_Profesional_Brief_y_UI.md`](./OLA_4_Superficie_Profesional_Brief_y_UI.md) | `frontend/` | Medio (Flutter UI + ARB + capturas) | `Gemini Hydrogen · High` o `Claude Sonnet · /effort high` |
| **WP-M16** | [`OLA_5_Comunidad_Universitaria_Servidor_y_Carta_Venta.md`](./OLA_5_Comunidad_Universitaria_Servidor_y_Carta_Venta.md) | `backend/` + `tools/` | Medio-Alto (curación PR + EuropePMC) | `Orchestrator (Neon)` o `Gemini Neon · High` |
| **WP-M17** | [`OLA_5_Comunidad_Universitaria_Servidor_y_Carta_Venta.md`](./OLA_5_Comunidad_Universitaria_Servidor_y_Carta_Venta.md) | `infra/` (Docker/Rocky/AWS) | Medio-Alto (`docker-compose` + seguridad) | `Gemini Neon · High` o `Orchestrator (Neon)` |
| **WP-M18** | [`OLA_5_Comunidad_Universitaria_Servidor_y_Carta_Venta.md`](./OLA_5_Comunidad_Universitaria_Servidor_y_Carta_Venta.md) | `docs/` (ambos repos) | Bajo-Medio (síntesis empírica + EN/ES) | `Gemini Neon · Medium/High` o `Claude Opus · /effort medium` |

---

## 🛡️ 4. Guardarraíles Inviolables de `bull.tech` (Recordatorio para Todo Agente)

Todo prompt de esta fábrica ya embebe estas reglas de `bull.tech/CLAUDE.md` y `bull.tech/AGENTS.md`:
1. **Nunca borrar archivos:** todo archivo descartado se mueve con `mv` a `_archivacion/<YYYY-MM-DD>_<motivo>/`.
2. **Nunca editar datos clínicos existentes sin autorización:** no tocar las 369 moléculas de `nutraceuticals_unified.json` ni los 17 baselines dorados de PDF; los nuevos motores y artefactos ETL nacen **en capas aditivas nuevas**.
3. **Toda superficie nueva nace APAGADA (`runtime_flag`):** clave ausente = `False` (`CLINICAL_BRIDGE_ENABLED`, `GENOMIC_CONTEXT_ENABLED`, `UNI_CURATION_ENABLED`), registrada y respetando `test_sealed_launch_flag_posture.py`.
4. **Frontera legal inviolable:** `offering_class="reference"` en todos los fármacos; cero lenguaje de prescripción en B2C; transparencia total de reglas y citas primarias en B2B (`Non-Device CDSS`).
5. **Respeto a `GenoTech` (`J7`):** `genotech.py` y `genotech_codex_service.py` jamás procesan ni persisten genomas de usuarios.
6. **Cero referencias a `_plans/` desde comentarios de código** (`CLAUDE.md` §20).
7. **Separación de carriles (`D-3794`):** un commit de `backend/`/`tools/` jamás mezcla archivos de `frontend/`.
8. **Test-First + Prueba de Rojo:** todo `WP` de código exige test diferencial + control negativo + sabotaje manual en rojo + `python tools/test_scope.py` + registro `D-NNN` en `docs/decisions/DECISION_LOG.md`.

---

## ⚡ 5. Paralelismo Seguro (Qué Olas Pueden Correr a la Vez y Cuáles NO)

- **Sí pueden correr en paralelo (en worktrees separados o carpetas disjuntas):**
  - `WP-M02`, `WP-M03` y `WP-M04` (una vez cerrado `WP-M01`).
  - `WP-M08`, `WP-M09` y `WP-M10` (una vez cerrado `WP-M05`).
  - `WP-M14` (`backend/`) y `WP-M15` (`frontend/`, una vez sellado el contrato de `WP-M13`).
- **NO correr en paralelo en la misma carpeta:**
  - Dos agentes tocando `backend/app/main.py`, `runtime_flags.py` o `migrations/` al mismo tiempo (causa colisiones de numeración de migración y de git index).

[⬆️ Volver al inicio](#-tabla-de-contenidos)
