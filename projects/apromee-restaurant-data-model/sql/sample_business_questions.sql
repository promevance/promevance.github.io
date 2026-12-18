-- Apromée (fast-food restaurant chain): business questions
-- Run apromee_ddl.sql and apromee_inserts.sql first (MySQL 8.0+).
-- Questions 1 to 4 follow the original challenge brief; Q5 is an added question.
-- Queries that use CURRENT_DATE were run on 12 December 2026, the last date in the sample data;
-- run on another day, the 12-month and 90-day windows move.

USE apromee;

-- ------------------------------------------------------------
-- Q1a. Top 3 favourite dishes, customers in general
-- Result: Classic Burger Menu (232 units), French Fries (Medium) 229, Cola (Medium) 222.
-- ------------------------------------------------------------
SELECT d.name                      AS dish,
       SUM(ti.quantity)            AS units_sold,
       COUNT(DISTINCT ti.ticket_id) AS orders_with_dish
FROM apromee.ticket_item ti, apromee.dish d
WHERE d.dish_id = ti.dish_id
GROUP BY d.dish_id, d.name
ORDER BY units_sold DESC, orders_with_dish DESC
LIMIT 3;

-- ------------------------------------------------------------
-- Q1b step 1. Most frequent loyalty members (to pick one with enough history)
-- Result: LC1000003 Marta Ruiz, 32 visits (14 deliveries, 18 in person), is the most frequent member.
-- ------------------------------------------------------------
SELECT c.card_number,
       CONCAT(c.first_name, ' ', c.last_name) AS customer,
       COUNT(*)                     AS visits,
       SUM(t.order_type_id = 'D')   AS deliveries,
       SUM(t.order_type_id <> 'D') AS in_person
FROM apromee.customer c, apromee.ticket t
WHERE t.customer_id = c.customer_id
GROUP BY c.customer_id, c.card_number, customer
ORDER BY visits DESC
LIMIT 5;

-- ------------------------------------------------------------
-- Q1b step 2. Top 3 dishes of one member (change the card number to check another)
-- Result: Crispy Chicken Menu (16), Chicken Nuggets 9 pcs (15), Chocolate Sundae (15).
-- ------------------------------------------------------------
SELECT c.card_number,
       CONCAT(c.first_name, ' ', c.last_name) AS customer,
       d.name                       AS dish,
       SUM(ti.quantity)             AS units_bought,
       COUNT(DISTINCT t.ticket_id) AS visits_with_dish
FROM apromee.customer c, apromee.ticket t, apromee.ticket_item ti, apromee.dish d
WHERE t.customer_id = c.customer_id
  AND ti.ticket_id = t.ticket_id
  AND d.dish_id     = ti.dish_id
  AND c.card_number = 'LC1000003'
GROUP BY c.card_number, customer, d.dish_id, d.name
ORDER BY units_bought DESC, visits_with_dish DESC
LIMIT 3;

-- ------------------------------------------------------------
-- Q2. Revenue per type of card vs cash (EUR, VAT included, tips excluded)
-- Result: Cards 76.8% (Visa 41.2%, Mastercard 28.0%, American Express 7.6%); cash 23.2%.
-- ------------------------------------------------------------
SELECT CASE WHEN pt.payment_type_id = 'C' THEN 'Cash' ELSE 'Card' END AS method,
       pt.description                                AS payment_type,
       COUNT(*)                                      AS payments,
       ROUND(SUM(p.amount * er.rate_to_eur), 2)      AS revenue_eur,
       ROUND(100 * SUM(p.amount * er.rate_to_eur)
             / SUM(SUM(p.amount * er.rate_to_eur)) OVER (), 1) AS share_pct
FROM apromee.payment p
JOIN apromee.payment_type pt ON pt.payment_type_id = p.payment_type_id
JOIN apromee.ticket t         ON t.ticket_id = p.ticket_id
JOIN apromee.restaurant r     ON r.restaurant_id = t.restaurant_id
JOIN apromee.address a        ON a.address_id = r.address_id
JOIN apromee.country co       ON co.country_id = a.country_id
JOIN apromee.exchange_rate er ON er.currency_id = co.currency_id
                            AND er.rate_month = DATE_FORMAT(t.timeplaced, '%Y-%m-01')
GROUP BY method, pt.payment_type_id, pt.description
ORDER BY method, revenue_eur DESC;

-- ------------------------------------------------------------
-- Q3. Average amount spent per purchase (EUR)
-- Result: 883 purchases, average EUR 14.87.
-- ------------------------------------------------------------
SELECT COUNT(*)                                       AS purchases,
       ROUND(AVG(t.total_order * er.rate_to_eur), 2) AS avg_spent_eur
FROM apromee.ticket t
JOIN apromee.restaurant r     ON r.restaurant_id = t.restaurant_id
JOIN apromee.address a        ON a.address_id = r.address_id
JOIN apromee.country co       ON co.country_id = a.country_id
JOIN apromee.exchange_rate er ON er.currency_id = co.currency_id
                            AND er.rate_month = DATE_FORMAT(t.timeplaced, '%Y-%m-01');

