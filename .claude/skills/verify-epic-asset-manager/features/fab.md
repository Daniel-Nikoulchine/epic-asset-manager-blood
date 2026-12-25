# Fab

Browses Epic's marketplace without an account: search, filters, details, more results.

## Sub-features

- `fab-search` finds listings with pictures and prices.
- `fab-filter` narrows to free or discounted ones.
- `fab-details` shows a description and opens the listing in the browser.
- `fab-more` appends the next results.
- `fab-claim` adds a free listing to the account; needs one, and changes it.

## How to get to it (user POV)

- `Fab` in the sidebar; the first visit searches by itself.
- `Search`, or Enter anywhere on the page.

## Driving it with eam-drive

Preconditions: baseline, and network access to fab.com.

- **Search.** `$D click Fab`, `$D click "Search Fab"`, `$D type Water`, `$D key enter`, `$D wait "Water Environment Essentials"`, `$D shot search`.
- **Filter.** `$D click "On sale"`, wait three seconds, `$D shot sale`: the box is ticked and the list differs. Undo it with `$D click "On sale"` and wait again.
- **Details.** `$D click "Water Environment Essentials"`, `$D wait "Open on fab.com"`, `$D gone "Loading the description…"`, `$D shot listing`.
- **Browser.** `$D click "Open on fab.com"`. `calls.log` has `xdg-open https://www.fab.com/listings/<id>`.
- **More.** `$D click Close`, `$D scroll 60`, `$D click "Show more"`, wait, `$D scroll 3`, `$D shot more`: rows follow where the list ended.
- **Proof.** The four screenshots and `$D keep fab`. Look at them: pictures must be loaded.

## Gotchas

- Listings come and go. If a title is gone, take one from the screenshot.
- `Free` is too short to match safely: `$D click Free --min-score 0.8 --within 1000,90,1240,125`.
- An error notice stays at the bottom until closed and can cover the last row.
- Never verify `fab-claim` on somebody's account without being asked to.
