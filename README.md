# 📊 Superstore Sales Analysis — R Project

**Author:** Nelson Alves  
**Tools:** R, ggplot2, dplyr, lubridate  
**Dataset:** [Kaggle Superstore Dataset](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)

---

## 📌 Project Overview

This project performs an exploratory data analysis (EDA) on a retail superstore dataset containing 4 years of sales data (2014–2017). The goal is to uncover actionable business insights around revenue, profitability, and sales trends across categories and regions.

---

## 🔍 Key Questions Answered

- Which product categories generate the most revenue?
- Which regions are most (and least) profitable?
- How do sales and profit evolve month over month?
- Which sub-categories are driving or hurting profitability?

---

## 📈 Visualizations

| Chart | Description |
|-------|-------------|
| `plot1_sales_by_category.png` | Total sales broken down by product category |
| `plot2_profit_by_region.png` | Profit comparison across the 4 sales regions |
| `plot3_monthly_trend.png` | Monthly sales and profit trend over 4 years |
| `plot4_top_subcategories.png` | Top 10 sub-categories ranked by total profit |

---

## 💡 Key Insights

- **Technology** is the highest-revenue category, followed by Furniture and Office Supplies.
- The **West region** leads in profitability; the **Central region** underperforms.
- Sales show a clear **seasonal peak in Q4** (Oct–Dec) every year.
- **Copiers and Phones** are the most profitable sub-categories; **Tables and Bookcases** are consistent loss-makers despite positive sales volumes — suggesting a pricing or discount strategy issue.

---

## 🛠️ How to Run

1. Clone this repository
2. Download the dataset from Kaggle and save as `superstore.csv` in the project folder
3. Open `sales_analysis.R` in RStudio
4. Set working directory: `Session > Set Working Directory > To Source File Location`
5. Run the full script (`Ctrl+Shift+Enter`)

### Required packages
```r
install.packages(c("tidyverse", "scales", "lubridate", "ggthemes"))
```

---

## 📁 Project Structure

```
superstore-sales-analysis/
│
├── sales_analysis.R          # Main analysis script
├── superstore.csv            # Dataset (download from Kaggle)
├── plot1_sales_by_category.png
├── plot2_profit_by_region.png
├── plot3_monthly_trend.png
├── plot4_top_subcategories.png
└── README.md
```

---

*This project was completed as part of my data analytics portfolio, applying skills from the Google Data Analytics Professional Certificate.*
