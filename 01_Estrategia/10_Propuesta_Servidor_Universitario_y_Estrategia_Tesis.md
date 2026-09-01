# 🏛️ Proyecto de Infraestructura de Cómputo de Alto Rendimiento: Genómica, IA y Servicios Universitarios

> **Documento Estratégico y Propuesta Técnico-Financiera**  
> **Para:** Autoridades Académicas, Dirección de Carrera y Comité de Titulación  
> **Autor:** Christian (Estudiante de Biotecnología / Bioinformática)  
> **Fecha:** Agosto 2026

---

## 📑 Tabla de Contenidos
1. [Resumen Ejecutivo & Justificación Institucional](#1-resumen-ejecutivo--justificación-institucional)
2. [Arquitectura de Hardware y Presupuesto de Inversión](#2-arquitectura-de-hardware-y-presupuesto-de-inversión)
3. [Modelo de Rentabilidad (ROI) para la Universidad](#3-modelo-de-rentabilidad-roi-para-la-universidad)
4. [Alineación con la Malla Curricular (5º a 8º Semestre)](#4-alineación-con-la-malla-curricular-5º-a-8º-semestre)
5. [Estrategia de Titulación / Tesis Basada en Servidor](#5-estrategia-de-titulación--tesis-basada-en-servidor)
6. [Estrategia de Carrera: De Junior ($2,500) a Senior ($12,500)](#6-estrategia-de-carrera-de-junior-2500-a-senior-12500)
7. [Anexo: Plataforma de Concurrencia y Red Universitaria](#7-anexo-plataforma-de-concurrencia-y-red-universitaria)

---

## 🎯 1. Resumen Ejecutivo & Justificación Institucional

### El Problema de las Universidades Actuales
Las carreras de Biotecnología e Ingeniería se enfrentan a un cuello de botella crítico: la dependencia de calculadoras web lentas, cuotas gratuitas limitadas en la nube (AWS/Google Cloud) y la incapacidad de los estudiantes para procesar datasets masivos de NGS (Secuenciación de Nueva Generación) o modelos de Inteligencia Artificial locales. Alquilar instancias GPU/CPU en AWS cuesta entre **$300 a $600 USD/mes por grupo de investigación**, un gasto recurrente e insostenible.

### La Solución
Implementar un **Servidor Físico Híbrido Local (Workstation de Alto Rendimiento)** operando con **Rocky Linux 9 (RHEL Enterprise)**, administrado internamente y expuesto a la comunidad estudiantil de forma segura mediante **Cloudflare Zero-Trust Tunnels** y **Tailscale**.

---

## 🖥️ 2. Arquitectura de Hardware y Presupuesto de Inversión

### Configuración "Workstation Servidor" (Inversión Inteligente)

| Componente | Especificación Técnica | Justificación para NGS e IA | Costo Estimado (USD) |
|---|---|---|---|
| **CPU** | AMD Ryzen 9 7900X (12c/24t, hasta 5.6 GHz) | Multihilo masivo para `bwa mem -t 24`, `STAR`, `fastp` | $380 – $420 |
| **Placa Madre** | Chipset B650 / X670 con soporte PCIe 5.0 | Estabilidad 24/7 y carriles para NVMe rápidos | $180 – $220 |
| **Memoria RAM** | 64 GB DDR5 (2x32GB, 5600/6000 MHz) (Upgradable a 128GB) | Requisito mínimo para índices genómicos humanos | $190 – $230 |
| **GPU (IA / Deep Learning)** | **NVIDIA RTX 3090 24GB GDDR6X** (Refurbished/Certificada) | 24GB VRAM indispensables para LLMs 70B, AlphaFold y PyTorch | $700 – $800 |
| **Almacenamiento Rápido** | 2 TB SSD NVMe M.2 PCIe 4.0 (7,000 MB/s) | I/O de alta velocidad para FASTQ crudos, BAM y bases SQL | $130 – $160 |
| **Almacenamiento Frío** | 8 TB HDD SATA Enterprise (7200 RPM) | Archivo histórico, backups y datasets de control | $140 – $180 |
| **Fuente de Poder** | 850W – 1000W 80+ Gold / Platinum Modular | Eficiencia energética y tolerancia a picos de GPU | $120 – $150 |
| **Gabinete & Cooling** | Gabinete de alto flujo de aire + Refrigeración líquida 360mm | Operación silenciosa y térmica (<70°C en carga continua) | $130 – $160 |
| **Protección Eléctrica** | UPS (No-Break) 1500VA / 900W interactivo | Protección contra apagones y regulación de voltaje | $150 – $190 |
| **TOTAL INVERSIÓN FÍSICA** | **Servidor Completo Híbrido NGS + IA** | **Capex Único (Cero pago mensual)** | **$2,120 – $2,610 USD** |

---

## 💰 3. Modelo de Rentabilidad (ROI) para la Universidad

Para convencer al Decanato y al Comité Financiero, la propuesta no se vende como un "gasto", sino como un **activo generador de ahorro e ingresos**:

1. **Ahorro Directo en la Nube (Break-even en 5 meses):**
   * Alquilar una instancia AWS `g5.2xlarge` (GPU 24GB) cuesta ~$1.21/hora. 
   * Correrla en jornada completa cuesta ~$300/mes ($3,600/año).
   * **El servidor físico se paga solo en menos de 6 meses de uso académico.**
2. **Capacidad de Prestación de Servicios Productivos Externos:**
   * La universidad puede vender servicios de control de calidad NGS, anotación de variantes clínicas o análisis metagenómico a laboratorios agrícolas y clínicos locales ($150 - $400 USD por reporte automatizado).
3. **Atracción de Estudiantes y Prestigio:**
   * Primera universidad en la región con un *Hub de Bioinformática e IA Molecular local accesible para estudiantes de pregrado*.

---

## 🎓 4. Alineación con la Malla Curricular (5º a 8º Semestre)

El servidor no es para una sola materia; es la **columna vertebral** donde correrán los laboratorios de las materias más pesadas de tu carrera:

```
[ 5º Semestre ] ──► Genómica Estructural / Ing. Genética (BWA, STAR, Samtools, Docker)
[ 6º Semestre ] ──► Base de Datos & Prog. / Proteómica (PostgreSQL, ETL, LC-MS matrices)
[ 7º Semestre ] ──► Estadística Bio / Diagnóstico Molecular (DESeq2, FDR, ACMG ClinVar)
[ 8º Semestre ] ──► Modelización de Sistemas / Integración Curricular (AlphaFold, ML, Tesis)
```

### Detalle por Materia:
* **5º Semestre — Genómica Estructural y Funcional (3 cr) & Ingeniería Genética (3 cr):**
  * *Uso en Servidor:* Indexación de genomas bacterianos/humanos, ensamblaje *de novo* y alineamiento de transcriptomas con STAR.
* **6º Semestre — Base de Datos y Programación (2 cr, MINA DE ORO) & Proteómica/Metabolómica (3 cr):**
  * *Uso en Servidor:* Instalar un clúster PostgreSQL/NoSQL para indexar millones de variantes de ClinVar y procesar espectrometría de masas.
* **7º Semestre — Estadística para Bioinformática (2 cr, MINA DE ORO) & Diagnóstico Molecular (3 cr):**
  * *Uso en Servidor:* Análisis masivo de expresión diferencial en R/DESeq2 y paneles NGS clínicos.
* **8º Semestre — Modelización de Sistemas (2 cr, MINA DE ORO) & Integración Curricular (5 cr):**
  * *Uso en Servidor:* Predicción de estructuras de proteínas con IA, dinámica molecular (OpenMM) y despliegue del proyecto de tesis.

---

## 📜 5. Estrategia de Titulación / Tesis Basada en Servidor

### Título Propuesto de Tesis:
> **"Implementación de una Plataforma Computacional Híbrida (Rocky Linux / FastAPI) para la Automatización de Pipelines Genómicos NGS y Servicios Biomatemáticos Universitarios."**

### Estructura de la Propuesta de Tesis:
1. **Problema:** Ineficiencia y costos prohibitivos en el procesamiento de datos biológicos en la facultad.
2. **Desarrollo:**
   * Despliegue de la infraestructura bajo Rocky Linux 9 con contenedores Docker y orquestación.
   * Microservicio central en FastAPI/Python (integrando Biopython, SciPy y BWA).
   * Micro-servicios concurrentes en Go para balanceo de carga y encolamiento de tareas.
   * Seguridad Zero-Trust y cumplimiento de estándares de trazabilidad (ISO/FAIR).
3. **Resultado:** Una plataforma viva entregada a la universidad con métricas de uso y ahorro computacional comprobable.

---

## 📈 6. Estrategia de Carrera: De Junior ($2,500) a Senior ($12,500)

¿Por qué los ingenieros que dominan servidores ganan tanto dinero? Porque el 95% de los biólogos solo saben usar interfaces web (Galaxy, NCBI Web) y colapsan cuando se cae la red o cuando los datos superan los 50 GB.

| Nivel Salarial | Qué dominas | Tu Diferencial Competitivo |
|---|---|---|
| **Junior ($2,000 – $2,500/mes)** | Python, Bash, Docker, BWA, FastAPI, Git | No eres solo biólogo: entregas código limpio, modular y con pruebas unitarias. |
| **Mid-Level ($4,000 – $6,000/mes)** | Linux Sysadmin, Nextflow, SLURM, AWS/Cloud | Sabes montar pipelines reproducibles y gestionar recursos en clústeres. |
| **Senior / Staff ($9,000 – $12,500+/mes)** | Arquitectura Híbrida (On-premise + Cloud), Seguridad HIPAA/GDPR, Optimización en Rust/C++, IA Biomédica | Diseñas la infraestructura completa de una farmacéutica o biotech, reduces costos de cómputo en un 80% y garantizas cero fuga de datos. |

---

## 🌐 7. Anexo: Plataforma de Concurrencia y Red Universitaria

### La Aplicación Unificada Estudiantil (Red Académica Concurrente)
Como anexo técnico, el servidor puede alojar una **plataforma web en tiempo real** para la facultad:
* **Backend de Alta Concurrencia (GO):** Un microservicio en Go gestiona WebSockets para chat de investigación, foros de dudas de tesis, bolsa de empleo interno y reservas de tiempo de cómputo GPU.
* **Consumo de Memoria Ínfimo:** Go puede sostener 5,000 conexiones concurrentes consumiendo apenas 50 MB de RAM.
* **Seguridad:** Alojado localmente, los datos de los estudiantes nunca salen de la infraestructura institucional.
