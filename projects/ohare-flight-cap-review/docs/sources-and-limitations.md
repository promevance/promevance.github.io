# Sources and Limitations

## Data sources

All sources are free and public.

| Dataset | Publisher | Used for | Coverage |
|---|---|---|---|
| [Airline On-Time Performance (Reporting Carrier)](https://www.transtats.bts.gov/) | US Bureau of Transportation Statistics (BTS) | Delays, delay causes, taxi-out, cancellations | Jan 2025 – Sep 2026, O'Hare and Midway |
| [T-100 Domestic Segment](https://www.transtats.bts.gov/DL_SelectFields.aspx?gnoyr_VQ=FIM&QO_fu146_anzr=Nv4%20Pn44vr45) | BTS | Flights, seats and passengers by route and airline | Jan 2025 – Aug 2026 |
| [T-100 International Segment](https://www.transtats.bts.gov/DL_SelectFields.aspx?gnoyr_VQ=FJE&QO_fu146_anzr=Nv4%20Pn44vr45) | BTS | International flights for the cap test | Jan 2025 – Aug 2026 |
| [DB1B Market, 10% ticket sample](https://www.transtats.bts.gov/DatabaseInfo.asp?QO_VQ=EFI) | BTS | Share of passengers connecting at O'Hare | 2025 Q2, latest release |
| [GHCN-Daily, O'Hare station USW00094846](https://www.ncei.noaa.gov/cdo-web/datasets/GHCND/stations/GHCND:USW00094846/detail) | NOAA NCEI | Daily rain at O'Hare | Jan 2025 – Sep 2026 |
| [GHCN-Daily, Midway station USW00014819](https://www.ncei.noaa.gov/cdo-web/datasets/GHCND/stations/GHCND:USW00014819/detail) | NOAA NCEI | Daily rain at Midway | Jan 2025 – Sep 2026 |
| [Essential Air Service communities](https://www.transportation.gov/policy/aviation-policy/small-community-rural-air-service/essential-air-service) | US DOT | The 24 subsidised cities served from O'Hare | Report of May 2026 |
| [FAA order 2026-07665](https://www.federalregister.gov/documents/2026/04/20/2026-07665/operating-limitations-at-chicago-ohare-international-airport-order-establishing-scheduling-limits) | FAA / Federal Register | The 2,708 daily cap | 16 Apr 2026 |
| [FAA amendment 2026-08163](https://public-inspection.federalregister.gov/2026-08163.pdf) | FAA / Federal Register | Start date moved to 2 June 2026 | 23 Apr 2026 |
| [U.S. passenger carrier delay costs](https://airlines.org/dataset/u-s-passenger-carrier-delay-costs/) | Airlines for America | $98.41 per minute of aircraft time | 2025 |
| FAA-recommended value of passenger time | FAA | $47 an hour | |
| [United suspends 11 O'Hare routes](https://aviationa2z.com/index.php/2026/07/26/united-airlines-suspends-11-chicago-ohare-routes/) | Aviation A2Z | United's shelved routes | 26 Jul 2026 |
| [United delays new routes](https://www.nbcchicago.com/news/local/united-airlines-delays-adding-new-routes-to-several-midwest-cities/3965972/) | NBC Chicago | United's shelved routes | 24 Jul 2026 |

## Limitations

1. **Weather.** Summer 2026 was much wetter at both airports, and airspace delay also includes ordinary bad weather, so the value of delay saved is an upper bound.
2. **The comparison airport.** Midway is an imperfect comparison because it is served mostly by one airline, and there are only three to four months of data with the cap in force.
3. **The cap count.** The cap test uses monthly averages of all scheduled passenger flights over 24 hours. The official count is US-airline flights from 6am to midnight, day by day. The monthly line runs slightly higher than the official count, but the busiest single days may come closer to the cap.
4. **Coverage.** On-time data covers the large US airlines and domestic flights only. The connecting-passenger data (DB1B) is from before the cap.
5. **Cause.** Not every route loss is caused by the cap, as some follow new subsidy contracts. The FAA does not publish the cap's half-hour limits.

## Attribution

The FAA seal and the O'Hare logo appear in the report header for identification only. This is an independent academic case study and is not affiliated with or endorsed by the FAA or the Chicago Department of Aviation.
