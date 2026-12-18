<p align="center">
  <a href="https://promevance.github.io"><img src="assets/brand/logo-primary.svg" alt="Evan Promise" width="220"></a>
</p>

<h3 align="center">Data &amp; Technical Portfolio · Brand &amp; Growth · GTM Engineering · Data</h3>

<p align="center">
  <a href="https://promevance.github.io"><img alt="Visit the portfolio" src="https://img.shields.io/badge/Visit-the%20portfolio-0F2847?style=for-the-badge"></a>
  <a href="https://promevance.github.io/projects/"><img alt="Browse the projects" src="https://img.shields.io/badge/Browse-the%20projects-C9993A?style=for-the-badge"></a>
  <a href="https://evanpromise.com"><img alt="Main site: evanpromise.com" src="https://img.shields.io/badge/Main%20site-evanpromise.com-1B3F6B?style=for-the-badge"></a>
</p>

Hi, I'm **Evan Promise Chukwubueze**, a brand and growth specialist, GTM engineer and budding data engineer. I've spent 8+ years growing startups and ventures across Africa and Europe, and I'm now building out the data side of that work, across BI, data analysis and data science.

This repository is the source of my data and technical portfolio, **<https://promevance.github.io>**, and holds the data, code and documentation behind every project. My brand and growth case studies live on my main site, **[evanpromise.com](https://evanpromise.com)**.

## Projects

Every project opens with a plain-language **"At a glance"** summary, followed by a technical **"Under the hood"** section.

| | Project | What it shows | Tools |
|---|---|---|---|
| <img src="projects/spotify-widening-the-spotlight/images/dashboard-2-trends.png" width="180"> | **[Widening the Spotlight](projects/spotify-widening-the-spotlight/)**<br>A Tableau story and 10-year growth strategy for Spotify | 8% of artists earn 58% of hits, while Latin and K-pop grew from 0.6% to 14% of new hits. Dashboard, 26-page strategy deck, data, prep flow and a pandas check of the numbers | Tableau, Tableau Prep, Strategy |
| <img src="projects/ohare-flight-cap-review/images/page-3-cap-test.png" width="180"> | **[Flight Cap Review](projects/ohare-flight-cap-review/)**<br>A Power BI review of the FAA's flight cap at Chicago O'Hare | Traffic stayed under the 2,708 cap in all 20 months while congestion rose at O'Hare and barely at Midway. Eight-page report, Power BI file and a recommendation worth up to $121.5M a summer | Power BI, DAX, Power Query |
| <img src="projects/mall-customer-segmentation/images/clusters_with_centroids.png" width="180"> | **[Mall Customer Segmentation](projects/mall-customer-segmentation/)**<br>K-Means clustering of 200 shoppers | Five customer segments and a marketing recommendation for each | Python, pandas, scikit-learn, seaborn |
| <img src="projects/uk-covid19-daily-cases/images/uk-covid-daily-cases.png" width="180"> | **[UK COVID-19 Daily Cases](projects/uk-covid19-daily-cases/)**<br>An interactive Python plot | A first end-to-end Python visualisation with hover tooltips | Python, pandas, Matplotlib |
| <img src="projects/apromee-restaurant-data-model/images/apromee_erd.png" width="180"> | **[apromée: a Restaurant Chain Data Model](projects/apromee-restaurant-data-model/)**<br>A normalised MySQL database for a three-country fast-food chain | 19 tables, sample data and the SQL that answers seven business questions. Built end to end on my own | MySQL, MySQL Workbench, SQL |

## Repository map

```
.
├── index.html, about/, projects/index.html   ← portfolio pages
├── data-science/, products-growth/, brand-and-business/   ← section pages
├── projects/
│   ├── spotify-widening-the-spotlight/       ← README, docs/, data/, tableau/, deck/, images/
│   ├── ohare-flight-cap-review/              ← README, docs/, powerbi/, report/, images/
│   ├── mall-customer-segmentation/           ← README, notebook, clustered CSV, images/
│   ├── uk-covid19-daily-cases/               ← README (report), images/
│   └── apromee-restaurant-data-model/        ← README, images/, sql/, model/, data/, docs/
├── assets/
│   ├── site.css, site.js                     ← design system and small helpers
│   └── brand/                                ← logo, favicon, pattern and social card
├── site-src/                                 ← templates and content the pages are generated from
├── 404.html, sitemap.xml, robots.txt
└── .nojekyll                                 ← the site is plain static HTML (no Jekyll build)
```

## How the site is built

The site is plain **HTML, CSS and a little JavaScript**, served by GitHub Pages with no build step on GitHub's side. The pages are generated from templates and Markdown in [`site-src/`](site-src/) so that headers, footers and project cards stay consistent. See [`site-src/README.md`](site-src/README.md) for how to add a project.

To preview locally:

```bash
python -m http.server 8000      # then open http://localhost:8000
```

## Design

The visual identity follows the Evan Promise brand kit: deep navy `#0F2847`, blue `#1B3F6B`, gold `#C9993A` / `#E0B86A` and ivory `#FAF8F4`, with Poppins and Inter for type. The site supports light and dark themes and is fully usable without JavaScript.

## Notes on data and trademarks

- The Spotify project uses a track dataset supplied for a university course. Spotify is a trademark of Spotify AB; the project is an independent academic case study and is not affiliated with or endorsed by Spotify.
- The O'Hare project uses public data from BTS, NOAA, the US DOT and the FAA. The FAA seal and O'Hare logo in the report are used for identification only; the project is an independent academic case study and is not affiliated with or endorsed by the FAA or the Chicago Department of Aviation.
- Earlier versions of the Mall Customer Segmentation and UK COVID-19 projects live in my [`dclc-python`](https://github.com/promevance/dclc-python) learning repository; this portfolio holds the polished versions.

## Contact

- Website: [evanpromise.com](https://evanpromise.com)
- Email: [hello@evanpromise.com](mailto:hello@evanpromise.com) · [promevance@gmail.com](mailto:promevance@gmail.com)
- LinkedIn: [evan-promise-c](https://www.linkedin.com/in/evan-promise-c/) · GitHub: [@promevance](https://github.com/promevance)

---

Code and written content are released under the [CC0 1.0](LICENSE) licence, as in the original template. The logo and brand assets in `assets/brand/` are © Evan Promise, all rights reserved. Third-party data, logos and trademarks remain the property of their owners.
