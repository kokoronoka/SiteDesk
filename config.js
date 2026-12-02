// Site Desk settings. Fill these in from Supabase: Project Settings → API.
// The anon (public) key is safe to publish: Row Level Security in schema.sql
// keeps every row private to the signed-in owner.
// NEVER put the service_role key here.
window.SITE_DESK_CONFIG = {
  url: "https://rcnrhuojycdxxzgeqvtp.supabase.co",      // e.g. "https://abcdefghijkl.supabase.co"
  anonKey: "sb_publishable_lhJmE8AS0QTeuc76j1S-Tw_3gR7A8GH"   // the long "anon public" key
};
