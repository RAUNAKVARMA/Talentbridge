# TalentBridge

**Where careers restart.** TalentBridge supports students and recent graduates entering the workforce, as well as professionals navigating layoffs or other career transitions. This repository is Milestone 1: a responsive, interactive frontend preview.

## What is in this milestone

- Premium public landing page with the navy, royal-blue, and turquoise brand system, responsive navigation, candidate and employer sections, promise, journey, trust principles, and clear demo disclosures.
- Neutral workspace greeting before sign-in; after Google sign-in, the dashboard greets the person with the name from their Google profile.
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

## Google sign-in and private profile storage

The UI uses Google OAuth through Supabase Auth. After sign-in, a candidate can save a small profile snapshot to `public.candidate_profiles`; row-level security restricts each account to its own row. Google sign-in requests identity/profile/email only. It does not read a Gmail inbox. No service-role key belongs in the browser or Vercel frontend environment.

To activate it:

1. Create a Supabase project and run `supabase/migrations/202612290001_candidate_profiles.sql` in its SQL editor.
2. In Supabase Auth providers, enable Google and enter the Google OAuth client ID and client secret. In Google Cloud OAuth settings, add Supabase’s displayed callback URL. Set the Supabase site URL to `https://talentbridge-careers-pi.vercel.app` and allow that URL as a redirect.
3. Add `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY` as Vercel project environment variables. A legacy `SUPABASE_ANON_KEY` is also accepted. Redeploy with `vercel --prod`.

Until those settings are supplied, the sign-in button reports that authentication is not configured; it does not fake a login or store profile details.

## Production architecture still required

This frontend preview is not the production platform described in the brief. Production work remains: Next.js and TypeScript application, FastAPI REST API, PostgreSQL schema and migrations, secure authentication and role checks, private resume storage, consent and audit records, employer verification, candidate-controlled introductions, real AI interview and extraction with validated output, explainable configurable matching, recruiter and placement workflows, moderated community, and verified layoff data. The production frontend should deploy to Vercel; API and managed PostgreSQL need separate hosting. Configure service credentials as server-side environment variables only.

