# ExamPrepAI Pro — Supabase, Google Authentication and Vercel Configuration

Now that your Vercel application URL is **https://examprepai-pro.vercel.app/**, you need to configure Supabase authentication as follows.

## 1. Configure Supabase URL settings

1. Open the [Supabase Dashboard](https://supabase.com/dashboard).
2. Select your ExamPrepAI Pro project.
3. Navigate to **Authentication → URL Configuration**.
4. Configure the following values.

**Site URL**

```text
https://examprepai-pro.vercel.app
```

**Redirect URLs**

```text
http://localhost:3000/auth/callback
https://examprepai-pro.vercel.app/auth/callback
```

Keep both redirect URLs so that Google authentication works in your local development environment as well as in Vercel.

Click **Save**.

## 2. Configure Google Cloud Console

Open [Google Cloud Console – Credentials](https://console.cloud.google.com/apis/credentials).

Select or create an OAuth 2.0 Client ID with the application type **Web application**.

### Authorized JavaScript origins

Add:

```text
http://localhost:3000
https://examprepai-pro.vercel.app
```

### Authorized redirect URIs

Add:

```text
https://YOUR_SUPABASE_PROJECT_REF.supabase.co/auth/v1/callback
```

**Important:** The Google Cloud redirect URI is different from the Vercel redirect URL. You can find the exact Supabase callback URL under **Supabase → Authentication → Sign In / Providers → Google**.

Copy the generated Google Client ID and Client Secret into the Google provider configuration in Supabase and enable the provider.

## 3. Configure Vercel environment variables

Open your [Vercel Dashboard](https://vercel.com/dashboard).

Navigate to **examprepai-pro → Settings → Environment Variables**.

| Environment variable | Value |
|---|---|
| `NEXT_PUBLIC_SUPABASE_URL` | Your Supabase project URL |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Your Supabase anon or compatible publishable key |
| `AI_PROVIDER` | `gemini` |
| `GEMINI_API_KEY` | Your Gemini API key |
| `GEMINI_MODEL` | `gemini-2.5-flash` |

The last three variables are required for Gemini AI functionality, not for Google login.

After adding the variables, **redeploy your application**.

## 4. How Google authentication will work

```mermaid
flowchart TD
    A[ExamPrepAI Pro<br/>examprepai-pro.vercel.app<br/>User clicks Sign in with Google] --> B[Supabase Authentication<br/>Initiates OAuth request]
    B --> C[Google Login<br/>User selects Google account and authorizes access]
    C --> D[Supabase callback<br/>/auth/v1/callback]
    D --> E[Next.js callback<br/>examprepai-pro.vercel.app/auth/callback<br/>Exchanges authorization code for session]
    E --> F[ExamPrepAI Dashboard<br/>Authenticated user session]
```

## 5. Final configuration checklist

**Deployment checklist — 0 of 12 completed (initial state)**

- [ ] Create Supabase project
- [ ] Execute `supabase/schema.sql` in SQL Editor
- [ ] Configure Supabase Site URL
- [ ] Add localhost redirect URL
- [ ] Add Vercel redirect URL
- [ ] Create Google OAuth credentials
- [ ] Enable Google provider in Supabase
- [ ] Configure Vercel environment variables
- [ ] Redeploy Next.js application
- [ ] Test Google login on deployed application
- [ ] Test cloud examination history
- [ ] Test AI question generation and chatbot

Your application URL is now known, so **no placeholder Vercel domain is needed anymore**. You do not need to change the source code just to configure these redirect URLs.

I haven't verified your live Supabase configuration or Google authentication yet. Once you complete these settings, test the login at [ExamPrepAI Pro](https://examprepai-pro.vercel.app/).
