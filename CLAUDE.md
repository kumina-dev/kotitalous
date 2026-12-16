# kotitalous

A small private web app for a couple ("meiä kotitalous"). It starts as a shared wishlist and may later grow other household features. Two users only.

## Workflow

- Never write code before the user has explicitly approved a plan. A plan has: goal, scope (in/out), approach with reasons, ordered small steps, concrete "done when" checks, and open questions (each with a recommendation plus alternatives). Then stop and wait for a yes.
- Keep things simple. No speculative abstractions, no "just in case" layers.

## Stack

- Phoenix LiveView, Elixir 1.20 / Erlang OTP 29 (pinned with Scoop on Windows 11)
- SQLite via Ecto (`ecto_sqlite3`)
- Tailwind for styling, custom theme only (no component library like daisyUI)

## Hosting and access

- Runs on the user's own Windows PC, which is normally always on.
- Not on the public internet. Exposed only inside the couple's Tailscale tailnet with `tailscale serve`.
- No login screen. The current user is identified from the identity headers `tailscale serve` adds (`Tailscale-User-Login` etc.). Still to verify: both partners must be separate users in the tailnet for this to work.
- No paid services or anything that needs a credit card.
- No OAuth or own login system, by decision. The current user is resolved in one plug from the Tailscale identity headers; nothing else in the app reads the headers directly. If a login method is ever added, it goes behind the same plug.
- The README must explain this decision: why there is no login page, how Tailscale identity works here, and the threat model (app reachable only inside the tailnet).

## Architecture rules

- Split functionality into Phoenix contexts from the start. The wishlist is its own context. New features (e.g. a shopping list later) get their own context.
- LiveViews never touch Repo or schemas directly; they always go through a context.
- No personal data in code: names, item titles, category or "channel" names etc. live in the database. The repo is public.
- The SQLite database file is never committed.

## Language

- UI text: Finnish.
- Code, identifiers, comments, commits: English.

## Wishlist MVP

- Each user has their own list. Both can see each other's list.
- Item: title (required), link (optional), free-text note (optional). A link can be added later to a title-only item.
- When a link is given, fetch the product's image, name and price from Open Graph tags. Fetching can fail or return junk, so every fetched field is editable by hand.
- Reservation: the other partner can reserve an item as a gift. The reservation is visible ONLY to the person who reserved it, never to the list owner.
- "Aion ostaa itse": the list owner can mark that they intend to buy the item themselves. This is visible to the other partner so they can release a reservation in time.
- Bought: an item can be marked as bought, which removes it from the active list.

## Visual theme

- Dark academia + retro computer. Warm, not cold.
- Retro side uses amber phosphor, not green. Amber text on near-black brown. Accents: burgundy, forest green, old parchment.
- Fonts: serif (e.g. EB Garamond or Cormorant) for item titles, monospace (e.g. IBM Plex Mono) for metadata like price, store, dates.
- Metaphor: library card catalog. Each item is an index card. A reservation is a library due-date stamp. "Aion ostaa itse" is a request slip. A title-only card should look complete, not broken.
- CRT effects (scanlines, curvature, flicker) only as small accents (header, loading). Cards must stay clean and readable on a phone.

## Commands

- `mix setup` – install deps, set up database and assets
- `mix phx.server` – run dev server on localhost:4000
- `mix test` – run tests

## Open tasks

- Remove daisyUI. It comes in as a mix dependency (`{:daisyui, github: "saadeghi/daisyui"}` in `mix.exs`) and is loaded as a Tailwind plugin in `assets/css/app.css`. Its classes are used only in `lib/kotitalous_web/components/core_components.ex` and `layouts.ex`. Removal = drop the dep (unlock + clean), drop the plugin lines, rewrite those two files with plain Tailwind and the custom theme. Plan first.
