// Static build: copies the site into dist/ and injects the PUBLISHABLE key. No dependencies.
const fs = require('fs'), path = require('path');
const root = path.join(__dirname, '..'), out = path.join(root, 'dist');

// Matches whatever is currently in index.html: const SB_KEY = '...';
const KEY_RE = /const SB_KEY = '[^']*';/;

let html = fs.readFileSync(path.join(root, 'index.html'), 'utf8');
if (!KEY_RE.test(html)) {
  console.error("SB_KEY declaration not found in index.html. Expected: const SB_KEY = '...';");
  process.exit(1);
}

// Read key from Vercel env (either name works) and clean it up
let env = (process.env.SUPABASE_PUBLISHABLE_KEY || process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY || '').trim();
env = env.replace(/^[A-Z0-9_]+=/, '').replace(/^["']|["']$/g, '').trim(); // remove accidental NAME= prefix or quotes

if (env) {
  if (/service_role|sb_secret_/.test(env)) { console.error('Refusing: that looks like a SECRET key.'); process.exit(1); }
  if (!/^[A-Za-z0-9._-]{20,}$/.test(env)) { console.error('Supabase key has unexpected characters.'); process.exit(1); }
  if (env.startsWith('eyJ')) {
    try {
      const r = JSON.parse(Buffer.from(env.split('.')[1], 'base64').toString()).role;
      if (r !== 'anon') { console.error('Refusing: JWT role is "' + r + '", expected "anon".'); process.exit(1); }
    } catch (e) { console.error('Key is not a valid anon JWT.'); process.exit(1); }
  } else if (!env.startsWith('sb_publishable_')) {
    console.error('Key must start with sb_publishable_ (or be a legacy anon JWT).'); process.exit(1);
  }
  html = html.replace(KEY_RE, () => "const SB_KEY = '" + env + "';");
} else {
  const current = (html.match(KEY_RE)[0].match(/'([^']*)'/) || [])[1] || '';
  if (!current.startsWith('sb_publishable_') && !current.startsWith('eyJ')) {
    console.error('Missing key: set SUPABASE_PUBLISHABLE_KEY in Vercel > Settings > Environment Variables, or paste it into index.html.');
    process.exit(1);
  }
}

fs.rmSync(out, { recursive: true, force: true });
fs.mkdirSync(out);
fs.writeFileSync(path.join(out, 'index.html'), html);
fs.copyFileSync(path.join(root, 'style.css'), path.join(out, 'style.css'));
fs.cpSync(path.join(root, 'assets'), path.join(out, 'assets'), { recursive: true });
console.log('Build OK -> dist/ (key injected: ' + (env ? 'from env' : 'from index.html') + ')');