-- ------------------------------------------------------------
-- Q4. Revenue and profit for the last 12 months (current month left out)
-- Result as of 12 Dec 2026: revenue EUR 7,697.94, profit EUR 5,595.98 (73% gross margin).
-- ------------------------------------------------------------
WITH ticket_cost AS (
  SELECT ticket_id, SUM(quantity * unit_cost) AS cost
  FROM apromee.ticket_item
  GROUP BY ticket_id
)
SELECT DATE_FORMAT(t.timeplaced, '%Y-%m') AS month,
       ROUND(SUM((t.total_product - t.discount_amount)
                 * er.rate_to_eur), 2) AS revenue_eur,
       ROUND(SUM((t.total_product - t.discount_amount - tc.cost)
                 * er.rate_to_eur), 2) AS profit_eur
FROM apromee.ticket t
JOIN ticket_cost tc ON tc.ticket_id = t.ticket_id
JOIN apromee.restaurant r     ON r.restaurant_id = t.restaurant_id
JOIN apromee.address a        ON a.address_id = r.address_id
JOIN apromee.country co       ON co.country_id = a.country_id
JOIN apromee.exchange_rate er ON er.currency_id = co.currency_id
                            AND er.rate_month = DATE_FORMAT(t.timeplaced, '%Y-%m-01')
WHERE t.timeplaced >= DATE_FORMAT(CURRENT_DATE - INTERVAL 12 MONTH, '%Y-%m-01')
  AND t.timeplaced < DATE_FORMAT(CURRENT_DATE, '%Y-%m-01')
GROUP BY month
ORDER BY month;

-- ------------------------------------------------------------
-- Q5a. Staff member with the most tips in November 2026
-- Result: Laura Sanchez, Cashier, Madrid Salamanca, EUR 3.50.
-- ------------------------------------------------------------
SELECT CONCAT(s.first_name, ' ', s.last_name) AS staff_member,
       ro.description                         AS role,
       r.name                                 AS restaurant,
       COUNT(DISTINCT t.ticket_id)            AS tickets_with_tip,
       SUM(p.tip_amount)                      AS tips_local,
       co.currency_id                         AS currency,
       ROUND(SUM(p.tip_amount * er.rate_to_eur), 2) AS tips_eur
FROM apromee.payment p
JOIN apromee.ticket t ON t.ticket_id = p.ticket_id
JOIN apromee.staff s   ON s.staff_id = t.staff_id
JOIN apromee.role ro   ON ro.role_id = s.role_id
JOIN apromee.restaurant r     ON r.restaurant_id = t.restaurant_id
JOIN apromee.address a        ON a.address_id = r.address_id
JOIN apromee.country co       ON co.country_id = a.country_id
JOIN apromee.exchange_rate er ON er.currency_id = co.currency_id
                            AND er.rate_month = DATE_FORMAT(t.timeplaced, '%Y-%m-01')
WHERE p.tip_amount > 0
  AND t.timeplaced >= '2026-11-01'
  AND t.timeplaced < '2026-12-01'
GROUP BY s.staff_id, staff_member, role, restaurant, currency
ORDER BY tips_eur DESC
LIMIT 5;

-- ------------------------------------------------------------
-- Q5b step 1. Loyalty programme: 90-day return rate
-- Result as of 12 Dec 2026: 53 members tracked, 38 returned within 90 days (71.7%).
-- ------------------------------------------------------------
SELECT COUNT(*)                                 AS members_tracked,
       SUM(m.returned)                          AS returned_within_90_days,
       ROUND(100 * SUM(m.returned) / COUNT(*), 1) AS return_rate_pct
FROM (SELECT f.customer_id,
             EXISTS (SELECT 1
                     FROM apromee.ticket t
                     WHERE t.customer_id = f.customer_id
                       AND t.timeplaced > f.first_time
                       AND DATEDIFF(t.timeplaced, f.first_time) <= 90) AS returned
      FROM (SELECT customer_id, MIN(timeplaced) AS first_time
            FROM apromee.ticket
            WHERE customer_id IS NOT NULL
            GROUP BY customer_id) f
      WHERE f.first_time <= CURRENT_DATE - INTERVAL 90 DAY) m;

-- ------------------------------------------------------------
-- Q5b step 2. Loyalty programme: member share of purchases per quarter
-- Result: from 13.0% (2025-Q1) to about half of all purchases in 2026.
-- ------------------------------------------------------------
SELECT CONCAT(YEAR(t.timeplaced), '-Q', QUARTER(t.timeplaced)) AS quarter,
       COUNT(*)                                                 AS purchases,
       SUM(t.customer_id IS NOT NULL)                           AS member_purchases,
       ROUND(100 * SUM(t.customer_id IS NOT NULL) / COUNT(*), 1) AS member_share_pct
FROM apromee.ticket t
GROUP BY quarter
ORDER BY quarter;
