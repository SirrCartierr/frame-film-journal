# Frame — a personal film journal

Frame is a responsive movie discovery shelf and personal film journal. It uses a charcoal and deep-red liquid-glass interface with slow moving background waves, and works as a static website.

## Features

- Search and browse TMDB’s live movie catalog instead of relying on a fixed suggestion list.
- Discover by genre, search titles, sort by popularity, rating, or release date, load more results, and ask for a random film.
- See current posters, release years, genres, ratings, and short summaries; add a film to your shelf in one click.
- Add, edit, remove, search, filter, and sort films in your personal shelf.
- Mark films watched, add favourites and ratings, record the date watched, and write a personal note.
- Compare watched films by genre and release era.
- Save your collection in this browser, download a JSON backup, and restore it later.
- Share a read-only snapshot with a link. Anyone with the link can see the titles and notes in that snapshot.

## Connect the movie catalog

Create a TMDB account, request API access, and copy the **API Read Access Token** from [TMDB API settings](https://www.themoviedb.org/settings/api). In Frame, choose **Connect TMDB**, paste the token, and connect. The app checks it before saving.

Frame is hosted as a static GitHub Pages app, so it has no private server to hide an API token. The token is stored in this browser only, sent directly to TMDB when loading movie data, and is not included in GitHub, collection backups, or share links. Use your own token on a device you trust. Disconnect it anytime from **TMDB settings**.

## Run locally

Open `index.html` in a modern browser. Your collection and optional TMDB connection are saved in that browser's local storage. To move your movie collection to another device or browser, download a backup from **Backup** and restore that file there; the TMDB token is not part of the backup.

## Publish with GitHub Pages

In the repository, open **Settings → Pages**, choose **Deploy from a branch**, select `main` and `/(root)`, then save. GitHub Pages will publish the app at the repository's Pages URL.

## Sharing and privacy

The share feature encodes a snapshot in the link itself. It is not password-protected; anyone who receives it can view its titles and notes. Shared snapshots do not update when the original collection changes.

Film data and poster images are provided by [The Movie Database (TMDB)](https://www.themoviedb.org/). This app is not endorsed or certified by TMDB.
