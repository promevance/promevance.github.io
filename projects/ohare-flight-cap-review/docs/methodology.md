# Methodology

How the Flight Cap Review went from public aviation data to a recommendation for the FAA.

## 1. Business framing

The client is the FAA team that reviews the flight cap at Chicago O'Hare. On 16 April 2026 the FAA issued order 2026-07665, which limits O'Hare to **2,708 scheduled flights a day between 6am and midnight** from 2 June 2026 (amendment 2026-08163 moved the start to that date). The cap was set from summer 2025 traffic, and its aim was delays no worse than summer 2025.

The report answers three questions:

1. **Did the cap bind?** Did it actually hold traffic below what airlines would otherwise have flown?
2. **Did congestion fall, and who bore the cost?** Delay, taxi-out and cancellations at O'Hare, and the effect on small cities that depend on O'Hare.
3. **What should change for summer 2027, and what is it worth?**

## 2. A comparison airport

A before-and-after view alone cannot separate the cap from everything else that changed between summers, above all the weather. Chicago Midway was not capped, sits in the same city and had the same summer, so it serves as the comparison throughout. If congestion had risen equally at both airports, weather would be the likelier cause. It rose sharply at O'Hare only.

## 3. Data

| Source | Grain | Coverage |
|---|---|---|
| BTS Airline On-Time Performance | One domestic flight by a large US airline (1.47 million flights at O'Hare and Midway) | Jan 2025 – Sep 2026 |
| BTS T-100 Domestic and International Segment | Airline × route × month: flights, seats, passengers | Jan 2025 – Aug 2026 |
| BTS DB1B Market (10% ticket sample) | Route × airline × local or connecting | Apr–Jun 2025 |
| NOAA GHCN-Daily | Day × airport: rainfall | Jan 2025 – Sep 2026 |
| DOT Essential Air Service | One subsidised city served from O'Hare | Report of May 2026 |
| FAA order and amendment | The cap, its hours and its start date | April 2026 |
| Airlines for America; FAA | Cost of a minute of aircraft time; value of passenger time | 2025 |

Preparation kept O'Hare and Midway rows only, removed records with no flights flown, merged international records that the source splits by aircraft type (totals unchanged), aligned column names across files, and flagged the 24 subsidised cities. The flight-level on-time file was summarised by day, by month and airline, and by month and scheduled hour, so the report stays fast without losing any rows.

## 4. Data model

A star schema in Power BI:

- **Dimensions:** a date table, an airport table (O'Hare, Midway) and a route table (one row per O'Hare destination, with the subsidised-city flag).
- **Facts, each at its own grain:** daily and hourly on-time summaries, monthly operations against the cap, monthly airport traffic, delay minutes by cause, summer route changes, connecting passengers, airline departures by route and weather.
- **A `_Measures` table** holds every measure, so each one appears once and is reused across pages.
- **A what-if parameter** ("Minutes saved per flight", 0 to 5, default 2.8) drives the Value page.

## 5. Report design

- **Eight report pages** for the client, each with a page title that states the finding, four headline tiles, the evidence and a "So what" box. A navigator in the header moves between them.
- **Five hidden pages** hold the source charts, the KPI cards and slicers, and the Route Detail drill-through page.
- **Consistent colour meaning:** O'Hare navy, Midway grey, 2025 light blue, 2026 navy, the cap orange, the recommended level green, losses red.
- **Interactions:** the Year and Month slicers on the Overview change the four O'Hare KPIs only, so the charts beside them keep the full story. A bookmark button resets the page.

## 6. The value model

```text
Airline saving    = Minutes saved × Summer flights × Airline cost per minute
Passenger saving  = Minutes saved × Summer flights × Passengers per flight × ($47 / 60)
Total             = Airline saving + Passenger saving
```

With 2.8 minutes saved (airspace delay back to 2025's 5.0 minutes), 251,178 summer flights, $98.41 a minute and 94.9 passengers a flight, the total is about $121.5M ($69.2M + $52.3M), or about $43M per minute saved. It is treated as an upper bound because part of the 2026 rise was weather.

## 7. Checks

- The value model reproduces by hand to the rounding shown in the report.
- The recommended cut follows from the cap test: 2,517 − 2,376 = 141 flights a day, a 5.6% cut.
- Selecting 2025 in the Overview's Year slicer reproduces the 2025 figures on the Problem page (1,952 flights a day, 1.7% cancelled, 5.0 and 25.7 minutes).
- The on-time rates by airport and summer match the figures computed from the flight-level file (O'Hare 72.3% and 71.7%, Midway 78.2% and 71.1%).
