# My English Space

A bilingual English-learning platform starter built with Next.js App Router, TypeScript, Tailwind CSS, and Supabase.

## Included
- Responsive Arabic/English landing page and learning dashboard
- Supabase email/password authentication pages
- Story library with CEFR level/topic filters and search
- Story reading page with sentence-by-sentence Arabic translations
- Practice exercise with answer checking
- Vocabulary and grammar starter sections
- Supabase SQL schema for profiles, stories, progress, favorites, and vocabulary
- Seed content: 12 original bilingual sample stories
- Prepared for a future subscription tier (no payment integration enabled)

## Run locally
1. Install Node.js 20+
2. Copy `.env.example` to `.env.local` and fill in Supabase values.
3. Run:
   ```bash
   npm install
   npm run dev
   ```
4. Open http://localhost:3000

Without Supabase credentials, the public story/demo pages still render, but registration, login, and cloud progress require Supabase.

## Supabase setup
1. Create a project at https://supabase.com
2. In SQL Editor, run `supabase/schema.sql`.
3. Add the project URL and anon key to `.env.local`.
4. In Authentication > URL Configuration, add your local and production site URLs.
5. For production, set the same variables in your hosting provider.

## Deploy publicly
This project is ready to be deployed to Vercel:
1. Push this folder to a GitHub repository.
2. Import the repository into https://vercel.com
3. Add `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY`.
4. Deploy, then set the production URL in Supabase Auth URL Configuration.

A public URL is created by the hosting provider after deployment. This source package does not itself publish a live website or register a domain.

## Growing the story library
The app is data-driven. Add original stories to `data/stories.ts` for local/demo use, or insert them into the `stories` table in Supabase. Each story has:
- title, slug, CEFR level, topic, estimated reading time
- ordered bilingual sentences
- vocabulary list
- comprehension question and accepted answers

The 12 included stories are starter content, not a completed 1,000–3,000 story library. Build that library in reviewed batches to maintain translation quality and avoid duplicate or unnatural content.

## Important
- Never expose a Supabase service-role key in browser code.
- Configure email confirmation and password reset in Supabase before public launch.
- Add privacy policy, terms, content moderation/contact details, backups, and accessibility review before opening to the public.
- Subscription/payment features are intentionally not activated; the database includes a plan field for future expansion.