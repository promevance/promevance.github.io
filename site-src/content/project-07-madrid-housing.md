---
slug: madrid-housing-market-intelligence
order: 7
title: "Madrid Housing Market Intelligence"
subtitle: "Segmenting 10,000 Madrid sale listings, then building a model that reads a flat's characteristics and tells an agency which price group it belongs in — and which listings are mispriced."
category: "Machine learning · Factor analysis · Segmentation · Classification"
year: 2026
role: "Personal project · data preparation, analysis, modelling and report end to end"
tools: [Python, pandas, scikit-learn, factor_analyzer, Lasso logistic regression, K-means, Matplotlib, Jupyter]
tags: [Machine learning, Python, Segmentation]
cover: /projects/madrid-housing-market-intelligence/images/segments.png
thumb: /projects/madrid-housing-market-intelligence/images/segments.png
cover_alt: "Madrid's five property segments plotted on the map by longitude and latitude, shaded from light for the cheapest segment to deep green for the most expensive, beside a box plot of asking price by segment."
card_blurb: "Ten thousand Madrid listings reduced to five factors, then five market segments. For the densest of them, a Lasso logistic model that places a flat in the right price group from its characteristics alone, and flags the listings whose asking price does not match."
summary: "Factor analysis, K-means segmentation and a Lasso logistic classifier on 10,000 Madrid sale listings, producing five market segments and a price-group model with an AUC of 0.95."
kpis:
  - {value: "10,000", label: "Madrid sale listings, 38 characteristics each"}
  - {value: "5", label: "market segments, built without using the map"}
  - {value: "0.95", label: "AUC on flats held back until the very end"}
  - {value: "32", label: "listings flagged as possibly under-priced"}
actions:
  - {label: "Read the report (PDF)", href: "/projects/madrid-housing-market-intelligence/docs/Madrid_Housing_Market_Intelligence.pdf", primary: true}
  - {label: "Project folder on GitHub", href: "https://github.com/promevance/promevance.github.io/tree/main/projects/madrid-housing-market-intelligence"}
  - {label: "The brand this was written for", href: "/projects/realis-emo-brand-identity/"}
---

## At a glance {#at-a-glance}

<div class="callout navy">
<h3>The 60-second version</h3>
<ul>
<li><strong>The task.</strong> A course-style brief: take a large set of property listings and turn it into something an estate agency could actually use. I took it on as my own build, and wrote it up as a client report for a fictional agency, REALIS EMO.</li>
<li><strong>What I did.</strong> Audited and cleaned 10,000 Idealista listings, reduced 38 characteristics to five underlying factors, used those factors to cut the market into five segments, then built a classifier for the segment where a price threshold actually means something.</li>
<li><strong>The model.</strong> A Lasso logistic regression that decides, from a flat's characteristics alone, whether it belongs in the €300,000-and-above group. On 206 flats held back until the very end it was right 88% of the time and found 71 of the 73 expensive flats.</li>
<li><strong>Why it is useful.</strong> Comparing what the model thinks a flat is worth against what the seller is asking turns the model into a pricing tool: 32 listings look under-priced and 27 look over-priced.</li>
</ul>
</div>

The prices here are asking prices set by sellers, not completed sale prices. That distinction runs through the whole report, and it is the first limitation I set out.

## The business question {#business-question}

An agency working both sides of the market has two problems. On the sell side, a flat listed in the wrong price group is money left on the table, or a listing that sits unsold. On the buy side, the opportunity is the opposite: a flat whose asking price sits below what its characteristics suggest.

Both problems need the same thing — a view of what a flat's characteristics say about its price, independent of what the seller decided to ask.

## Reducing 38 characteristics to five factors {#factors}

Listings carry a lot of correlated detail: floor area, rooms, bathrooms, floor level, building height, lift, pool, garden, parking, doorman, orientation, condition, construction year, distances to the centre and the metro, and the map coordinates.

<figure class="zoomable"><img src="/projects/madrid-housing-market-intelligence/images/loadings.png" alt="Heat map of varimax-rotated factor loadings, showing which characteristics load on which of the five factors" loading="lazy"><figcaption>Varimax-rotated loadings of 0.30 and above. Each factor is named after the characteristics that load most strongly on it.</figcaption></figure>

Five factors came out of it, explaining 48% of the total variance. That is a moderate figure, and expected: many of the inputs are 0/1 flags, which share less variance than continuous measures. The characteristics that matter are explained well — floor area at 91%, distance to the centre at 71%, building height at 70%, the pool at 70%. The average is pulled down by a few weak flags such as exterior, floor and new build.

## Five segments {#segments}

K-means on the factor scores produced five segments. Latitude and longitude were never used to build them, which makes the map the interesting part: the segments land as recognisable areas of Madrid anyway.

<figure class="zoomable"><img src="/projects/madrid-housing-market-intelligence/images/segments.png" alt="The five segments plotted on the map and a box plot of asking price for each" loading="lazy"><figcaption>The segments shaded from the cheapest to the dearest. The two central segments fill the centre, low-cost flats dominate the south and east, modern complexes sit on the edges, and flats in tall buildings ring the centre.</figcaption></figure>

