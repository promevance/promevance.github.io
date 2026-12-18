# apromée: a Restaurant Chain Data Model

**A normalised MySQL database for a fast-food chain in Spain, Portugal and the UK, with sample data and the SQL that answers its business questions.**

[![Case study](https://img.shields.io/badge/Read-the%20case%20study-C9993A?style=for-the-badge)](https://promevance.github.io/projects/apromee-restaurant-data-model/)

![Entity-relationship diagram](images/apromee_erd.png)

## In one minute

This was a group assignment for the course *SQL Based Data Architectures II*: model a fast-food restaurant chain, load sample data and answer business questions with SQL. The group had six members.

**My part:** the data model. That is the ERD in MySQL Workbench, the normalisation, the synchronisation with the database, the DDL script and the one-page model explanation. The sample data and the business-question queries were written by other members of the group.

The database records every sale at the till, plus the menu, prices, staff, loyalty members and locations needed to run the chain. 19 tables in seven areas, built around the ticket (one receipt):

| Area | Tables |
|---|---|
| Tickets | ticket, ticket_item, order_type |
| Menu | category, dish, dish_price |
| Payment | payment, payment_type |
| Location | restaurant, address, address_type, zipcode, country |
| Currency | currency, exchange_rate |
| Staff | staff, role |
| Customer (loyalty) | customer, gender |

Main design decisions:

- **Multi-country and multi-currency.** Prices and costs are set per country in its own currency; group reporting converts to EUR with a monthly exchange rate.
- **Values frozen at the moment of sale.** Each line keeps the price and cost actually charged, and each ticket keeps its totals, VAT and loyalty discount as printed, so later price changes never rewrite history.
- **Loyalty programme.** Customers are anonymous unless they show a loyalty card (5% off before VAT). Members give a postcode, not a full address.
- **Split payments and tips.** A ticket can be paid in several parts; tips sit on the payment and belong to the staff member who served the ticket. Only the last four card digits are stored.

## Business questions

| # | Question | Answer from the sample data |
|---|---|---|
| 1a | Top 3 dishes for customers in general | Classic Burger Menu, French Fries, Cola |
| 1b | Top 3 dishes of one loyalty member | Crispy Chicken Menu, Chicken Nuggets, Chocolate Sundae |
| 2 | Revenue per card type vs cash | Cards 76.8% (Visa 41.2%), cash 23.2% |
| 3 | Average amount spent per purchase | €14.87 |
| 4 | Revenue and profit, last 12 months | €7,697.94 revenue, €5,595.98 gross profit |
| 5a | Staff member with the most tips in November 2026 | A cashier at Madrid Salamanca, €3.50 |
| 5b | Is the loyalty programme working? | 71.7% of members return within 90 days; members grew from 13% to about half of all purchases |

Questions 1 to 4 come from the course brief; question 5 is the group's own. Queries that look back from today use `CURRENT_DATE`; the results above were produced on 12 December 2026, the last date in the sample data.

## Files

| Path | What it is |
|---|---|
| `model/apromee.mwb` | MySQL Workbench model (the ERD) |
| `images/apromee_erd.png`, `docs/apromee_erd.pdf` | The entity-relationship diagram |
| `sql/apromee_ddl.sql` | Table creation script (DDL) |
| `sql/apromee_inserts.sql` | Sample data, January 2025 to 11 December 2026 |
| `sql/sample_business_questions.sql` | The business questions as runnable SQL |
| `data/apromee_sample_data.xlsx` | The sample data as a workbook, one sheet per table |
| `docs/Data_Model_Explanation.pdf` | One-page explanation of the model and its business rules |
| `docs/Business_Questions_and_Results.pdf` | Each question with its SQL, result and a short answer |

## How to run it

Requires MySQL 8.0 or later.

1. Run `sql/apromee_ddl.sql`. It creates the `apromee` schema (written without the accent so it works in every tool) and its 19 tables.
2. Run `sql/apromee_inserts.sql` to load the sample data.
3. Run any query in `sql/sample_business_questions.sql`.

## About the data

All data is fictional and generated for the assignment, and every e-mail address is a dummy. Ticket totals, VAT, discounts and payments are consistent on every ticket.

## Related

I later built a brand and business case around the same fictional chain. It lives in my brand and business projects repository, in the `apromee/` folder.
