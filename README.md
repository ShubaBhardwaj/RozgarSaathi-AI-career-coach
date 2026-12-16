# RozgarSaathi — AI Career Coach for Freshers

Built for **Tech4hack AI For @all** with **Flutter** (frontend) and
**Serverpod** (backend), deployed on **Serverpod Cloud**.

Freshers apply to hundreds of jobs without knowing three things: does my
resume match this job, how do I practice interviews, and where did I apply
last week? RozgarSaathi answers all three in one app.

## Features

1. **Resume–JD Match + Resume Fixer** — Paste your resume and a job
   description. Get a match score, matched skills, missing skills, your
   strengths, concrete fixes to make the resume stronger *for that job*,
   and a rewritten professional summary tailored to the role. Every
   analysis is saved to your history.
2. **Interview Practice** — Pick a role (React Native, Frontend, Backend,
   Full Stack, AI/RAG) and level. Get 5 questions — technical, project and
   HR mixed — each with a hint. Write your answer in your own words and
   get a score, strengths, gaps, and a stronger version of your answer to
   learn from.
3. **Job Tracker** — Track every application (company, role, status:
   Saved / Applied / Interview / Offer / Rejected, job link) with live
   counts by status. Stored in PostgreSQL through Serverpod models.

## How the AI works

The core backend runs entirely on Serverpod. AI features use Google's
**Gemini API** when a `GEMINI_API_KEY` secret is configured on the server.
Without a key, a built-in offline engine inside the Serverpod backend —
skill extraction against a curated skill dictionary, keyword-overlap
scoring, a role-wise interview question bank, and answer evaluation by
coverage of the points a strong answer should make — keeps every feature
working. The app shows which engine answered.

## Tech stack

- **Frontend:** Flutter (Material 3, light + dark theme, web + mobile)
- **Backend:** Serverpod 4.2 (Dart) — type-safe endpoints and generated
  client, no hand-written API glue
- **Database:** PostgreSQL via Serverpod models (`JobApplication`,
  `SavedAnalysis`) with migrations
- **AI:** Gemini API (optional secret) + offline career engine fallback
- **Hosting:** Serverpod Cloud — the Flutter web app is built and served
  by the Serverpod server itself

## Project structure

```
rozgar_saathi/
├── rozgar_saathi_server/    # Serverpod backend: models, endpoints, AI service
│   └── lib/src/career/      #   career_endpoint, tracker_endpoint, career_service, .spy.yaml models
├── rozgar_saathi_client/    # Generated type-safe client (do not edit)
└── rozgar_saathi_flutter/   # Flutter app: Resume match, Interview, Job tracker screens
```

## Run locally

Prerequisites: Flutter SDK, Docker (for the local database).

```bash
dart pub global activate serverpod_cli
cd rozgar_saathi
serverpod start
```

Optional: enable Gemini by setting the key before starting, or as a secret
on Serverpod Cloud:

```bash
export GEMINI_API_KEY=your_key_here
```

## Deploy

```bash
cd rozgar_saathi_server
serverpod cloud launch   # first time: creates the Cloud project and deploys
serverpod cloud deploy   # subsequent deploys
```

## Tests

```bash
cd rozgar_saathi_server
dart test test/unit/career_service_test.dart   # offline AI engine
dart test                                      # full suite incl. endpoint integration tests
```

## Author

Shubham Bhardwaj — B.Tech CSE (AI & ML), PIET Panipat.
GitHub: [@ShubaBhardwaj](https://github.com/ShubaBhardwaj)
