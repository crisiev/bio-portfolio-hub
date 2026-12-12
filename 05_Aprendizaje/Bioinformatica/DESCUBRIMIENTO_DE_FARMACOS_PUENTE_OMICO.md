# 💊 Descubrimiento de Fármacos — El Puente Ómico

> [!IMPORTANT]
> **Pregunta que origina este documento:** ¿por qué se dijo que RDKit "casi no se usa" en análisis genómico o transcriptómico, si la genómica y la transcriptómica parecen imprescindibles para descubrir fármacos? **La respuesta correcta es que ambas cosas son ciertas y se refieren a etapas y roles distintos.** Este documento corrige la simplificación anterior.

---

## 📑 Tabla de Contenidos
- [1. La corrección: dos afirmaciones, dos niveles](#1-la-corrección-dos-afirmaciones-dos-niveles)
- [2. El camino de un fármaco y quién aporta qué](#2-el-camino-de-un-fármaco-y-quién-aporta-qué)
- [3. Evidencia genética: el dato duro](#3-evidencia-genética-el-dato-duro)
- [4. Dónde entra la transcriptómica](#4-dónde-entra-la-transcriptómica)
- [5. Roles y herramientas](#5-roles-y-herramientas)
- [6. Qué más debes tener en cuenta](#6-qué-más-debes-tener-en-cuenta)
- [7. Cómo se conecta con tu repo](#7-cómo-se-conecta-con-tu-repo)
- [8. Fuentes](#8-fuentes)

---

## 🔁 1. La corrección: dos afirmaciones, dos niveles

| Afirmación | ¿Es correcta? | Matiz |
|---|---|---|
| "Para descubrir fármacos, la genómica y la transcriptómica son casi imprescindibles." | **Sí, en la etapa de selección y validación del blanco.** | No es universal: el diseño de moléculas contra un blanco ya conocido puede avanzar sin datos ómicos propios. |
| "RDKit casi no se usa en un puesto de análisis genómico o transcriptómico." | **Sí, en el trabajo diario de ese puesto.** | RDKit es la herramienta del *químico computacional*, no del analista de RNA-seq. Tu ventaja es poder conectar ambos mundos. |

El error de la explicación anterior fue presentarlo como "rama sin utilidad". Para quien apunta a descubrimiento de fármacos, la combinación ómica + estructura + química es justamente el perfil escaso y valioso.

[⬆️ Volver al inicio](#-tabla-de-contenidos)

---

## 🧭 2. El camino de un fármaco y quién aporta qué

| Etapa | Pregunta central | Disciplina dominante | Herramientas típicas |
|---|---|---|---|
| **1. Identificar el blanco** | ¿Qué gen o proteína causa o sostiene la enfermedad? | **Genómica y transcriptómica** | GWAS, expresión diferencial, Open Targets, GTEx |
| **2. Validar el blanco** | ¿Modular esa proteína cambia la enfermedad? | Ómica funcional | Cribados CRISPR (DepMap), aleatorización mendeliana, célula única |
| **3. Entender la estructura** | ¿Cómo es el sitio donde se uniría un compuesto? | Bioinformática estructural | PDB, AlphaFold DB, ChimeraX |
| **4. Encontrar candidatos** | ¿Qué moléculas se unen y con qué afinidad? | **Quimioinformática** | RDKit, docking, ChEMBL, cribado virtual |
| **5. Optimizar** | ¿Es seguro, estable y absorbible? | Química computacional | Predicción ADMET, dinámica molecular |
| **6. Estratificar pacientes** | ¿A quién le funciona o le hace daño? | **Farmacogenómica y biomarcadores** | VCF, CPIC/PharmGKB, expresión como biomarcador |

Las etapas 1, 2 y 6 son terreno de la ómica. Las etapas 3 a 5 son terreno de estructura y química. Un perfil que cubra ambos extremos entiende el proceso completo.

[⬆️ Volver al inicio](#-tabla-de-contenidos)

---

## 📊 3. Evidencia genética: el dato duro

Los blancos con respaldo genético humano llegan más lejos en los ensayos clínicos:

- **Nelson et al., 2015 (*Nature Genetics*):** estimaron que la evidencia genética humana **aproximadamente duplica** la probabilidad de que un mecanismo avance hasta su aprobación.
- **Minikel et al., 2024 (*Nature*):** con más datos y mejores métodos, la estimaron en **2.6 veces** más.

Esto justifica por qué la industria invierte en genómica humana: no es moda, es reducción de riesgo en la etapa más cara (el ensayo clínico). La verificación de estas cifras está en la sección de [fuentes](#8-fuentes).

[⬆️ Volver al inicio](#-tabla-de-contenidos)

---

## 🧪 4. Dónde entra la transcriptómica

1. **Mecanismo de acción:** comparar la expresión antes y después de tratar células con un compuesto revela qué rutas altera. Es el mismo análisis de DESeq2 que ya hiciste, aplicado a un fármaco.
2. **Firmas de enfermedad y de fármaco:** una lista de genes subexpresados en la enfermedad se compara con las firmas de miles de compuestos (CMap/LINCS L1000). Si un compuesto invierte la firma, es candidato a reposicionamiento.
3. **Biomarcadores:** la expresión de ciertos genes predice qué pacientes responderán.
4. **Célula única:** identifica en qué tipo celular se expresa el blanco, lo que determina si el fármaco llegará al tejido correcto.
5. **Toxicidad:** cambios de expresión en hígado o corazón anticipan efectos adversos.

Tu pipeline de `R2-XUB-009` y `R2-XUB-010` (Salmon + DESeq2) es la base técnica de los puntos 1 a 3.

[⬆️ Volver al inicio](#-tabla-de-contenidos)

---

## 👥 5. Roles y herramientas

| Rol | Trabajo diario | Herramientas | Tu cercanía |
|---|---|---|---|
| **Bioinformático / biólogo computacional** | Pipelines NGS, expresión, variantes, biomarcadores | Nextflow, DESeq2, GATK, VEP | **Es tu objetivo de empleo (Rangos I a V)** |
| **Quimioinformático** | Bases de compuestos, propiedades, similitud | RDKit, ChEMBL, KNIME | Electivo `R5-STR-001` |
| **Químico computacional** | Docking, dinámica molecular, afinidad | AutoDock Vina, GROMACS, OpenMM | Electivo `R5-STR-002` y `R5-STR-003` |
| **Científico de datos en farma** | Modelos de aprendizaje automático sobre datos ómicos y químicos | scikit-learn, PyTorch | `R5-ALL-003` y `R5-ALL-004` |

**Recomendación de enfoque:** el primer empleo sale del primer rol. Los otros tres se incorporan después como diferenciador. Antes de dedicar horas fuertes a RDKit, revisa 10 vacantes que te interesen y cuenta cuántas lo piden.

[⬆️ Volver al inicio](#-tabla-de-contenidos)

---

## ⚠️ 6. Qué más debes tener en cuenta

1. **Asociación no es causalidad.** Un gen sobreexpresado en la enfermedad puede ser consecuencia, no causa. La aleatorización mendeliana y la colocalización de eQTL (variantes que regulan la expresión) acercan a la causalidad.
2. **El tejido importa.** Un blanco debe expresarse en el tejido o tipo celular relevante; usa GTEx y datos de célula única para comprobarlo.
3. **No todo blanco es farmacologizable.** Muchas proteínas carecen de bolsillos donde una molécula pequeña pueda unirse (*druggability*).
4. **La mayor pérdida ocurre en la clínica.** Alrededor del 90 % de los candidatos que entran a ensayos clínicos fracasan, sobre todo por falta de eficacia o por seguridad. Por eso la validación temprana importa tanto.
5. **La IA estructural no reemplaza al experimento.** AlphaFold, DiffDock y Boltz predicen; un resultado computacional se trata como hipótesis hasta que lo confirma un ensayo.
6. **Calidad de datos antes que modelos.** Los sesgos de lote y la contaminación (bloque E de las microsesiones) invalidan cualquier hallazgo posterior.
7. **Entorno regulado.** En farma se exige trazabilidad, validación de software y registros auditables (microsesión MS-29).
8. **Privacidad.** El ADN y los datos clínicos son sensibles; ver `CONVENCIONES.md` § 12.

[⬆️ Volver al inicio](#-tabla-de-contenidos)

---

## 🔗 7. Cómo se conecta con tu repo

| Pieza | Dónde está | Etapa que cubre |
|---|---|---|
| Expresión diferencial | `scripts/deseq2_analysis.R`, `data/processed/differential_expression_results.csv` | Etapas 1 y 6 |
| Anotación de variantes | `R2-XUB-008` (SnpEff) y microsesiones MS-22 a MS-25 | Etapas 1 y 6 |
| Estructura molecular | Apéndice `AP-3_Structural_Biology/` | Etapa 3 |
| Química computacional | Anexo C del Plan Maestro (`R5-STR-001` a `R5-BOSS-01`) | Etapas 4 y 5 |
| Pipeline completo | `Diferencial C` (variante → estructura → docking) | Etapas 1 a 4 |
| Microsesiones | Bloque H de [`05_Microsesiones_Complementarias.md`](../../02_Campana/05_Microsesiones_Complementarias.md) | Etapas 1 a 5 |

> [!NOTE]
> Estos proyectos son de estudio y entrenamiento, no de decisión clínica real (ver `AGENTS.md` § 4, Ética).

[⬆️ Volver al inicio](#-tabla-de-contenidos)

---

## 📚 8. Fuentes

- Nelson, M. R. et al. (2015). *The support of human genetic evidence for approved drug indications.* Nature Genetics.
- Minikel, E. V. et al. (2024). *Refining the impact of genetic evidence on clinical success.* Nature.

Las cifras (≈2× y 2.6×) se contrastaron con una búsqueda web el 2026-12-04. La cifra de ~90 % de fracaso clínico es un orden de magnitud ampliamente citado; verifícala en la fuente primaria antes de usarla en un documento formal.

[⬆️ Volver al inicio](#-tabla-de-contenidos)
