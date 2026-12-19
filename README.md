# Broom Before Bed

A pixel-art chore checklist with a secret bedtime bonus. Finish the list to unlock **Dust Bunny Dash**. Built by [Ren Sutherland](https://rensutherland.com/) as the next version of [Hestia](https://github.com/RenSutherland/hestia), the original constellation-based chore tracker.

The checklist works solo and can also use share links with a small Cloudflare backend. The solo list is stored on the current device. Anyone with the guest link can edit an invited list, so only send it to people you want in that list. Share links expire after 7 days. This source contains only the generic checklist and original project assets; it contains no saved lists or live credentials.

## Play locally

Run `python3 -m http.server 8000` in this directory and visit <http://localhost:8000/>. This starts solo mode; a static server cannot sync lists between devices. On the hosted checklist, creating a shared room reveals the owner and guest-sharing controls. Hosts can start a shared Cottage Race; guests choose helpers and score by finishing chores.

## Self-host the sharing service

Copy `wrangler.template.jsonc` to a private local `wrangler.jsonc`, create your own Cloudflare D1 database, and replace the database ID, origin, and host placeholders. Apply `schema.sql` to the new database before deploying the Worker. Do not use Ren's production database. Keep setup values out of commits.

`index.html` contains the checklist and its graphics. `platformer.html` contains the platformer. `worker.mjs` is the optional shared-list service. Both games run in a modern browser without a build step.
