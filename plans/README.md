# 🏛️ Plans — Arquitectura Maestra de Convergencia: Bioinformática, Medicina Molecular y Ecosistema `laboratorio.bio`

> [!IMPORTANT]
> **Propósito de esta carpeta:** Esta suite es el **plano arquitectónico, científico, de infraestructura y de carrera** que unifica tus dos mundos — **`empleoBio`** (maestría técnica manual, portafolio bioinformático e ingresos remotos internacionales) y **`bull.tech` / `laboratorio.bio`** (tu ecosistema comercial, comunidad universitaria y plataforma-puente entre gremios) — **sin acoplarlos a ciegas ni sacrificar el rigor científico ni tu motivación personal**.
>
> **Fecha de compilación:** 2026-11-18 · **Estado:** Plan Maestro Vivo (V1.1 — Pivote de Doble Velocidad: Ingeniería Agéntica Gobernada en `bull.tech` + Práctica Manual en `empleoBio`).  
> **Principio rector:** **`empleoBio`** = práctica deliberada tecleada a mano (entrevistas, live-coding y dominio personal, ver [`../AGENTS.md`](../AGENTS.md)). **`bull.tech` (`laboratorio.bio`)** = aceleración productiva mediante **agentes de IA gobernados por contratos tipados, TDD con prueba de rojo y fuentes oficiales** (ver [`ejecucion_bulltech/README.md`](./ejecucion_bulltech/README.md)).

---