| Segment | Share | Median price | What it looks like |
|---|---|---|---|
| Low-cost flats in outer areas | 34% | €149k | Low buildings of about five floors, a lift in only 37%, 5.4 km from the centre |
| Small flats in the centre | 21% | €250k | 55 m², 1.5 rooms, 1.9 km out, oldest buildings (median 78 years), highest price per m² at €4,689 |
| Large homes in the centre | 18% | €723k | 150 m², 3.7 rooms, 2.5 bathrooms, 2.3 km out, the most expensive segment |
| Flats in tall buildings | 14% | €271k | About ten floors and 50 dwellings, a lift in 95%, ringing the centre |
| Modern complexes with pool and garden | 13% | €376k | Pool in 96%, garden in 83%, newest buildings (median 16 years), 7.6 km out |

## Choosing where to build the model {#focus-segment}

A price threshold only means something inside a segment where prices actually straddle it. I chose small flats in the centre on three grounds: at 2,052 listings it is large enough to split into training, test and reserved samples; its middle half runs from €178k to €344k around a median of €250k, so a €300k threshold splits it into two sizeable groups; and it has the highest price per m² of the five, in the most central locations.

By contrast, three quarters of large homes in the centre ask more than €510k, so a mid-market threshold there would be trivial.

## The model {#the-model}

<div class="cols-3">
<div class="tile h"><h4>Lasso, not plain logistic</h4><p>With 38 inputs only some matter. A Lasso penalty sets the unhelpful ones to exactly zero. It kept 22 and removed 16, among them the listing quarter, building age, pool and garden.</p></div>
<div class="tile h"><h4>The simpler of two near-equals</h4><p>Five-fold cross-validation on the training sample. Rather than the penalty with the best AUC, I took the smallest within one standard error of it: C = 0.1, AUC 0.933 against a best of 0.938.</p></div>
<div class="tile h"><h4>A cutoff with a cost logic</h4><p>0.32 rather than the usual 0.5, because under-pricing costs more than over-pricing. At 0.5 the model misses 74 of 329 expensive test flats; at 0.32, 31.</p></div>
</div>

Training and test ROC curves almost overlap, at 0.947 and 0.940, so the model generalises rather than memorises. The 206 reserved flats, untouched until the very end, gave 88% correct and 71 of 73 expensive flats found, at an AUC of 0.95.

### What drives the price group

Floor area dominates: one standard deviation more, about 20 m², multiplies the odds of being in the €300k+ group by roughly 14. Location comes next — each 1.2 km further from the centre cuts the odds to about a seventh, while flats further north and east are more likely to be expensive. A higher floor, an extra bathroom, a lift and a terrace all raise the odds; studios and flats needing renovation lower them.

Rooms carry an odds ratio below one, which looks wrong until you hold floor area fixed: for the same area, more rooms means smaller rooms.

Refitting the 22 kept inputs without the penalty gives conventional confidence intervals. Eleven characteristics have 95% intervals excluding one, and the refit explains the data well, at a McFadden pseudo R² of 0.60. P-values after variable selection are slightly optimistic, so I treat these as a guide rather than a guarantee.

<p class="sub" style="color:var(--muted);font-size:.86rem">These are associations in 2018 asking prices, not causal effects. They should inform a pricing conversation, not set a price.</p>

## Turning the model into a pricing tool {#pricing-signals}

The useful move is comparing the model's judgement with the seller's asking price.

| Signal | Count | What it means |
|---|---|---|
| Possibly under-priced | 32 | Asking under €300k while the model is at least 80% sure the flat has a €300k+ profile. Median €2,902/m² against €4,689/m² for the segment. |
| Priority shortlist | 6 | Of those 32, the ones showing no obvious defect in the listing details — worth an inspection. |
| Possibly over-priced | 27 | Asking €300k or more with the profile of a cheaper flat. |

## Under the hood {#under-the-hood}

### How it was built

Three Jupyter notebooks, run in order. The first audits and cleans the data and runs the factor analysis; the second builds the segments; the third builds and validates the classifier. Each notebook writes the file the next one reads, so the chain is reproducible from the raw listings.

<div class="files">
<a class="file" href="/projects/madrid-housing-market-intelligence/docs/Madrid_Housing_Market_Intelligence.pdf"><span class="ext">PDF</span><span><b>The full report</b><span class="d">42 pages: method, results, recommendations and limitations</span></span><span class="go">Download</span></a>
<a class="file" href="/projects/madrid-housing-market-intelligence/notebooks/Idealista_Factor_Analysis.ipynb"><span class="ext">IPYNB</span><span><b>Data prep and factor analysis</b><span class="d">Audit, cleaning, feature engineering, five factors</span></span><span class="go">Download</span></a>
<a class="file" href="/projects/madrid-housing-market-intelligence/notebooks/Idealista_Segmentation.ipynb"><span class="ext">IPYNB</span><span><b>Segmentation</b><span class="d">Redundancy checks, choosing k, profiling the five segments</span></span><span class="go">Download</span></a>
<a class="file" href="/projects/madrid-housing-market-intelligence/notebooks/Idealista_Logit.ipynb"><span class="ext">IPYNB</span><span><b>Price-group model</b><span class="d">Validation design, Lasso, cutoff choice, pricing signals</span></span><span class="go">Download</span></a>
</div>

### What I would do differently

The honest limitation is the one at the top: these are asking prices. A model trained on asking prices learns how sellers price, not what buyers pay. With completed sale prices the same pipeline would answer a sharper question, and the under-priced flags would become genuine valuation gaps rather than listing anomalies.

## The brand it was written for {#the-brand}

The report is addressed to REALIS EMO, a fictional Madrid property intelligence and advisory brand I developed alongside the analysis, so that the findings had a real audience and a real voice to be written in. That identity — name, positioning, wordmark, palette and tone — is a [separate piece of work](/projects/realis-emo-brand-identity/).
