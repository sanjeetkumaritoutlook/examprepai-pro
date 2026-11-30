# Api

POST /api/ai accepts JSON {mode: generate|chat|pdf, input: string}. Returns questions or text; 400 invalid input, 401 unauthenticated, 413 oversized, 429 quota, 502 provider failure, 503 unconfigured auth. GET /auth/callback exchanges code.
