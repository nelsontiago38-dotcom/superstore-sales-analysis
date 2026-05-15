# ============================================================
#  Sales Analysis Project — Nelson Alves
#  Dataset: Superstore Sales (public dataset)
#  Tools: R, ggplot2, dplyr
# ============================================================

# ── 1. INSTALAR E CARREGAR PACOTES ───────────────────────────
# Corre esta parte só uma vez. Se já tiveres instalado, podes comentar o install.packages.

install.packages(c("tidyverse", "scales", "lubridate", "ggthemes"))

library(tidyverse)   # inclui ggplot2 e dplyr
library(scales)      # formatação de eixos (€, %)
library(lubridate)   # manipulação de datas
library(ggthemes)    # temas extra para gráficos


# ── 2. CARREGAR O DATASET ────────────────────────────────────
# Faz download do ficheiro CSV aqui:
# https://www.kaggle.com/datasets/vivek468/superstore-dataset-final
# Guarda o ficheiro como "superstore.csv" na mesma pasta que este script.
# Depois define o working directory: Session > Set Working Directory > To Source File Location

df <- read_csv("superstore.csv")

# Pré-visualização dos dados
glimpse(df)
head(df)


# ── 3. LIMPEZA E PREPARAÇÃO DOS DADOS ───────────────────────

df <- df %>%
  mutate(
    Order_Date = mdy(`Order Date`),   # converter para formato data
    Year       = year(Order_Date),
    Month      = floor_date(Order_Date, "month"),
    Category   = Category,
    Region     = Region
  ) %>%
  rename(
    Sales  = Sales,
    Profit = Profit
  )

cat("✔ Dados carregados:", nrow(df), "registos\n")
cat("✔ Período:", format(min(df$Order_Date), "%b %Y"), "→", format(max(df$Order_Date), "%b %Y"), "\n")


# ── 4. GRÁFICO 1 — Vendas Totais por Categoria ───────────────

sales_by_cat <- df %>%
  group_by(Category) %>%
  summarise(
    Total_Sales  = sum(Sales),
    Total_Profit = sum(Profit),
    .groups = "drop"
  ) %>%
  arrange(desc(Total_Sales))

p1 <- ggplot(sales_by_cat, aes(x = reorder(Category, Total_Sales), y = Total_Sales, fill = Category)) +
  geom_col(width = 0.6, show.legend = FALSE) +
  geom_text(aes(label = dollar(Total_Sales, prefix = "$", big.mark = ",")),
            hjust = -0.1, size = 4, fontface = "bold") +
  coord_flip() +
  scale_y_continuous(labels = dollar_format(prefix = "$"), expand = expansion(mult = c(0, 0.2))) +
  scale_fill_manual(values = c("#2E86AB", "#A23B72", "#F18F01")) +
  labs(
    title    = "Total Sales by Product Category",
    subtitle = "Superstore Dataset — 2014 to 2017",
    x        = NULL,
    y        = "Total Sales (USD)",
    caption  = "Source: Kaggle Superstore Dataset"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title    = element_text(face = "bold", size = 16),
    plot.subtitle = element_text(color = "grey50"),
    panel.grid.major.y = element_blank()
  )

print(p1)
ggsave("plot1_sales_by_category.png", p1, width = 8, height = 5, dpi = 150)
cat("✔ Gráfico 1 guardado: plot1_sales_by_category.png\n")


# ── 5. GRÁFICO 2 — Lucro por Região ─────────────────────────

profit_by_region <- df %>%
  group_by(Region) %>%
  summarise(
    Total_Profit = sum(Profit),
    Margin       = sum(Profit) / sum(Sales),
    .groups = "drop"
  ) %>%
  mutate(Color = ifelse(Total_Profit > 0, "Positive", "Negative"))

p2 <- ggplot(profit_by_region, aes(x = reorder(Region, Total_Profit), y = Total_Profit, fill = Color)) +
  geom_col(width = 0.55, show.legend = FALSE) +
  geom_text(aes(label = dollar(Total_Profit, prefix = "$"),
                hjust = ifelse(Total_Profit >= 0, -0.1, 1.1)),
            size = 3.8, fontface = "bold") +
  coord_flip() +
  scale_y_continuous(labels = dollar_format(prefix = "$"), expand = expansion(mult = c(0.2, 0.2))) +
  scale_fill_manual(values = c("Positive" = "#2E86AB", "Negative" = "#E63946")) +
  labs(
    title    = "Profit by Region",
    subtitle = "Identifying high-performing and underperforming regions",
    x        = NULL,
    y        = "Total Profit (USD)",
    caption  = "Source: Kaggle Superstore Dataset"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title    = element_text(face = "bold", size = 16),
    plot.subtitle = element_text(color = "grey50"),
    panel.grid.major.y = element_blank()
  )

