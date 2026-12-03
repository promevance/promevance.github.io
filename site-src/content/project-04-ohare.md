---
slug: ohare-flight-cap-review
order: 2
title: "Flight Cap Review"
subtitle: "A Power BI review for the FAA of the 2,708-flight daily cap at Chicago O'Hare, built from 1.47 million flights and public aviation data."
category: "Policy analysis · Business intelligence"
year: 2026
role: "Individual report (MBDS)"
tools: [Power BI, DAX, Power Query, Data modelling]
tags: [Power BI, Policy, Dashboard]
cover: /projects/ohare-flight-cap-review/images/page-1-overview.png
thumb: /projects/ohare-flight-cap-review/images/page-3-cap-test.png
cover_alt: "Overview page of the Flight Cap Review report, with O'Hare summer KPIs, the cap test, airspace delay and taxi-out charts."
cover_fit: cover
card_blurb: "The FAA capped O'Hare at 2,708 flights a day in June 2026. Traffic never reached the cap, flights kept growing and congestion rose. An eight-page Power BI report that tests the cap and recommends what to do for summer 2027."
summary: "An eight-page Power BI review of the FAA's 2,708-flight daily cap at Chicago O'Hare. Traffic stayed under the cap in all 20 months, congestion rose at O'Hare but barely at Midway, and the report recommends a lower cap that protects subsidised small cities."
kpis:
  - {value: "20 of 20", label: "months under the 2,708 cap, so the cap never had to hold traffic back"}
  - {value: "+2.8<i> vs </i>+0.9", label: "minutes of airspace delay per flight, O'Hare vs Midway, summer 2025 to 2026"}
  - {value: "96%", label: "of passengers from subsidised small cities connect at O'Hare"}
  - {value: "$121.5M", label: "a summer, the upper-bound value of returning delay to 2025 levels"}
actions:
  - {label: "Read the report (PDF)", href: "/projects/ohare-flight-cap-review/report/FAA_OHare_Flight_Cap_Review.pdf", primary: true}
  - {label: "Download the Power BI file", href: "/projects/ohare-flight-cap-review/powerbi/FAA_OHare_Flight_Cap_Review.pbix"}
  - {label: "Files and docs on GitHub", href: "https://github.com/promevance/promevance.github.io/tree/main/projects/ohare-flight-cap-review"}
---

## At a glance {#at-a-glance}

<div class="callout navy">
<h3>The 60-second version</h3>
<ul>
<li><strong>The question.</strong> On 2 June 2026 the FAA capped Chicago O'Hare at 2,708 scheduled flights a day to cut delays. Writing as an adviser to the FAA team that reviews the cap, I asked whether it worked and what the FAA should do for summer 2027.</li>
<li><strong>What the data shows.</strong> The cap sat above traffic. Scheduled flights stayed under 2,708 in all 20 months from January 2025 to August 2026, and summer traffic grew 6%. Congestion rose at O'Hare (airspace delay per flight from 5.0 to 7.8 minutes, taxi-out from 25.7 to 29.4) while Midway, in the same city and the same wet summer, barely moved. Subsidised small cities were the most exposed, as 96% of their passengers connect at O'Hare.</li>
<li><strong>What I recommend.</strong> Lower the cap to about summer 2025 traffic (2,376 a day, roughly 141 fewer flights), protect subsidised small cities inside it, and judge the cap each month on congestion. Getting delay back to 2025 levels is worth up to about $121.5M a summer.</li>
</ul>
</div>

<div class="cols-3">
<div class="tile h"><h4>1 · Lower the cap</h4><p>Bring the daily cap down to about summer 2025 traffic, the baseline the FAA itself chose.</p></div>
<div class="tile h"><h4>2 · Protect small cities</h4><p>Reserve a small-city allocation inside the cap, with at least two daily round trips per subsidised city.</p></div>
<div class="tile h"><h4>3 · Judge it on congestion</h4><p>Publish airspace delay, taxi-out, cancellations and small-city flights every month.</p></div>
</div>

