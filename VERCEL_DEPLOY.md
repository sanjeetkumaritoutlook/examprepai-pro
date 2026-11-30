## Deploy on Vercel
Since this application uses Next.js, Vercel is a natural hosting choice.

Go to vercel.com/new and import your new GitHub repository.
```
Setting	 ->Value
Project name	->examprepai-pro-nextjs
Framework preset->	Next.js
Root directory->	./
Build command	->npm run build
Install command	->npm install
Output directory->	Next.js default
Node.js ->version	22.x
```
Add your environment variables under the Vercel project settings if you want authentication, cloud storage and AI functionality.

After deployment, configure your Supabase authentication redirect URLs:
```
http://localhost:3000/auth/callback
https://YOUR-VERCEL-DOMAIN/auth/callback
```
Your application can also be deployed without these variables if you initially want to demonstrate guest mode.

## Important: Do not use these workarounds
Do not disable strict mode in tsconfig.json:
```
"strict": false
```
Also, do not configure Next.js to ignore TypeScript build errors:
```
typescript: {
  ignoreBuildErrors: true
}
```
These would hide errors rather than resolve them.