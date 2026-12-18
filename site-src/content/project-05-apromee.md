---
slug: apromee-restaurant-data-model
order: 5
title: "apromée: a Restaurant Chain Data Model"
subtitle: "A normalised MySQL database for a three-country fast-food chain, with sample data and the SQL that answers its business questions."
category: "Data modelling · SQL"
year: 2026
role: "Group project (six members) · I designed the data model"
tools: [MySQL 8, MySQL Workbench, SQL, Data modelling]
tags: [SQL, Data modelling]
cover: /projects/apromee-restaurant-data-model/images/apromee_erd.png
thumb: /projects/apromee-restaurant-data-model/images/apromee_erd.png
cover_alt: "Entity-relationship diagram of the apromée database: 19 tables grouped into menu, tickets, payment, location, currency, staff and customer layers."
card_blurb: "The operational database for a fast-food chain in Spain, Portugal and the UK: every sale, price, payment, tip and loyalty member, built so later price changes never rewrite history."
summary: "A 19-table MySQL model for a multi-country fast-food chain, with sample data and SQL that answers seven business questions."
kpis:
  - {value: "19", label: "tables in seven areas, built around the ticket"}
  - {value: "3", label: "countries, with prices, currency and VAT set per country"}
  - {value: "7", label: "business questions answered in SQL"}
  - {value: "6", label: "people in the group that built it"}
actions:
  - {label: "View the ERD (PDF)", href: "/projects/apromee-restaurant-data-model/docs/apromee_erd.pdf", primary: true}
  - {label: "Business questions and results (PDF)", href: "/projects/apromee-restaurant-data-model/docs/Business_Questions_and_Results.pdf"}
  - {label: "Project folder on GitHub", href: "https://github.com/promevance/promevance.github.io/tree/main/projects/apromee-restaurant-data-model"}
---

## At a glance {#at-a-glance}

<div class="callout navy">
<h3>The 60-second version</h3>
<ul>
<li><strong>The task.</strong> Our course group had to model a fast-food restaurant chain, load sample data and answer business questions with SQL.</li>
<li><strong>What I built.</strong> The data model: the entity-relationship diagram in MySQL Workbench, the normalisation, the table-creation (DDL) script and a one-page explanation of the business rules. The sample data and the queries were written by other members of the group.</li>
<li><strong>The design idea.</strong> Everything hangs off the ticket. Each line and each ticket keeps the price, cost, VAT and discount as they were at the till, so a later price change never rewrites history.</li>
<li><strong>What it answers.</strong> Favourite dishes, revenue by card type against cash, average spend per purchase, 12-month revenue and profit, staff tips, and whether the loyalty programme is working.</li>
</ul>
</div>

I later built a brand and business case around the same fictional chain, apromée. It is a separate piece of work, in my brand and business projects repository.

## The business question {#business-question}

The brief asked for the operational database of a restaurant chain that could answer four questions: the customers' favourite dishes, revenue per type of credit card against cash, the average amount spent on each purchase, and revenue and profit over the last 12 months. The group added its own fifth question on staff tips and the loyalty programme.

## The model {#the-model}

<figure class="zoomable"><img src="/projects/apromee-restaurant-data-model/images/apromee_erd.png" alt="Entity-relationship diagram with 19 tables in seven coloured layers" loading="lazy"><figcaption>The 19 tables in seven layers: menu, tickets, payment, location, currency, staff and customer.</figcaption></figure>

| Area | Tables |
|---|---|
| Tickets | ticket, ticket_item, order_type |
| Menu | category, dish, dish_price |
| Payment | payment, payment_type |
| Location | restaurant, address, address_type, zipcode, country |
| Currency | currency, exchange_rate |
| Staff | staff, role |
| Customer (loyalty) | customer, gender |

### Design decisions

<div class="cols-3">
<div class="tile h"><h4>Multi-country, multi-currency</h4><p>Prices and costs are set per country in its own currency. Group reporting converts to EUR with a monthly exchange rate.</p></div>
<div class="tile h"><h4>Values frozen at the sale</h4><p>Each line keeps the price and cost actually charged; each ticket keeps its totals, VAT and loyalty discount as printed.</p></div>
<div class="tile h"><h4>Loyalty without a dossier</h4><p>Customers are anonymous unless they show a card (5% off before VAT). Members give a postcode, not a full address.</p></div>
</div>

- **Split payments and tips.** A ticket can be paid in several parts. Tips sit on the payment and belong to the staff member who served the ticket. Only the last four card digits are stored.
- **Keys with business meaning.** ISO codes for countries and currencies; zip codes keyed together with their country, because the same code repeats across countries.

## What the data says {#findings}

