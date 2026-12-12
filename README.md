# Frame — a personal film journal

Frame is a responsive movie watchlist and film journal with a charcoal glass interface. It runs as a static website; account sync is optional and uses a Supabase project that you own.

## Features

- Add, edit, remove, search, filter, and sort films.
- Keep a watchlist, mark titles watched, favourite films, rate them, and record the date watched.
- Add genres and a personal note about what you watched and what stayed with you.
- See watched-film charts by genre and release era.
- Save the collection in the current browser, export a JSON backup, and restore it later.
- Share a read-only snapshot with a link. Anyone with the link can see the film titles and personal notes in that snapshot.
- Browse and search a curated film shelf, filter by genre or collection, and add suggestions to your watchlist.
- Sign up or sign in with Supabase Auth and sync a personal copy across devices. Each account’s rows are protected by row level security.
- Continue using the browser-saved shelf when cloud sync is not configured or the device is offline.

## Run locally

Open `index.html` in a modern browser. The app stores its editable collection in that browser's local storage. To enable accounts and cross-device sync, follow [`supabase/SETUP.md`](supabase/SETUP.md) and run [`supabase/setup.sql`](supabase/setup.sql) in your Supabase project.

## Publish with GitHub Pages

In the repository, open **Settings → Pages**, choose **Deploy from a branch**, select `main` and `/(root)`, then save. GitHub Pages will publish the app at the repository's Pages URL.

## Sharing and privacy

The share feature encodes a snapshot in the link itself. The link is not password-protected; anyone who receives it can view the titles and notes it contains. Shared snapshots do not update when the original collection changes. Do not put anything in a note that you would not want included in a shared link.

The suggestions are a curated catalog, and its poster images are served by TMDB. Users may also add their own HTTPS poster image links to personal entries. See the account setup guide for cloud sync configuration; do not put a Supabase service-role or secret key in the browser app.