<div class="callout soft">
<h3>Who this is for</h3>
<p><strong>Hiring managers and non-technical readers:</strong> this section, the findings and the recommendations tell the whole story. <strong>Analysts and data leads:</strong> jump to <a href="#under-the-hood">Under the hood</a> for the data, the model, the measures and the files.</p>
</div>

## The business question {#business-question}

O'Hare is one of the busiest airports in the United States and a major connecting hub for United and American Airlines. Summer 2025 was already congested, and for summer 2026 airlines planned more than 3,080 flights on peak days. On 16 April 2026 the FAA issued order 2026-07665, which limits O'Hare to **2,708 scheduled flights a day between 6am and midnight from 2 June 2026**, a figure set from summer 2025 traffic.

The client is the FAA team that reviews the cap. The report answers three questions for them:

- Did the cap actually limit traffic?
- Did congestion fall, and who bore the cost?
- What should the FAA change for summer 2027, and what would that be worth?

Chicago's second airport, **Midway**, was not capped and shares O'Hare's weather, so I use it as the comparison throughout.

## The report {#report}

The analysis is an eight-page Power BI report with page buttons, a Year and Month filter on the overview, a drill-through from each small city to its route detail and a what-if slider for the value of delay saved. Click any page to enlarge it, or <a href="/projects/ohare-flight-cap-review/report/FAA_OHare_Flight_Cap_Review.pdf">open the full report as a PDF</a>.

<div class="gallery">
<figure class="zoomable"><img src="/projects/ohare-flight-cap-review/images/page-1-overview.png" alt="Report page 1: Summer 2026 overview" loading="lazy"><figcaption><strong>1 · Overview.</strong> Summer KPIs, the cap test and the "so what".</figcaption></figure>
<figure class="zoomable"><img src="/projects/ohare-flight-cap-review/images/page-2-problem.png" alt="Report page 2: O'Hare got overloaded in 2025 to 2026" loading="lazy"><figcaption><strong>2 · Problem.</strong> More flights, cancellations and delay led to the cap.</figcaption></figure>
<figure class="zoomable"><img src="/projects/ohare-flight-cap-review/images/page-3-cap-test.png" alt="Report page 3: Scheduled flights never crossed the cap in 2026" loading="lazy"><figcaption><strong>3 · Cap test.</strong> Every month stayed under 2,708.</figcaption></figure>
<figure class="zoomable"><img src="/projects/ohare-flight-cap-review/images/page-4-congestion.png" alt="Report page 4: Congestion rose at O'Hare despite the cap" loading="lazy"><figcaption><strong>4 · Congestion.</strong> O'Hare against Midway, with delay causes.</figcaption></figure>
<figure class="zoomable"><img src="/projects/ohare-flight-cap-review/images/page-5-small-cities.png" alt="Report page 5: Small cities were the most exposed" loading="lazy"><figcaption><strong>5 · Small cities.</strong> Route losses and connecting passengers.</figcaption></figure>
<figure class="zoomable"><img src="/projects/ohare-flight-cap-review/images/page-6-recommendations.png" alt="Report page 6: Our recommendation, lower the cap" loading="lazy"><figcaption><strong>6 · Recommendations.</strong> The cut, the safeguards and the test.</figcaption></figure>
<figure class="zoomable"><img src="/projects/ohare-flight-cap-review/images/page-7-value.png" alt="Report page 7: Value of delay saved" loading="lazy"><figcaption><strong>7 · Value.</strong> What each minute of delay saved is worth.</figcaption></figure>
<figure class="zoomable"><img src="/projects/ohare-flight-cap-review/images/page-8-sources.png" alt="Report page 8: Sources and limitations" loading="lazy"><figcaption><strong>8 · Sources.</strong> Every data source and what it cannot tell us.</figcaption></figure>
</div>

## What the data says {#findings}

### 1. The cap never had to hold anyone back

Scheduled passenger flights at O'Hare averaged **2,517 a day in summer 2026**, 6% more than summer 2025's 2,376, and stayed under 2,708 in **all 20 months** from January 2025 to August 2026. The busiest month, May 2026, reached 2,636 and was still 72 flights a day under the cap. The cap's stated aim was delays no worse than summer 2025, which needs traffic close to 2025 levels, so a cap set above traffic could not deliver it.

