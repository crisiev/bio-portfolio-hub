# 📜 Scripts de Utilidad & Automatización

> [!NOTE]
> Inventario de scripts transversales de automatización, control de calidad, estadística diferencial y verificación de entorno.

---

## 🛠️ Scripts Activos en `scripts/`

- [`./auto_qc.sh`](./auto_qc.sh): Pipeline Bash de QC automático (`FastQC` → `MultiQC` → auditoría Python en `audit_qc.py`).
- [`./audit_qc.py`](./audit_qc.py): Parser Python de `multiqc_data.json` para dictamen automático PASS/WARN por muestra y `%GC`.
- [`./deseq2_analysis.R`](./deseq2_analysis.R): Flujo completo de expresión diferencial (`tximport` → `DESeq2` → `PCA`, `Volcano`, `plotDispEsts`, `MA-plot`, matriz de distancias y DEGs).
- [`./setup_dev_env.py`](./setup_dev_env.py): Verificador multiplataforma de versión de Python y estructura de los 5 pilares (ejecutado en CI).
