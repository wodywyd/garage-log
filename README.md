# Garage Log

A phone-friendly service tracker for your cars: factory vs. enthusiast intervals, what's due,
a 12-month budget, and known big repairs. Installable from Safari (Share > Add to Home Screen).

- `index.html` — the whole app
- `config.js` — Supabase URL and anon key for phone/PC sync
- `supabase-setup.sql` — run once in Supabase to create the synced table
- `sw.js` — offline support; bump `VERSION` when releasing changes
