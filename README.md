# All Design Skills for Vibecoder 🎨

A **curated meta-pack** of the best open-source **design & frontend-craft Agent Skills** for vibecoders — taste, polish, animation, redesign, brand, and image-gen — plus a **`/tasarim` router** that automatically picks the right skill for whatever you're building.

> **You don't need to remember ~20 skills.** Install everything once, then just run `/tasarim <what you want>` and the agent auto-selects and chains the right skills.

This is a **curation + installer**, not a re-host. Every third-party skill is installed from its **original repository** via `npx skills`, so authors keep full credit and their licenses are respected. See [Credits](#credits).

---

## Quick Start

```bash
# 1. Clone this repo
git clone https://github.com/enisakarsu/all-design-skills-for-vibecoder.git
cd all-design-skills-for-vibecoder

# 2. Install everything globally (into ~/.claude)
bash install.sh

# 3. Restart Claude Code, then:
/tasarim premium landing page for my SaaS
```

Requirements: [Claude Code](https://docs.anthropic.com/en/docs/claude-code), Node.js (for `npx skills`), and a browser MCP for the live-iteration / mockup workflows.

---

## The `/tasarim` Router (the whole point)

`/tasarim` is a slash command that turns the agent into a **design director**. It does **not** jump straight to output. It runs a short intake first, then activates the right skills in sequence.

```
Step 0  What are we making?     web page · app screen · document/template ·
                                improvement · layer (animation/responsive/PWA) · brand
Step 1  Brief                   2 questions at a time, tailored to the job type
Step 2  Standardisation gate    pull the EXISTING design system (components, variants,
                                colour tokens, required states) and design against it
Step 3  Produce                 1 primary + at most 1 complementary skill
Step 4  Hand off + iterate      animation · responsive · PWA · dark mode · audit · polish
```

**Why Step 2 exists.** The most common failure is not ugly output — it is output that ignores the design system already in the codebase. The gate forces the agent to enumerate existing components and their variants (e.g. a Button with 6 variants × 4 sizes), the colour tokens, and the required states (hover, `focus-visible`, `disabled`, `aria-invalid`, dark mode) *before* designing anything new. New components must be justified.

```
You:   /tasarim
Agent: "What are we making?"  → app screen
       "Which screen, and where does it come from?" → exam results, pull from codebase
       [Step 2] "Here is what already exists: Button(6×4), Card, Table, Badge…
                 tokens: primary/destructive/muted/ring… I will use these."
       → ui-styling (build) → impeccable (polish)
       "Next: animation? responsive? dark mode?"
```

It covers more than web UI: landing pages, product screens, **quote/proposal templates, reports, decks, certificates**, redesigns, audits, animation passes, responsive work, PWA, and brand identity.


## What's Inside — Every Skill Explained

### 🎨 Style & Direction (new frontend)

| Skill | What it does |
|---|---|
| **taste-skill** (`design-taste-frontend`) | The default "good taste" engine. Reads the brief, infers the right design direction, and ships interfaces that don't look templated. Anti-slop, audit-first on redesigns. |
| **taste-skill-v1** (`design-taste-frontend-v1`) | The original v1 of taste-skill, preserved for backward compatibility. Use only if you depend on its exact older behavior. |
| **soft-skill** (`high-end-visual-design`) | Teaches the agent to design like a high-end agency — exact fonts, spacing, shadows, card structures, and animations that make a site feel *expensive*. Blocks the cheap AI defaults. |
| **minimalist-skill** (`minimalist-ui`) | Clean editorial interfaces. Warm monochrome palette, typographic contrast, flat bento grids, muted pastels. No gradients, no heavy shadows. |
| **brutalist-skill** (`industrial-brutalist-ui`) | Raw mechanical interfaces — Swiss typographic print meets military terminal. Rigid grids, extreme type-scale contrast, analog degradation. Feels like declassified blueprints. |
| **gpt-tasteskill** (`gpt-taste`) | Elite UX/UI + advanced GSAP motion. Python-driven layout randomization, strict AIDA page structure, wide editorial type, gapless bento grids, ScrollTrigger pinning/stacking/scrubbing. |

### ♻️ Redesign, Brand & Output

| Skill | What it does |
|---|---|
| **redesign-skill** (`redesign-existing-projects`) | Upgrades existing sites/apps to premium quality. Audits the current design, finds generic AI patterns, and applies high-end standards **without breaking functionality**. Any CSS framework. |
| **brandkit** | Premium brand-kit image generation — brand-guideline boards, logo systems, identity decks. Trained for minimalist, cinematic, editorial, dark-tech, luxury, gaming, dev-tool, consumer-app systems. |
| **output-skill** (`full-output-enforcement`) | Overrides default LLM truncation. Enforces complete code generation, bans placeholder patterns, handles token-limit splits cleanly. For exhaustive, unabridged output. |

### 🖼️ Image Generation (design references, not code)

| Skill | What it does |
|---|---|
| **imagegen-frontend-web** | Generates premium, conversion-aware website **reference images** — one separate horizontal image per section. Composition variety, varied hero scales, consistent palette. For comps devs/models can recreate. |
| **imagegen-frontend-mobile** | Premium app-native mobile screen concepts (iOS/Android). Clean hierarchy, multi-screen consistency, custom iconography, shown in a subtle phone mockup. Images only — no code. |
| **image-to-code-skill** (`image-to-code`) | Image→code for visually important web tasks: generates the design image first, deeply analyzes it, then implements the site to match. Clean spacious hero, no card-in-card-in-card. |
| **stitch-skill** (`stitch-design-taste`) | Semantic design-system skill for Google Stitch. Generates agent-friendly `DESIGN.md` files enforcing premium, anti-generic UI — strict type, calibrated color, asymmetric layouts, micro-motion. |

### ✨ Design Language, Review & Polish

| Skill | What it does |
|---|---|
| **impeccable** | A full **design language** that makes any AI harness better at design. One skill, **28 sub-commands** (`critique`, `audit`, `animate`, `optimize`, `distill`, `bolder`, `quieter`, `polish`, `layout`, `typeset`, `colorize`, `harden`…). The backbone for reviewing & refining UI. |
| **web-design-guidelines** | Reviews UI code against the Web Interface Guidelines — accessibility, UX, best-practice compliance. Your "audit my UI" pass. |
| **emilkowal-animations** | Emil Kowalski's animation best practices — **58 rules across 8 categories** (easing, timing, transforms, gestures, toasts, drawers). Built on Sonner/Vaul and the animations.dev course. |

### ⚛️ Frontend Engineering (use while shipping the code)

| Skill | What it does |
|---|---|
| **react-best-practices** | React & Next.js performance optimization guidelines from Vercel Engineering — components, data fetching, bundle/perf. |
| **composition-patterns** | React composition patterns that scale — compound components, render props, context, React 19 APIs. Fixes boolean-prop proliferation. |
| **react-view-transitions** | Smooth, native-feeling animations via React's View Transition API (`<ViewTransition>`, `addTransitionType`) — page/route transitions, shared elements, list reorder. |
| **react-native-skills** | React Native & Expo best practices for performant mobile apps — list perf, animations, native modules. |

### 🧩 Workflow

| Skill | What it does |
|---|---|
| **superdesign** | Mockup-first workflow via the SuperDesign CLI: generate & iterate visual designs, get approval, **then** write code. Use when you want to see the design before committing to code. *(Bundled in this repo; requires the SuperDesign CLI.)* |

---


### 🆕 Added in v2

| Skill | What it does |
|---|---|
| **hallmark** | Anti-AI-slop design language from Together AI. Picks a macrostructure, dresses it in one of 21 themes, runs a 6-axis self-critique plus 58 slop gates. Four verbs: build, `audit`, `redesign`, `study`. |
| **ui-ux-pro-max** | UI/UX intelligence for product interfaces: 79 styles, 192 palettes, 74 font pairings, 119 UX guidelines, 25 chart types, 22 stacks. |
| **ui-styling** | shadcn/ui + Tailwind implementation — the build layer for app screens. |
| **design-system** | Three-layer token architecture (primitive → semantic → component). |
| **slides** / **banner-design** / **brand** | Decks, banners, brand voice and identity. |
| **frontend-design** | Anthropic's production-grade frontend skill. |
| **canvas-design** | Static visual art as `.png` / `.pdf` — posters, certificates, proposal layouts. |
| **theme-factory** | Apply a theme to slides, docs, reports, HTML pages. 10 presets or generate one. |
| **design-shotgun** | Generate several variants, open a comparison board, collect feedback. |
| **design-consultation** | Research the landscape and propose a complete design system with font/colour previews. |
| **design-review** | Designer's-eye QA on a live site — finds and fixes visual inconsistency. |

---

## Credits

This pack curates and installs skills authored by:

- **[Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill)** — the entire taste pack (taste, soft, minimalist, brutalist, gpt-taste, redesign, brandkit, output, imagegen-web/mobile, image-to-code, stitch). ⭐ huge thanks.
- **[pbakaus/impeccable](https://github.com/pbakaus/impeccable)** — the impeccable design language.
- **[pproenca/dot-skills](https://github.com/pproenca/dot-skills)** — emilkowal-animations (based on Emil Kowalski's [animations.dev](https://animations.dev)).
- **[Nutlope/hallmark](https://github.com/Nutlope/hallmark)** — the hallmark design language (Together AI).
- **[nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)** — UI/UX intelligence pack.
- **[anthropics/skills](https://github.com/anthropics/skills)** — frontend-design, canvas-design, theme-factory.
- **[vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills)** — web-design-guidelines, react-best-practices, composition-patterns, react-view-transitions, react-native-skills.

All third-party skills are installed from their original repositories and **retain their own licenses**. This repository does **not** redistribute their files — it only references and installs them. If you are an author and want a change, please open an issue.

Browse the wider ecosystem at **[skills.sh](https://skills.sh)**.

## License

The **original content of this repository** (the `/tasarim` router, `install.sh`, and this README) is MIT licensed — see [LICENSE](LICENSE). Installed third-party skills are governed by their respective upstream licenses (see Credits).
