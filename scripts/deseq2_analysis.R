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

cat("=== PIPELINE DESeq2 FINALIZADO CON EXITO ===\n")
