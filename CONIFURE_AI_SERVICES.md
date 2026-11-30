## Configure the database and AI services

- Supabase
```
Create a project at supabase.com. Open the SQL Editor and execute the contents of supabase/schema.sql.

This creates the examination history table, row-level security policies and AI usage quota.

```

- Google authentication
```
Create OAuth credentials in the Google Cloud Console and configure the Google authentication provider in Supabase.
```
- Gemini API
```
Obtain an API key from Google AI Studio. Gemini is the default AI provider.
```
- OpenAI API (alternative)
```
Obtain an API key from OpenAI Platform if you prefer OpenAI instead of Gemini.
```

## Environment variables
Run:
```
Copy-Item .env.example .env.local
```

Configure the following variables in .env.local:
```
NEXT_PUBLIC_SUPABASE_URL=
NEXT_PUBLIC_SUPABASE_ANON_KEY=

AI_PROVIDER=gemini
GEMINI_API_KEY=
GEMINI_MODEL=gemini-2.5-flash

OPENAI_API_KEY=
OPENAI_MODEL=gpt-4.1-mini
```
You only need to configure one AI provider. The model names are configurable.

## Security provisions included:
- AI API keys remain on the server.
- Supabase row-level security restricts access to individual users' examination records.
- AI endpoints require authentication.
- A daily limit of 10 AI requests per authenticated user.
- AI response validation.
- PDF file size limit of 10 MB.
- .gitignore excludes secret environment files.

## Upload to GitHub
Suggested repository name: examprepai-pro-nextjs

Create a new repository at github.com/new.

## Can it be hosted completely free?
```
Service	->Cost consideration
GitHub	->Free repository available
Vercel	->Hobby plan for eligible personal projects
Supabase	->Free tier available, subject to limits
Google OAuth->	Generally no direct charge for basic login
Gemini API->	Free usage may be available depending on model and limits
OpenAI API->	Usage-based billing
PDF.js->	Free, open source
Playwright->	Free, open source
PWA->	No app store registration required
```
I recommend starting with Vercel, Supabase and Gemini to minimize initial expenses. Current service quotas and pricing should be checked before enabling public access