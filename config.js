// Site Desk settings. Fill these in from Supabase: Project Settings → API.
// The anon (public) key is safe to publish: Row Level Security in schema.sql
// keeps every row private to the signed-in owner.
// NEVER put the service_role key here.
window.SITE_DESK_CONFIG = {
  url: "",      // e.g. "https://abcdefghijkl.supabase.co"
  anonKey: ""   // the long "anon public" key
};