| # | Question | Answer from the sample data |
|---|---|---|
| 1a | Top 3 dishes for customers in general | Classic Burger Menu, French Fries, Cola |
| 1b | Top 3 dishes of one loyalty member | Crispy Chicken Menu, Chicken Nuggets, Chocolate Sundae |
| 2 | Revenue per card type vs cash | Cards 76.8% (Visa 41.2%), cash 23.2% |
| 3 | Average amount spent per purchase | €14.87 |
| 4 | Revenue and profit, last 12 months | €7,697.94 revenue, €5,595.98 gross profit |
| 5a | Staff member with the most tips in November 2026 | A cashier at Madrid Salamanca, €3.50 |
| 5b | Is the loyalty programme working? | 71.7% of members return within 90 days; members grew from 13% to about half of all purchases |

<p class="sub" style="color:var(--muted);font-size:.86rem">All data is fictional and was generated for the assignment. Queries that look back from today use CURRENT_DATE; these results were produced on 12 December 2026, the last date in the sample data.</p>

## Under the hood {#under-the-hood}

### How it was built

1. **Business rules first.** The group agreed the scope (multi-country, staff, loyalty programme) and wrote the rules down: one VAT rate per country, one currency per country, one staff member per ticket, split payments allowed.
2. **ERD and normalisation.** I drew the model in MySQL Workbench and normalised it into 19 tables with the ticket at the centre.
3. **DDL.** I synchronised the model with the database and exported the table-creation script.
4. **Sample data and checks.** Teammates generated menu, restaurant, staff, loyalty and ticket data, kept every ticket's totals, VAT, discount and payments consistent, and ran a test load with row-count and foreign-key checks.
5. **Queries.** The business questions were written, run in MySQL Workbench and documented with their outputs.

### A query from the project: revenue and profit, last 12 months

```sql
WITH ticket_cost AS (
  SELECT ticket_id, SUM(quantity * unit_cost) AS cost
  FROM apromee.ticket_item
  GROUP BY ticket_id
)
SELECT DATE_FORMAT(t.timeplaced, '%Y-%m') AS month,
       ROUND(SUM((t.total_product - t.discount_amount) * er.rate_to_eur), 2) AS revenue_eur,
       ROUND(SUM((t.total_product - t.discount_amount - tc.cost) * er.rate_to_eur), 2) AS profit_eur
FROM apromee.ticket t
JOIN ticket_cost tc ON tc.ticket_id = t.ticket_id
JOIN apromee.restaurant r     ON r.restaurant_id = t.restaurant_id
JOIN apromee.address a        ON a.address_id = r.address_id
JOIN apromee.country co       ON co.country_id = a.country_id
JOIN apromee.exchange_rate er ON er.currency_id = co.currency_id
                            AND er.rate_month = DATE_FORMAT(t.timeplaced, '%Y-%m-01')
WHERE t.timeplaced >= DATE_FORMAT(CURRENT_DATE - INTERVAL 12 MONTH, '%Y-%m-01')
  AND t.timeplaced <  DATE_FORMAT(CURRENT_DATE, '%Y-%m-01')
GROUP BY month
ORDER BY month;
```

Revenue is converted to EUR with the exchange rate for the month of the sale, which is why the rate table is keyed by currency and month.

### Run it yourself

Requires MySQL 8.0 or later. Run `sql/apromee_ddl.sql` (creates the `apromee` schema and its 19 tables), then `sql/apromee_inserts.sql` (the sample data), then any query in `sql/sample_business_questions.sql`. The Workbench model is in `model/apromee.mwb`.

### Files

<div class="files">
<a class="file" href="/projects/apromee-restaurant-data-model/docs/Data_Model_Explanation.pdf"><span class="ext">PDF</span><span><b>Data model explanation</b><span class="d">One page: the seven areas and the business rules</span></span><span class="go">Download</span></a>
<a class="file" href="/projects/apromee-restaurant-data-model/docs/Business_Questions_and_Results.pdf"><span class="ext">PDF</span><span><b>Business questions and results</b><span class="d">Each question with its SQL, output and answer</span></span><span class="go">Download</span></a>
<a class="file" href="/projects/apromee-restaurant-data-model/sql/apromee_ddl.sql"><span class="ext">SQL</span><span><b>Table creation script</b><span class="d">19 tables, keys and constraints</span></span><span class="go">Download</span></a>
<a class="file" href="/projects/apromee-restaurant-data-model/sql/sample_business_questions.sql"><span class="ext">SQL</span><span><b>Business questions as SQL</b><span class="d">Runnable queries with expected results in comments</span></span><span class="go">Download</span></a>
<a class="file" href="/projects/apromee-restaurant-data-model/data/apromee_sample_data.xlsx"><span class="ext">XLSX</span><span><b>Sample data</b><span class="d">One sheet per table</span></span><span class="go">Download</span></a>
</div>

### Credit

This was a group assignment for the course SQL Based Data Architectures II, with six members. I designed the data model. The sample data and the business-question queries were written by other members of the group.