My line counts all scheduled passenger flights over 24 hours, including foreign airlines, while the official count covers US-airline flights from 6am to midnight. Mine therefore runs slightly higher, so a month under the cap on my count is also under it on the official one.

### 2. Congestion rose at O'Hare and barely moved at Midway

<div class="chart">
<h4>Airspace delay per flight rose 2.8 minutes at O'Hare and 0.9 at Midway</h4>
<p class="sub">Airspace (NAS) delay minutes per domestic flight, June–September, 2025 against 2026</p>
<div class="bars">
<div class="bar"><span class="l">O'Hare 2025</span><span class="t"><i style="width:62.5%"></i></span><span class="v">5.0</span></div>
<div class="bar hi"><span class="l">O'Hare 2026</span><span class="t"><i style="width:97.5%"></i></span><span class="v">7.8</span></div>
<div class="bar"><span class="l">Midway 2025</span><span class="t"><i style="width:32.5%"></i></span><span class="v">2.6</span></div>
<div class="bar"><span class="l">Midway 2026</span><span class="t"><i style="width:43.8%"></i></span><span class="v">3.5</span></div>
</div>
<p class="sub" style="margin:14px 0 0">Over the same summers, flights a day rose 9% at O'Hare and fell 2% at Midway. Taxi-out rose 3.7 minutes at O'Hare and 0.4 at Midway.</p>
</div>

| Summer (Jun–Sep), domestic flights | O'Hare 2025 | O'Hare 2026 | Midway 2025 | Midway 2026 |
|---|---|---|---|---|
| Flights per day | 1,952 | 2,128 | 458 | 449 |
| Airspace delay per flight (min) | 5.0 | 7.8 | 2.6 | 3.5 |
| Taxi-out per departure (min) | 25.7 | 29.4 | 14.5 | 14.9 |
| Cancelled | 1.7% | 2.8% | 0.9% | 1.3% |
| On-time arrivals | 72.3% | 71.7% | 78.2% | 71.1% |

Both airports had a much wetter summer, with 42% more rain at O'Hare and 50% more at Midway. Only O'Hare added flights, and only O'Hare's congestion jumped. Among the delay causes at O'Hare, airspace delay rose the most, from 5.0 to 7.8 minutes per flight. Midway's on-time rate did fall, with fewer flights, which points to weather there.

### 3. Subsidised small cities had the most to lose

<div class="chart">
<h4>After the cap, 22 of 24 subsidised cities lost O'Hare flights, and 7 lost 40% or more</h4>
<p class="sub">Change in flights to and from O'Hare, June–August 2025 against 2026, the seven largest losses</p>
<div class="bars">
<div class="bar hi"><span class="l">Fort Leonard Wood, MO</span><span class="t"><i style="width:100%"></i></span><span class="v">−100%</span></div>
<div class="bar hi"><span class="l">Watertown, SD</span><span class="t"><i style="width:99%"></i></span><span class="v">−99%</span></div>
<div class="bar hi"><span class="l">Quincy, IL</span><span class="t"><i style="width:60.4%"></i></span><span class="v">−60%</span></div>
<div class="bar hi"><span class="l">Rhinelander, WI</span><span class="t"><i style="width:46.1%"></i></span><span class="v">−46%</span></div>
<div class="bar hi"><span class="l">Fort Dodge, IA</span><span class="t"><i style="width:45.2%"></i></span><span class="v">−45%</span></div>
<div class="bar hi"><span class="l">Cape Girardeau, MO</span><span class="t"><i style="width:44.4%"></i></span><span class="v">−44%</span></div>
<div class="bar hi"><span class="l">Owensboro, KY</span><span class="t"><i style="width:42%"></i></span><span class="v">−42%</span></div>
</div>
<p class="sub" style="margin:14px 0 0">Some losses follow new subsidy contracts rather than the cap. Quincy, for example, changed carrier in 2025.</p>
</div>

The 24 cities in the federal Essential Air Service programme depend on O'Hare as a gateway: **95.9% of their passengers connect there**, against 40.0% for all other cities. United shelved 11 planned routes, citing the cap. Seats grew 6.7% while passengers grew 2.2%, so planes flew emptier in 2026, which leaves room to cut flights without cutting passengers. A lower cap therefore needs a safeguard so that airlines do not meet it by dropping thin routes.

