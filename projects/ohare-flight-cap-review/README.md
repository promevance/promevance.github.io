# Flight Cap Review

**A Power BI review for the FAA of the 2,708-flight daily cap at Chicago O'Hare, built from 1.47 million flights and public aviation data.**

[![Read the report](https://img.shields.io/badge/Read-the%20report-0F2847?style=for-the-badge)](report/FAA_OHare_Flight_Cap_Review.pdf)
[![Case study](https://img.shields.io/badge/Read-the%20case%20study-C9993A?style=for-the-badge)](https://promevance.github.io/projects/ohare-flight-cap-review/)

![Overview page of the Flight Cap Review report](images/page-1-overview.png)

> Individual report for my MBDS programme at IE Business School, November 2026. Author: Evan Promise Chukwubueze.

## In one minute (non-technical summary)

On 2 June 2026 the FAA capped Chicago O'Hare at 2,708 scheduled flights a day, between 6am and midnight, to cut delays. Writing as an adviser to the FAA team that reviews the cap, I tested whether it worked and what the FAA should do for summer 2027. Chicago Midway, which was not capped and shares O'Hare's weather, is the comparison.

| What the data shows | Why it matters |
|---|---|
| **Scheduled flights stayed under 2,708 in all 20 months** (Jan 2025 – Aug 2026). Summer 2026 averaged 2,517 a day, 6% more than summer 2025. | The cap sat above traffic, so it never had to hold anyone back. |
| **Airspace delay per flight rose 2.8 minutes at O'Hare and 0.9 at Midway.** Taxi-out rose 3.7 minutes at O'Hare and 0.4 at Midway. Cancellations went from 1.7% to 2.8%. | Both airports had a wetter summer, but only O'Hare added flights and only O'Hare's congestion jumped. |
| **95.9% of passengers from subsidised small cities connect at O'Hare.** 22 of the 24 cities lost O'Hare flights after the cap, and 7 lost 40% or more. | A tighter cap needs a safeguard so airlines do not meet it by cutting thin routes. |

**Recommendation: lower the cap to about summer 2025 traffic.**

| | Recommendation | Measure of success |
|---|---|---|
| 1 | **Lower the daily cap** to about summer 2025 traffic (2,376 a day), roughly 141 fewer scheduled flights than summer 2026 | Traffic close to the 2025 baseline |
| 2 | **Protect subsidised small cities**: a reserved allocation inside the cap, at least two daily round trips per city, cuts made on busy routes with fewer, larger planes | No subsidised city below two daily round trips |
| 3 | **Judge the cap on congestion**, published monthly | Airspace delay back to 5.0 minutes and taxi-out to about 25.7 minutes in summer 2027 |

Getting airspace delay back to the 2025 level is worth up to about **$121.5M a summer** ($69.2M in airline operating cost and $52.3M in passengers' time). It is an upper bound, because part of the 2026 rise was weather.

## The report

An eight-page Power BI report: **Overview → Problem → Cap Test → Congestion → Small Cities → Recommendations → Value → Sources.** See [`docs/report-guide.md`](docs/report-guide.md) for a page-by-page walkthrough, or open the [PDF](report/FAA_OHare_Flight_Cap_Review.pdf).

| | |
|---|---|
| ![Overview](images/page-1-overview.png) | ![Problem](images/page-2-problem.png) |
| ![Cap test](images/page-3-cap-test.png) | ![Congestion](images/page-4-congestion.png) |
| ![Small cities](images/page-5-small-cities.png) | ![Recommendations](images/page-6-recommendations.png) |
| ![Value](images/page-7-value.png) | ![Sources](images/page-8-sources.png) |

## What is in this folder

```
ohare-flight-cap-review/
├── README.md                              ← you are here
├── powerbi/
│   └── FAA_OHare_Flight_Cap_Review.pbix   ← Power BI file: model, measures, report and hidden chart pages
├── report/
│   └── FAA_OHare_Flight_Cap_Review.pdf    ← the eight report pages as a PDF
├── docs/
│   ├── methodology.md                     ← framing, data, model and approach
│   ├── definitions.md                     ← every measure and term in the report
│   ├── insights.md                        ← findings and recommendations with the numbers behind them
│   ├── report-guide.md                    ← page-by-page guide to the report
│   └── sources-and-limitations.md         ← every source with a link, and what the data cannot tell us
└── images/                                ← page images used in the docs and on the portfolio site
```

## Opening the Power BI file

`FAA_OHare_Flight_Cap_Review.pbix` holds its data in the model, so it opens in Power BI Desktop with no setup. A refresh would look for the original CSV extracts, which are not in this folder; every source is public and linked in [`docs/sources-and-limitations.md`](docs/sources-and-limitations.md).

- The eight report pages come first. Use the buttons in the header to move between them (Ctrl+click in Desktop).
- On the Small Cities page, right-click a city in the table and choose **Drill through → Route Detail** to see its flights by month and airline.
- On the Value page, move the slider to test other delay savings.
- The hidden pages (Line Charts, Bar Charts, Tables, KPIs & Filters, Route Detail) hold the source charts.

## Key definitions

- **Flights per day**: domestic flights by the large US airlines, arrivals plus departures, averaged per day (BTS On-Time).
- **Scheduled passenger flights per day**: all scheduled passenger flights at O'Hare, US and foreign airlines, over 24 hours, monthly average (BTS T-100). Used to test the cap.
- **Airspace delay per flight**: delay minutes attributed to the National Airspace System, per flight operated.
- **Summer**: June–September for on-time measures, June–August for T-100 measures.

## Limitations

- Summer 2026 was much wetter at both airports, and airspace delay includes ordinary bad weather, so the value is an upper bound.
- Midway is an imperfect comparison (mostly one airline), and there are only three to four months of data with the cap in force.
- The cap test uses monthly averages over 24 hours; the official count is day by day, 6am to midnight, US airlines only.
- On-time data covers the large US airlines and domestic flights only. Connecting-passenger data is from before the cap.
- Not every route loss is caused by the cap; some follow new subsidy contracts.

## Sources and attribution

All data is public: BTS (On-Time Performance, T-100, DB1B), NOAA GHCN-Daily, DOT Essential Air Service, FAA order 2026-07665, Airlines for America and the FAA's recommended value of passenger time. The FAA seal and the O'Hare logo appear in the report header for identification only. This is an independent academic case study and is not affiliated with or endorsed by the FAA or the Chicago Department of Aviation.

---

Part of the [Data Analytics portfolio](https://promevance.github.io/projects/) · [Back to the repository](../../README.md)
