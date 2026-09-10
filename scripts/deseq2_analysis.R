library(tximport)
library(DESeq2)
library(ggplot2)

cat("1. Leyendo metadatos y mapeos...\n")
samples <- read.csv("data/processed/samples.csv")
tx2gene <- read.csv("data/processed/tx2gene.csv")

files <- file.path("data/processed/salmon_quant", samples$sample_id, "quant.sf")
names(files) <- samples$sample_id

cat("2. Importando abundancias con tximport...\n")
txi <- tximport(files, type = "salmon", tx2gene = tx2gene)

cat("3. Construyendo objeto DESeqDataSet...\n")
dds <- DESeqDataSetFromTximport(txi, colData = samples, design = ~ condition)

# Fijar nivel de referencia para evitar Fold Change invertido
dds$condition <- relevel(dds$condition, ref = "Control")

# Pre-filtrado: conservar genes con al menos 10 lecturas totales
keep <- rowSums(counts(dds)) >= 10
dds <- dds[keep, ]

cat("4. Ajustando modelo estadistico Binomial Negativo (DESeq)...\n")
dds <- DESeq(dds)

cat("5. Generando PCA Plot (Control de Calidad)...\n")
vsd <- varianceStabilizingTransformation(dds, blind = FALSE)
pcaData <- plotPCA(vsd, intgroup = "condition", returnData = TRUE)
percentVar <- round(100 * attr(pcaData, "percentVar"))

p_pca <- ggplot(pcaData, aes(PC1, PC2, color = condition)) +
  geom_point(size = 4) +
  xlab(paste0("PC1: ", percentVar[1], "% varianza")) +
  ylab(paste0("PC2: ", percentVar[2], "% varianza")) +
  theme_minimal() +
  ggtitle("PCA Plot - RNA-seq E. coli (Control vs Treated)")

ggsave("data/processed/pca_plot.png", p_pca, width = 6, height = 4)
cat("   -> Guardado: data/processed/pca_plot.png\n")

cat("6. Extrayendo resultados y LFC Shrinkage...\n")
res <- results(dds, contrast = c("condition", "Treated", "Control"))
resLFC <- lfcShrink(dds, contrast = c("condition", "Treated", "Control"), type = "normal")

# Exportar tabla de resultados completa
write.csv(as.data.frame(resLFC), "data/processed/differential_expression_results.csv")
cat("   -> Guardado: data/processed/differential_expression_results.csv\n")

cat("7. Generando Volcano Plot...\n")
df <- as.data.frame(resLFC)
df$Significant <- ifelse(!is.na(df$padj) & df$padj < 0.05 & abs(df$log2FoldChange) > 1, "Significativo", "No Significativo")

p_volcano <- ggplot(df, aes(x = log2FoldChange, y = -log10(padj), color = Significant)) +
  geom_point(alpha = 0.8, size = 2) +
  scale_color_manual(values = c("Significativo" = "red", "No Significativo" = "grey50")) +
  geom_vline(xintercept = c(-1, 1), linetype = "dashed", color = "blue") +
  geom_hline(yintercept = -log10(0.05), linetype = "dashed", color = "blue") +
  theme_minimal() +
  ggtitle("Volcano Plot - Expresion Diferencial (DESeq2)")

ggsave("data/processed/volcano_plot.png", p_volcano, width = 6, height = 4)
cat("   -> Guardado: data/processed/volcano_plot.png\n")

cat("8. Generando diagnostico de Dispersion (plotDispEsts)...\n")
png("data/processed/dispersion_plot.png", width = 1800, height = 1500, res = 300)
plotDispEsts(dds, main = "DESeq2 - Estimacion de Dispersion de E. coli")
dev.off()
cat("   -> Guardado: data/processed/dispersion_plot.png\n")

cat("9. Generando MA-Plots comparativos (Crudo vs Shrunk)...\n")
png("data/processed/ma_plots_comparison.png", width = 2400, height = 1200, res = 300)
par(mfrow = c(1, 2))
plotMA(res, ylim = c(-4, 4), main = "MA-Plot (Crudo - Sin Shrinkage)")
plotMA(resLFC, ylim = c(-4, 4), main = "MA-Plot (Shrinkage Normal)")
dev.off()
cat("   -> Guardado: data/processed/ma_plots_comparison.png\n")

cat("10. Generando Matriz de Distancia entre Muestras...\n")
# Extraemos la matriz de datos estabilizados y transponemos (t) porque dist() calcula distancias entre filas
sampleDists <- dist(t(assay(vsd)))
sampleDistMatrix <- as.matrix(sampleDists)
rownames(sampleDistMatrix) <- vsd$sample_id
colnames(sampleDistMatrix) <- vsd$sample_id

# Exportamos la matriz cuadrada para auditoría numérica
write.csv(sampleDistMatrix, "data/processed/sample_distance_matrix.csv")
cat("   -> Guardado: data/processed/sample_distance_matrix.csv\n")

cat("11. Segregando Genes Significativos (Up / Down)...\n")
# Filtramos primero los genes estadísticamente significativos (padj < 0.05 y no NA)
sig_genes <- subset(df, !is.na(padj) & padj < 0.05)

# Segregamos por magnitud de cambio biológico
up_genes <- subset(sig_genes, log2FoldChange >= 1.0)
down_genes <- subset(sig_genes, log2FoldChange <= -1.0)

# Exportamos las listas limpias
write.csv(up_genes, "data/processed/upregulated_genes.csv")
write.csv(down_genes, "data/processed/downregulated_genes.csv")

cat(paste0("   -> Genes evaluados: ", nrow(df), "\n"))
cat(paste0("   -> Genes sobreexpresados (UP, LFC >= 1.0, padj < 0.05): ", nrow(up_genes), "\n"))
cat(paste0("   -> Genes reprimidos (DOWN, LFC <= -1.0, padj < 0.05): ", nrow(down_genes), "\n"))

cat("=== PIPELINE DESeq2 FINALIZADO CON EXITO ===\n")
