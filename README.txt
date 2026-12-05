MARITIME CERTIFICATE MANAGER — STARTER KIT

Files:
- index.html: responsive single-page app for iPhone and computer
- supabase_setup.sql: database, row-level security and private file bucket setup

FIRST SETUP
1. Create a Supabase project.
2. In Supabase > SQL Editor, run the complete contents of supabase_setup.sql.
3. In Supabase > Authentication > Users, add one administrator user with email and password.
4. In Supabase > Project Settings > API, copy the Project URL and anon/public key.
5. Open index.html in a text editor and replace:
   PASTE_SUPABASE_PROJECT_URL
   PASTE_SUPABASE_ANON_KEY
   with your actual values.
   Never use the service_role key in the HTML.
6. Upload index.html to a GitHub repository and enable GitHub Pages.
7. Open the published URL and sign in using the administrator account.

CURRENT MVP
- Single administrator login (no public signup screen)
- Captain, crew and vessel document categories
- Add, edit, delete, search and expiry status
- Upload PDF/JPG/PNG to a private Supabase Storage bucket
- View files through short-lived signed URLs
- Responsive layout for phone and desktop

IMPORTANT
- This starter uses one documents table with a holder/vessel name field. It is the first working version, not yet a full crew directory or vessel register.
- Browser-based expiry status is calculated when the app is opened. Push/email notifications are not configured yet.
- Keep the Supabase anon key only in the client. Database and storage security depend on the included RLS policies.
- Do not store passports or sensitive documents until you have reviewed your Supabase project security, account access, password strength, backups and applicable privacy requirements.
- GitHub Pages hosts the app code; Supabase stores the records and private files.
