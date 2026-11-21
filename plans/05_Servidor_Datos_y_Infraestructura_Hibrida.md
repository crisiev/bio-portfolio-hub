# 🖥️ 05 — Servidor, Arquitectura de Datos e Infraestructura Híbrida (On-Premise + Cloud)

> [!NOTE]
> **Parte 5 de 7 de la Suite [`plans/`](./README.md).**  
> Responde a tu meta explícita de **montar un mejor servidor y una mejor estructura de datos y software**. Conecta el estado actual de `bull.tech` (Render Free + Neon + JSONs planos), tu propuesta de servidor en [`../01_Estrategia/10_Propuesta_Servidor_Universitario_y_Estrategia_Tesis.md`](../01_Estrategia/10_Propuesta_Servidor_Universitario_y_Estrategia_Tesis.md) y tu formación Cloud/HPC de Rangos III–IV en [`../PLAN_MAESTRO.md`](../PLAN_MAESTRO.md).

---

## 📑 Tabla de Contenidos
- [1. Diagnóstico Real de tu Infraestructura Hoy (Cuellos de Botella Medidos)](#1-diagnóstico-real-de-tu-infraestructura-hoy-cuellos-de-botella-medidos)
- [2. Arquitectura de Datos de Nivel Industria (Fin de los JSONs Monolíticos)](#2-arquitectura-de-datos-de-nivel-industria-fin-de-los-jsons-monolíticos)
- [3. Evolución de Servidores en 3 Etapas (De USD 0 a Infraestructura Híbrida Senior)](#3-evolución-de-servidores-en-3-etapas-de-usd-0-a-infraestructura-híbrida-senior)
- [4. Plano del Servidor Propio / Universitario (Rocky Linux 9 + Zero-Trust)](#4-plano-del-servidor-propio--universitario-rocky-linux-9--zero-trust)
- [5. Arquitectura de Software Modular y Colas Asíncronas](#5-arquitectura-de-software-modular-y-colas-asíncronas)
- [6. Seguridad Clínica, Respaldos, Observabilidad y FinOps](#6-seguridad-clínica-respaldos-observabilidad-y-finops)
- [7. Lista de Habilidades de Infraestructura a Masterizar en Orden](#7-lista-de-habilidades-de-infraestructura-a-masterizar-en-orden)

---

## 🔍 1. Diagnóstico Real de tu Infraestructura Hoy (Cuellos de Botella Medidos)

Para construir un servidor y una arquitectura de datos de nivel superior, primero hay que medir exactamente qué te limita hoy en `bull.tech` (`laboratorio.bio`) y en tu estación de trabajo:

| Capa actual | Limitación medida | Por qué bloquea tu siguiente salto |
|---|---|---|
| **Compute Web (`Render Free`)** | Se duerme tras 15 min de inactividad (~53 s de arranque en frío), RAM restringida (~512 MB), ventana de apagado de 30 s en despliegues (mata análisis largos en vuelo, `bull.tech/TODO.md` §C59). | Imposible ejecutar pipelines pesados, cargas concurrentes de estudiantes/profesionales o procesamiento de archivos genómicos (`FASTQ`/`BAM` de 60–100 GB). |
| **Base de Datos (`Neon Free` + SQLite dev)** | Divergencias históricas dev↔prod (`json_extract` SQLite vs. JSONB Postgres, `D-141`); límite de transferencia mensual (obligó a desactivar `pdf_blob` en BD). | Necesita unificar **PostgreSQL real también en desarrollo local** (vía Docker Compose) para eliminar para siempre la clase de bugs SQLite↔Postgres. |
| **Base de Conocimiento (JSONs gigantes en disco)** | `nutraceuticals_unified.json` supera 250k líneas; `gene_graph.json`, `inventory_v5.json`, `clinical_rules.json` se cargan en memoria por worker; editar/auditar relaciones complejas en JSON plano es frágil y lento. | Al escalar a fármacos `RxNorm`/`OpenFDA`, millones de bioensayos `ChEMBL`, `CPIC` y 851+ códigos `LOINC`, un JSON monolítico en RAM colapsa el servidor. |
| **Procesamiento Genómico (sin plano batch aún)** | Hoy corres pipelines `NGS` manualmente en WSL AlmaLinux; todavía no existe cola de trabajos ni almacenamiento de objetos separado. | Para procesar tu propio `30x WGS` o prestar servicios a laboratorios/universidad necesitas **separar el Plano Web del Plano Batch** (`Nextflow + Docker + SLURM / AWS Batch`). |
| **Correos y operación mínima pendiente en `bull.tech`** | `contacto@laboratorio.bio` sin registro `MX` en Porkbun (`D-4714`) y falta configurar llaves de Stripe si decides activar suscripción global. | Son ajustes de configuración de 1 hora, independientes del código, que debes tener en el radar operativo. |

---

## 🗄️ 2. Arquitectura de Datos de Nivel Industria (Fin de los JSONs Monolíticos)

Un ingeniero de datos biomédicos senior **jamás guarda todo en un solo motor ni en archivos JSON gigantes**. Cada tipo de dato vive en el motor diseñado para su patrón de acceso (**Políglota Minimalista — solo 3 piezas**):

| Capa de Datos | Motor exacto | Qué vive aquí | Por qué es el estándar de industria |
|---|---|---|---|
| **1. Transaccional (`OLTP`)** | **PostgreSQL 17** (con `pgvector` opcional a futuro; **mismo motor en local Docker y en producción**) | Usuarios, roles/gremios, XP, consentimientos, órdenes, expedientes multimodales cifrados (`ClinicalObservation`, `ExposureRecord`, `GenomicContext` de ~20 KB), historial de reportes y cola de curación universitaria. | Integridad referencial `ACID`, soporte nativo `JSONB` con índices `GIN`, `Row-Level Security` (`RLS`) para aislar pacientes/clínicas B2B, cero bugs SQLite↔Postgres. |
| **2. Conocimiento Biomédico y Analítica (`OLAP / Knowledge Graph`)** | **`DuckDB` + `Apache Parquet`** (artefactos inmutables compilados por `biocore-etl`) | Catálogo unificado `LOINC`/`UCUM`, `RxNorm`/`ATC`, etiquetas `OpenFDA`, afinidades $K_i$/$IC_{50}$ de `ChEMBL`, guías `CPIC`/`PharmGKB`, `ClinVar`, `LiverTox`, `Reactome`, `LOTUS` y el grafo `Biolink`. | Lee archivos columnares comprimidos desde disco en **milisegundos con consumo mínimo de RAM** (no carga 2 GB de JSON a memoria), SQL estándar, 100% versionable por hash (`kb_v2026.11.duckdb`) y cero servidor extra que administrar. |
| **3. Almacenamiento de Objetos y Crudos Pesados (`Object Storage`)** | **AWS S3** (nube) o **MinIO** (compatible S3 en tu servidor local Rocky Linux) | `FASTQ.gz` (~100 GB), `CRAM`/`BAM` (~30–60 GB), `VCF` completos (~1 GB), PDFs originales subidos por usuarios (con política de borrado/expiración automática o almacenamiento efímero), backups cifrados. | Nunca metes binarios ni genomas crudos dentro de PostgreSQL. S3/MinIO ofrece cifrado en reposo (`KMS`/`SSE`), ciclo de vida automático (*lifecycle expiry* a 24h para archivos efímeros) y checksums `SHA-256`. |

> [!TIP]
> **Por qué `DuckDB + Parquet` es tu arma secreta en entrevistas:** Cualquier bioinformático que todavía parsea CSVs de 5 GB con bucles en Python o carga JSONs gigantes en RAM queda obsoleto frente a alguien que compila `ChEMBL + CPIC + ClinVar + LOINC` a `Parquet` y los consulta en <50 ms con `DuckDB` desde `FastAPI` o `Nextflow`.

---

## 🚀 3. Evolución de Servidores en 3 Etapas (De USD 0 a Infraestructura Híbrida Senior)

No compres hardware ni alquiles servidores caros antes de tiempo. Escala tu infraestructura exactamente en estas **3 etapas**:

### Etapa 1 — Laboratorio Local Profesional + Nube Gratuita/Bajo Costo (HOY → Mes 4 · Costo: USD 0–15/mes)
- **Desarrollo y Práctica (`WSL AlmaLinux` / `Rocky Linux` en tu PC actual):**
  - `Docker Compose` local corriendo **PostgreSQL 17 + Redis + MinIO (S3 local) + FastAPI** para que tu entorno local sea idéntico a producción.
  - `Nextflow DSL2 + Docker` para correr tu pipeline `biocore-pgx` sobre los 4 Benchmarks (`GIAB`, `PGP`, `1000G PEL/CLM`).
  - `DuckDB + Parquet` para compilar `biocore-etl`.
- **Producción Web (`laboratorio.bio`):**
  - Mantén `Render` + `Neon` mientras estás en fase de validación/portafolio.
  - **Primera mejora barata cuando tengas usuarios reales o demos a PhDs/médicos (~USD 6–12/mes):** migrar la API de `Render Free` (que se duerme 53 s) a un **VPS Linux dedicado** (ej. **Hetzner Cloud** / **DigitalOcean** / **Railway** / **Render Starter**) con **4 GB RAM + Docker Compose + Caddy/Nginx con TLS automático**, manteniendo `Neon` o PostgreSQL gestionado + backups cifrados a S3/Backblaze B2. Solo eliminar el arranque en frío de 53 s transforma la percepción profesional del producto.

### Etapa 2 — Servidor Físico Propio / Universitario en Rocky Linux 9 (Mes 4–12 · Capex único o financiado por la Universidad)
Retoma y refina la arquitectura de [`../01_Estrategia/10_Propuesta_Servidor_Universitario_y_Estrategia_Tesis.md`](../01_Estrategia/10_Propuesta_Servidor_Universitario_y_Estrategia_Tesis.md) con **3 mejoras críticas de ingeniería de producción** que faltaban en la propuesta inicial:

- **Hardware base optimizado para NGS + IA + Bases Biomédicas:**
  - CPU: `AMD Ryzen 9 7900X` (12c/24t) o `7950X` (16c/32t).
  - RAM: **64 GB DDR5 mínimo** (preferible **128 GB** si correrás alineamiento `GRCh38` + `STAR` RNA-seq humano + `PostgreSQL` + `SLURM` simultáneamente; nota: `STAR` humano usa ~32 GB RAM por trabajo).
  - Almacenamiento en **3 niveles reales**:
    1. `2 TB NVMe PCIe 4.0` (SO + Docker + `PostgreSQL` + `DuckDB` + scratch activo de `Nextflow`).
    2. `2 × 8 TB HDD Enterprise en RAID 1 (ZFS mirror)` — **mejora crítica frente a 1 solo disco de 8 TB**: un disco único sin redundancia es un punto único de fallo; `ZFS` además da *snapshots* instantáneos, compresión transparente y verificación contra corrupción silenciosa de bits (*bit-rot*) en archivos `CRAM`/`VCF`.
    3. Respaldo externo fuera del servidor (**regla 3-2-1**: 3 copias, 2 medios, 1 copia externa cifrada con `restic` + `GPG` en Backblaze B2 / AWS S3 Glacier).
  - GPU: `NVIDIA RTX 3090 24 GB` (o `RTX 4090` / `L4` según presupuesto) para LLMs locales privados (¡ideal para procesar tus propios informes médicos **100% offline sin mandar PHI a APIs externas**!), `DeepVariant` acelerado por GPU y modelos estructurales (`Boltz-2` en I+D).
  - Protección eléctrica: `UPS 1500VA` con apagado automático gestionado por **`NUT` (Network UPS Tools)** en Rocky Linux para que un corte eléctrico en Ecuador jamás corrompa `PostgreSQL` ni `ZFS`.

### Etapa 3 — Arquitectura Híbrida Elástica (Producción Comercial / Escala B2B)
- **Plano Web + API + BD Transaccional:** Servidor/Cluster cloud con alta disponibilidad (`VPS/ECS/Cloud Run` + `PostgreSQL` gestionado con réplicas y PITR).
- **Plano Batch Genómico Elástico (`AWS Batch` con instancias Spot + `S3 KMS`):**
  - El usuario/laboratorio sube un archivo directamente a `S3` vía **URL prefirmada** (nunca atraviesa FastAPI).
  - Un evento dispara un job efímero de **`Nextflow` en `AWS Batch` (instancias Spot = 60–70% más barato)** que corre `biocore-pgx`.
  - Al terminar, el job envía **solo el `GenomicContext` (~20 KB)** por webhook firmado (`HMAC-SHA256`) a FastAPI y **borra automáticamente los archivos crudos del bucket temporal** (o los mueve a bóveda fría cifrada si el usuario contrató custodia).
  - **Costo por genoma procesado:** centavos a pocos dólares bajo demanda; **costo fijo mensual en reposo: USD 0**.

---

## 🧱 4. Plano del Servidor Propio / Universitario (Rocky Linux 9 + Zero-Trust)

```mermaid
flowchart TB
    INET["Internet / Usuarios / Estudiantes / PhDs"]

    subgraph EDGE["Borde Seguro Zero-Trust (Cero Puertos Públicos Abiertos)"]
        CF["Cloudflare Zero-Trust Tunnel<br/>(HTTPS + WAF + Access Policies)"]
        TS["Tailscale VPN (WireGuard)<br/>(Solo Admin SSH + SLURM + Grafana)"]
    end

    subgraph HOST["Servidor Rocky Linux 9 (SELinux Enforcing + LUKS + ZFS RAID1 + UPS NUT)"]
        PROXY["Caddy / Traefik Reverse Proxy"]

        subgraph WEB["Plano Web / API (Contenedores Aislados)"]
            API["FastAPI (laboratorio.bio / biocore-cds)"]
            Q["Redis + Celery / Arq (Cola Asíncrona)"]
            CONC["Microservicio Go (Opcional: WebSockets / Concurrencia Universitaria)"]
        end

        subgraph DATA["Plano de Datos"]
            PG["PostgreSQL 17 (OLTP + RLS)"]
            DDB["DuckDB + Parquet (biocore-etl vX.Y)"]
            MINIO["MinIO (S3 Local Cifrado)"]
        end

        subgraph COMPUTE["Plano Cómputo Pesado (HPC / GPU)"]
            SLURM["SLURM Scheduler + Nextflow + Apptainer/Docker<br/>(NGS, PharmCAT, Cyrius, scRNA-seq)"]
            GPU["GPU 24GB (Ollama/vLLM Local Privado + DeepVariant + I+D)"]
        end

        OBS["Observabilidad: Prometheus + Grafana + Loki + Sentry"]
    end

    INET --> CF --> PROXY --> API
    INET -.->|"Solo tú / admins"| TS -.-> HOST
    API --> PG & DDB & Q
    Q --> SLURM & GPU
    SLURM --> MINIO
    HOST -->|"Backups cifrados diarios (restic + GPG)"| B2["Off-site Backup (S3 / Backblaze B2)"]
```

### Detalles técnicos clave de esta topología
1. **Cero puertos entrantes abiertos en el router (sin `port forwarding`):** Todo el tráfico web entra por **Cloudflare Tunnel** y toda la administración (`SSH`, `SLURM`, `Grafana`, acceso a tu genoma personal) entra exclusivamente por **Tailscale (WireGuard)** con autenticación multifactor y llaves `Ed25519`.
2. **Hardening nativo de Rocky Linux 9:** `SELinux` en modo `enforcing`, `firewalld` denegando entradas por defecto, `fail2ban`, actualizaciones automáticas de seguridad (`dnf-automatic`), y partición de datos cifrada con **`LUKS`**.
3. **Aislamiento de recursos (`cgroups` / `SLURM`):** Si un estudiante lanza un alineamiento `BWA` o `STAR` que intenta devorar 24 hilos y 60 GB de RAM, `SLURM` lo acota (ej. máx. 16 hilos / 48 GB) para que **nunca tumbe `PostgreSQL` ni `FastAPI`**.

---

## 🧩 5. Arquitectura de Software Modular y Colas Asíncronas

El error más común al pasar de un MVP a una plataforma seria es ejecutar tareas lentas (parseo de PDF con Vision, generación de PDF con Playwright, consultas pesadas o jobs bioinformáticos) **dentro del mismo hilo HTTP de FastAPI**.

### Patrón objetivo (Modular Monolith + Workers Desacoplados)
1. **API FastAPI delgada y sin estado (*stateless*):** Valida autenticación, permisos, contratos Pydantic (`ClinicalObservation`, `ExposureRecord`, `GenomicContext`) y encola trabajos largos devolviendo `202 Accepted` + `job_id`.
2. **Cola de trabajos real (`Redis` + `Arq` o `Celery`):**
   - `cola_rapida` (<5 s): motor determinista `biocore-cds` (fenoconversión, `QTc`, descarte somático, alertas).
   - `cola_documentos` (15–90 s): extracción OCR/Vision supervisada + renderizado de PDF (*Brief Clínico*).
   - `cola_genomica` (10–90 min): dispara `Nextflow` en `SLURM` local o `AWS Batch` y escucha el webhook de finalización.
3. **Contratos internos estrictos (sin "objetos Dios"):** Mantener la disciplina de `bull.tech/backend/app/data_access/SOURCES_OF_TRUTH.md` y [`../CONVENCIONES.md`](../CONVENCIONES.md) §7 (`core/`, `domain/`, `services/`, `api/`, `infrastructure/`), con módulos pequeños (≤300 líneas), `ruff` + `mypy` en CI y pruebas en `pytest` contra un contenedor real de PostgreSQL.
4. **¿Cuándo introducir `Go` (de tu doc de tesis) y cuándo NO?**
   - **Regla pragmática (anti-sobreingeniería):** No reescribas tu backend de Python en Go. Python domina el ecosistema biomédico (`Biopython`, `Scanpy`, `Polars`, `DuckDB`, `Pydantic`, `RDKit`). Reserva `Go` **únicamente** si realmente montas un servicio de chat/telemetría WebSockets de muy alta concurrencia en la red universitaria o una utilidad CLI de transferencia/streaming; no fragmentes tu stack antes de tener carga real.

---

## 🔐 6. Seguridad Clínica, Respaldos, Observabilidad y FinOps

1. **Seguridad y cumplimiento (`LOPDP` Ecuador / principios `HIPAA` / `GDPR`):**
   - Cifrado en tránsito (`TLS 1.3`) y en reposo (`LUKS` + `FIELD_ENCRYPTION_KEY` para datos sensibles en BD).
   - **Separación de Identidad y Dato Clínico (Pseudonimización):** la tabla de identidad (`nombre`, `email`) se separa de la tabla de observaciones clínicas y `GenomicContext` mediante `patient_pseudonym_uuid` (tu ejercicio `R4-CLIN-001` de `empleoBio`).
   - **Audit Log inmutable:** toda lectura/escritura de un profesional sobre el expediente de un paciente registra `actor_id`, `patient_uuid`, `action`, `timestamp` y `reason` (estándar hospitalario obligatorio).
   - **No mentir en políticas/FAQs:** lección aprendida de `bull.tech/TODO.md` §C38 — solo declarar cumplimiento (`HIPAA`, `SOC 2`, cifrado E2E) cuando exista auditoría técnica real que lo respalde.
2. **Observabilidad (saber qué falla antes que el usuario):**
   - **Errores:** `Sentry` (con *scrubbing* automático de `PHI` — nunca enviar valores de laboratorio ni nombres a logs de error).
   - **Métricas de servidor y pipelines:** `Prometheus` + `Grafana` (CPU, RAM, temperatura de GPU, espacio ZFS, latencia p95 de endpoints, tasa de fallos de jobs `Nextflow`).
   - **Monitoreo de pipelines genómicos:** `Seqera Platform` (Nextflow Tower) para auditar costo y consumo de memoria por proceso.
3. **FinOps (Control de Costos):**
   - En `AWS Batch`: usar siempre **Spot Instances** + `budgets` con alarma automática (ej. aviso al llegar a USD 10 y freno duro al límite elegido) + políticas de borrado automático en `S3` a los 7 días para buckets temporales.

---

## 🪜 7. Lista de Habilidades de Infraestructura a Masterizar en Orden

Cada habilidad está mapeada directamente a cuándo la aprendes sin saturarte:

1. **Docker & Docker Compose multi-servicio** (`FastAPI + PostgreSQL 17 + Redis + MinIO` en local) → *Rango III (Semanas 10–14)*.
2. **Nextflow DSL2 + Apptainer + GitHub Actions CI/CD** → *Rango III (Semanas 10–14)*.
3. **DuckDB + Apache Parquet + Polars + Pandera** (compilación de `biocore-etl`) → *Fase 1 (post-Rango III)*.
4. **Administración Rocky Linux 9** (`systemd`, `SELinux`, `firewalld`, `SSH Ed25519`, `SLURM`, `ZFS`, `LUKS`, `restic`) → *Rango III–IV + montaje de servidor*.
5. **Redes Zero-Trust** (`Tailscale`, `Cloudflare Tunnels`, `Caddy` TLS) → *Al desplegar tu primer VPS o servidor físico*.
6. **AWS Cloud Nativo y FinOps** (`S3`, `IAM` mínimo privilegio, `KMS`, `AWS Batch` Spot, `Terraform` básico / infraestructura como código) → *Rango IV (Semanas 15–19)*.
7. **Observabilidad y Colas** (`Redis`/`Arq`, `Prometheus`/`Grafana`, `Sentry` con scrubbing PHI) → *Fase 2–3 al abrir Superficie Profesional*.

[⬆️ Volver al inicio](#-tabla-de-contenidos)
