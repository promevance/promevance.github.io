#!/usr/bin/env python3
"""Static-site generator for promevance.github.io (renders into the repository root).
Templates are Jinja2, long-form content is Markdown (+ inline HTML components)."""
import os, re, shutil, sys
from pathlib import Path
import yaml
from jinja2 import Environment, FileSystemLoader, select_autoescape
from markdown_it import MarkdownIt

SRC = Path(__file__).parent
# Pages are written to the repository root (the parent of site-src/). Override with SITE_OUT for previews.
OUT = Path(os.environ.get("SITE_OUT", SRC.parent))
GH = "https://github.com/promevance/promevance.github.io"
GH_TREE = GH + "/tree/main/"
GH_BLOB = GH + "/blob/main/"

md = MarkdownIt("commonmark", {"html": True, "typographer": False}).enable("table")


def slug(text):
    t = re.sub(r"<[^>]+>", "", text).lower()
    t = re.sub(r"[^a-z0-9\s-]", "", t)
    return re.sub(r"\s+", "-", t.strip())


def render_md(text):
    html = md.render(text)
    # headings in the body get ids (explicit {#id} wins)
    def h2(m):
        inner = m.group(2)
        mm = re.search(r"\s*\{#([\w-]+)\}\s*$", inner)
        if mm:
            return f'<h{m.group(1)} id="{mm.group(1)}">{inner[:mm.start()]}</h{m.group(1)}>'
        return f'<h{m.group(1)} id="{slug(inner)}">{inner}</h{m.group(1)}>'
    html = re.sub(r"<h([23])>(.*?)</h\1>", h2, html)
    return html


def load_content(name):
    raw = (SRC / "content" / name).read_text(encoding="utf-8")
    m = re.match(r"^---\n(.*?)\n---\n(.*)$", raw, re.S)
    meta, body = (yaml.safe_load(m.group(1)), m.group(2)) if m else ({}, raw)
    return meta, body


env = Environment(loader=FileSystemLoader(str(SRC / "templates")), autoescape=select_autoescape(["html"]), trim_blocks=True, lstrip_blocks=True)

SITE = {
    "name": "Evan Promise",
    "full_name": "Evan Promise Chukwubueze",
    "tagline": "Brand & Growth · GTM Engineering · Data",
    "role": "Brand and growth specialist, GTM engineer and budding data engineer",
    "url": "https://promevance.github.io",
    "website": "https://evanpromise.com",
    "website_label": "evanpromise.com",
    "linkedin": "https://www.linkedin.com/in/evan-promise-c/",
    "github": "https://github.com/promevance",
    "repo": GH,
    "email": "hello@evanpromise.com",
    "email_alt": "promevance@gmail.com",
    "description": ("Data and technical portfolio of Evan Promise Chukwubueze, brand and growth specialist, GTM engineer "
                    "and budding data engineer: Tableau dashboards, Python analysis and data-backed strategy, each with a "
                    "plain-language summary and a technical deep dive."),
}

SECTIONS = {
    "data-science": {"slug": "data-science", "label": "Data science", "url": "/data-science/",
        "title": "Data science projects",
        "intro": "Business questions answered with data: Tableau dashboards, Python analysis, SQL and data modelling. Each case study has a plain-language summary, a technical deep dive, and the files behind it.",
        "description": "Data science and analytics case studies: Tableau dashboards, Python analysis, SQL and data modelling."},
    "products-growth": {"slug": "products-growth", "label": "Products and growth", "url": "/products-growth/",
        "title": "Products and growth",
        "intro": "Product marketing and growth work on real startup products: how growth happened, and what it achieved.",
        "description": "Product marketing and growth engagements on real startup products."},
    "brand-business": {"slug": "brand-business", "label": "Brand and business", "url": "/brand-and-business/",
        "title": "Brand and business",
        "intro": "Brand and business concept projects I build for practice: strategy, identity, commercial case and plan. Concept work, not client work.",
        "description": "Brand and business concept projects: strategy, identity, commercial case and business plan."},
}
ENGAGEMENTS = [
    {"name": "KompleteCare", "kind": "Health-tech marketplace",
     "role": "Product Marketing and Growth (B2B focus)",
     "blurb": "A marketplace connecting hospitals, HMOs, laboratories, pharmacies, doctors and patients. B2B lead generation, onboarding and pilot-to-paid conversion drove 600% growth in B2B adoption and a more than 300% increase in overall platform usage.",
     "href": "https://github.com/promevance/product-portfolio/tree/main/kompletecare"},
    {"name": "SimlessPay and TetradPay", "kind": "Fintech remittance platforms",
     "role": "Team Lead, Marketing and Growth, through Beacons Agency",
     "blurb": "Two remittance platforms grown through lifecycle, CRM and community-led work: the user base went from 50K to 90K+ in four months without sustained paid ads.",
     "href": "https://github.com/promevance/product-portfolio/tree/main/beacons-tetradinc"},
]