## Recommendations {#recommendations}

<div class="timeline">
<div class="horizon"><div class="when"><small>No. 1</small><b>Lower the cap</b></div><div class="what"><h4>Bring the daily cap down to about summer 2025 traffic</h4><p>Summer 2025 is the baseline the FAA chose itself. That means roughly 141 fewer scheduled flights a day than summer 2026 (2,517 down to 2,376, a 5.6% cut), with the exact number set on the official 6am to midnight count.</p><span class="kpi-pill">Target: about 2,376 scheduled flights a day</span></div></div>
<div class="horizon"><div class="when"><small>No. 2</small><b>Protect small cities</b></div><div class="what"><h4>Keep thin routes flying inside the cap</h4><p>Reserve a small-city allocation inside the cap, keep a minimum of two daily round trips per subsidised city, and make the cut on busy routes with fewer, larger planes.</p><span class="kpi-pill">Guardrail: at least 2 daily round trips per subsidised city</span></div></div>
<div class="horizon"><div class="when"><small>No. 3</small><b>Judge it on congestion</b></div><div class="what"><h4>Publish the measures that show whether the cap works</h4><p>Report airspace delay per flight, taxi-out, cancellations and small-city flights every month. Success is airspace delay back to 5.0 minutes and taxi-out to about 25.7 minutes in summer 2027. The result that would prove me wrong is traffic back at 2025 levels with congestion still high.</p><span class="kpi-pill">Success: 5.0 min airspace delay, about 25.7 min taxi-out</span></div></div>
</div>

### What it is worth

Returning airspace delay to summer 2025's 5.0 minutes saves 2.8 minutes per flight. At 2026 traffic that is worth up to about **$121.5M a summer**, made up of **$69.2M** in airline operating cost and **$52.3M** in passengers' time, or about $43M for each minute saved. It is an upper bound, because part of the 2026 rise was weather. A slider on the Value page lets the reader test other savings.

| Input | Value | Source |
|---|---|---|
| Airline cost per minute of aircraft time | $98.41 | Airlines for America (2025) |
| Value of passenger time | $47 an hour | FAA-recommended value |
| Summer flights at O'Hare in the model | 251,178 | BTS |
| Passengers per flight | 94.9 | BTS |

## Under the hood {#under-the-hood}

### Data

Every source is free, public and official. Every figure in the report traces back to one of them, and the Sources page links to each.