print(p2)
ggsave("plot2_profit_by_region.png", p2, width = 8, height = 5, dpi = 150)
cat("✔ Gráfico 2 guardado: plot2_profit_by_region.png\n")


# ── 6. GRÁFICO 3 — Tendência Mensal de Vendas ───────────────

monthly_sales <- df %>%
  group_by(Month) %>%
  summarise(
    Total_Sales  = sum(Sales),
    Total_Profit = sum(Profit),
    .groups = "drop"
  )

p3 <- ggplot(monthly_sales, aes(x = Month)) +
  geom_area(aes(y = Total_Sales), fill = "#2E86AB", alpha = 0.2) +
  geom_line(aes(y = Total_Sales, color = "Sales"), size = 1.2) +
  geom_line(aes(y = Total_Profit * 5, color = "Profit (×5)"), size = 1.2, linetype = "dashed") +
  scale_y_continuous(
    labels = dollar_format(prefix = "$"),
    sec.axis = sec_axis(~ . / 5, name = "Profit (USD)", labels = dollar_format(prefix = "$"))
  ) +
  scale_color_manual(values = c("Sales" = "#2E86AB", "Profit (×5)" = "#F18F01")) +
  scale_x_date(date_labels = "%b %Y", date_breaks = "6 months") +
  labs(
    title    = "Monthly Sales & Profit Trend",
    subtitle = "Consistent growth with seasonal peaks in Q4",
    x        = NULL,
    y        = "Total Sales (USD)",
    color    = NULL,
    caption  = "Source: Kaggle Superstore Dataset"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title    = element_text(face = "bold", size = 16),
    plot.subtitle = element_text(color = "grey50"),
    legend.position = "top",
    axis.text.x = element_text(angle = 45, hjust = 1)
  )

print(p3)
ggsave("plot3_monthly_trend.png", p3, width = 10, height = 5, dpi = 150)
cat("✔ Gráfico 3 guardado: plot3_monthly_trend.png\n")


# ── 7. GRÁFICO 4 — Top 10 Sub-Categorias por Lucro ──────────

top_subcats <- df %>%
  group_by(`Sub-Category`) %>%
  summarise(
    Total_Profit = sum(Profit),
    Total_Sales  = sum(Sales),
    .groups = "drop"
  ) %>%
  arrange(desc(Total_Profit)) %>%
  slice_head(n = 10) %>%
  mutate(Color = ifelse(Total_Profit > 0, "Positive", "Negative"))

p4 <- ggplot(top_subcats, aes(x = reorder(`Sub-Category`, Total_Profit), y = Total_Profit, fill = Color)) +
  geom_col(width = 0.65, show.legend = FALSE) +
  geom_text(aes(label = dollar(round(Total_Profit), prefix = "$"),
                hjust = ifelse(Total_Profit >= 0, -0.1, 1.1)),
            size = 3.5, fontface = "bold") +
  coord_flip() +
  scale_y_continuous(labels = dollar_format(prefix = "$"), expand = expansion(mult = c(0.1, 0.2))) +
  scale_fill_manual(values = c("Positive" = "#2E86AB", "Negative" = "#E63946")) +
  labs(
    title    = "Top 10 Sub-Categories by Profit",
    subtitle = "Copiers and Phones lead; Tables and Bookcases are loss-makers",
    x        = NULL,
    y        = "Total Profit (USD)",
    caption  = "Source: Kaggle Superstore Dataset"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title    = element_text(face = "bold", size = 16),
    plot.subtitle = element_text(color = "grey50"),
    panel.grid.major.y = element_blank()
  )

print(p4)
ggsave("plot4_top_subcategories.png", p4, width = 9, height = 6, dpi = 150)
cat("✔ Gráfico 4 guardado: plot4_top_subcategories.png\n")


# ── 8. RESUMO ESTATÍSTICO ────────────────────────────────────

cat("\n========== KEY INSIGHTS ==========\n")
cat("Total Revenue:  ", dollar(sum(df$Sales)), "\n")
cat("Total Profit:   ", dollar(sum(df$Profit)), "\n")
cat("Profit Margin:  ", percent(sum(df$Profit) / sum(df$Sales), accuracy = 0.1), "\n")
cat("Total Orders:   ", n_distinct(df$`Order ID`), "\n")
cat("Best Category:  ", sales_by_cat$Category[1], "(", dollar(sales_by_cat$Total_Sales[1]), ")\n")
cat("Best Region:    ", profit_by_region$Region[which.max(profit_by_region$Total_Profit)], "\n")
cat("===================================\n")

cat("\n✅ Análise completa! 4 gráficos exportados para a tua pasta.\n")
