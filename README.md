# PO Rush

A 30-second procurement arcade game with a shared leaderboard.

- `index.html`: the whole game
- `config.js`: Supabase URL and publishable key
- `schema.sql`: run once in Supabase to create the scores table

Plain static site with no build step. Import the repo in Vercel and deploy.
Add `#board` to the link to open the live leaderboard, which refreshes every 5 seconds.

To clear test scores, run `truncate public.scores;` in the Supabase SQL editor.
