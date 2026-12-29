# TalentBridge

**Where careers restart.** TalentBridge supports students and recent graduates entering the workforce, as well as professionals navigating layoffs or other career transitions. This repository is Milestone 1: a responsive, interactive frontend preview.

## What is in this milestone

- Candidate workspace overview, opportunity discovery, application tracker, interview entry point, community preview, market signals methodology, and profile/visibility controls.
- Responsive navigation, role search, client-side opportunity filters, save interactions, and a sample career conversation flow.
- A production deployment on Vercel.

The candidate, employer, and company records shown in this preview are illustrative. The roles are not live vacancies. The career interview is designed as an open-ended, adaptive conversation, never a multiple-choice quiz. This preview demonstrates the conversation UI only: no AI service is connected and answers are not sent or saved. Profile editing, account login, applications, employer verification, messaging, and visibility controls require the backend and authentication milestones. The market signals view intentionally shows no layoff figures because no source-verified data is connected.

## Interview product recommendation

Build a TalentBridge-owned conversation and teleprompter interface, backed by an AI interview API behind a server-side adapter. This keeps consent, saved profile fields, human review, and candidate approval under TalentBridge control while allowing the AI provider to change. Let the AI ask one open-ended question at a time, react to the candidate’s answer, and choose a useful follow-up instead of advancing through a fixed questionnaire. Offer text and speech, pause/resume, skip, corrections, and review before profile submission. A third-party interview API is a reasonable faster pilot if it supports conversational follow-ups, exportable structured data, clear retention controls, and candidate consent.

## Run locally

Open `index.html` in a browser, or serve this directory with any static file server. No build step or package install is needed.

## Deploy to Vercel

The live preview is at [talentbridge-careers-pi.vercel.app](https://talentbridge-careers-pi.vercel.app). To deploy an update, run `vercel --prod` from this directory after authenticating with the Vercel CLI. The current Vercel project is not connected to Git for automatic deployments.

The source is in [RAUNAKVARMA/Talentbridge](https://github.com/RAUNAKVARMA/Talentbridge).

## Production architecture still required

This frontend preview is not the production platform described in the brief. Production work remains: Next.js and TypeScript application, FastAPI REST API, PostgreSQL schema and migrations, secure authentication and role checks, private resume storage, consent and audit records, employer verification, candidate-controlled introductions, real AI interview and extraction with validated output, explainable configurable matching, recruiter and placement workflows, moderated community, and verified layoff data. The production frontend should deploy to Vercel; API and managed PostgreSQL need separate hosting. Configure service credentials as server-side environment variables only.

