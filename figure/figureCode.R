library(ggplot2)


# figure 2 ----------------------------------------------------------------

# cluster comparison

x <- read.csv("figure2/3sample_cluster.csv")
# x <- read.csv("figure2/6sample_cluster.csv")
# x <- read.csv("figure2/9sample_cluster.csv")

x$method <-
  factor(x$method,
         levels = c("RETCHER",
                    "sciclone",
                    "pyclone",
                    "lichee",
                    "pictograph"))

ggplot(x, aes(factor(clustNum), prop, fill = method)) +
  geom_boxplot(size = 0.7,
               width = 0.8,
               alpha = 1) +
  scale_fill_manual(values = c("#62A97E",
                                        "#db5e92",
                                        "#0382ef",
                                        "#F39B7F",
                                        "#8460DF")) +
                                          theme_bw() +
  theme(
    legend.position = "right",
    panel.grid.major.x = element_blank(),
    axis.title.x = element_text(size = 14),
    axis.title.y = element_text(size = 14),
    axis.text.x = element_text(size = 12),
    axis.text.y = element_text(size = 12),
    legend.title = element_text(size = 14),
    legend.text = element_text(size = 12)
  ) +
  labs(x = "Cluster",
       y = "Prop",
       fill = "Method") +
  scale_x_discrete(expand = expansion(mult = c(0.25, 0.25))) +
  scale_y_continuous(
    limits = c(0:1),
    breaks = seq(0, 1, 0.2),
    expand = expansion(mult = c(0, 0.02))
  )

# tree inference comparison

x <- read.csv("figure2/3sample_tree.csv")
# x <- read.csv("figure2/6sample_tree.csv")
# x <- read.csv("figure2/9sample_tree.csv")

x$method <-
  factor(x$method,
         levels = c("RETCHER",
                    "citup",
                    "clonevol",
                    "lichee",
                    "pictograph"))

ggplot(x, aes(factor(clust), prop, fill = method)) +
  geom_boxplot(size = 0.7,
               width = 0.8,
               alpha = 1) +
  scale_fill_manual(values = c("#62A97E",
                                        "#246b93",
                                        "#F39B7F",
                                        "#9BD7DC",
                                        "#8460DF")) +
                                          theme_bw() +
  theme(
    legend.position = "right",
    panel.grid.major.x = element_blank(),
    axis.title.x = element_text(size = 14),
    axis.title.y = element_text(size = 14),
    axis.text.x = element_text(size = 12),
    axis.text.y = element_text(size = 12),
    legend.title = element_text(size = 14),
    legend.text = element_text(size = 12)
  ) +
  labs(x = "Cluster",
       y = "Prop",
       fill = "Method") +
  scale_x_discrete(expand = expansion(mult = c(0.25, 0.25))) +
  scale_y_continuous(
    limits = c(0:1),
    breaks = seq(0, 1, 0.2),
    expand = expansion(mult = c(0, 0.02))
  )

# stability comparison
x <- readxl::read_xlsx("figure2/stability.xlsx", sheet = 1)
# x <- readxl::read_xlsx("figure2/stability.xlsx", sheet = 2)
# x <- readxl::read_xlsx("figure2/stability.xlsx", sheet = 3)

x$method <-
  factor(x$method, levels = c("PICTograph", "LICHeE", "CITUP", "RETCHER"))

ggplot(x, aes(method, num, fill = status)) +
  geom_bar(stat = "identity",
           position = "fill",
           width = 0.8) + coord_flip() +
  scale_fill_manual(values = c("#246b93", "#F39B7F", "#9BD7DC")) +
  theme_test() +
  theme(
    legend.position = "right",
    panel.grid.major.x = element_blank(),
    axis.title.x = element_text(size = 14),
    axis.title.y = element_text(size = 14),
    axis.text.x = element_text(size = 12),
    axis.text.y = element_text(size = 12),
    legend.title = element_text(size = 14),
    legend.text = element_text(size = 12)
  ) +
  labs(x = "Cluster",
       y = "Prop",
       fill = "Status") +
  scale_y_continuous(expand = expansion(mult = c(0.02, 0.02)))

