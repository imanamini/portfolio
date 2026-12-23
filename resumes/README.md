# Resume variants

`RESUME.md` (repo root) is the **content bank**: every fact, bullet, project and course, in full detail.
**Never delete data from it** (exception, 2026-12-07: the LinkedIn Learning courses were removed from every file by decision, as too junior for a senior profile) — variants pick from it and shorten, the bank keeps everything. It feeds the website's
resume data (`src/app/data/resume-data.ts`) and its complete PDF `resumes/out/Iman Amini Resume (Full).pdf`.

This folder holds shorter, role-focused variants. The site's downloadable CV
(`public/Iman Amini Resume.pdf`) is built from `ats-frontend.md` with `scripts/generate-pdf-ats.mjs`. `npm run sync`
(or `npm run pdf`) rebuilds all of it. `linkedin.md` is the LinkedIn profile text, kept in sync with the same facts.

The home page (`src/app/portfolio-v2/portfolio-v2.ts`) keeps its own hand-written copy of the data — update it too
when the bank changes.

| File | Use for |
|---|---|
| `frontend-developer.md` | Front-end / JavaScript / React roles at product companies (3 pages). First built for the 2026-10 application in `applications/` |
| `ats-frontend.md` | ATS-first 2-page version for front-end / software-engineer roles (2026-10-13). Rendered by `scripts/generate-pdf-ats.mjs`: single column, standard headings, literal bullets, "Technologies:" line per entry, Adowing + Carnotic merged as Awan Holding, XPCard / Origins / Pita / RexRx listed as part-time projects (Origins added back 2026-12-23) |
| `ats-frontend-au.md` | Copy of `ats-frontend.md` for Australian employers (2026-12-11): header and summary say relocating to Australia and needing Skills in Demand (subclass 482) sponsorship. Keep it in step with `ats-frontend.md`. Build: `RESUME_MD=resumes/ats-frontend-au.md RESUME_PDF="resumes/out/au/Iman Amini Resume.pdf" node scripts/generate-pdf-ats.mjs` |
| `ats-frontend-nz.md` | Copy of `ats-frontend.md` for New Zealand employers (2026-12-22): header and summary say relocating to New Zealand on an Accredited Employer Work Visa (AEWV), Green List Tier 1 role. Keep it in step with `ats-frontend.md`. Build: `RESUME_MD=resumes/ats-frontend-nz.md RESUME_PDF="resumes/out/nz/Iman Amini Resume.pdf" node scripts/generate-pdf-ats.mjs` |
| `ats-frontend-nz-partner.md` | Same as `ats-frontend-nz.md`, for New Zealand employers that do not sponsor (2026-12-22): says eligible to apply for an open work visa from mid-2027. Never write that the visa is already held until it is granted. Build to `resumes/out/nz-partner/` |
| `ats-frontend-nl.md` | Copy of `ats-frontend.md` for Dutch employers (2026-12-07): header and summary say relocating to the Netherlands and needing Highly Skilled Migrant (kennismigrant) sponsorship. Keep it in step with `ats-frontend.md`. Build: `RESUME_MD=resumes/ats-frontend-nl.md RESUME_PDF="resumes/out/nl/Iman Amini Resume.pdf" node scripts/generate-pdf-ats.mjs` |

2026-12-22: the Digipay section and summary of all `ats-frontend*.md` files were rewritten outcome-first (bold result, then how),
without internal repository names, after a recruiter said scope and impact were not clear enough. Build the PDFs **one at a time**:
parallel runs share a temp file and overwrite each other.

Build the ATS variant:

```bash
RESUME_MD=resumes/ats-frontend.md RESUME_PDF="resumes/out/Iman Amini Resume.pdf" node scripts/generate-pdf-ats.mjs
```

Build a variant:

```bash
RESUME_MD=resumes/frontend-developer.md RESUME_PDF="resumes/out/Iman Amini Resume.pdf" node scripts/generate-pdf.mjs
```

## Folder layout

```
resumes/
  README.md                 rules + verified facts (tracked)
  frontend-developer.md     living source of the front-end variant (tracked)
  out/                      scratch PDFs (git-ignored)
  applications/             one folder per application (git-ignored)
    <yyyy-mm>-<company>-<position>/
      README.md             company, position, link, status, ad → resume mapping, gaps, decisions, feedback
      job-posting.md        full text of the ad on the day we prepared it
      resume.md             frozen copy of the exact source sent
      Iman Amini Resume.pdf the exact PDF sent
```

`applications/TRACKER.md` lists every application with its date, status and folder — add a row whenever one is sent.
`applications/` is git-ignored because this repo is public: company names of applications never go into tracked
files. Back it up elsewhere if it matters. For a new application, copy the folder pattern, freeze `resume.md`
from the variant you used, and fill in the README.

## Rules for every variant

Content
- Never name the target company and keep the neutral title "Senior Front-End Developer".
  The PDF file name stays `Iman Amini Resume.pdf`.
- 2–3 pages (the experience is long). Never cut courses or details just to hit a page count, and don't cram
  several topics into one bullet: one topic per bullet, 1–2 lines, outcome first, with a number.
- Every role ends with one **Most important challenge** (`#### challenge`: first line = title, second = constraint → action → result).
- A one-line `about:` under every company — recruiters abroad don't know Digipay or XPCard.
- International work is always visible: `international:` pill, plus a mention in the headline and the summary.
- Every block has a section title (Summary, Experience, Projects, Skills, Education, Languages, Courses).
- Only claim skills with real evidence; list gaps against the job ad in the application note instead.

