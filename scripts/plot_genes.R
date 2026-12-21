library(ggplot2)

# --- Görünüm ayarları (buradan değiştir) ---
gene_colors <- c(
  "INS"   = "#1b9e77",
  "HBB"   = "#d95f02",
  "TP53"  = "#7570b3",
  "GAPDH" = "#e7298a"
)
font_family <- "sans"   # "serif" veya "mono" da deneyebilirsin
font_size   <- 13

my_theme <- theme_minimal(base_size = font_size, base_family = font_family) +
  theme(plot.title = element_text(face = "bold"))
# -------------------------------------------

# 1. Veriyi oku
genes <- read.csv("data/genes.csv")

# 2. Erişim kodlarını gen adlarıyla eşle
gene_names <- c(
  "NM_000207.3" = "INS",
  "NM_000518.5" = "HBB",
  "NM_000546.6" = "TP53",
  "NM_002046.7" = "GAPDH"
)
genes$gene <- unname(gene_names[genes$id])

# 3. Yeni bir sütun: en uzun ORF dizinin yüzde kaçını kaplıyor?
genes$orf_percent <- genes$longest_orf_length_bp / genes$length_bp * 100

print(genes[, c("gene", "length_bp", "gc_percent", "protein_length_aa", "orf_percent")])

dir.create("results", showWarnings = FALSE)

# 4. Grafik 1: dizi uzunluğu ve GC yüzdesi
p1 <- ggplot(genes, aes(x = length_bp, y = gc_percent, label = gene, color = gene)) +
  geom_point(size = 4) +
  geom_text(vjust = -1.2, show.legend = FALSE) +
  scale_color_manual(values = gene_colors) +
  scale_y_continuous(expand = expansion(mult = 0.1)) +
  labs(
    title = "Transcript length vs GC content",
    x = "Transcript length (bp)",
    y = "GC content (%)"
  ) +
  my_theme +
  theme(legend.position = "none")
ggsave("results/length_vs_gc.png", p1, width = 6, height = 4, dpi = 150)

# 5. Grafik 2: en uzun ORF'un dizideki payı
p2 <- ggplot(genes, aes(x = reorder(gene, -orf_percent), y = orf_percent, fill = gene)) +
  geom_col() +
  scale_fill_manual(values = gene_colors) +
  labs(
    title = "Longest ORF as a share of the transcript",
    x = "Gene",
    y = "Longest ORF (% of transcript)"
  ) +
  my_theme +
  theme(legend.position = "none")
ggsave("results/orf_share.png", p2, width = 6, height = 4, dpi = 150)

cat("Grafikler results/ klasorune kaydedildi\n")
