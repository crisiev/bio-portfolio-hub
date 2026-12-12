# 🧬 empleoBio — Codebase Fundacional de Christian

> [!IMPORTANT]
> Base de conocimiento y trabajo para:
> 1. Conseguir su primer empleo junior de bioinformática a través de un **Portafolio Multivariado en GitHub**.
> 2. Construir **software propio vendible** en su ecosistema universitario.
>
> **Entornos de desarrollo:** Rocky Linux (Main), AthenaOS, Xubuntu conectados vía WSL/GitHub.
> **Metodología:** El LLM guía, Christian codea manualmente (ver [`AGENTS.md`](./AGENTS.md)).

**Dueño:** cjalcivar@gmail.com · **Inicio:** julio 2026 · **Modo:** Práctica deliberada tecleada a mano.

---

## 📑 Tabla de Contenidos
- [1. Mapa de Navegación Rápida](#1-mapa-de-navegación-rápida)
- [2. Estructura de los 5 Pilares](#2-estructura-de-los-5-pilares)
- [3. Árbol de Carpetas del Proyecto](#3-árbol-de-carpetas-del-proyecto)
- [4. Estado Actual y Próximo Paso](#4-estado-actual-y-próximo-paso)

---

## 🧭 1. Mapa de Navegación Rápida

| Si buscas… | Ve a |
|------------|------|
| Cómo debe comportarse un LLM aquí | **[`AGENTS.md`](./AGENTS.md)** |
| **Guía de Colaboración y Manifiesto** | **[`CONTRIBUTING.md`](./CONTRIBUTING.md)** |
| **Plan completo con horas medidas** | **[`PLAN_MAESTRO.md`](./PLAN_MAESTRO.md)** ← fuente de verdad operativa |
| Reglas de nombres y arquitectura | **[`CONVENCIONES.md`](./CONVENCIONES.md)** |
| **01 Estrategia de Empleo** (Suite 01 al 08) | **[`01_Estrategia/`](./01_Estrategia/)** |
| **02 Sistema Gamificado** (La Campaña 01 al 04) | **[`02_Campana/`](./02_Campana/)** |
| **03 Taller de Producto Comercial** | **[`03_Taller_MVP/`](./03_Taller_MVP/)** |
| **04 Registro Fechado de Práctica** | **[`04_Bitacora/`](./04_Bitacora/)** |
| **05 Notas de Estudio por Dominio** | **[`05_Aprendizaje/`](./05_Aprendizaje/)** |
| **Arquitectura Maestra de Puente (`laboratorio.bio` + Carrera)** | **[`plans/`](./plans/README.md)** ← suite de 7 planos + 18 prompts atomizados (Ontología, Contratos, Genómica, Servidor, Negocio y Ejecución) |

[⬆️ Volver al inicio](#-tabla-de-contenidos)

---

## 📚 2. Estructura de los 5 Pilares

> [!NOTE]
> La codebase está organizada en **5 nodos pilares limpios y numerados** para garantizar una navegación de alta eficiencia tanto en la terminal como en GitHub.

### 💼 Pilar 1: [`01_Estrategia/`](./01_Estrategia/) (Suite de Empleo & Carrera)
- [`01_Auditoria_y_Estrategia_Salarial_2026.md`](./01_Estrategia/01_Auditoria_y_Estrategia_Salarial_2026.md) — Mercado, brechas y techos salariales.
- [`02_Guia_de_Silabos_Materias_Pendientes.md`](./01_Estrategia/02_Guia_de_Silabos_Materias_Pendientes.md) — Las 23 materias pendientes con glosario y ejercicios.
- [`03_Perfil_Ideal_y_CV.md`](./01_Estrategia/03_Perfil_Ideal_y_CV.md) — Perfil objetivo, CV ES/EN, LinkedIn y keywords ATS.
- [`04_Plan_de_Proyectos_de_Portafolio.md`](./01_Estrategia/04_Plan_de_Proyectos_de_Portafolio.md) — Los repos de GitHub que demuestran el stack.
- [`05_IA_Horizonte_y_Recursos.md`](./01_Estrategia/05_IA_Horizonte_y_Recursos.md) — IA/LLMs, tendencias, recursos y autoevaluación.
- [`06_Taller_MVP_Ideas_y_Sprints.md`](./01_Estrategia/06_Taller_MVP_Ideas_y_Sprints.md) — Mentalidad, ideas, arquitectura y sistema de sprints.
- [`07_Mercado_Universitario_y_Precio.md`](./01_Estrategia/07_Mercado_Universitario_y_Precio.md) — Ideas por audiencia y filosofía de precio.
- [`08_Expediente_BioSocial_y_Networking.md`](./01_Estrategia/08_Expediente_BioSocial_y_Networking.md) — Ecosistema social, Discords, campaña Reddit e inglés C1.
- [`09_Guia_Contratacion_Internacional_Contractor_SRI_Deel.md`](./01_Estrategia/09_Guia_Contratacion_Internacional_Contractor_SRI_Deel.md) — Modalidades contractuales, facturación SRI y plataformas de pago.
- [`10_Propuesta_Servidor_Universitario_y_Estrategia_Tesis.md`](./01_Estrategia/10_Propuesta_Servidor_Universitario_y_Estrategia_Tesis.md) — Propuesta técnico-financiera de servidor de cómputo local (IA + NGS), ROI académico y proyecto de titulación.

### 🎮 Pilar 2: [`02_Campana/`](./02_Campana/) (Sistema Gamificado Baseline)
- [`01_La_Campana_Sistema_Gamificado.md`](./02_Campana/01_La_Campana_Sistema_Gamificado.md)
- [`02_Registro_de_Campana_Ejercicios.md`](./02_Campana/02_Registro_de_Campana_Ejercicios.md)
- [`03_Glosario_Maestro_Bioinformatica.md`](./02_Campana/03_Glosario_Maestro_Bioinformatica.md)
- [`04_Roadmap_Bioinformatica_Junior.md`](./02_Campana/04_Roadmap_Bioinformatica_Junior.md)
- [`05_Microsesiones_Complementarias.md`](./02_Campana/05_Microsesiones_Complementarias.md) — carril paralelo de 35 microsesiones (1 tema/día, 30–45 min) con práctica en [`practice_sandbox/`](./practice_sandbox/README.md)

### 🏬 Pilar 3: [`03_Taller_MVP/`](./03_Taller_MVP/) (Producto Comercial)
- [`IDEAS.md`](./03_Taller_MVP/IDEAS.md) · [`TABLERO.md`](./03_Taller_MVP/TABLERO.md) · [`Roadmap_Monetizacion.md`](./03_Taller_MVP/Roadmap_Monetizacion.md) · [`Modelo_de_Valor/`](./03_Taller_MVP/Modelo_de_Valor/README.md)

### 📓 Pilar 4: [`04_Bitacora/`](./04_Bitacora/) (Registros Fechados & Git)
- [`README.md`](./04_Bitacora/README.md) · [`_PLANTILLA_dia.md`](./04_Bitacora/_PLANTILLA_dia.md) · [`2026-07.md`](./04_Bitacora/2026-07.md)

### 📖 Pilar 5: [`05_Aprendizaje/`](./05_Aprendizaje/) (Notas de Estudio por Dominio)
- [`Linux/`](./05_Aprendizaje/Linux/README.md) · [`Python/`](./05_Aprendizaje/Python/README.md) · [`Git/`](./05_Aprendizaje/Git/README.md) · [`SQL/`](./05_Aprendizaje/SQL/README.md) · [`Bioinformatica/`](./05_Aprendizaje/Bioinformatica/README.md)

[⬆️ Volver al inicio](#-tabla-de-contenidos)

---

## 🗂️ 3. Árbol de Carpetas del Proyecto

```
empleoBio/
├── README.md                 ← este mapa
├── AGENTS.md                 ← manual para cualquier LLM (la mecánica)
├── PLAN_MAESTRO.md           ← ★ 404.5h calendarizadas, 25 semanas, día por día
├── CONVENCIONES.md           ← nomenclatura y estructura
├── .gitignore                ← reglas de exclusión de datos pesados (FASTQ, BAM, VCF)
├── .gitattributes            ← normalización de saltos de línea LF (Linux/WSL)
│
├── .github/                  ← plantillas profesionales de Pull Request, Issues y CI
├── envs/                     ← especificaciones Conda/Mamba modulares (`nf-env`, `r-bioinfo`)
├── data/                     ← gestión de datasets (raw, processed, reference)
├── scripts/                  ← utilidades y automatización
├── scratch/                  ← borradores y experimentos aislados
├── _archivacion/             ← respaldas .docx, .xlsx y .txt originales intactos
│
├── 01_Estrategia/            ← [PILAR 1] Documentos 01 al 08 (Empleo, Carrera, Redes)
├── 02_Campana/               ← [PILAR 2] Documentos 01 al 04 (Sistema Gamificado Baseline)
├── 03_Taller_MVP/            ← [PILAR 3] Taller MVP (IDEAS, TABLERO, Modelo_de_Valor, Proyectos)
├── 04_Bitacora/              ← [PILAR 4] Registros Fechados & Certificación Git
├── 05_Aprendizaje/           ← [PILAR 5] Notas de Estudio Escritas a Mano por Dominio
└── plans/                    ← Suite Arquitectónica de Convergencia (Puente empleoBio ↔ laboratorio.bio, ETL, Contratos, Servidor)
```

[⬆️ Volver al inicio](#-tabla-de-contenidos)

---

## ▶️ 4. Estado Actual y Próximo Paso

> [!TIP]
> **Rango Actual:** Rango III (Arquitecto de Flujos 🛡️ — Rango II Completo ✅) · **XP:** 1500 · **Horas:** 149.5 h · **Último ejercicio cerrado:** `R2-BOSS-01` (☠ Los Datos Malditos, 2026-12-03) · **Siguiente Tarea:** Unirse a `nf-core` Slack (1 h) → Semana 10 Día 1 (`R3-XUB-001`, primer pipeline Nextflow DSL2).
>
> Fuente de verdad: [`PLAN_MAESTRO.md`](./PLAN_MAESTRO.md) § Estado Vivo + [`02_Campana/02_Registro_de_Campana_Ejercicios.md`](./02_Campana/02_Registro_de_Campana_Ejercicios.md) + Puente arquitectónico [`plans/`](./plans/README.md).

- **Proyecto P1 Destacado (`src/seq_stats`):** Toolkit modular en Python y CLI para cálculo de N50/L50, %GC, complemento reverso y distancia Hamming. Verificado con `pytest` (`4 passed`) y entorno reproducible [`environment.yml`](./environment.yml).
- **Proyecto P2 (Pipeline NGS):** FASTQ → variantes → expresión, ejecutado end-to-end sobre dataset de control de *E. coli* + triage forense `R2-BOSS-01`: fastp → STAR/BWA → samtools → GATK HaplotypeCaller → bcftools → SnpEff → Salmon → DESeq2 → MultiQC. Evidencia en `data/processed/` y [`reports/RCA_R2_BOSS_01.md`](./reports/RCA_R2_BOSS_01.md).
- **Plan Maestro:** [`PLAN_MAESTRO.md`](./PLAN_MAESTRO.md) — **404.5 horas calendarizadas**, 56 ejercicios + 5 jefes en 25 semanas. Fuente de verdad operativa.
- **Empleo & Puente Clínico:** Estrategia en [`01_Estrategia/`](./01_Estrategia/) y convergencia `biocore-pgx`/`etl`/`cds` en [`plans/`](./plans/README.md).
- **Producto:** [`03_Taller_MVP/`](./03_Taller_MVP/) — **Sprint 0 cerrado** (`MVP-001`..`MVP-005` + `MVP-011` temprana, 2026-08-12). Entrando a **Sprint 1** (`MVP-006` frontend interactivo en Semana 10 Día 3); ver [`TABLERO.md`](./03_Taller_MVP/TABLERO.md).
- **Infraestructura:** WSL2 + AlmaLinux-9 + Git SSH activo + repo `bio-portfolio-hub` en GitHub.

[⬆️ Volver al inicio](#-tabla-de-contenidos)
