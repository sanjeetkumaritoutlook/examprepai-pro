# ExamPrepAI Pro
Next.js 15 App Router, React 19, TypeScript, Tailwind, Supabase, Gemini/OpenAI and PDF.js. Independent of the Vite edition.

## Quick start
Use Node 22. Run `npm install`, `npm test`, `npm run dev`. Open http://localhost:3000. Guest mode needs no environment variables. Run `npm run typecheck`, `npm run build`, `npx playwright install chromium`, `npm run test:e2e` before publishing. Commit the generated package-lock.json. Check dependency advisories before deployment.

## Cloud setup
1. Create a Supabase project. Run `supabase/schema.sql` once in its SQL editor. Copy project URL and anon/publishable key into `.env.local` using `.env.example` as template. Never use a service-role key in browser code.
2. Create a Google OAuth web client in Google Cloud Console. Set its authorized redirect URI to the Supabase callback URL displayed in Supabase Authentication > Providers > Google. Enable Google there and enter the client ID and secret. In Supabase URL configuration set Site URL to your deployment and allow `http://localhost:3000/auth/callback` and `https://YOUR-DOMAIN/auth/callback`.
3. Set AI_PROVIDER to gemini or openai, and configure the corresponding API key and model. AI requires authenticated users and the SQL quota function (10 calls per user per UTC database day). Provider charges may apply; configure provider spending limits. AI outputs are untrusted and should be reviewed.
4. Restart local server after environment changes. Sign in, complete an exam, check cloud history, then test each AI mode.

## Vercel
Push this folder's contents to a new GitHub repository. Import it at vercel.com/new, select Next.js preset, Node 22, default build/output settings. Add environment variables from the example as needed. Deploy and update Supabase redirect allowlist. Guest-only deployment can omit all variables. Do not commit .env.local. Preview URLs need explicit allowlisting if OAuth is needed there.

## Limitations
550 original parameterized exercises across five subjects, not actual university papers; difficulty is approximate. Guest attempts and generated questions are stored locally; signed-in attempts are stored in Supabase, not automatically merged with guest history. Generated questions and in-progress exams are shared within the browser profile. PDF extraction supports text PDFs, up to 10 MB and 30 pages; no OCR. Chat is single-turn. PWA installation depends on browser support; full offline navigation is not implemented. AI, OAuth, cloud sync, browser tests and production build require verification in a configured environment. No lockfile supplied because dependency installation was unavailable. This is a starter, not a security-audited production service.
