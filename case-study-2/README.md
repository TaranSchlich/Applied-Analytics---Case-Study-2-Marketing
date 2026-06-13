# Case Study 2 — Demographic & Behavioral Analysis

Initial analysis of Urban Hamster's customer base — answering the Consumer Insights team's business questions and producing the first stakeholder presentation on VIP customers.

## Workflow

1. **Dataset exploration** — understand the shape of the `hamster` database
2. **Business-question analysis** — directly answer the seven questions posed by the team
3. **Stakeholder presentation** — translate findings into a four-slide deck (cover + 3 content) for non-technical leadership

## Files

| Path | What it is |
|---|---|
| [`sql/01-dataset-exploration.sql`](./sql/01-dataset-exploration.sql) | Exploratory queries — user counts, geography, age, gender, traffic source, registration trends |
| [`sql/02-business-questions.sql`](./sql/02-business-questions.sql) | Answers to all 7 business questions — engagement %, top spenders, gender spend per order, demographic segments (generation × gender), product categories per segment |
| [`results/dataset-exploration-results.xlsx`](./results/dataset-exploration-results.xlsx) | Snowflake exports for each exploration query |
| [`results/business-questions-results.xlsx`](./results/business-questions-results.xlsx) | Snowflake exports for each business-question query |
| [`deliverables/VIP-Customer-Analysis.pptx`](./deliverables/VIP-Customer-Analysis.pptx) | Final stakeholder presentation (4 slides) |

## Key Numbers

- **100,000** known users; **34.2%** in China (top country); **22,687** in the United States; **1.2%** of US users in Wisconsin
- **79.9%** of known users have placed at least one order
- Top 3 spenders: `99148` ($1,920.38), `82305` ($1,718.95), `48605` ($1,676.87)
- Men spend **$91.45** per order vs. women **$81.08** — but order counts are nearly identical
- Top 2 demographic segments by revenue: **Male Millennials** ($1.53M) + **Male Gen X** ($1.53M)
- Top 2 segments by order volume: **Female Millennials** (17,314) + **Female Gen X** (16,955)

## Sources Cited in the Presentation

- Arora et al., 2021 (McKinsey) — personalization revenue lift
- Gallo, 2014 (Harvard Business Review) — value of retention vs. acquisition
- USPS Household Diary Study, 2023 — Boomer direct-mail preferences
- Faverio & Sidoti, 2024 (Pew Research) — Gen Z social media usage