| Source | What it gives | Coverage |
|---|---|---|
| BTS Airline On-Time Performance | Delays, causes, taxi-out and cancellations for every domestic flight by the large US airlines (1.47 million flights at O'Hare and Midway) | Jan 2025 – Sep 2026 |
| BTS T-100 Domestic and International Segment | Flights, seats and passengers by route and airline, monthly | Jan 2025 – Aug 2026 |
| BTS DB1B (10% ticket sample) | The share of passengers who connect at O'Hare | Apr–Jun 2025, the latest release |
| NOAA GHCN-Daily | Daily rain at O'Hare and Midway | Jan 2025 – Sep 2026 |
| DOT Essential Air Service | The 24 subsidised cities served from O'Hare | Report of May 2026 |
| FAA order 2026-07665 and amendment 2026-08163 | The 2,708 cap and its start date | April 2026 |
| Airlines for America; FAA value of time | Cost of a minute of delay; value of passenger time | 2025 |

### Model

The Power BI file uses a star schema. A date table, an airport table (O'Hare and Midway) and a route table sit around fact tables kept at their own grain: daily and hourly on-time summaries, monthly operations and traffic, delay causes, route changes by summer, connecting passengers and the subsidised cities. All measures live in one `_Measures` table. Five hidden pages hold the source charts, the KPI cards and slicers, and a Route Detail drill-through page.

### Definitions that matter

- **Flights per day:** domestic flights by the large US airlines, arrivals plus departures, averaged per day (BTS On-Time).
- **Scheduled passenger flights per day:** all scheduled passenger flights at O'Hare, US and foreign airlines, domestic and international, over 24 hours, monthly average (BTS T-100). Cargo and charter flights are excluded so the line compares fairly with the cap.
- **Airspace delay per flight:** minutes of delay the airline attributes to the National Airspace System (heavy traffic, airport congestion, ordinary bad weather), divided by flights operated. This is the delay a cap is meant to reduce.
- **Taxi-out per departure:** minutes from leaving the gate to take-off, a direct measure of queues on the airfield.
- **Summer:** June–September for on-time measures, and June–August for T-100 measures, because T-100 data stops in August 2026.

The logic behind three of the core measures:

```text
Airspace delay per flight = DIVIDE ( SUM ( NASDelayMinutes ), SUM ( Operated ) )
Cancellation %            = DIVIDE ( SUM ( Cancelled ), SUM ( Flights ) )
Total saving per summer   = Minutes saved × Summer flights
                            × ( Airline cost per minute
                                + Passengers per flight × $47 / 60 )
```

### Checking the numbers

Every headline figure can be checked by hand or with the report's own filters. The value model reproduces exactly: 2.8 minutes × 251,178 flights × $98.41 gives $69.2M, and 2.8 × 251,178 × 94.9 passengers × $47 / 60 gives $52.3M. The recommended cut follows from the cap test (2,517 − 2,376 = 141 flights, or 5.6%). The Year and Month filters on the overview reproduce the 2025 figures on the Problem page (1,952 flights, 1.7%, 5.0 and 25.7 minutes).

## Limitations {#limitations}

- **Weather.** Summer 2026 was much wetter at both airports, and airspace delay includes ordinary bad weather, so the value is an upper bound.
- **The comparison airport.** Midway is mostly served by one airline, and there are only three to four months of data with the cap in force.
- **The cap count.** My comparison uses monthly averages of all scheduled passenger flights over 24 hours. The official count is US-airline flights from 6am to midnight, day by day, so the busiest days may come closer to the cap than the monthly line suggests.
- **Coverage.** On-time data covers the large US airlines and domestic flights only, and the connecting-passenger data is from before the cap.
- **Cause.** Not every route loss is caused by the cap, as some follow new subsidy contracts. The FAA does not publish its half-hour limits.

## Files and documentation {#files}

Everything below lives in the <a href="https://github.com/promevance/promevance.github.io/tree/main/projects/ohare-flight-cap-review" target="_blank" rel="noopener">project folder on GitHub</a>.

<div class="files">
<a class="file" href="/projects/ohare-flight-cap-review/report/FAA_OHare_Flight_Cap_Review.pdf"><span class="ext">PDF</span><span><b>Flight Cap Review report</b><span class="d">All eight report pages as a printable PDF.</span></span><span class="go">Open ↗</span></a>
<a class="file" href="/projects/ohare-flight-cap-review/powerbi/FAA_OHare_Flight_Cap_Review.pbix"><span class="ext">PBIX</span><span><b>FAA_OHare_Flight_Cap_Review.pbix</b><span class="d">The Power BI file with the data model, measures, report pages and hidden chart pages.</span></span><span class="go">Download</span></a>
<a class="file" href="https://github.com/promevance/promevance.github.io/blob/main/projects/ohare-flight-cap-review/README.md" target="_blank" rel="noopener"><span class="ext">MD</span><span><b>Project README</b><span class="d">Overview, repository map and how to open the file.</span></span><span class="go">GitHub ↗</span></a>
<a class="file" href="https://github.com/promevance/promevance.github.io/tree/main/projects/ohare-flight-cap-review/docs" target="_blank" rel="noopener"><span class="ext">MD</span><span><b>Documentation</b><span class="d">Methodology, definitions, insights, report guide, sources and limitations.</span></span><span class="go">GitHub ↗</span></a>
</div>

## Skills demonstrated {#skills}

<div class="chips">
<span class="chip">Policy analysis</span><span class="chip">Power BI report design</span><span class="chip">Star-schema data modelling</span><span class="chip">DAX measures</span><span class="chip">What-if parameters</span><span class="chip">Drill-through and bookmarks</span><span class="chip">Comparison-group analysis</span><span class="chip">Cost-of-delay valuation</span><span class="chip">Data storytelling</span>
</div>
