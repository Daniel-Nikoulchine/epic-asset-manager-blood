# Sign in

Connects an Epic account through a code from Epic's website.

## Sub-features

- `signin-page` opens the login page in the browser.
- `signin-format` refuses text that isn't a code, without asking Epic.
- `signin-refused` shows Epic's answer to a wrong or used code.
- `signin-success` loads the library and stores the session in the keyring; needs an account.
- `signin-resume` signs in again on the next start; needs an account.

## How to get to it (user POV)

- `Library` in the sidebar while signed out; it is the first page.

## Driving it with eam-drive

Preconditions: baseline, and network access to Epic.

- **Page.** `$D click "Open the login page" --nth 2`. `calls.log` has `xdg-open https://www.epicgames.com/id/login?…`.
- **Not a code.** `$D click "Authorization code"`, `$D type "not a code"`, `$D key enter`, `$D wait "That isn't an authorization code. Copy the whole page, or only the code."`
- **Wrong code.** On a fresh launch: `$D click "Authorization code"`, `$D type 0123456789abcdef0123456789abcdef`, `$D key enter`, `$D wait "Sorry the authorization code you supplied was not found."`. The form is back, and `calls.log` has no `store`.
- **Proof.** `$D shot refused`, `$D keep signin`.

## Gotchas

- A single word passes as a possible code and goes to Epic; only spaces or symbols are refused here.
- `--nth 1` is the sentence of step 1, not the button.
- One wrong code per run is enough; Epic may lock out more.
- A real code works once and belongs to a person. Never ask for one in chat or put it into evidence.
