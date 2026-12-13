# Frame — a personal film journal

## [▶ Open Frame](https://sirrcartierr.github.io/frame-film-journal/)

Frame is a simple movie browser and personal watchlist. It uses a charcoal and dark-red glass interface with slow moving waves, and works as a static website.

## Features

- Search TMDB’s live catalog of over 1,000 movies.
- Browse by genre, popularity, rating, and release date; get a random pick.
- Open any poster for a movie page with its overview, full cast, ratings, and YouTube trailer.
- Add, edit, remove, search, filter, and sort movies in your list.
- Mark movies watched, add favourites and ratings, and write a note.
- Compare watched films by genre and release era.
- Save your collection in this browser or sign in with Google to sync it through Supabase.
- Download a JSON backup and restore it later.
- Share a read-only snapshot with a link. Anyone with the link can see the titles and notes in that snapshot.

## Connect the movie catalog

Create a TMDB account, request API access, and copy the **API Read Access Token** from [TMDB API settings](https://www.themoviedb.org/settings/api). In Frame, choose **Connect TMDB**, paste the token, and connect. The app checks it before saving.

Frame is hosted as a static GitHub Pages app, so it has no private server to hide an API token. The token is stored in this browser only, sent directly to TMDB when loading movie data, and is not included in GitHub, collection backups, or share links. Use your own token on a device you trust. Disconnect it anytime from **TMDB settings**.

IMDb ratings use an optional OMDb key saved in the browser’s **Connect TMDB** settings. Rotten Tomatoes scores may be missing; Popcornmeter access requires a separate Rotten Tomatoes data license. TMDB YouTube trailers play inline on the movie page when available.

## Set up Google sign-in and cloud sync

The app includes the Google sign-in flow and a private per-account movie table. Complete these steps once for the project:

1. Create a Supabase project and run [`supabase/schema.sql`](supabase/schema.sql) in its SQL Editor. The table has Row Level Security policies that restrict every movie row to its owner.
2. In `supabase-config.js`, set `url` to the Supabase project URL and `publishableKey` to the project's publishable key. The URL and publishable key are intended for browser apps; never put a `service_role` key in this file.
3. In Supabase Authentication settings, enable Google and enter the Google OAuth Client ID and Client Secret there. Add the Supabase callback URL shown on that provider settings page to the Google OAuth client's authorized redirect URIs.
4. Add the live Frame URL (`https://sirrcartierr.github.io/frame-film-journal/`) to Supabase's Site URL / redirect allow list and add `https://sirrcartierr.github.io` as a Google authorized JavaScript origin.

When someone signs in, Frame merges the shelf saved in that browser with the account shelf, then syncs later changes. Signing out returns to that browser's guest shelf. Public share links stay separate and are still created only when someone chooses **Share**.

## Run locally

Serve the folder on localhost (OAuth does not work from a `file://` URL) and open the local site. Your collection and optional TMDB connection are saved in that browser's local storage. To move your movie collection to another device or browser before cloud sync is configured, download a backup from **Backup** and restore it there; the TMDB token is not part of the backup.

## Publish with GitHub Pages

In the repository, open **Settings → Pages**, choose **Deploy from a branch**, select `main` and `/(root)`, then save. GitHub Pages will publish the app at the repository's Pages URL.

## Sharing and privacy

The share feature encodes a snapshot in the link itself. It is not password-protected; anyone who receives it can view its titles and notes. Shared snapshots do not update when the original collection changes.

Film data and poster images are provided by [The Movie Database (TMDB)](https://www.themoviedb.org/). This app is not endorsed or certified by TMDB.