PROJECTS = []
for f in sorted((SRC / "content").glob("project-*.md")):
    meta, body = load_content(f.name)
    meta["body_html"] = render_md(body)
    meta.setdefault("section", "data-science")
    meta["url"] = f"/projects/{meta['slug']}/"
    meta["folder"] = f"projects/{meta['slug']}/"
    PROJECTS.append(meta)
PROJECTS.sort(key=lambda p: p["order"])


def write(path, html):
    p = OUT / path
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(html, encoding="utf-8")
    print("wrote", path, f"({len(html)//1024} KB)")


def in_section(sec):
    return [p for p in PROJECTS if p["section"] == sec]


def page(template, **ctx):
    ctx.setdefault("site", SITE)
    ctx.setdefault("projects", in_section("data-science"))
    ctx.setdefault("all_projects", PROJECTS)
    ctx.setdefault("sections", SECTIONS)
    ctx.setdefault("section_counts", {k: len(in_section(k)) for k in SECTIONS})
    ctx.setdefault("engagements", ENGAGEMENTS)
    ctx.setdefault("gh_tree", GH_TREE)
    ctx.setdefault("gh_blob", GH_BLOB)
    return env.get_template(template).render(**ctx)


# ---- home
write("index.html", page("home.html", title=None, nav="home", path="/", description=SITE["description"]))

# ---- section hubs
ds = in_section("data-science")
tags = []
for p in ds:
    for t in p["tags"]:
        if t not in tags:
            tags.append(t)
write("data-science/index.html", page("projects.html", sec=SECTIONS["data-science"], title="Data science projects", nav="data-science", path="/data-science/", tags=tags,
                                      description=SECTIONS["data-science"]["description"]))
write("products-growth/index.html", page("products.html", sec=SECTIONS["products-growth"], title="Products and growth", nav="products-growth", path="/products-growth/",
                                         description=SECTIONS["products-growth"]["description"]))
bb = in_section("brand-business")
btags = []
for p in bb:
    for t in p["tags"]:
        if t not in btags:
            btags.append(t)
write("brand-and-business/index.html", page("brand.html", sec=SECTIONS["brand-business"], title="Brand and business", nav="brand-business", path="/brand-and-business/",
                                            projects=bb, tags=btags, description=SECTIONS["brand-business"]["description"]))
write("projects/index.html", page("overview.html", title="Portfolio", nav="portfolio", path="/projects/",
                                  description="Portfolio overview: data science, products and growth, and brand and business."))

# ---- project pages
for p in PROJECTS:
    sec_projects = in_section(p["section"])
    i = sec_projects.index(p)
    prev_p = sec_projects[i - 1] if i > 0 else None
    next_p = sec_projects[i + 1] if i < len(sec_projects) - 1 else None
    write(f"projects/{p['slug']}/index.html",
          page("project.html", p=p, sec=SECTIONS[p["section"]], title=p["title"], nav=p["section"], path=p["url"], description=p["summary"], prev_p=prev_p, next_p=next_p,
               og_image=p.get("cover")))

# ---- about
meta, body = load_content("about.md")
write("about/index.html", page("about.html", title="About", nav="about", path="/about/", body_html=render_md(body), description=meta.get("description", SITE["description"])))

# ---- 404
write("404.html", page("404.html", title="Page not found", nav="", path="/404.html", description="Page not found"))

# sitemap + robots (static sites don't get these for free)
urls = ["/", "/projects/", "/data-science/", "/products-growth/", "/brand-and-business/", "/about/"] + [p["url"] for p in PROJECTS]
sm = '<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n' + "".join(
    f"  <url><loc>{SITE['url']}{u}</loc></url>\n" for u in urls) + "</urlset>\n"
write("sitemap.xml", sm)
write("robots.txt", f"User-agent: *\nAllow: /\nSitemap: {SITE['url']}/sitemap.xml\n")
