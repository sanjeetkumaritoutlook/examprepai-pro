open the extracted project in Agent mode and provide this prompt to complete the environment-specific verification.
```
Act as a senior Next.js full-stack developer and QA engineer.

Read AGENTS.md, .github/copilot-instructions.md, README.md and all 15 Markdown files inside the docs directory.

Review the entire ExamPrepAI Pro application.

Perform the following tasks:

1. Install all npm dependencies and generate package-lock.json.
2. Check dependency compatibility and known security vulnerabilities.
3. Run all unit tests.
4. Run TypeScript type checking and fix all compilation errors.
5. Run the Next.js production build and fix all build errors.
6. Install Playwright Chromium and execute all E2E tests.
7. Verify the PDF.js worker configuration and PDF text extraction.
8. Review Supabase authentication, OAuth callback, SQL schema and row-level security.
9. Review Gemini and OpenAI API integrations, response validation and quota enforcement.
10. Verify PWA manifest, icons and service worker.
11. Test responsive behavior on desktop and mobile.
12. Ensure the application is ready for Vercel deployment.

Do not remove existing functionality to resolve errors. Do not expose API keys or disable security controls.

Update the relevant documentation files with all changes and provide a final verification report distinguishing passed tests from tests that could not be executed.
```
