---
name: Iman Amini
role: Senior Full-Stack Engineer (Front-End Focused)
subtitle: Angular · TypeScript · React · Java / Spring Boot · 7+ years in front-end, 5 in fintech
location: Tehran, Iran · Relocating to New Zealand
availability: Open to full-time roles in New Zealand · Eligible to apply for an open work visa from mid-2027 (partner of a Master's student) · Fluent English
email: iman.fa88@gmail.com
phone: +98 903 464 6366
portfolio_url: https://imanamini.ir
portfolio_label: imanamini.ir
linkedin_url: https://www.linkedin.com/in/imanamini78
linkedin_label: linkedin.com/in/imanamini78
github_url: https://github.com/imanamini
github_label: github.com/imanamini
projects_title: Selected Projects
---

## Pitch

Senior front-end engineer with real backend depth: 7+ years building production web apps in TypeScript, Angular, React and Vue, the last 5 in fintech. At Digipay (Digikala Group's fintech arm, 10M+ users) I own the checkout front-end, after more than four years owning the whole Credit & BNPL front-end. I merged two live payment apps into one with no user-facing regressions, set up 7,400+ automated tests, mentored about five engineers over my career, and ship to the Java / Spring Boot services behind the UI. On my own I built and launched XPCard, a full marketplace (Spring Boot, MySQL, Angular, Docker), in three months, and I deliver remote front-end contracts for Canadian and UK teams in English. Looking for a full-time senior full-stack or front-end role in New Zealand, relocating with my partner, who has an offer for a Master's degree there starting mid-2027; I plan to apply for the Partner of a Student open work visa, which needs no employer sponsorship.

## Experience

### Digipay (Digikala Group) | Tehran, Iran | Senior Front-End Engineer | Dec 2021 – Present
about: Payments and credit arm of Digikala Group, Iran's largest e-commerce company; 10M+ users.
tags: Angular 17–22, TypeScript, RxJS, Signals, Nx Monorepo, PWA, SCSS, Playwright, Karma / Jasmine, Node.js, Git / GitLab CI, Sentry, Java / Spring Boot, Claude Code

#### featured
- Front-end owner of the checkout (payment) product since Jul 2026, after owning the entire Credit & BNPL front-end from Dec 2021 to Jul 2026. Set the technical direction, review every merge request and mentor the engineers on these lines.

#### bullets
- **One checkout instead of two:** merged the Credit and Web-Pay apps (~840 TypeScript files) into a single app while real payments kept flowing. Every published URL kept working, both versions ran side by side behind nginx, and the cut-over shipped with no user-facing regressions.
- **Payment bugs found and fixed:** built a Playwright suite that pays through the real UAT backend (47 wallet, credit, bank-gateway and error-recovery scenarios). It found 11 bugs, 7 of which left users stuck mid-payment, and exposed a double-payment risk in the backend.
- **One codebase for two credit products:** built the ~1,000 TypeScript files and ~400 components that serve both Credit and BNPL, from onboarding, scoring and wallet activation to installments and contract settlement.
- **Applications users can resume:** built the 7-step credit onboarding as a state machine with conditional steps and URL-synced progress, so a half-finished application is not lost.
- **A new channel inside Iran's largest e-commerce app:** built Digipay's mini-app in the Digikala super-app (single sign-on, wallet, transactions, card, installments) as an installable PWA of lazy-loaded modules.
- **Near-zero library regressions reaching QA:** architected 14 packages of the 80-package shared Angular UI library and built its whole test setup: 3,150+ Playwright tests, 4,200+ unit tests and 770 visual baselines, plus a live demo of every component.
- **Five Angular versions without a rewrite:** upgraded both front-end monorepos (one with 110+ Nx projects) from Angular 17 / Nx 18 to Angular 22 / Nx 23, with standalone components, signals and OnPush, running E2E tests after every step.
- **Test specs in under 1 hour instead of 1 day:** wrote ~20 Claude Code agents and commands for the team, covering test writing, AI review of merge requests and Figma-to-code QA.
- **Backend (Java / Spring Boot microservices):** added end-to-end metrics to the credit-onboarding service, built a configurable switch between two external credit-scoring engines, and fixed production bugs such as BNPL SMS double-activation, each covered by unit tests.

### Awan Holding (Adowing · Carnotic) | Tehran, Iran | Front-End Developer | Oct 2019 – Dec 2021
about: Holding company behind Adowing (internal business panels) and Carnotic (online freight-forwarding platform).
tags: Vue, Nuxt, JavaScript, HTML5, CSS3 / SCSS, SSR, SEO, Jest, Git, Agile / Scrum

#### bullets
- **Carnotic:** built the responsive, server-side-rendered Nuxt front-end of a freight-forwarding platform, chosen for SEO; documented the components and wrote unit tests for all methods.
- **Adowing:** developed internal Vue panels for the marketing and accounting departments, pixel-perfect from the Figma designs; built a reusable video player for the Talent Academy platform and a global SSO login for internal platforms.
- Introduced agile practices and unit / regression testing, and mentored a front-end intern.

## Projects

### XPCard | Gift-card & gaming-credit marketplace (giftcard platform) | Founder & Sole Engineer · side project, part-time | Jul 2026 – Present
about: Gift-card and gaming-credit marketplace built from scratch alongside my full-time job; live in three months, 250+ paid orders in the first two.
stack: Angular 20, TypeScript, Nx, Jest, Playwright, OpenAPI 3.1, Java 21, Spring Boot 3, MySQL, MongoDB, Redis, Docker, GitHub Actions, Claude Code

#### bullets
- Front-end: storefront and admin apps on Nx with standalone components, signals, feature / ui / data-access libraries with enforced boundaries, an RTL design system, Jest unit tests and Playwright E2E.
- Backend: Java 21 / Spring Boot modular monolith (catalog, order, payment, wallet, auth, supplier), 27 contract-first OpenAPI 3.1 specs, multiple payment gateways, OTP + JWT auth, automated supplier fulfilment with signed webhooks, ~1,000 Mockito / Testcontainers tests.
- Delivery: designed a Claude Code multi-agent pipeline (PM → architect → dev → QA → review) with guardrails on every change (lint, tests, build, screenshot checks); ~115 features shipped in three months with my review on every merge; Dockerised production on a VPS with GitHub Actions deploys.

### Origins | Quoting & payments app for UK tradespeople (MeetOrigins) | Front-End & Mobile Developer · remote contract (UK), part-time | Sep 2026 – Present
stack: React Native, Expo, TypeScript, Next.js, Stripe Connect, Firebase, Jest, Playwright, GitHub Actions

#### bullets
- Build the React Native / Expo app of a UK fintech start-up, remotely in English with their team: a builder dictates a job, gets an itemised quote and emails it to the customer. One codebase ships to Android, iOS and the web; also built the Next.js marketing site and the customer's quote pages.
- Built device-bound sign-in (key pair per device, signed challenges, PIN), Stripe Connect onboarding and push notifications, covered by ~600 Jest tests and Playwright E2E on web, Android and iOS, with tag-based releases through GitHub Actions.

### Pita | Restaurant kiosk & kitchen display system | Sole Front-End Developer · remote contract (Canada), part-time | Dec 2025 – Feb 2026
stack: React, TypeScript, Nx Monorepo, WebSockets (Laravel Echo / Pusher), Epson ePOS SDK, Docker, nginx

#### bullets
- Built the entire front-end for a Canadian restaurant client, remotely in English with their team: an Nx monorepo with two React apps (customer kiosk and kitchen display) sharing API and UI libraries, deployed as separate Docker images behind nginx.
- Real-time order sync between kiosk and kitchen over WebSockets with a polling fallback; thermal receipt printing with automatic network → USB fallback; a version checker that reloads always-on kiosks when a new build ships.

### RexRx | Online prescription pharmacy PWA | Front-End Developer · remote contract (Canada), part-time | Dec 2025 – Mar 2026
stack: Angular 17, TypeScript, Signals, PWA / Service Worker, SCSS

#### bullets
- Built the installable Angular PWA of a Canadian online pharmacy for GLP-1 treatments: a server-driven adaptive medical questionnaire for eligibility screening, signal-based session management, CAPTCHA-protected auth and a multi-step prescription checkout.

## Toolkit

### Front-End
JavaScript / TypeScript (7 yrs, ES2015+), Angular 17–22 (5 yrs), React, React Native / Expo, Next.js, Vue / Nuxt, RxJS, Signals, HTML5, CSS3 / SCSS / Tailwind, Responsive & RTL UI, PWA / Service Workers, SSR & SEO, Web performance

### Backend
Java 21, Spring Boot 3, JPA / Hibernate, MySQL, MongoDB, Redis, Node.js tooling, PHP / Laravel (basic)

### Architecture
Nx Monorepo, app / shell / applet layering, shared npm package design, state machines, REST / OpenAPI 3.1 contract-first APIs, Microservices

### Testing & Quality
Playwright (E2E, visual regression), Jest, Karma / Jasmine, Storybook, Testcontainers, Mockito, snapshot testing, code review, CI quality gates

### Tooling & DevOps
Git, GitLab CI, GitHub Actions, Docker, nginx, Sentry, Google Tag Manager, Figma, Agile / Scrum

### AI-Assisted Engineering
Claude Code (agents, skills, slash commands), MCP (Figma), AI code review, AI test generation, multi-agent delivery pipelines with human review gates

## Education

### Islamic Azad University, Central Tehran Branch | Tehran, Iran | B.Sc. Computer Engineering | 2017 – 2022

## Languages

- English | Fluent (professional working proficiency)
- Persian | Native

## Courses

- Claude Code in Action | Anthropic | 2026
- The Complete Guide to Becoming a Software Architect | Udemy | 2025
- Angular — The Complete Guide | Udemy | 2024
- UTACM-Cafebazaar Android Course | University of Tehran | 2019