## 📑 Tabla de Contenidos
- [1. Visión Destilada en Tres Frases](#1-visión-destilada-en-tres-frases)
- [2. Mapa de la Suite (Qué Leer Según tu Objetivo)](#2-mapa-de-la-suite-qué-leer-según-tu-objetivo)
- [3. Los 7 Principios Innegociables de Esta Arquitectura](#3-los-7-principios-innegociables-de-esta-arquitectura)
- [4. Mapa Visual del Sistema Completo (3 Anillos + 6 Dominios)](#4-mapa-visual-del-sistema-completo-3-anillos--6-dominios)
- [5. Estado Real Medido en Ambos Repositorios (Línea Base 2026-11-18)](#5-estado-real-medido-en-ambos-repositorios-línea-base-2026-11-18)
- [6. Reglas de Mantenimiento de Esta Suite](#6-reglas-de-mantenimiento-de-esta-suite)

---

## 🎯 1. Visión Destilada en Tres Frases

1. **Tu identidad real como constructor:** No quieres ser una fábrica farmacéutica, ni un laboratorio clínico físico, ni un médico que asume responsabilidad de prescripción; quieres ser el **Arquitecto del Nodo de Intersección** — el protocolo de cómputo, confianza y datos que conecta a laboratorios, médicos, psicólogos, investigadores universitarios, formuladores con control analítico y personas que buscan salud molecular real.
2. **Tu verdad científica corregida:** Los nutracéuticos y cofactores **no sustituyen** a los fármacos ni a las terapias moleculares avanzadas (anticuerpos, ARN pequeño de interferencia, edición génica), ni los fármacos sustituyen el terreno bioquímico, los cofactores ni la fisiología funcional (`VO2max`, sueño, músculo). La medicina molecular real **combina ambas capas con evidencia graduada y trazabilidad completa**.
3. **Tu estrategia de carrera y sostenibilidad:** **`empleoBio`** te da liquidez rápida y credenciales de industria (pipelines reproducibles, cloud, datos biomédicos) para cobrar sueldos internacionales y trabajar junto a PhDs e ingenieros senior; **`laboratorio.bio`** mantiene su alma gamificada y acogedora como red viva de gremios y prueba de capacidad en producción, alimentándose únicamente de paquetes ya probados y versionados.

---

## 🗺️ 2. Mapa de la Suite (Qué Leer Según tu Objetivo)

La suite está dividida modularmente bajo el límite anti-monolito de [`../CONVENCIONES.md`](../CONVENCIONES.md) (máximo 600–800 líneas por archivo):

| Documento | Qué resuelve en profundidad | Cuándo abrirlo |
|---|---|---|
| **[`01_Arquitectura_Puente_y_Ecosistema_Gremios.md`](./01_Arquitectura_Puente_y_Ecosistema_Gremios.md)** | Visión de plataforma-puente (B2B/B2C/C2C/C2B), balance entre gamificación (*Alquimista/Sanador*) y seriedad clínica, arquitectura de 3 Anillos, modelo de curación universitaria por pares, fronteras legales (CDSS transparente vs. dispositivo médico) y veredicto Farmacéutico vs. Nutracéutico. | Cuando definas alianzas, estrategia comercial, narrativa ante PhDs/inversores o decisiones legales/UX. |
| **[`02_Ontologia_Multimodal_y_Expansion_KB.md`](./02_Ontologia_Multimodal_y_Expansion_KB.md)** | Rescate empírico del catálogo de **851 pruebas de Interlab** bajo `LOINC`/`UCUM`, las **7 familias de exámenes no-sanguíneos**, transición de JSONs manuales a **Compilador ETL Biomédico** (`RxNorm`, `CIMA`, `OpenFDA`, `ChEMBL`, `CPIC`, `LiverTox`, `LOTUS`, `Reactome`, `DuckDB/Parquet`), gaps medidos de `bull.tech` y política de etnofarmacología rigurosa (lecciones del archivo `Hampiwasi`). | Cuando amplíes biomarcadores, bases de conocimiento, interacciones o diseñes el pipeline `biocore-etl`. |
| **[`03_Contratos_Tipados_y_Motor_Clinico.md`](./03_Contratos_Tipados_y_Motor_Clinico.md)** | Los **5 contratos Pydantic/FHIR tipados** (`ClinicalObservation`, `ExposureRecord`, `GenomicContext`, `EvidenceAssertion`, `IntegratedReportContract`), algoritmo de **fenoconversión `Gen × Fármaco × Nutracéutico`**, carga acumulada `QTc` + lavado (*washout*) por vida media, descarte somático para psicólogos, ingesta progresiva en 4 capas (*Value-of-Information*) y guía TDD para escribirlos a mano. | Cuando vayas a programar a mano los modelos, reglas deterministas o pruebas unitarias en `pytest`. |
| **[`04_Genomica_Personal_Benchmarks_y_Vanguardias.md`](./04_Genomica_Personal_Benchmarks_y_Vanguardias.md)** | Entrenamiento magistral en **vanguardias probadas de salud y longevidad (Nivel S) vs. humo (Nivel C)**, guía actualizada 2026 para hacerte tu propia **secuenciación de genoma completo 30x (`30x WGS`)** (qué comprar, qué evitar, reto técnico `CYP2D6` con `Cyrius/Aldy + PharmCAT`), banco de **4 Pacientes Benchmark (USD 0)** y protocolo de privacidad para uso personal. | Cuando estudies biomarcadores/longevidad, configures tus datasets de prueba o planees tu propia secuenciación. |
| **[`05_Servidor_Datos_y_Infraestructura_Hibrida.md`](./05_Servidor_Datos_y_Infraestructura_Hibrida.md)** | Hoja de ruta de servidores y arquitectura de datos en 3 etapas: de `Render Free + Neon + JSONs` a **Workstation-Servidor Rocky Linux 9 + Docker + DuckDB/Parquet + PostgreSQL + Cloudflare Zero-Trust/Tailscale + AWS Batch efímero**; seguridad `LOPDP`/`HIPAA`, estrategia *Zero Raw Genome in Web DB*, observabilidad, FinOps y convergencia con tu tesis universitaria. | Cuando diseñes o montes tu servidor, reestructures bases de datos o prepares el deploy cloud de Rango IV. |
| **[`06_Plan_de_Accion_Maestria_y_Empleabilidad.md`](./06_Plan_de_Accion_Maestria_y_Empleabilidad.md)** | Plan secuencial en **5 Fases (Fase 0 a Fase 4)** conectado desde tu estado actual (**Semana 9, `R2-BOSS-01`**), inventario completo de **skills fuera de `empleoBio`**, estrategia de **Prueba de Trabajo Asimétrica** (3 activos irrefutables para que te contraten aunque no cumplas el 100% del perfil), ritmo semanal sostenible anti-burnout y métricas de avance. | Al inicio de cada semana y cada cierre de sprint para decidir qué construir primero sin dispersarte. |
| **[`07_Validacion_Experiencia_Pilotos_y_Negocio_Rentable.md`](./07_Validacion_Experiencia_Pilotos_y_Negocio_Rentable.md)** | **Validación ante Reclutadores/PhDs, 3 Pilotos Reales y Negocio Rentable**: cómo defender experiencia construida con IA gobernada, guion de demo de 5 min, 4 carriles laborales remotos, 3 pilotos de campo (personal, psicólogos/médicos, cohorte UNEMI), *unit economics* reales (> 80% margen), foso competitivo y los 5 riesgos mortales con su antídoto. | Antes de actualizar CV/LinkedIn, preparar una demo, lanzar un piloto con profesionales o fijar precios B2B/B2C. |
| **[`ejecucion_bulltech/README.md`](./ejecucion_bulltech/README.md)** | **Fábrica de Prompts Atomizados (Wave M — 5 Olas, 18 Work Packages `WP-M01`..`WP-M18`)**: prompts copy-paste-ready para que los agentes en `bull.tech` autoconstruyan el ETL (`LOINC`/`RxNorm`/`CPIC`/`ChEMBL`/`LiverTox`), contratos, motores deterministas, pipeline `Nextflow/PharmCAT`, Brief Clínico 2 pág., Flutter, curación universitaria, infraestructura `PG17+Redis+MinIO` y Case Study EN/ES. | Cada vez que abras una ventana nueva en `bull.tech` para ejecutar y auditar un paquete de auto-construcción. |

---

## ⚖️ 3. Los 7 Principios Innegociables de Esta Arquitectura

1. **Desacoplamiento por defecto (`empleoBio` ≠ `bull.tech`):** Practicas, cometes errores y pruebas contra truth-sets públicos en `empleoBio` / paquetes independientes (`biocore-*`). `bull.tech` solo importa artefactos versionados, probados y detrás de feature flags.
2. **Fin de la curación artesanal masiva:** No se escriben 1,500 fármacos ni 851 pruebas de laboratorio a mano en JSON. El conocimiento biomédico escalable se compila por pipelines de extracción, transformación y carga (`ETL`) deterministas desde fuentes primarias oficiales (`LOINC`, `RxNorm`, `OpenFDA`, `ChEMBL`, `CPIC`, `LiverTox`, `Reactome`), manteniendo las notas locales y comunitarias en una capa separada con revisión por pares.
3. **El fenotipo dispara; el genotipo modula o protege:** Fiel al principio sellado en `bull.tech` (`article_genotech_genotype_is_not_a_diagnosis.json`), un polimorfismo aislado nunca prescribe ni dispara un suplemento por sí solo. El genotipo opera para seguridad farmacogenómica, fenoconversión enzimática, vetos duros (`HFE`, canalopatías, `DPYD`, `HLA`) y desempate de forma química cuando el biomarcador sanguíneo ya muestra señal.
4. **Cero caja negra en decisiones clínicas:** Ningún LLM decide una interacción, una dosis ni una contraindicación. El cálculo vive en motores deterministas respaldados por evidencia graduada (`CPIC 1A–4` / `GRADE A–D`) y citas verificables; el LLM solo asiste en extracción supervisada por humano (OCR/PDF) y explicación en lenguaje claro.
5. **Conocer y advertir sí; prescribir o vender receta en B2C nunca:** Se preserva intacta la frontera `offering_class="reference"` de `bull.tech`. El valor farmacéutico de la plataforma está en inteligencia de interacciones, farmacogenómica, descarte somático y soporte a profesionales avalados (médicos, psiquiatras, psicólogos) que son quienes deciden y prescriben.
6. **Alma gamificada en la comunidad; austeridad impecable en el artefacto clínico:** Conservas *Alquimista*, *Sanador*, *Erudito*, *Practicante*, Gremios y XP (siempre con subtítulo funcional explícito) para que el proyecto sea acogedor y sostenible, mientras que todo reporte clínico exportable y toda API de datos hablan en estándar hospitalario puro.
7. **Higiene epistemológica estricta:** Toda afirmación lleva su grado de evidencia y procedencia. La pseudociencia (ej. contenido esotérico de terceros) queda 100% fuera del motor científico; el docking molecular 3D (`DiffDock`/`Boltz-2`) se reserva para investigación I+D y educación, jamás para recomendaciones a personas.

---

## 🏗️ 4. Mapa Visual del Sistema Completo (3 Anillos + 6 Dominios)

```mermaid
flowchart TB
    subgraph A1["ANILLO 1 — Gimnasio y Portafolio de Empleabilidad (empleoBio)"]
        P1["Rango I-II: Python, CLI, NGS (BWA/GATK/bcftools/SnpEff)"]
        P2["Rango III: Nextflow DSL2 + Docker + CI/CD + PharmCAT"]
        P3["Rango IV-V: AWS Batch/S3 + scRNA-seq + R/Bioconductor + ML"]
        P1 --> P2 --> P3
    end

    subgraph A2["ANILLO 2 — Paquetes Biomédicos Desacoplados (Open Source / Portafolio PhD)"]
        B_ETL["biocore-etl<br/>LOINC + RxNorm + OpenFDA + ChEMBL + CPIC + LiverTox -> DuckDB/Parquet"]
        B_PGX["biocore-pgx<br/>FASTQ/VCF (GRCh38) -> Cyrius + PharmCAT -> GenomicContext (~20 KB)"]
        B_CDS["biocore-cds<br/>Motor determinista: Fenoconversión, QTc, Washout, Descarte Somático"]
        B_ETL --> B_CDS
        B_PGX --> B_CDS
    end

    subgraph A3["ANILLO 3 — Ecosistema laboratorio.bio (bull.tech) + Servidor Híbrido"]
        S_COM["Superficie Comunidad & Academia<br/>Gremios, Alquimistas, Curación Universitaria PR, Nutra/Skin/Aero/GenoTech"]
        S_PRO["Superficie Profesional (CDSS)<br/>Brief Clínico 2 pág., Panel Psicólogos, Interacciones Rx×Gen×Nutra"]
        S_INF["Infraestructura Híbrida<br/>Rocky Linux 9 + PostgreSQL + DuckDB + AWS Batch efímero"]
        S_INF --> S_COM
        S_INF --> S_PRO
    end

    P2 -->|"Validado contra GIAB/GeT-RM"| B_PGX
    P3 -->|"Validado con benchmarks públicos"| B_ETL
    B_CDS -->|"Contratos Pydantic / HL7 FHIR + Feature Flags"| S_PRO
    B_ETL -->|"Solo conocimiento verificado + GRADE"| S_COM
```

---

## 📊 5. Estado Real Medido en Ambos Repositorios (Línea Base 2026-11-18)

Este plan parte de evidencia medida directamente en disco, no de suposiciones:

| Dimensión | Estado real medido | Fuente verificada |
|---|---|---|
| **Progreso `empleoBio`** | **Rango III (inicio Semana 10)** · 1500 XP · 149.5 h · P1 (`seq_stats`) cerrado · P2 NGS + **`R2-BOSS-01` derrotado ✅ (2026-12-03)** · Siguiente hito: **`nf-core` Slack + `R3-XUB-001`**. | [`../PLAN_MAESTRO.md`](../PLAN_MAESTRO.md) |
| **Catálogo Nutracéutico (`bull.tech`)** | **369 moléculas** en `nutraceuticals_unified.json` (340 públicas) + SkinTech (79 SKUs) + AeroTech (45 SKUs) + `clinical_rules.json` (1,194 reglas). | `bull.tech/CLAUDE.md`, `SOURCES_OF_TRUTH.md` |
| **Fármacos de Referencia (`bull.tech`)** | **47 clases farmacológicas** en `drug_reference.json` (`offering_class="reference"`) + primer ETL real contra `RxNorm` + `CIMA (AEMPS)` + `ATC` en `tools/farmacos_es_en/construir.py`. | `bull.tech/backend/app/data/seed/drug_reference.json` |
| **Grafo Génico y `GenoTech`** | **1,210 nodos** en `gene_graph.json` (`gene_targets`, `cyp450_profile`, `transporter_interactions`, `enzymatic_pathways`) + vertical educativa sellada (`J7`) sin interpretación de pacientes. | `bull.tech/backend/app/ai/gene_graph.py`, `genotech_codex_service.py` |
| **Biomarcadores y Respaldo Interlab** | **155 biomarcadores** registrados (930 aliases); respaldo intacto de **851 pruebas de Interlab** con categoría, código y precio (`74` empatadas en `gap_ledger.json`). | `bull.tech/_archivacion/_pivote_biomarcadores/data/interlab_catalogo_851.json` |
| **Seguridad Ancestral / Triage** | Plan conceptual en estudio (`ANCESTRAL_BIOMARKER_TRIAGE_PLAN_20260925.md`: TTL diferenciados, `QTc`, `K+`/`Na+`, *washout*) + archivo `hampiwasi_complete_archive_20260925.json` (requiere filtrado epistemológico estricto). | `bull.tech/_estudio_personal_enteogenos_y_laboratorio/` |
| **Producción `bull.tech`** | FastAPI + Flutter en **Render Free** (sleep 15 min) + **Neon PostgreSQL**. PDF HTML→Playwright maduro y sellado (**congelar calibraciones visuales** hasta tener el nuevo *Clinical Brief*). | `bull.tech/TODO.md`, `CLAUDE.md` |

---

## 🔄 6. Reglas de Mantenimiento de Esta Suite

1. **Documento vivo por fase:** Cuando cierres una fase o un contrato tipado en `empleoBio`, actualiza el estado en [`06_Plan_de_Accion_Maestria_y_Empleabilidad.md`](./06_Plan_de_Accion_Maestria_y_Empleabilidad.md) y en [`../PLAN_MAESTRO.md`](../PLAN_MAESTRO.md).
2. **Cero código copiado a ciegas:** Los bloques de esquema y pseudocódigo en [`03_Contratos_Tipados_y_Motor_Clinico.md`](./03_Contratos_Tipados_y_Motor_Clinico.md) son **especificaciones de diseño** para que escribas cada clase, test y pipeline a mano en tu workspace WSL/Rocky Linux.
3. **Revisión ante nueva evidencia:** Si una fuente primaria cambia (ej. nueva guía `CPIC`, nuevo estándar `ACMG SF`, cambio de proveedor `30x WGS`), se registra la fecha y la fuente medida en el documento correspondiente en lugar de asumir continuidad.

[⬆️ Volver al inicio](#-tabla-de-contenidos)
