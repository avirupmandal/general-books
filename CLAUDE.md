# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A one-page static site, "Avirup's Bookshelves": a hand-maintained reading list. The whole site is `index.html`, with inline CSS and JS. There is no build step, package manager, linter or test suite. To preview it, run `./serve.sh [port]`, which serves the repo at `http://localhost:8000/` with `python3 -m http.server`. Opening `index.html` directly also works. Fonts (Inter, Newsreader, Noto Serif Bengali) load from Google Fonts. Without a network connection the page falls back to system fonts.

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

The page follows the look of the owner's main site, https://avirupmandal.github.io/. The live site is served from the same domain, at `/general-books/`. The dark palette, the text and accent colours, the fonts (Inter for text, Newsreader for headings and titles), the `h2`-with-hairline style and the theme toggle are all copied from that site's `assets/css/main.css`. When the main site's style changes, match it here. There are deliberate differences: the owner chose a pure white light background (`#ffffff`, with neutral `#e8e8eb` rules) instead of the main site's cream, and there's no masthead or nav bar. The theme toggle sits beside the page title.

The theme toggle uses the same `localStorage` key (`"theme"`) and `data-theme` attribute as the main site, so a choice made on one carries over to the other. Without a saved choice, the page follows `prefers-color-scheme`.

Keep the page minimal: a typographic list. That means no book counts or other statistics, no numbered shelves or entries, and no decorative graphics or cards. The only interactive pieces are the search box (accent-insensitive, `Esc` clears it), the text filter for each shelf, and the theme toggle. Without JavaScript, the full list still shows.
