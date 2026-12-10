# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A one-page static site, "Avirup's Bookshelves": a hand-maintained reading list. The whole site is `index.html`, with inline CSS and JS. There is no build step, package manager, linter or test suite. To preview it, run `./serve.sh [port]`, which serves the repo at `http://localhost:8000/` with `python3 -m http.server`. Opening `index.html` directly also works. Fonts (Source Serif 4, Noto Serif Bengali) load from Google Fonts. Without a network connection the page falls back to system fonts.

Almost every commit adds one or a few books to the list.

## Adding books

- The page has three shelves, each a `<section>` with its own `<ul class="books">`: `#fiction-english`, `#fiction-bengali` and `#non-fiction`.
- Every book entry is plain markup in exactly this form, indented with tabs like the lines around it:
  ```html
  <li><i><b> Title </b></i> - Author </li>
  ```
  Don't add classes or extra elements to an entry. The script at the bottom of the page parses this shape: it trims the title and moves the text after the `-` onto its own author line.
- Bengali titles are written in Bengali script, and the script marks them `lang="bn"` automatically. Author names are always in English transliteration.
- Placement: a book by an author already on the list goes next to that author's other entries in the same shelf. A book by a new author goes at the end of the shelf.

## Design

The owner wants the page kept minimal: a typographic list on a plain background. That means no book counts or other statistics, no numbered shelves or entries, and no decorative graphics, cards, colours or animations. The only interactive pieces are the search box (accent-insensitive, `Esc` clears it) and the text filter for each shelf. Without JavaScript, the full list still shows.

Light and dark themes come from the CSS custom properties in `:root` and the `prefers-color-scheme: dark` block.
