# Frame — a personal film journal

Frame is a small, responsive movie watchlist and film journal. It runs as a static website with no account, API key, build step, or external JavaScript dependency.

## Features

- Add, edit, remove, search, filter, and sort films.
- Keep a watchlist, mark titles watched, favourite films, rate them, and record the date watched.
- Add genres and a personal note about what you watched and what stayed with you.
- See watched-film charts by genre and release era.
- Save the collection in the current browser, export a JSON backup, and restore it later.
- Share a read-only snapshot with a link. Anyone with the link can see the film titles and personal notes in that snapshot.
- Browse a small, built-in shelf of film suggestions without an external movie API.

## Run locally

Open `index.html` in a modern browser. The app stores its editable collection in that browser's local storage. Data does not automatically sync between devices or browsers.

## Publish with GitHub Pages

In the repository, open **Settings → Pages**, choose **Deploy from a branch**, select `main` and `/(root)`, then save. GitHub Pages will publish the app at the repository's Pages URL.

## Sharing and privacy

The share feature encodes a snapshot in the link itself. The link is not password-protected; anyone who receives it can view the titles and notes it contains. Shared snapshots do not update when the original collection changes. Do not put anything in a note that you would not want included in a shared link.

Film titles and release years in the suggestion shelf are examples only. Poster artwork is generated with CSS unless you add your own HTTPS image link.
