# Applied Analytics — Case Study 2: Marketing

> Segmenting Urban Hamster's customer base with SQL, unsupervised ML, and LLMs to power data-driven marketing strategy.

---

## Project Overview

Urban Hamster, an apparel retailer, asked its Consumer Insights team three connected questions:

1. **Who are our VIP customers?** Not one-time big spenders, but loyal repeat buyers we should invest in.
2. **How do we segment our base in a way marketing can actually use?** Specifically, four data-driven tiers based on age and spending.
3. **What are customers telling us in their reviews?** Including in languages we don't speak in-house.

This repo contains the full analytical workflow — from raw SQL exploration to a stakeholder-ready presentation — across two phases:

| Phase | Folder | Deliverable |
|---|---|---|
| Case Study 2 — initial demographic and behavioral analysis | [`case-study-2/`](./case-study-2) | [VIP Customer Analysis deck](./case-study-2/deliverables/VIP-Customer-Analysis.pptx) |
| Mini-Project 2 — clustering + LLM review pilot | [`mini-project-2/`](./mini-project-2) | [Mini-Project 2 deck](./mini-project-2/deliverables/Mini-Project-2-Presentation.pptx) + [video walkthrough](./mini-project-2/deliverables/VIDEO.md) |

---

## Key Findings

### Phase 1 — Demographic & Behavioral Analysis

| Question | Answer |
|---|---|
| Engagement of known users | **80%** of registered users have placed an order — retention, not acquisition, is the gap |
| Top individual spender | `user_id 99148` — $1,920.38 lifetime spend |
| Spend per order by gender | Men **$91.45** · Women **$81.08** — same visit frequency, larger basket size for men |
| Top revenue segments | **Millennial / Gen X Men** ($1.53M each) — ~28% of total revenue from two segments |
| Top order-volume segments | **Millennial / Gen X Women** (~17K orders each) — frequency engine |
| Category dominance | Women: **Intimates → Dresses** every generation; Men: **Jeans → Underwear**, except Millennial men (Jeans → Tops & Tees) |

### Phase 2 — Unsupervised Segmentation (K-Means)

Four customer tiers built from age + total spend:

| Tier | Cluster | Customers | Median Spend | Marketing Channel |
|---|---|---|---|---|
| **VIPs** | 1 | ~3,500 (5%) | $450 (max $1,920) | Physical mail, exclusive previews |
| **Mid-Tier — Growth Target** | 3 | ~9,800 (15%) | $220 | Personalized email + promos |
| **Older Light Buyers** | 0 | ~28,500 (43%) | $50 | Email + holiday postcards |
| **Younger Light Buyers** | 2 | ~25,000 (37%) | $50 | TikTok / Instagram |

### Phase 3 — LLM Review Analysis Pilot

Used Databricks AI functions to translate, score, and summarize 47 customer reviews (Korean + Spanish) for a single product:

- **66% positive · 34% mixed · 0% negative**
- **Top fix-it themes** (from mixed reviews): color mismatch with website photos, zipper failures, sizing inconsistency, feature requests (hood, pockets)
- **Free marketing copy** (from positive reviews): *"warm,"* *"comfortable,"* *"durable,"* *"worth the price"*

---

## Tech Stack

- **SQL / Snowflake** — data exploration, business-question analysis, customer feature engineering
- **Python** (Snowflake notebooks) — `scikit-learn` (`KMeans`, `StandardScaler`), `pandas`, `seaborn`, `matplotlib`
- **Databricks AI functions** — `ai_translate`, `ai_analyze_sentiment`, `ai_summarize`
- **PowerPoint** — stakeholder-facing presentations
- **Loom** — video walkthrough for non-technical stakeholders

---

## Repository Structure

```
.
├── case-study-2/
│   ├── sql/                    # Exploration + business-question queries
│   ├── results/                # Query outputs (xlsx)
│   └── deliverables/           # Stakeholder presentation
│
├── mini-project-2/
│   ├── clustering/             # K-Means notebook + lab follow-along
│   ├── llm-review-analysis/    # Databricks AI notebook + results
│   └── deliverables/           # Presentation + video link
│
└── README.md
```

Each subdirectory has its own README with file-level details.

---

## Reproducing the Analysis

The SQL and notebooks assume access to:
- A Snowflake database named `hamster` with the standard `users`, `orders`, `order_items`, `products`, `distribution_centers`, and `events` tables
- A Databricks workspace with AI Functions enabled and a table named `product_reviews_sample` containing the review pilot data

Code is provided for transparency and reproducibility — but per stakeholder preference, the final deliverables are presentation-ready and contain no code.

---

*Coursework for GB884 — Applied Analytics. Author: T. Schlichtmann.*
