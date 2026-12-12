# Turn on account sync

Frame works without an account and saves to the current browser. To sign in and sync your journal across devices, connect a Supabase project once:

1. Create a free project at [supabase.com/dashboard](https://supabase.com/dashboard).
2. In the project, open **SQL Editor**, create a query, paste the contents of [`setup.sql`](setup.sql), and run it. This creates the journal table and row security policies. Each signed-in user can read and change only their own rows.
3. In **Authentication → URL Configuration**, set the Site URL to `https://sirrcartierr.github.io/frame-film-journal/` and add that same address to the allowed Redirect URLs.
4. In **Project Settings → API Keys**, copy the **Project URL** and a **publishable key** (`sb_publishable_…`). The older public `anon` key also works. Do not use or share a `service_role` or secret key.
5. Open Frame, choose **Account**, paste those two public values, and choose **Save project setup**.
6. Create an account with your email and a password. If email confirmation is enabled, confirm the message Supabase sends, return to Frame, then sign in.

The first sign-in copies this browser’s current journal into the new account and merges it with any cloud entries. Later edits sync automatically. Other signed-in accounts on the same browser use a separate local copy. Signing out returns to the guest shelf. Offline edits stay on the device and can sync when the connection returns and an edit is made.

## Notes

- The project URL and publishable/anon key are public browser settings. Row level security in `setup.sql` protects account data; never put a private Supabase key in this app.
- Passwords are handled by Supabase Auth and are not stored by Frame.
- Supabase email confirmation can be disabled in the Auth settings if you prefer immediate sign-in. If it stays enabled, use the confirmation link and allowed redirect address above.
- JSON backup and restore remain available if you want a portable copy of your journal.
