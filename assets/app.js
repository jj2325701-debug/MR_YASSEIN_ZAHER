const db = supabase.createClient(SUPABASE_URL, SUPABASE_KEY);
const $ = s => document.querySelector(s);
const say = t => $('#msg').textContent = t;
async function me() {
  const { data: { user } } = await db.auth.getUser();
  if (!user) { location.href = 'login.html'; return null; }
  const { data } = await db.from('profiles').select('*').eq('id', user.id).single();
  return data;
}
async function logout() { await db.auth.signOut(); location.href = 'login.html'; }
function el(tag, text, parent) { const e = document.createElement(tag); e.textContent = text; parent.append(e); return e; }
function link(text, url, parent) {
  if (!/^https?:\/\//i.test(url || '')) return;
  const a = el('a', text, parent); a.href = url; a.target = '_blank'; a.rel = 'noopener';
}
