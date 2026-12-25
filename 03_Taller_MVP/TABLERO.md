# 🗂️ Tablero de Sprints — Taller MVP

> [!IMPORTANT]
> **Sprint Actual:** `Sprint 1 — Primer valor visible (Semanas 10–14)`  
> **Objetivo:** Conectar el frontend mínimo interactivo a la API FastAPI (`MVP-006`), completar pruebas/CI y desplegar en la nube (`MVP-009`).  
> **Meta de validación:** Herramienta utilizable desde el navegador contra los endpoints reales (`/tm` y `/api/v1/stats/ttest`) y URL pública viva (`https://bio-stats-mvp.onrender.com/landing`).

> [!NOTE]
> El Sprint 0 cerró el 2026-08-12 (`MVP-001` a `MVP-005` + validación temprana `MVP-011`). `Proyectos/asistente-estadistica-tesis/` aloja actualmente el backend FastAPI activo (`/tm`, `/api/v1/stats/ttest` y `/landing`).

---

## 📑 Tabla de Contenidos
- [1. Columnas del Tablero Kanban](#1-columnas-del-tablero-kanban)
- [2. Historial de Sprints](#2-historial-de-sprints)

---

## 📋 1. Columnas del Tablero Kanban

### 📥 Backlog (Por hacer)
- [ ] `MVP-010` — Refinamiento de landing de conversión: `/landing` ya está viva con `/tm` y `t-test`, falta conectar persistencia real al formulario de lista de espera (hoy usa `alert()` cliente) (Semana 14 Día 3)

### 🔨 En Curso
- [/] `INFRA-001` — Configurar WSL + Git SSH + Sincronización Multi-OS (Rocky Linux Main / AthenaOS / Xubuntu) para Portafolio Multivariado en GitHub.

### ✅ Hecho
- [x] `MVP-009` — Despliegue cloud en Render Free Docker aislado (`bio-stats-mvp`, `srv-dcnf92vb9u1s73c0djr0`, deploy `dep-dcnf937b9u1s73c0dkfg`, commit `94de36c`, `autoDeploy: no`, `oregon`, `PORT=8000`). Verificado `200 OK` en `/`, `/landing`, `/tm` y `POST /api/v1/stats/ttest`: https://bio-stats-mvp.onrender.com/landing (2026-12-25)
- [x] `MVP-006` — Frontend mínimo interactivo: formulario que llama a la API FastAPI (`/tm` y/o `/api/v1/stats/ttest`) y renderiza el resultado (Semana 10 Día 3) (2026-12-11)
- [x] `MVP-011` *(registrado originalmente como `MVP-006` en bitácora 2026-08-12)* — Hablar con 3 usuarios potenciales / Validación de dolor y precio ($1.99/mes) (2026-08-12)
- [x] `MVP-004` — Crear repo en GitHub con README serio (Vitrina Técnica) (2026-08-11)
- [x] `MVP-005` — Landing de 1 página con formulario de lista de espera (Vitrina Comercial) (2026-08-11)
- [x] `MVP-002` — Definir el "trabajo pequeño" (Algoritmo de Tm en Biopython con TDD en pytest) (2026-08-10)
- [x] `MVP-003` — Montar entorno: Endpoint `/tm` expuesto en FastAPI y validado con TestClient (2026-08-10)
- [x] `MVP-001` — Idea seleccionada (`IDEA-01` Asistente de Estadística para Tesis) y microservicio base en FastAPI verificado respondiendo HTTP 200 OK en `http://localhost:8000/` (2026-08-10)
- [x] Carpeta y sistema de taller creados (2026-07-28)
- [x] Plan Maestro calendarizado a 404.5 h de trabajo programado (2026-07-29)
- [x] Scaffold técnico FastAPI creado; sin validación comercial ni avance de Sprint (2026-07-29)

[⬆️ Volver al inicio](#-tabla-de-contenidos)

---

## 📜 2. Historial de Sprints

| Sprint | Objetivo | Resultado | Fecha Cierre |
|--------|----------|-----------|--------------|
| **Sprint 0** | Fundamentos comerciales (FastAPI + Landing + MVP-001..005 + MVP-011 temprana) | **COMPLETADO ✅** | 2026-08-12 |

> [!TIP]
> **Regla de Cierre:** Al cerrar un sprint, registra las métricas en la [`../04_Bitacora/README.md`](../04_Bitacora/README.md) y en el [`Modelo_de_Valor/Modelo_de_Valor_y_Precio.md`](./Modelo_de_Valor/Modelo_de_Valor_y_Precio.md).

[⬆️ Volver al inicio](#-tabla-de-contenidos)