Design (scripts/generate-pdf.mjs)
- Job title is bigger and bolder than the company name.
- Section boundaries must be obvious: tinted heading band with a coloured underline, 18px between sections,
  dashed divider between entries.
- `projects_title:` in the frontmatter renames the Projects section (the front-end variant uses "International Projects").
- Colours rotate between neighbouring blocks (teal / indigo / amber / rose / sky) so the page doesn't read as one flat
  "lecture notes" tone; body text stays dark on white.
- Single column, real text (ATS-safe): no icons, skill bars or images.
- `**bold**` in the markdown renders bold in the PDF and is stripped for the website.

## Reusable facts (verified 2026-10)
- AI (all agents / skills / commands written by Iman — ~20 total): digipay-libs-workspace 7 Claude commands (write/fix package
  tests, build demos, changelogs); smart-dashboard 3 agents (dev → Figma QA → design review, Figma MCP, shared LESSONS.md);
  client-monorepo AI MR-review commands for staging/master; XPCard PM / architect / dev / QA / reviewer / SEO / content agents.
  Libs AI report (public/decks/digipay-libs/cto-ai-report.pdf): full test spec 1 day → <1h, near-zero lib regressions reaching QA.
- Mentoring (Iman, 2026-12-22): about 5 engineers in total over the career. No payment success-rate or conversion number exists — never invent one.
- Toolkit supports an optional `### ai` row.
- Digipay role: owned the entire Credit & BNPL front-end Dec 2021 – Jul 2026; front-end owner of Digipay's payment (purchase / checkout) product since Jul 2026 — NOT all of Digipay (it has many other lines).
- Both front-end monorepos upgraded Angular 17 / Nx 18 → Angular 22 / Nx 23: client-monorepo (17 repos, 110+ Nx projects)
  and limbo-monorepo (~1,150 files).
- client-monorepo Credit & BNPL applet (verified 2026-10-13 in the repo): `libs/applets/credit/{credit,bnpl,installment,home,purchase}`
  ≈ 1,020 TS files / ~395 components (credit 551 files / 261 components, bnpl 387 / 99, installment 55 / 22, home 22 / 11)
  plus `libs/shared/credit` (127 files); loaded by the `dpx` and `pillar` apps through `libs/shells/credit-shell`. Features:
  onboarding, pre-registration (+ by campaign), smart scoring, wallet activation, wallet / transaction detail, payment callback,
  resolve status, volunteer page, installments overview, contract settlement, installment pay link. Credit and BNPL libs mirror
  each other (one abstracted codebase for both product lines).
- Pillar (`apps/pillar` + `libs/applets/pillar/{home,login,error-state}` + `libs/shells/pillar-shell`, verified 2026-10-13):
  Digipay's mini-app inside the Digikala super-app (`api.digikala.com/super-app`, dk-superweb-tabs SDK, Digikala SSO
  resolver). Routes: home, transactions, card (digicard), profile, installments overview, auth, wallet / cash-in, service/credit.
  Installable PWA (ngsw). Iman is the top committer of both the app and the applet repos (25 of ~45 commits each).
- The web-wallet / credit / merchant-credit → Nx migration happened in **limbo-monorepo** (`apps/merchant-credit`, `apps/purchase`),
  NOT in client-monorepo.
- Digipay checkout (`limbo-monorepo`): merged Credit + Web-Pay (~840 TS files) into one `purchase` app, live; 83 Playwright
  tests / 47 scenarios against real UAT; Angular 17 / Nx 18 → Angular 22 / Nx 23 upgrade.
- Digipay UI libraries (`digipay-libs-workspace`): 80+ packages, demo playground app, ~3,150 Playwright tests,
  ~4,240 unit tests, 770 visual baselines — the whole test setup was built by Iman.
- XPCard: 27 OpenAPI contracts, ~115 features in 3 months, 1B+ toman GMV in the first two months.
- Dates verified from the repos' git history (2026-10-13): Pita Dec 2025 – Feb 2026, RexRx/Pharma Dec 2025 – Mar 2026 (not 2024).
- International, remote, front-end only (Iman was the only front-end dev on Pita — not a lead): Pita and RexRx/"Pharma" (Canada — GLP-1 online pharmacy, pharma-eta-ruby.vercel.app), Origins (UK, meetorigins.com — see below).
- Origins / MeetOrigins Ltd (verified 2026-12-23 in `~/Personal/rasa`): part-time, remote, UK; Iman's commits run Sep 2026 – present. `origins-app` = React Native 0.88 / Expo SDK 58 app for builders (voice-to-quote, edit, send by email, statuses, PDF), one codebase for Android, iOS and web PWA; device-bound auth (key pair + signed challenge + PIN), Stripe Connect onboarding with native SDKs, FCM + web push; ~600 Jest tests, 86 Playwright E2E tests, native E2E flows on Android / iOS compared with Figma; tag-based GitHub Actions releases (staging + production channels). `origins-website` = Next.js 15 / next-intl / Tailwind: landing pages, waitlist (rate limit + honeypot), customer quote pages (verify by email, accept / reject / request change). Iman is the top committer of the app (~235 of ~300 commits) but not the only developer. The company is pre-launch: never claim live users or payment volume. Not on LinkedIn yet (Iman's choice, 2026-12-23).
