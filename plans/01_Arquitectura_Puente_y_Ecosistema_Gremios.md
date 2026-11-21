# 🌉 01 — Arquitectura de Plataforma-Puente, Ecosistema de Gremios y Frontera Farmacéutica

> [!NOTE]
> **Parte 1 de 7 de la Suite [`plans/`](./README.md).**  
> Define **qué eres como arquitecto**, cómo armonizar la **gamificación acogedora** con el **rigor científico de nivel doctoral**, el veredicto definitivo sobre **Farmacéuticos vs. Nutracéuticos**, el modelo económico **multi-lado (B2B/B2C/C2C/C2B)** sin controlar la cadena física, la **curación universitaria por pares** y los límites legales reales.

---

## 📑 Tabla de Contenidos
- [1. Veredicto Científico: Farmacéuticos vs. Nutracéuticos y la Medicina Molecular Literal](#1-veredicto-científico-farmacéuticos-vs-nutracéuticos-y-la-medicina-molecular-literal)
- [2. Tu Identidad Estratégica: El Arquitecto del Nodo de Intersección](#2-tu-identidad-estratégica-el-arquitecto-del-nodo-de-intersección)
- [3. Gamificación con Alma vs. Rigor ante PhDs y Médicos](#3-gamificación-con-alma-vs-rigor-ante-phds-y-médicos)
- [4. Arquitectura de 3 Anillos (Aprender sin Acoplar a Ciegas)](#4-arquitectura-de-3-anillos-aprender-sin-acoplar-a-ciegas)
- [5. Modelo de Comunidad Universitaria: Curación Científica Tipo CIViC / PharmGKB](#5-modelo-de-comunidad-universitaria-curación-científica-tipo-civic--pharmgkb)
- [6. Frontera Legal y Regulatoria: Non-Device CDSS vs. SaMD vs. Prescripción](#6-frontera-legal-y-regulatoria-non-device-cdss-vs-samd-vs-prescripción)
- [7. Qué Congelar en `bull.tech` Hoy (Disciplina de Foco)](#7-qué-congelar-en-bulltech-hoy-disciplina-de-foco)

---

## ⚛️ 1. Veredicto Científico: Farmacéuticos vs. Nutracéuticos y la Medicina Molecular Literal

Superar el antagonismo hacia la farmacología es el punto de madurez intelectual que separa a un entusiasta del bienestar de un ingeniero en medicina molecular. Desde la bioquímica estructural, un nutracéutico y un fármaco pertenecen al mismo universo físico: ambos son ligandos químicos definidos por su estructura, constante de disociación ($K_d$), potencia inhibitoria ($IC_{50}$), biodisponibilidad, volumen de distribución y rutas de metabolismo de fase I/II.

### 1.1 Comparación técnica honesta (sin sesgo ideológico)

| Dimensión molecular | Terapias farmacéuticas y biológicas modernas | Nutracéuticos, cofactores y fitoterapia |
|---|---|---|
| **Afinidad y selectividad** | Rango **nanomolar a picomolar** sobre un sitio catalítico o alostérico específico (o silenciamiento directo de ARN mensajero). | Mayormente rango **micromolar**, biodisponibilidad variable y pleiotropía inespecífica (múltiples dianas débiles). |
| **Tamaño de efecto sobre fenotipos duros** | Masivo y medido en reducción de mortalidad en ensayos fase III (ej. anti-PCSK9 o inclisirán bajan `ApoB`/`LDL` un 50–60%; moduladores `CFTR` corrigen el canal plegado en fibrosis quística; inhibidores dirigidos en oncología). | Moderado a bajo sobre patología establecida (ej. berberina o fibra soluble reducen LDL ~10–20%, insuficientes ante hipercolesterolemia familiar por `LDLR`/`PCSK9`). |
| **Qué hace que la otra capa NO puede hacer** | Controla fuerzas patológicas mayores, enfermedades monogénicas, autoinmunidad severa, arritmias, oncología y riesgo cardiometabólico alto mediante terapias dirigidas (molécula pequeña, anticuerpos monoclonales, péptidos multiagonistas, oligonucleótidos antisentido, ARN pequeño de interferencia, edición génica). | Corrige cuellos de botella de **sustrato y cofactor enzimático** (defectos de afinidad $K_m$, deficiencia de magnesio para Mg-ATP, B12, hierro, vitamina D como prohormona del receptor `VDR`, colina/5-MTHF) y amortigua **depleciones inducidas por fármacos** (metformina→B12, estatinas→mevalonato/CoQ10, inhibidores de bomba→Mg/Fe/B12). |
| **Riesgo principal** | Toxicidad dosis-dependiente, interacciones graves, efectos adversos sistémicos que exigen supervisión médica y monitoreo de laboratorio. | Falsa sensación de eficacia que retrasa terapia médica necesaria, interacciones ocultas en `CYP450`/`P-gp`/Fase II (fenoconversión), adulteración y falta de estandarización de lote. |

### 1.2 La Pirámide de la Medicina Molecular Real en la Industria (4 Capas Complementarias)

```mermaid
flowchart TB
    L4["CAPA 4 — Terapias Moleculares de Precisión (Acto Médico Exclusivo)<br/>Pequeña molécula dirigida · Biológicos · Péptidos · ARN de interferencia · Edición génica"]
    L3["CAPA 3 — Farmacogenómica y Seguridad Clínica (CPIC / PharmGKB / ACMG)<br/>Diplotipos CYP/UGT/SLCO1B1/DPYD/HLA · Prevención de toxicidad y fenoconversión"]
    L2["CAPA 2 — Intervención de Terreno, Cofactores y Soporte Nutracéutico<br/>Corrección dirigida a biomarcadores medidos · Amortiguación de depleción por fármacos"]
    L1["CAPA 1 — Fisiología Basal y Reserva Funcional (Mayor impacto poblacional)<br/>VO2max · Fuerza/Músculo · Arquitectura del sueño/circadiano · Nutrición · Psicoterapia"]

    L1 --> L2 --> L3 --> L4
```

### 1.3 Postura definitiva para `laboratorio.bio` (`bull.tech`)
- **SÍ ascender en inteligencia farmacológica y farmacogenómica profunda:** tu motor debe comprender fármacos reales (`RxNorm`, `ATC`, `OpenFDA`, `ChEMBL`, `CPIC`, `LiverTox`) con el mismo o mayor detalle que los nutracéuticos.
- **NO vender, dosificar ni prescribir medicamentos de receta en B2C:** mantienes blindada tu política sellada en `bull.tech/backend/app/ai/offering_policy.py` (`offering_class="reference"`).
- **Cómo monetizas el nivel farmacéutico de forma real y legal:**
  1. **En B2C (*Decision-Prep*):** cuando un perfil supera el techo nutracéutico, tu plataforma lo declara con honestidad quirúrgica y genera un **Brief Clínico para el Médico** con las clases terapéuticas de referencia, alertas `CPIC`, interacciones y preguntas exactas para la consulta.
  2. **En B2B (Copiloto Clínico / CDSS):** vendes potencia de cómputo y trazabilidad a **profesionales avalados** (médicos, psiquiatras, psicólogos, clínicas, laboratorios) para acelerar su análisis y su decisión de prescripción o acompañamiento.

---

## 🕸️ 2. Tu Identidad Estratégica: El Arquitecto del Nodo de Intersección

El mayor riesgo de tu visión no es la falta de talento, sino intentar **operar físicamente toda la cadena** (fabricar suplementos, montar un laboratorio clínico húmedo, abrir una clínica médica). Eso exige millones en capital regulatorio y destruye tu enfoque como ingeniero.

Tu ventaja asimétrica es construir el **Protocolo Común de Intersección**: tú controlas el **estándar de datos, el motor de cómputo trazable y la capa de verificación/confianza**, mientras cada gremio ejecuta su oficio real.

### 2.1 Matriz de Alianzas e Intercambio Monetario (B2B / B2C / C2C / C2B)

| Relación | Actor conectado | Qué aporta al ecosistema | Qué recibe de tu nodo | Modelo de intercambio / ingreso |
|---|---|---|---|---|
| **B2C** | **Practicante** (usuario/paciente/bio-optimizador) | Sus exámenes multimodales, adherencia y preguntas reales. | Mapa biológico comprensible, alertas de seguridad, acceso a Academia y *Brief Clínico* para su consulta. | Freemium → reportes puntuales / suscripción mensual baja (USD 1–5) + upgrades genómicos. |
| **B2B (Clínico)** | **Sanador** (médico, psiquiatra, psicólogo, nutriólogo) | Criterio clínico, diagnóstico y prescripción legal (fuera de tu responsabilidad). | Consola que digiere en 30 s sangre + fármacos + `QTc` + genoma `CPIC` + descarte somático psicométrico con citas primarias. | Suscripción profesional SaaS por asiento / por reporte clínico procesado (USD 19–99/mes). |
| **B2B (Diagnóstico)** | **Laboratorios clínicos, centros de imagen y secuenciación** (ej. Interlab, laboratorios locales/regionales) | Dato crudo confiable y toma de muestras físicas. | Pacientes que llegan con órdenes optimizadas y bien calibradas (Capa 1/2/3), más interpretación educativa de valor agregado. | Convenios de referencia / marca blanca educativa / integración API (sin comisiones ilegales de prescripción). |
| **B2B / C2B (Manufactura)** | **Alquimista** (formulador, laboratorio de extracción, laboratorio de QC `HPLC`/`GC-MS`) | Productos estandarizados, lotes trazables y certificados de análisis (`CoA`). | Demanda agregada sin datos personales (**El Crisol**), validación comunitaria de calidad y visibilidad frente a compradores informados. | Fee de verificación/listing transparente, compras grupales (*Group Buys*) o suscripción de proveedor verificado. |
| **C2C / B2B (Académico)** | **Erudito** (universidad, docentes, tesistas, bioinformáticos) | Curación de literatura, validación de etnofarmacología, desarrollo de módulos de análisis. | Infraestructura de cómputo (servidor universitario/local), currículum verificable y portafolio científico citable. | Licencias institucionales de curso (ver [`../03_Taller_MVP/Roadmap_Monetizacion.md`](../03_Taller_MVP/Roadmap_Monetizacion.md)) + proyectos de I+D/tesis financiados. |

---

## 🎮 3. Gamificación con Alma vs. Rigor ante PhDs y Médicos

No debes matar la identidad acogedora de `laboratorio.bio` para "parecer corporativo". Un fundador que se aburre abandona su proyecto. Los PhDs y científicos técnicos respetan abiertamente sistemas gamificados cuando la **sustancia técnica debajo del juego es irreprochable** (referentes probados: **Kaggle**, **Foldit**, **Rosalind**, **TryHackMe / Hack The Box**).

### Regla de Doble Capa de Presentación (conserva tu alma y pasa cualquier auditoría)

1. **Etiquetado Dual en la Interfaz de Comunidad (Metáfora + Rol Funcional Explícito):**
   - **Alquimista** · *Formulación, Bioprocesos y Control de Calidad (`CoA`/`HPLC`)*
   - **Sanador** · *Práctica Clínica, Psicología y Acompañamiento Profesional*
   - **Erudito** · *Curación de Evidencia, Bioinformática y Farmacología*
   - **Practicante** · *Monitoreo Biométrico y Bio-optimización Informada*
2. **Aislamiento Total del Artefacto Clínico y de Datos:**
   - **Dentro de la Comunidad / Academia:** viven los 10 Grados, Gremios, Rituales, Quests, XP, Raids de producción y Códice.
   - **En el Artefacto Clínico Exportable (PDF *Brief Clínico*, API `FHIR`/JSON, Consola Profesional):** **cero** XP, **cero** terminología RPG, **cero** badges lúdicos. Solo datos normalizados (`LOINC`, `UCUM`, `RxNorm`, `CPIC`), intervalos de referencia con fuente, semáforo de seguridad trazable y `PMID`/`DOI`.
3. **Presentación ante Reclutadores y PhDs:**
   - Cuando postules a un empleo o hables con un PhD, presentas dos cosas:
     1. Tus repos limpios open-source del **Anillo 2** (`biocore-pgx`, `biocore-etl`, `biocore-cds`) — 100% ingeniería biomédica pura en inglés.
     2. Un **System Design Case Study** de `laboratorio.bio` que exhibe tu capacidad de llevar ciencia a producción real (arquitectura, tests, grafo génico, control de seguridad, retención gamificada para aprendizaje universitario).

---

## 💍 4. Arquitectura de 3 Anillos (Aprender sin Acoplar a Ciegas)

Para avanzar rápido en conocimiento sin contaminar `bull.tech` con conceptos que todavía estás madurando, ninguna línea experimental entra directamente al monolito de producción:

| Anillo | Repositorio / Espacio | Propósito | Criterio de Promoción al Siguiente Anillo |
|---|---|---|---|
| **Anillo 1 — Gimnasio** | `empleoBio` (`src/`, `tests/`, Nextflow, notebooks) | Aprender a mano (TDD), equivocarte barato, completar Rangos II–V y demostrar empleabilidad. | Código limpio modular (≤300 líneas/archivo), `pytest` en verde, reproducible en Docker con 1 comando. |
| **Anillo 2 — Núcleo Biomédico** | Repos independientes (`biocore-etl`, `biocore-pgx`, `biocore-cds`) | Motores puros desacoplados con estándares internacionales (`LOINC`, `RxNorm`, `CPIC`, `FHIR`, `DuckDB/Parquet`). **Tu carta de venta principal ante PhDs.** | Concordancia verificada contra truth-sets públicos (`GIAB/GeT-RM`, `OpenFDA`, `CPIC`), versión semántica (`v0.x` → `v1.0`), 0 alucinaciones de datos. |
| **Anillo 3 — Ecosistema Vivo** | `bull.tech` (`laboratorio.bio`) | Producto comercial, comunidad gamificada, consola profesional y red de gremios. | Se integra **únicamente por contrato JSON/`FHIR` versionado y detrás de una `runtime_flag` apagada**, respetando `SOURCES_OF_TRUTH.md` y sin romper la suite de sellos de `bull.tech`. |

---

## 🎓 5. Modelo de Comunidad Universitaria: Curación Científica Tipo CIViC / PharmGKB

Para que tu comunidad universitaria (UNEMI y aliados de biotecnología, farmacia, bioquímica, medicina y psicología) aporte datos reales **sin degradar el rigor**, no abras un blog libre. Implementa un **Flujo de Curación Estructurada por Pares** (inspirado en `CIViC` y `PharmGKB`):

1. **Unidad atómica de contribución (`EvidenceAssertion`):** Un estudiante no escribe un ensayo libre; envía una ficha estructurada (vía formulario o Pull Request JSON) sobre un compuesto, planta andino-amazónica, interacción o biomarcador exigiendo obligatoriamente:
   - Identificador estándar (`PubChem CID`/`InChIKey`/`RxCUI` o `LOINC`/`HGNC`).
   - Fuente primaria verificada automáticamente contra la API de **EuropePMC / PubMed** (`PMID` o `DOI` real; si no existe, el sistema rechaza el envío).
   - Diseño del estudio (`Meta-análisis de ensayos clínicos aleatorizados`, `Ensayo clínico aleatorizado`, `Cohorte`, `Animal`, `In vitro`, `Registro etnobotánico tradicional`), tamaño muestral $n$, dosis/extracto estandarizado, resultado cuantitativo y población.
   - Riesgos/toxicidad verificados (ej. cruce con `LiverTox` o reporte de caso).
2. **Doble revisión por pares (Gating de Calidad):**
   - `Revisor 1` (estudiante de Grado avanzado / `Erudito` verificado) audita cifras contra el paper original.
   - `Revisor 2` (docente, tutor o curador senior) aprueba el paso de `pending_review` → `verified`.
3. **Incentivo real para el estudiante:** Cada ficha aceptada otorga XP/rango dentro de la comunidad **y** queda firmada con su nombre/ORCID en el registro de provenance como contribución científica auditable para su CV o prácticas preprofesionales.

---

## 🛡️ 6. Frontera Legal y Regulatoria: Non-Device CDSS vs. SaMD vs. Prescripción

Conocer esta taxonomía regulatoria te evita problemas legales graves y te permite hablar como arquitecto senior en entrevistas de HealthTech/Farma:

| Categoría regulatoria | Qué hace el software | Exigencia legal | Dónde se ubica tu plataforma |
|---|---|---|---|
| **Software Educativo / Wellness / Referencia** | Educa, muestra rangos estadísticos poblacionales, lista bibliografía e interacciones conocidas (`drug_reference.json`), sugiere preguntas para el médico. | Baja (cumplir protección de datos `LOPDP`/`GDPR`, cero claims de curar enfermedades). | **Superficie B2C actual de `laboratorio.bio`.** |
| **CDSS No-Dispositivo (*Non-Device Clinical Decision Support*, criterio FDA)** | Analiza datos clínicos estructurados para **asistir a un profesional de salud avalado**, presentando opciones y **permitiendo al profesional revisar independientemente la base/evidencia de cada recomendación** (cero caja negra). | Media (transparencia algorítmica total, citas primarias visibles, destinatario = profesional licenciado, nunca diagnóstico autónomo de señales/imágenes crudas). | **Objetivo de tu Superficie Profesional B2B (`biocore-cds`) para médicos, psiquiatras y psicólogos.** |
| **SaMD (*Software as a Medical Device*, IEC 62304 / FDA 510(k) / ARCSA)** | Diagnostica autónomamente, interpreta trazados `ECG`/imágenes médicas crudas sin verificación, calcula dosis de fármacos de receta o toma decisiones críticas en caja negra. | Extrema (ensayos clínicos de software, sistema de gestión de calidad `ISO 13485`, auditorías costosas). | **Línea roja explícita: NO cruzar sin capital institucional ni socio regulatorio.** |

> [!CAUTION]
> **Por qué la transparencia determinista es tu escudo legal:** Un LLM que "opina" qué recetar rompe el criterio de *Non-Device CDSS* porque el profesional no puede auditar el cálculo interno. Un motor determinista que muestra *"Regla `CPIC-CYP2C19-2023` (Nivel 1A): metabolizador ultrarrápido `*17/*17` + escitalopram → consideración de alternativa o ajuste según guía CPIC, PMID 37032427"* **sí** cumple el principio de revisión independiente.

---

## 🧊 7. Qué Congelar en `bull.tech` Hoy (Disciplina de Foco)

Para liberar ancho de banda cognitivo hacia las nuevas capacidades de alto impacto:
1. **Congelar calibraciones estéticas del motor de PDF actual (`backend/app/ai/html_pdf/`):** Ya superó sus 17/17 baselines dorados (verificado en `bull.tech/TODO.md`, cierre `V0–V8`). No toques CSS ni maquetación del PDF nutracéutico hasta que exista el contrato nuevo del **Brief Clínico Multimodal de 2 páginas**.
2. **Congelar expansión manual de `nutraceuticals_unified.json`:** 369 moléculas ya cubren el universo nutracéutico central. Todo crecimiento nuevo (fármacos, dianas cuantitativas, biomarcadores nuevos, etnofarmacología verificada) debe nacer desde **pipelines ETL reproducibles** o **curación estructurada por pares** (ver [`02_Ontologia_Multimodal_y_Expansion_KB.md`](./02_Ontologia_Multimodal_y_Expansion_KB.md)).
3. **Respetar los sellos de `GenoTech` (`J7`):** No incrustar parseo de `VCF` ni perfiles de pacientes dentro de `genotech.py`; el futuro servicio genómico vivirá como módulo separado (`genomic_context_service`) y `GenoTech` permanecerá limpio como vertical de método molecular y Códex educativo.

[⬆️ Volver al inicio](#-tabla-de-contenidos)
