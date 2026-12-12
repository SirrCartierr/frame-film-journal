# Frame — a personal film journal

Frame is a responsive movie discovery shelf and personal film journal. It uses a charcoal and oxblood liquid-glass interface with slow moving background waves, and works as a static website.

## Features

- Browse 64 curated films with poster art, search, and genre and collection filters.
- Add, edit, remove, search, filter, and sort films in your personal shelf.
- Mark films watched, add favourites and ratings, record the date watched, and write a personal note.
- Compare watched films by genre and release era.
- Save the collection in this browser, download a JSON backup, and restore it later.
- Share a read-only snapshot with a link. Anyone with the link can see the titles and notes in that snapshot.

## Run locally

Open `index.html` in a modern browser. Your collection is saved in that browser's local storage. To move it to another device or browser, download a backup from **Backup** and restore that file there.

## Publish with GitHub Pages

In the repository, open **Settings → Pages**, choose **Deploy from a branch**, select `main` and `/(root)`, then save. GitHub Pages will publish the app at the repository's Pages URL.

## Sharing and privacy

The share feature encodes a snapshot in the link itself. It is not password-protected; anyone who receives it can view its titles and notes. Shared snapshots do not update when the original collection changes.

Most movie poster images are served by TMDB; The Seventh Seal, The Lord of the Rings: The Return of the King, In Bruges, and The Apartment use Wikipedia image links. Users may also add their own HTTPS poster image links to personal entries. This app is not endorsed or certified by TMDB.
