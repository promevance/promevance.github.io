# Definitions

Every measure and term used in the report, what it means and where it comes from.

## Terms

| Term in the report | What it means | Source |
|---|---|---|
| Flights per day | Domestic flights by the large US airlines, arrivals plus departures, averaged per day | BTS On-Time |
| Scheduled passenger flights per day | All scheduled passenger flights at O'Hare (US and foreign airlines, domestic and international), 24 hours, monthly average. Cargo and charter flights are excluded so the line compares fairly with the cap | BTS T-100 |
| The cap (2,708) | The FAA's daily limit on scheduled flights, 6am to midnight, from 2 June 2026 | FAA order 2026-07665 |
| Airspace delay per flight | Minutes of delay the airline attributes to the National Airspace System (heavy traffic, airport congestion, ordinary bad weather), per flight operated. This is the delay a cap is meant to reduce | BTS On-Time |
| Taxi-out per departure | Minutes from leaving the gate to take-off. Long taxi-out means queues on the airfield | BTS On-Time |
| Cancellation % | Share of scheduled flights that were cancelled | BTS On-Time |
| On-time arrivals % | Share of flights arriving within 15 minutes of schedule | BTS On-Time |
| Subsidised small city | One of 24 small communities whose air service the US government pays for under the Essential Air Service programme, and that fly to O'Hare | US DOT |
| Connecting share % | Of the passengers on a route, the share who change planes at O'Hare | BTS DB1B, Apr–Jun 2025 |
| Route change % | Flights on a route in June–August 2026 compared with June–August 2025 | BTS T-100 |
| Summer | June–September for on-time measures; June–August for T-100 measures, because T-100 data stops in August 2026 | |

## Measures in the `_Measures` table

| Measure | Logic |
|---|---|
| Flights per day | Flights ÷ number of days in the selection |
| Operations per day | Scheduled passenger operations ÷ days, from the T-100 operations table (used for the cap test) |
| Cancellation % | Cancelled ÷ Flights |
| On-time arrivals % | Arrivals within 15 minutes ÷ arrivals operated |
| Airspace delay per flight (min) | NAS delay minutes ÷ flights operated |
| Taxi-out per departure (min) | Taxi-out minutes ÷ departures operated |
| Delay minutes per flight (by cause) | Delay minutes for each cause (airspace, carrier, late aircraft, weather) ÷ flights operated |
| Connecting share % / (small cities) | Connecting passengers ÷ all passengers, for all routes and for subsidised cities |
| Flights 2025 (Jun–Aug) / Flights 2026 (Jun–Aug) | Flights on a route in each summer |
| Route change % | (Flights 2026 − Flights 2025) ÷ Flights 2025 |
| Summer flights at O'Hare | Domestic flights at O'Hare in summer 2026, used in the value model (251,178) |
| Passengers per flight | Passengers ÷ flights (94.9) |
| Airline cost per minute ($) | $98.41, Airlines for America (2025) |
| Passenger time value per hour ($) | $47, FAA-recommended value of time |
| Airline saving ($) | Minutes saved × Summer flights × Airline cost per minute |
| Passenger time saving ($) | Minutes saved × Summer flights × Passengers per flight × Passenger time value per hour ÷ 60 |
| Total saving per summer ($) | Airline saving + Passenger time saving |

"Minutes saved" is a what-if parameter from 0 to 5 minutes, with a default of 2.8 (airspace delay back to summer 2025's 5.0 minutes).
