<!DOCTYPE html>
<html lang="en" data-theme="dark">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <title>N. Sakthivel | Python Full Stack Developer &amp; Graphic Designer</title>
    <meta name="description" content="Portfolio of N. Sakthivel, Python Full Stack Developer and Graphic Designer.">
    <link rel="icon" href="assets/icons/favicon.svg" type="image/svg+xml">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link
        href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@500;700&family=Inter:wght@400;500;600&display=swap"
        rel="stylesheet">
    <link rel="stylesheet" href="style.css">
</head>

<body>
    <div id="app"></div>
    <div id="ao" aria-label="Admin area"><div id="ar"></div></div>
    <div id="toast" role="status"></div>
    <script>
        /* ===== ORIGINAL PORTFOLIO (design, content, 9 projects, animations preserved) ===== */
        const $ = (s, r = document) => r.querySelector(s), $$ = (s, r = document) => [...r.querySelectorAll(s)];
        const esc = s => String(s ?? '').replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
        const uid = () => Math.random().toString(36).slice(2, 8);
        const toast = (m, e) => { const t = $('#toast'); t.textContent = m; t.className = 'show' + (e ? ' err' : ''); clearTimeout(toast.t); toast.t = setTimeout(() => t.className = '', 2600) };
        const tech = ['HTML', 'CSS', 'JavaScript'];
        const pj = (t, s, d, u) => ({ id: uid(), t, s, d, u, tech: [...tech] });
        const DEF = {
            logo: 'NS', name: 'N. Sakthivel', title: 'Python Full Stack Developer | Graphic Designer', siteTitle: 'N. Sakthivel | Portfolio', theme: 'dark',
            intro: 'I am N. Sakthivel, a Python Full Stack Developer and Graphic Designer passionate about developing responsive web applications, designing creative interfaces and building functional digital solutions.',
            about: ['I am a passionate B.Sc. Computer Science student with hands-on experience in Python Full Stack Development, HTML, CSS, JavaScript, SQL and Graphic Design through academic projects, internship experience and personal projects.', 'I enjoy developing responsive web applications, designing clean user interfaces and building functional digital solutions. I continuously work on improving my technical knowledge, creative abilities and problem-solving skills.'].join('\n'),
            phone: '+91 98651 67038', email: 'natarajansakthivel9@gmail.com', loc: 'Mayiladuthurai, Tamil Nadu, India', github: 'https://github.com/SakthiOPS', linkedin: 'https://www.linkedin.com/in/n-sakthivel-cj-a69208376',
            nav: ['Home|home', 'About|about', 'Education|education', 'Skills|skills', 'Projects|projects', 'Internship|internship', 'Certifications|certifications', 'Graphic Design|graphic-design', 'Experience|experience', 'Contact|contact'],
            edu: { college: 'A.V.C. College (Autonomous), Mayiladuthurai', degree: 'B.Sc. Computer Science', period: '2024–2027' },
            sems: ['First Semester', 'Second Semester', 'Third Semester', 'Fourth Semester', 'Fifth Semester', 'Sixth Semester', 'Degree Qualification Certificate'],
            school: [{ id: 's10', k: '10th Standard', name: '', year: '', total: '', got: '' }, { id: 's12', k: '12th Standard', name: '', year: '', total: '', got: '' }],
            sports: { title: 'District-Level Sports Certificate', details: '', year: '' },
            techSkills: ['Python', 'HTML5', 'CSS3', 'JavaScript (ES6)', 'SQL', 'Responsive Web Design', 'Git & GitHub (Basic)', 'UI/UX Design', 'Graphic Design', 'Visual Studio Code', 'Basic Database Management'],
            proSkills: ['Problem Solving', 'Communication Skills', 'Team Collaboration', 'Leadership', 'Time Management', 'Quick Learning', 'Adaptability', 'Decision Making', 'Creative Thinking', 'Attention to Detail'],
            practical: ['Technical Support', 'Basic System Maintenance', 'Online Service Operation', 'Customer Support (Online)', 'Fast and Efficient Task Execution', 'Multitasking & Task Management'],
            langs: ['Tamil – Native', 'English – Proficient'],
            projects: [pj('Nisha Supermarket', 'POS & Invoice Management System', 'Developed a supermarket billing and invoice management system with a dedicated billing interface.', 'https://first-project-0v9y.vercel.app'),
            pj('PRSS Residency', 'Room Booking Management System', 'Designed a modern room booking interface with responsive functionality.', 'https://second-project-lime-iv.vercel.app'),
            pj('Army School', 'Student Management System', 'Developed a student dashboard with registration and academic record management.', 'https://third-project-alpha.vercel.app'),
            pj('Auramart', 'E-Commerce Shopping Portal', 'Developed an e-commerce platform featuring product categories and listings.', 'https://fourth-project-p8j.vercel.app'),
            pj('MDS', 'Student Task Management Portal', 'Developed a student task management portal with task creation and tracking functionality.', 'https://fifth-project-mu.vercel.app'),
            pj('Digi Master', 'Academy Management Dashboard', 'Developed an academy dashboard with course management and statistical information.', 'https://sixth-project-x6v.vercel.app'),
            pj('Striikk AI', 'Fantasy Cricket Application', 'Developed a fantasy cricket application featuring team creation and leaderboard functionality.', 'https://seventh-project-beta.vercel.app'),
            pj('Phonebazaar', 'Mobile Shopping Application', 'Developed a mobile shopping application featuring product listings.', 'https://eight-project-sakthi00p.vercel.app'),
            pj('Student Hub', 'Student Management System', 'Developed a student management system featuring a dashboard and search functionality.', 'https://python-project-9.vercel.app')],
            intern: { role: 'Web Development Intern', org: 'MDS Digital Hub', dur: 'June 2026', pts: ['Developed responsive websites using HTML, CSS and JavaScript.', 'Assisted in front-end development and user interface enhancement.', 'Collaborated with developers to implement client requirements.', 'Tested and optimized website performance.', 'Gained practical exposure to web development workflows and digital marketing.'] },
            certs: [['Python Full Stack Development – Course Completion Certificate'], ['Python Full Stack Development – Internship Certificate'], ['Graphic Design – Course Completion Certificate'], ['AI Digital Marketing – Workshop Participation Certificate']].map(a => ({ id: uid(), t: a[0] })),
            designs: [1, 2, 3, 4, 5].map(n => ({ id: uid(), t: 'Project 0' + n, d: 'Coming Soon' })),
            footer: '© 2026 N. Sakthivel. All Rights Reserved.'
        };
        let D; try { D = Object.assign(structuredClone(DEF), JSON.parse(localStorage.getItem('sk_d') || '{}')) } catch (e) { D = structuredClone(DEF) }
        /* ---------- local file fallback (IndexedDB) ---------- */
        const F = {};
        const idb = new Promise(r => { try { const q = indexedDB.open('sk_files', 1); q.onupgradeneeded = () => q.result.createObjectStore('f'); q.onsuccess = () => r(q.result); q.onerror = () => r(null) } catch (e) { r(null) } });
        const tx = async (m, f) => { const d = await idb; if (!d) return; return new Promise(r => { const t = d.transaction('f', m), q = f(t.objectStore('f')); t.oncomplete = () => r(q && q.result); t.onerror = () => r(null) }) };
        async function loadFiles() { const ks = await tx('readonly', s => s.getAllKeys()) || []; for (const k of ks) { const v = await tx('readonly', s => s.get(k)); if (v) F[k] = { name: v.name, type: v.type, url: URL.createObjectURL(v.blob) } } }
        const fb = id => F[id] ? `<a class="bt2" href="${F[id].url}" target="_blank" rel="noopener">View</a><a class="bt2" href="${F[id].url}" download="${esc(F[id].name)}">Download</a>` : '<span class="mu" style="font-size:13px">Not uploaded yet</span>';
        const isImg = id => F[id] && F[id].type.startsWith('image');
        /* ---------- public site ---------- */
        const ph = n => String(n).padStart(2, '0');
        const lines = t => String(t).split('\n').filter(Boolean);
        function site() {
            document.title = D.siteTitle; document.documentElement.dataset.theme = D.theme;
            const nav = D.nav.map(x => x.split('|')), ini = D.name.split(/[\s.]+/).filter(Boolean).map(w => w[0]).join('').slice(0, 2).toUpperCase();
            const [role1, role2] = D.title.split('|').map(s => s.trim());
            const sk = D.techSkills.map(s => `<span>${esc(s)}</span><span>✦</span>`).join('');
            const pct = s => { const a = parseFloat(s.got), b = parseFloat(s.total); return a > 0 && b > 0 ? (a / b * 100).toFixed(2) + '%' : '—' };
            const items = a => a.map(s => `<span>${esc(s)}</span>`).join('');
            $('#app').innerHTML = `
<header id="hd"><a class="logo" href="#home">${esc(D.logo)}<i>.</i></a><nav id="nv">${nav.map(([l, i]) => `<a href="#${i}">${esc(l)}</a>`).join('')}</nav><button id="th" aria-label="Toggle light or dark mode">◐</button><button id="mb" aria-label="Menu">☰</button></header>
<main>
<section id="home" class="hero"><div class="blob"></div><div class="w">
<div class="rv"><span class="hi"><b>01</b> · Hello, I'm</span><h1>Turning Ideas into <em>Digital Solutions</em></h1>
<div class="role">${esc(D.name)} — <b id="ty"></b></div><p class="l">${esc(D.intro)}</p>
<div class="cta"><a class="bt p" href="#projects">Explore My Projects →</a><a class="bt" href="#about">About Me</a>${F.resume ? `<a class="bt" href="${F.resume.url}" download="${esc(F.resume.name)}">Download Resume</a>` : `<button class="bt" id="rs">Download Resume</button>`}<a class="bt" href="#contact">Contact Me</a></div>
<div class="stats"><div><b data-n="${D.projects.length}">0</b><span>Projects</span></div><div><b data-n="${D.certs.length}">0</b><span>Certifications</span></div><div><b data-n="${D.designs.length}">0</b><span>Design Spaces</span></div></div></div>
<div class="pw rv"><div class="ph"><span>${ini}</span><img src="${F.photo ? F.photo.url : 'assets/images/profile.jpg'}" alt="${esc(D.name)}" onerror="this.remove()"></div><div class="chip a">🐍 ${esc(role1)}</div><div class="chip b">🎨 ${esc(role2 || 'Designer')}</div></div></div></section>
<div class="mq"><div>${sk + sk}</div></div>
<section id="about"><div class="w"><div class="sh rv"><span>02</span><h2>About Me</h2></div><div class="about rv"><div class="card"><div class="kv"><div><span>Name</span>${esc(D.name)}</div><div><span>Degree</span>${esc(D.edu.degree)}</div><div><span>Location</span>${esc(D.loc)}</div><div><span>Email</span>${esc(D.email)}</div></div></div><div>${lines(D.about).map(p => `<p>${esc(p)}</p>`).join('')}</div></div></div></section>
<section id="education" style="background:var(--bg2)"><div class="w"><div class="sh rv"><span>03</span><h2>Education &amp; Qualifications</h2></div>
<div class="card rv"><span class="num">${esc(D.edu.period)}</span><h3>${esc(D.edu.degree)}</h3><p class="mu">${esc(D.edu.college)}</p></div>
<h4>Semester Certificates</h4><div class="g3">${D.sems.map((s, i) => `<div class="card rv">${isImg('sem' + i) ? `<div class="th"><img src="${F['sem' + i].url}" alt=""></div>` : ''}<h3 style="font-size:18px">${esc(s)}</h3>${fb('sem' + i)}</div>`).join('')}</div>
<h4>School Qualifications</h4><div class="g2">${D.school.map(s => `<div class="card rv"><h3>${esc(s.k)}</h3><div class="kv"><div><span>School</span>${esc(s.name || '—')}</div><div><span>Year of Passing</span>${esc(s.year || '—')}</div><div><span>Total Marks</span>${esc(s.total || '—')}</div><div><span>Obtained Marks</span>${esc(s.got || '—')}</div><div><span>Percentage</span>${pct(s)}</div></div><p style="margin-top:12px">${fb(s.id)}</p></div>`).join('')}</div>
<h4>Sports Achievements</h4><div class="card rv"><span class="num">${esc(D.sports.year || '—')}</span><h3>${esc(D.sports.title)}</h3><p class="mu" style="margin-bottom:8px">${esc(D.sports.details || 'Achievement details coming soon.')}</p>${fb('sport')}</div></div></section>
<section id="skills"><div class="w"><div class="sh rv"><span>04</span><h2>Technical Skills</h2></div><div class="tags rv">${items(D.techSkills)}</div><h4>Professional Skills</h4><div class="tags rv">${items(D.proSkills)}</div></div></section>
<section id="projects" style="background:var(--bg2)"><div class="w"><div class="sh rv"><span>05</span><h2>Python Full Stack Projects</h2></div><div class="g3">${D.projects.map((p, i) => `<article class="card pc rv"><div class="th">${F['pr' + p.id] && isImg('pr' + p.id) ? `<img src="${F['pr' + p.id].url}" alt="${esc(p.t)} screenshot">` : ''}<b>${esc(p.t[0])}</b></div><span class="num">${ph(i + 1)}</span><h3>${esc(p.t)}</h3><small>${esc(p.s)}</small><p>${esc(p.d)}</p><div class="tags" style="gap:6px;margin-bottom:16px">${p.tech.map(t => `<span style="padding:3px 11px;font-size:12px">${esc(t)}</span>`).join('')}</div><a class="bt p" href="${esc(p.u)}" target="_blank" rel="noopener">Live Demo ↗</a></article>`).join('')}</div></div></section>
<section id="internship"><div class="w"><div class="sh rv"><span>06</span><h2>Internship Experience</h2></div><div class="tl rv"><span class="num">${esc(D.intern.dur)}</span><h3>${esc(D.intern.role)} — ${esc(D.intern.org)}</h3><ul>${D.intern.pts.map(p => `<li>${esc(p)}</li>`).join('')}</ul><p style="margin-top:10px">${fb('ic')}</p></div></div></section>
<section id="certifications" style="background:var(--bg2)"><div class="w"><div class="sh rv"><span>07</span><h2>Certifications</h2></div><div class="g3">${D.certs.map(c => `<div class="card rv"><div class="th">${isImg('c' + c.id) ? `<img src="${F['c' + c.id].url}" alt="">` : '<b>🏅</b>'}</div><h3 style="font-size:18px;margin-bottom:10px">${esc(c.t)}</h3>${fb('c' + c.id, 'View Certificate', 'Download Certificate')}</div>`).join('')}</div></div></section>
<section id="graphic-design"><div class="w"><div class="sh rv"><span>08</span><h2>Graphic Design Projects</h2></div><p class="mu rv" style="margin:-24px 0 32px">Creative Designs &amp; Visual Portfolio</p><div class="g3">${D.designs.map(d => `<div class="card rv"><div class="th" style="aspect-ratio:4/3">${isImg('g' + d.id) ? `<img src="${F['g' + d.id].url}" alt="${esc(d.t)}">` : '<b>✦</b>'}</div><h3 style="font-size:18px">${esc(d.t)}</h3><p class="mu" style="margin-bottom:8px;font-size:14px">${esc(d.d)}</p>${F['g' + d.id] ? fb('g' + d.id, 'View Design', 'Download Design') : ''}</div>`).join('')}</div></div></section>
<section id="experience" style="background:var(--bg2)"><div class="w"><div class="sh rv"><span>09</span><h2>Practical Experience</h2></div><div class="tags rv">${items(D.practical)}</div><h4>Languages</h4><div class="tags rv">${items(D.langs)}</div></div></section>
<section id="contact"><div class="w"><div class="sh rv"><span>10</span><h2>Let's Connect</h2></div><div class="cf rv"><div><h3>${esc(D.name)}</h3><p class="mu" style="margin-bottom:18px">${esc(D.title)}</p>
<a class="r" href="tel:${esc(D.phone.replace(/\s/g, ''))}"><span>Call Me</span>${esc(D.phone)}</a><a class="r" href="mailto:${esc(D.email)}"><span>Email Me</span>${esc(D.email)}</a><a class="r"><span>Location</span>${esc(D.loc)}</a>
<a class="r" href="${esc(D.github)}" target="_blank" rel="noopener"><span>GitHub</span>${esc(D.github.split('/').pop())}</a><a class="r" href="${esc(D.linkedin)}" target="_blank" rel="noopener"><span>LinkedIn</span>${esc(D.linkedin.split('/').pop())}</a></div>
<form class="fm" id="cf"><input name="n" placeholder="Your name" required><input name="e" type="email" placeholder="Your email" required><textarea name="m" rows="6" placeholder="Your message" required></textarea><button class="bt p" style="justify-content:center">Send Message →</button></form></div></div></section>
</main>
<footer><div class="w"><b>${esc(D.name)}</b><p>${esc(D.title)}</p><p style="margin-top:10px">${esc(D.footer)} · <a href="#admin" id="al">Admin</a></p></div></footer>`;
            wire();
        }
        function wire() {
            const io = new IntersectionObserver(es => es.forEach(e => { if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); $$('[data-n]', e.target).forEach(c => { const n = +c.dataset.n; let i = 0; const t = setInterval(() => { c.textContent = ++i; if (i >= n) clearInterval(t) }, 60) }) } }), { threshold: .12 });
            $$('.rv').forEach(e => io.observe(e));
            const links = $$('#nv a'), so = new IntersectionObserver(es => es.forEach(e => { if (e.isIntersecting) links.forEach(a => a.classList.toggle('on', a.hash === '#' + e.target.id)) }), { rootMargin: '-45% 0px -50%' });
            $$('section[id]').forEach(s => so.observe(s));
            links.forEach(a => a.onclick = () => $('#nv').classList.remove('open'));
            $('#mb').onclick = () => $('#nv').classList.toggle('open');
            $('#th').onclick = () => { D.theme = D.theme === 'dark' ? 'light' : 'dark'; document.documentElement.dataset.theme = D.theme; try { localStorage.setItem('sk_d', JSON.stringify(D)) } catch (e) { } };
            const rs = $('#rs'); if (rs) rs.onclick = () => toast('Resume will be available soon');
            $('#cf').onsubmit = e => { e.preventDefault(); const f = e.target; location.href = `mailto:${D.email}?subject=${encodeURIComponent('Portfolio enquiry from ' + f.n.value)}&body=${encodeURIComponent(f.m.value + '\n\n' + f.n.value + ' (' + f.e.value + ')')}` };
            $('#al').onclick = e => { e.preventDefault(); openAdmin() };
            const roles = D.title.split('|').map(s => s.trim()).concat(['Responsive Web Developer']); let ri = 0, ci = 0, dir = 1; const ty = $('#ty');
            clearInterval(wire.t); wire.t = setInterval(() => { const r = roles[ri % roles.length]; ci += dir; ty.textContent = r.slice(0, ci); if (ci >= r.length + 8) dir = -1; if (ci <= 0) { dir = 1; ri++ } }, 90);
        }
        (async () => { await loadFiles(); site() })();
    </script>
    <script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2.45.4/dist/umd/supabase.min.js"></script>
    <script>
        /* ===== SUPABASE CONFIG =====
           The publishable (anon) key is public by design; Row Level Security protects all data.
           NEVER paste a service_role / secret key here. */
        const SB_URL = 'https://bsjadicnflbzvmblqzwg.supabase.co';
        const SB_KEY = ''; // Filled automatically at build time from SUPABASE_PUBLISHABLE_KEY, or paste your PUBLISHABLE key here for local use
        const HASH0 = location.hash; // captured before Supabase consumes invite/reset links
        if (/service_role|sb_secret_/.test(SB_KEY)) throw new Error('Secret keys must never be used in the browser.');
        const SB = (SB_KEY && window.supabase) ? supabase.createClient(SB_URL, SB_KEY, { auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: true } }) : null;
        window.openAdmin = () => toast(SB_KEY ? 'Supabase library failed to load. Check your connection.' : 'Admin is disabled: paste your Supabase publishable key into SB_KEY in index.html.', 'e');
    </script>
    <script>
        /* ===== PUBLIC SITE <-> SUPABASE (logo, photo, socials, files, items, WhatsApp contact form) ===== */
/* Public site: loads Supabase data and applies it after every render of the existing site(). */
(() => {
  const C = { url: SB_URL, key: SB_KEY };
  const orig = window.site; if (!C.url || !C.key || !window.supabase || typeof orig !== 'function') return;
  const sb = SB;
  const pub = p => sb.storage.from('site-assets').getPublicUrl(p).data.publicUrl;
  const ICON = { github: '🐙', linkedin: '💼', whatsapp: '💬', facebook: '📘', instagram: '📸', youtube: '▶️', x: '✖️' };
  const fmt = d => '+' + d.slice(0, 2) + ' ' + d.slice(2, 7) + ' ' + d.slice(7);
  let X = null;
  const mk = (t, a = {}, kids = []) => { const e = document.createElement(t); for (const k in a) k === 'text' ? e.textContent = a[k] : e.setAttribute(k, a[k]); kids.forEach(c => e.append(c)); return e };
  async function load() {
    try {
      const [s, p, l, f, it] = await Promise.all([
        sb.from('site_settings').select('*').eq('id', 1).maybeSingle(),
        sb.from('profile_photos').select('path,alt').eq('is_primary', true).maybeSingle(),
        sb.from('social_links').select('*').eq('enabled', true).order('sort_order'),
        sb.from('file_slots').select('slot_key,path,file_name,mime_type').eq('bucket', 'site-assets'),
        sb.from('portfolio_items').select('*').order('sort_order')]);
      X = { s: s.data, p: p.data, l: l.data || [], f: f.data || [], it: it.error ? [] : (it.data || []) };
    } catch (e) { X = { s: null, p: null, l: [], f: [], it: [] } }
  }
  window.site = function () {
    if (!X) return;                                   // wait until data is loaded, then render once
    X.f.forEach(r => { F[r.slot_key] = { name: r.file_name, type: r.mime_type, url: pub(r.path) } });
    if (X.p) F.photo = { name: 'photo', type: 'image/jpeg', url: pub(X.p.path) };
    if (X.s) { D.siteTitle = X.s.site_title; if (!localStorage.getItem('sk_d')) D.theme = X.s.theme }
    if (X.it.length) {                                // projects / certificates / internship / experience from Supabase
      const by = k => X.it.filter(r => r.kind === k);
      D.projects = by('project').map(r => {
        if (r.image_path) F['pr' + r.id] = { name: 'img', type: 'image/jpeg', url: pub(r.image_path) };
        return { id: r.id, t: r.title, s: r.subtitle || '', d: r.description || '', u: r.url || '#', tech: r.tags || [] };
      });
      D.certs = by('certificate').map(r => {
        if (r.file_path) F['c' + r.id] = { name: r.file_name || 'certificate', type: r.file_mime || 'application/pdf', url: pub(r.file_path) };
        return { id: r.id, t: r.title };
      });
      D.practical = by('experience').map(r => r.title);
      const i = by('internship')[0];
      if (i) D.intern = { role: i.title, org: i.subtitle || '', dur: i.date_text || '', pts: String(i.description || '').split('\n').filter(Boolean) };
    }
    orig(); enhance();
  };
  function frame(img, f) { if (f && f !== 'none') img.className = 'lf-' + f }
  function enhance() {
    const s = X.s || {};
    if (s.logo_path) { const lg = document.querySelector('.logo'); if (lg) { const i = mk('img', { src: pub(s.logo_path), alt: 'Logo' }); i.style.height = s.logo_height + 'px'; i.style.width = 'auto'; frame(i, s.logo_frame); lg.replaceChildren(i) } }
    if (s.ns_logo_path) {
      const i = mk('img', { src: pub(s.ns_logo_path), alt: 'NS logo' }); i.style.height = s.ns_logo_size + 'px'; i.style.width = 'auto'; i.style.margin = '0 auto 10px'; frame(i, s.ns_logo_frame);
      const fb = document.querySelector('footer .w'); if (fb) fb.prepend(i);
      const hs = document.querySelector('.ph span'); if (hs && !X.p) { const j = i.cloneNode(); j.style.height = 'auto'; j.style.maxWidth = '60%'; hs.replaceWith(j) }
    }
    const left = document.querySelector('.cf > div');
    if (left && X.l.length) {
      const box = mk('div', { class: 'soc' });
      X.l.forEach(r => { const a = mk('a', { href: r.url, target: '_blank', rel: 'noopener noreferrer' });
        a.append(r.icon_path ? mk('img', { src: pub(r.icon_path), alt: '' }) : mk('span', { text: ICON[r.icon_key] || '🔗' }), mk('span', { text: r.platform })); box.append(a) });
      left.append(box);
    }
    contact(s);
  }
  function contact(s) {
    const old = document.getElementById('cf'); if (!old) return;
    const form = mk('form', { class: 'fm', id: 'cf', novalidate: '' });
    const fld = (n, ph, t = 'text', max = 254) => mk('input', { name: n, placeholder: ph, type: t, maxlength: max, required: '', autocomplete: n === 'name' ? 'name' : n === 'email' ? 'email' : n === 'phone' ? 'tel' : 'off' });
    const msg = mk('textarea', { name: 'message', rows: '5', placeholder: 'Your message', maxlength: '2000', required: '' });
    const err = mk('div', { class: 'err', role: 'alert' });
    const btn = mk('button', { class: 'bt p', type: 'submit', text: 'Send Message →' }); btn.style.justifyContent = 'center';
    const wa = mk('div', { class: 'wa' }); wa.hidden = true;
    form.append(fld('name', 'Your name', 'text', 100), mk('div', { class: 'row2' }, [fld('email', 'Email address', 'email'), fld('phone', 'Phone number', 'tel', 20)]), msg, err, btn, wa);
    old.replaceWith(form);
    form.onsubmit = e => {
      e.preventDefault(); err.textContent = ''; wa.hidden = true;
      const v = { name: form.name.value.trim(), email: form.email.value.trim(), phone: form.phone.value.trim(), message: msg.value.trim() };
      if (v.name.length < 2) return err.textContent = 'Please enter your name.';
      if (!/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(v.email)) return err.textContent = 'Please enter a valid email address.';
      if (!/^[0-9+()\-\s]{7,20}$/.test(v.phone)) return err.textContent = 'Please enter a valid phone number.';
      if (v.message.length < 5) return err.textContent = 'Message must be at least 5 characters.';
      const text = `Hello Sakthivel, I am ${v.name} (${v.email}, ${v.phone}).\n\n${v.message}`;
      const nums = [['primary', s.whatsapp_primary || '919865167038'], ['secondary', s.whatsapp_secondary || '918072287578']];
      wa.replaceChildren(mk('p', { text: 'Choose a WhatsApp contact. WhatsApp will open with your message ready. It is only sent when you press Send there.' }));
      nums.forEach(([k, n]) => {
        const a = mk('a', { class: 'bt p', href: 'https://wa.me/' + n + '?text=' + encodeURIComponent(text), target: '_blank', rel: 'noopener noreferrer', text: 'WhatsApp ' + fmt(n) });
        a.addEventListener('click', async () => {      // link opens synchronously (popup-safe); the copy is saved in the background
          const { error } = await sb.rpc('submit_contact', { p_name: v.name, p_email: v.email, p_phone: v.phone, p_message: v.message, p_target: k });
          const note = mk('p', { text: error ? (error.message.includes('rate_limited') ? 'Too many messages from your network. Please try again later.' : 'We could not save a copy, but you can still send it on WhatsApp.') : 'A copy was saved. Your WhatsApp message is not delivered until you press Send in WhatsApp.' });
          wa.querySelector('.n')?.remove(); note.className = 'n'; wa.append(note);
        }, { once: true }); wa.append(a);
      });
      wa.hidden = false;
    };
  }
  load().then(() => window.site());
})();

    </script>
    <script>
        /* ===== ADMIN: login, first-time password, reset, dashboard ===== */
/* Admin app: Supabase Auth + RLS. No secrets here; all authority is enforced server-side. */
(() => {
  const C = { url: SB_URL, key: SB_KEY }, root = document.getElementById('ar');
  const $ = (s, r = document) => r.querySelector(s);
  const mk = (t, a = {}, kids = []) => { const e = document.createElement(t); for (const k in a) k === 'text' ? e.textContent = a[k] : e.setAttribute(k, a[k]); kids.forEach(c => e.append(c)); return e };
  const toast = (m, bad) => { const t = $('#toast'); t.textContent = m; t.className = 'show' + (bad ? ' err' : ''); clearTimeout(toast.t); toast.t = setTimeout(() => t.className = '', 3200) };
  if (!C.url || !C.key || !window.supabase) { root.replaceChildren(mk('p', { class: 'a-box a-err', text: 'Configuration missing: set SUPABASE_ANON_KEY in Vercel and redeploy.' })); return }
  let linkType = (HASH0.match(/type=(\w+)/) || [])[1], linkErr = decodeURIComponent((HASH0.match(/error_description=([^&]+)/) || [])[1] || '').replace(/\+/g, ' ');
  const sb = SB;
  const MIN = 10, IMG = ['image/png', 'image/jpeg', 'image/webp'], LOGO = [...IMG, 'image/svg+xml'], DOC = [...IMG, 'application/pdf'];
  const EXT = { 'image/png': 'png', 'image/jpeg': 'jpg', 'image/webp': 'webp', 'image/svg+xml': 'svg', 'application/pdf': 'pdf' };
  const pub = p => sb.storage.from('site-assets').getPublicUrl(p).data.publicUrl;
  const log = a => sb.from('activity_log').insert({ action: a });
  const rmf = (b, p) => p ? sb.storage.from(b).remove([p]) : null;
  async function up(bucket, dir, file, allow) {
    if (!allow.includes(file.type)) throw new Error('Allowed types: ' + allow.map(t => EXT[t]).join(', '));
    if (file.size > 8388608) throw new Error('File must be under 8 MB');
    const p = `${dir}/${Date.now()}-${crypto.randomUUID().slice(0, 8)}.${EXT[file.type]}`;
    const { error } = await sb.storage.from(bucket).upload(p, file, { contentType: file.type, cacheControl: '3600', upsert: false });
    if (error) throw error; return p;
  }
  const picker = (accept, cb) => { const i = mk('input', { type: 'file', accept }); i.onchange = async () => { if (i.files[0]) { try { await cb(i.files[0]) } catch (e) { toast(e.message || 'Failed', 1) } } }; i.click() };
  const lbl = (text, el) => mk('label', { class: 'a-in' }, [document.createTextNode(text), el]);
  const inp = (v = '', a = {}) => { const i = mk('input', a); i.value = v; return i };
  const btn = (t, cls, fn) => { const b = mk('button', { type: 'button', class: cls || '', text: t }); b.onclick = fn; return b };
  const pvImg = (src, frame, h) => { const i = mk('img', { src, alt: '' }); if (h) i.style.height = h + 'px'; if (frame && frame !== 'none') i.className = 'lf-' + frame; return mk('div', { class: 'pv' }, [i]) };
  const box = (title, kids) => mk('div', { class: 'blk' }, [mk('h3', { text: title }), ...kids]);

  /* ---------- auth views ---------- */
  function authView(title, sub, fields, actions, msg) {
    const err = mk('p', { class: 'a-err', role: 'alert', text: msg || '' });
    root.replaceChildren(mk('form', { class: 'a-box', novalidate: '' }, [mk('h3', { text: title }), mk('p', { class: 'mu', text: sub, style: 'font-size:14px' }), ...fields, err, ...actions]));
    return { form: $('form', root), err };
  }
  async function loginView(msg) {
    const u = inp('', { placeholder: 'Username', autocomplete: 'username', required: '' }), p = inp('', { type: 'password', placeholder: 'Password', autocomplete: 'current-password', required: '' });
    const go = mk('button', { class: 'bt p', style: 'justify-content:center', text: 'Login' });
    const fg = btn('Forgot password?', 'bt', () => forgotView()); fg.style.justifyContent = 'center';
    const bk = btn('← Back to site', 'bt', () => closeAdmin()); bk.style.justifyContent = 'center';
    const { form, err } = authView('Admin Login', 'Portfolio owner access only.', [u, p], [go, fg, bk], msg || linkErr);
    form.onsubmit = async e => {
      e.preventDefault(); err.textContent = ''; go.disabled = true;
      try {
        const { data: email } = await sb.rpc('resolve_login', { p_username: u.value });
        const { error } = await sb.auth.signInWithPassword({ email: email || 'nobody@invalid.example', password: p.value });
        if (error || !email) throw new Error('Incorrect username or password.');
        await enter();
      } catch (x) { err.textContent = x.message; go.disabled = false }
    };
  }
  function forgotView() {
    const u = inp('', { placeholder: 'Username', required: '' }), go = mk('button', { class: 'bt p', style: 'justify-content:center', text: 'Send reset link' });
    const back = btn('Back', 'bt', () => loginView()); back.style.justifyContent = 'center';
    const { form, err } = authView('Reset password', 'A reset link will be emailed to the address on the account.', [u], [go, back]);
    form.onsubmit = async e => {
      e.preventDefault(); go.disabled = true;
      const { data: email } = await sb.rpc('resolve_login', { p_username: u.value });
      if (email) await sb.auth.resetPasswordForEmail(email, { redirectTo: location.origin + '/' });
      err.className = 'a-ok'; err.textContent = 'If that username exists, a reset link has been sent. Check your inbox.'; setTimeout(() => go.disabled = false, 30000);
    };
  }
  function setPwView(first) {
    const a = inp('', { type: 'password', placeholder: `New password (min ${MIN} characters)`, autocomplete: 'new-password' }), b = inp('', { type: 'password', placeholder: 'Confirm password', autocomplete: 'new-password' });
    const go = mk('button', { class: 'bt p', style: 'justify-content:center', text: 'Save password' });
    const { form, err } = authView(first ? 'Set your password' : 'Choose a new password', 'Use a long, unique password.', [a, b], [go]);
    form.onsubmit = async e => {
      e.preventDefault(); err.textContent = '';
      if (a.value.length < MIN) return err.textContent = `Password must be at least ${MIN} characters.`;
      if (a.value !== b.value) return err.textContent = 'Passwords do not match.';
      go.disabled = true; const { error } = await sb.auth.updateUser({ password: a.value });
      if (error) { err.textContent = error.message; go.disabled = false; return }
      history.replaceState(null, '', location.pathname); linkType = undefined; toast('Password saved'); await enter();
    };
  }

  /* ---------- dashboard ---------- */
  const TABS = [['ov', 'Overview'], ['pj', 'Projects'], ['ce', 'Certificates'], ['it', 'Internship'], ['ex', 'Experience'], ['st', 'Website Settings'], ['lg', 'Logo & NS Branding'], ['ph', 'Profile Photos'], ['fl', 'Files & Documents'], ['ms', 'Contact Messages'], ['so', 'Social Media'], ['se', 'Security & Account']];
  let tab = 'ov', ME = null;
  async function enter() {
    const { data: { session } } = await sb.auth.getSession(); if (!session) return loginView();
    const { data } = await sb.from('admin_profile').select('*').maybeSingle();
    if (!data) { await sb.auth.signOut(); return loginView('This account is not authorised.') }
    ME = { ...data, email: session.user.email }; shell();
  }
  function shell() {
    const side = mk('aside', { id: 'sd' }, [mk('b', { text: 'Admin Panel' }), ...TABS.map(([k, v]) => { const b = btn(v, k === tab ? 'on' : '', () => { tab = k; side.classList.remove('open'); shell() }); return b }),
      btn('← View website', '', () => closeAdmin()), btn('Logout', '', async () => { await sb.auth.signOut(); ME = null; loginView() })]);
    side.lastChild.style.color = '#e5484d';
    const mn = mk('main', { id: 'mn' }), mt = btn('☰', '', () => side.classList.toggle('open')); mt.id = 'mt'; mt.setAttribute('aria-label', 'Menu');
    root.replaceChildren(mk('div', { id: 'dash' }, [side, mn]), mt);
    mn.append(mk('h2', { text: TABS.find(t => t[0] === tab)[1] })); V[tab](mn).catch(e => mn.append(mk('p', { class: 'a-err', text: e.message })));
  }
  const refresh = () => shell();
  const upd = async (table, vals, match) => { const { error } = await sb.from(table).update(vals).match(match); if (error) throw error };
  const settings = async () => (await sb.from('site_settings').select('*').eq('id', 1).single()).data;
  const V = {
    async ov(m) {
      const cnt = async (t, f) => { let q = sb.from(t).select('*', { count: 'exact', head: true }); if (f) q = f(q); return (await q).count ?? 0 };
      const [un, all, soc, ph, fl] = await Promise.all([cnt('contact_messages', q => q.eq('is_read', false)), cnt('contact_messages'), cnt('social_links', q => q.eq('enabled', true)), cnt('profile_photos'), cnt('file_slots')]);
      m.append(mk('div', { class: 'stat' }, [['Unread messages', un], ['Total messages', all], ['Active social links', soc], ['Profile photos', ph], ['Uploaded files', fl]].map(([l, n]) => mk('div', { class: 'card' }, [mk('b', { text: n }), document.createTextNode(l)]))));
      const { data } = await sb.from('activity_log').select('*').order('id', { ascending: false }).limit(10);
      m.append(box('Recent activity', (data || []).length ? data.map(r => mk('p', { class: 'mu', style: 'font-size:14px', text: new Date(r.created_at).toLocaleString() + ' — ' + r.action })) : [mk('p', { text: 'No activity yet.' })]));
    },
    async st(m) {
      const s = await settings(), t = inp(s.site_title, { maxlength: 120 }), th = mk('select', {}, ['dark', 'light'].map(v => mk('option', { value: v, text: v }))); th.value = s.theme;
      const a = inp(s.whatsapp_primary, { inputmode: 'numeric', maxlength: 15 }), b = inp(s.whatsapp_secondary, { inputmode: 'numeric', maxlength: 15 });
      m.append(box('General', [lbl('Website title', t), lbl('Default theme', th), lbl('Primary WhatsApp (country code + number, digits only)', a), lbl('Secondary WhatsApp', b),
        mk('div', { class: 'rowb' }, [btn('Save settings', 'p', async () => {
          const d = x => x.value.replace(/\D/g, ''); if (!/^\d{8,15}$/.test(d(a)) || !/^\d{8,15}$/.test(d(b))) return toast('WhatsApp numbers must be 8–15 digits', 1);
          if (!t.value.trim()) return toast('Title is required', 1);
          try { await upd('site_settings', { site_title: t.value.trim(), theme: th.value, whatsapp_primary: d(a), whatsapp_secondary: d(b) }, { id: 1 }); await log('Updated website settings'); toast('Saved') } catch (e) { toast(e.message, 1) }
        })])]));
    },
    async lg(m) {
      const s = await settings();
      for (const [k, name, size, lo, hi] of [['logo', 'Header logo', 'logo_height', 20, 120], ['ns_logo', 'NS branding logo (homepage & footer)', 'ns_logo_size', 24, 400]]) {
        const path = s[k + '_path'], sz = inp(s[size], { type: 'range', min: lo, max: hi }), fr = mk('select', {}, ['none', 'rounded', 'circle', 'square'].map(v => mk('option', { value: v, text: v }))); fr.value = s[k + '_frame'];
        const pv = path ? pvImg(pub(path), fr.value, +sz.value) : mk('div', { class: 'pv', text: 'No logo uploaded' }); const img = $('img', pv);
        sz.oninput = () => img && (img.style.height = sz.value + 'px'); fr.onchange = () => img && (img.className = fr.value === 'none' ? '' : 'lf-' + fr.value);
        m.append(box(name, [pv, lbl('Size (px height)', sz), lbl('Frame', fr), mk('div', { class: 'rowb' }, [
          btn(path ? 'Replace' : 'Upload', 'p', () => picker('.png,.jpg,.jpeg,.webp,.svg', async f => { const np = await up('site-assets', k, f, LOGO); try { await upd('site_settings', { [k + '_path']: np }, { id: 1 }) } catch (e) { await rmf('site-assets', np); throw e } await rmf('site-assets', path); await log('Changed ' + name); toast('Logo updated'); refresh() })),
          btn('Save size & frame', '', async () => { try { await upd('site_settings', { [size]: +sz.value, [k + '_frame']: fr.value }, { id: 1 }); toast('Saved') } catch (e) { toast(e.message, 1) } }),
          path ? btn('Delete', 'd', async () => { if (!confirm('Delete this logo?')) return; try { await upd('site_settings', { [k + '_path']: null }, { id: 1 }); await rmf('site-assets', path); await log('Deleted ' + name); refresh() } catch (e) { toast(e.message, 1) } }) : ''].filter(Boolean))]));
      }
      m.append(mk('p', { class: 'mu', style: 'font-size:13px', text: 'PNG, JPG, WebP or SVG, max 8 MB. SVGs are shown through <img> only, so embedded scripts never run.' }));
    },
    async ph(m) {
      const { data } = await sb.from('profile_photos').select('*').order('sort_order').order('created_at'), list = data || [];
      m.append(mk('div', { class: 'rowb' }, [btn('+ Upload photo', 'p', () => picker('.png,.jpg,.jpeg,.webp', async f => { const p = await up('site-assets', 'photos', f, IMG); const { error } = await sb.from('profile_photos').insert({ path: p, is_primary: !list.length, sort_order: list.length }); if (error) { await rmf('site-assets', p); throw error } await log('Uploaded profile photo'); refresh() }))]));
      m.append(mk('div', { class: 'ph-g', style: 'margin-top:14px' }, list.map(r => mk('div', { class: 'blk' }, [mk('img', { src: pub(r.path), alt: r.alt || 'Profile photo' }), r.is_primary ? mk('span', { class: 'tg', text: 'Primary' }) : '',
        mk('div', { class: 'rowb' }, [r.is_primary ? '' : btn('Make primary', '', async () => { const { error } = await sb.rpc('set_primary_photo', { p_id: r.id }); error ? toast(error.message, 1) : (await log('Changed primary photo'), refresh()) }),
          btn('Replace', '', () => picker('.png,.jpg,.jpeg,.webp', async f => { const p = await up('site-assets', 'photos', f, IMG); try { await upd('profile_photos', { path: p }, { id: r.id }) } catch (e) { await rmf('site-assets', p); throw e } await rmf('site-assets', r.path); refresh() })),
          btn('Delete', 'd', async () => { if (!confirm('Delete this photo?')) return; const { error } = await sb.from('profile_photos').delete().eq('id', r.id); if (error) return toast(error.message, 1); await rmf('site-assets', r.path); if (r.is_primary) { const n = list.find(x => x.id !== r.id); if (n) await sb.rpc('set_primary_photo', { p_id: n.id }) } refresh() })].filter(Boolean))]))));
      if (!list.length) m.append(mk('p', { class: 'mu', text: 'No photos yet. The first upload becomes the primary photo.' }));
    },
    async fl(m) {
      const SEM = ['First', 'Second', 'Third', 'Fourth', 'Fifth', 'Sixth'].map((n, i) => ['sem' + i, n + ' Semester certificate', 'site-assets']);
      const SLOTS = [['resume', 'Resume (PDF)', 'site-assets'], ...SEM, ['sem6', 'Degree Qualification Certificate', 'site-assets'], ['s10', '10th mark sheet', 'site-assets'], ['s12', '12th mark sheet', 'site-assets'], ['sport', 'Sports certificate', 'site-assets'], ['ic', 'Internship certificate', 'site-assets'],
        ...[['aadhaar_front', 'Aadhaar – Front'], ['aadhaar_back', 'Aadhaar – Back'], ['signature', 'Personal signature'], ['pan', 'PAN card'], ['income', 'Income certificate'], ['nativity', 'Nativity certificate'], ['caste', 'Caste certificate'], ['community', 'Community certificate'], ['obc', 'OBC certificate']].map(a => [...a, 'private-docs'])];
      const { data } = await sb.from('file_slots').select('*'), by = Object.fromEntries((data || []).map(r => [r.slot_key, r]));
      m.append(mk('p', { class: 'mu', style: 'margin-bottom:14px', text: '🔒 Items marked Private are stored in a private bucket, never shown publicly, and opened only through a 60-second signed link. Public items appear on the portfolio automatically.' }));
      for (const [key, name, bucket] of SLOTS) {
        const r = by[key], priv = bucket === 'private-docs';
        m.append(mk('div', { class: 'blk' }, [mk('b', { text: name + (priv ? '  🔒 Private' : '  🌐 Public') }), mk('p', { class: 'mu', style: 'font-size:13px', text: r ? r.file_name : 'Not uploaded' }),
          mk('div', { class: 'rowb' }, [btn(r ? 'Replace' : 'Upload', 'p', () => picker('.pdf,.png,.jpg,.jpeg', async f => {
            const p = await up(bucket, key, f, DOC);
            const { error } = await sb.from('file_slots').upsert({ slot_key: key, bucket, path: p, file_name: f.name.slice(0, 120), mime_type: f.type, size_bytes: f.size }, { onConflict: 'slot_key' });
            if (error) { await rmf(bucket, p); throw error } if (r) await rmf(r.bucket, r.path); await log('Uploaded ' + name); refresh() })),
          r ? btn('View', '', async () => { const w = open('', '_blank'); const { data: d, error } = await sb.storage.from(r.bucket).createSignedUrl(r.path, 60); if (error) { w && w.close(); return toast(error.message, 1) } if (w) { w.opener = null; w.location = d.signedUrl } }) : '',
          r ? btn('Delete', 'd', async () => { if (!confirm('Delete ' + name + '?')) return; const { error } = await sb.from('file_slots').delete().eq('slot_key', key); if (error) return toast(error.message, 1); await rmf(r.bucket, r.path); refresh() }) : ''].filter(Boolean))]));
      }
    },
    async ms(m) {
      const { data } = await sb.from('contact_messages').select('*').order('created_at', { ascending: false }).limit(200);
      if (!(data || []).length) return m.append(mk('p', { class: 'mu', text: 'No messages yet.' }));
      data.forEach(r => m.append(mk('div', { class: 'blk msg' + (r.is_read ? '' : ' un') }, [
        mk('b', { text: r.name }), document.createTextNode('  '), r.is_read ? '' : mk('span', { class: 'tg', text: 'Unread' }),
        mk('p', { class: 'mu', text: new Date(r.created_at).toLocaleString() }),
        mk('p', {}, [mk('a', { href: 'mailto:' + r.email, text: r.email, style: 'color:var(--bl)' }), document.createTextNode(' · '), mk('a', { href: 'tel:' + r.phone.replace(/[^\d+]/g, ''), text: r.phone, style: 'color:var(--bl)' })]),
        mk('p', { text: r.message }),
        mk('div', { class: 'rowb' }, [btn(r.is_read ? 'Mark unread' : 'Mark read', '', async () => { try { await upd('contact_messages', { is_read: !r.is_read }, { id: r.id }); refresh() } catch (e) { toast(e.message, 1) } }),
          btn('Delete', 'd', async () => { if (!confirm('Delete this message?')) return; const { error } = await sb.from('contact_messages').delete().eq('id', r.id); error ? toast(error.message, 1) : refresh() })])])));
    },
    async so(m) {
      const { data } = await sb.from('social_links').select('*').order('sort_order'), list = data || [], KEYS = ['github', 'linkedin', 'whatsapp', 'facebook', 'instagram', 'youtube', 'x', 'other'];
      m.append(mk('div', { class: 'rowb' }, [btn('+ Add platform', 'p', async () => { const { error } = await sb.from('social_links').insert({ platform: 'New platform', url: '', icon_key: 'other', enabled: false, sort_order: list.length + 1 }); error ? toast(error.message, 1) : refresh() })]));
      list.forEach((r, i) => {
        const n = inp(r.platform, { maxlength: 40 }), u = inp(r.url, { type: 'url', placeholder: 'https://…' }), ic = mk('select', {}, KEYS.map(v => mk('option', { value: v, text: v }))); ic.value = r.icon_key || 'other';
        const en = mk('input', { type: 'checkbox' }); en.checked = r.enabled; const swap = async j => { const o = list[j]; if (!o) return; await upd('social_links', { sort_order: o.sort_order }, { id: r.id }); await upd('social_links', { sort_order: r.sort_order }, { id: o.id }); refresh() };
        m.append(mk('div', { class: 'blk' }, [lbl('Platform name', n), lbl('Profile URL (https://, mailto: or tel:)', u), lbl('Built-in icon', ic), r.icon_path ? pvImg(pub(r.icon_path)) : '',
          mk('label', { class: 'a-in' }, [en, document.createTextNode(' Show on public site')]),
          mk('div', { class: 'rowb' }, [btn('Save', 'p', async () => {
            if (u.value && !/^(https?:\/\/|mailto:|tel:)/i.test(u.value)) return toast('URL must start with https://, mailto: or tel:', 1); if (en.checked && !u.value) return toast('Add a URL before enabling', 1);
            try { await upd('social_links', { platform: n.value.trim() || 'Link', url: u.value.trim(), icon_key: ic.value, enabled: en.checked }, { id: r.id }); await log('Updated ' + n.value); toast('Saved') } catch (e) { toast(e.message, 1) } }),
            btn('Upload icon', '', () => picker('.png,.jpg,.jpeg,.webp,.svg', async f => { const p = await up('site-assets', 'icons', f, LOGO); try { await upd('social_links', { icon_path: p }, { id: r.id }) } catch (e) { await rmf('site-assets', p); throw e } await rmf('site-assets', r.icon_path); refresh() })),
            btn('↑', '', () => swap(i - 1)), btn('↓', '', () => swap(i + 1)),
            btn('Delete', 'd', async () => { if (!confirm('Delete this platform?')) return; const { error } = await sb.from('social_links').delete().eq('id', r.id); if (error) return toast(error.message, 1); await rmf('site-assets', r.icon_path); refresh() })])]));
      });
    },
    async se(m) {
      const cur = inp('', { type: 'password', autocomplete: 'current-password' }), nu = inp(ME.username, { maxlength: 32 }), n1 = inp('', { type: 'password', autocomplete: 'new-password' }), n2 = inp('', { type: 'password', autocomplete: 'new-password' });
      const reauth = async () => { if (!cur.value) throw new Error('Enter your current password'); const { error } = await sb.auth.signInWithPassword({ email: ME.email, password: cur.value }); if (error) throw new Error('Current password is incorrect') };
      m.append(box('Account', [mk('p', { class: 'mu', text: 'Login email (used for password recovery): ' + ME.email }), lbl('Current password (required for changes below)', cur),
        lbl('Username (3–32 letters, numbers, . _ -)', nu), mk('div', { class: 'rowb' }, [btn('Change username', 'p', async () => { try { if (!/^[A-Za-z0-9_.-]{3,32}$/.test(nu.value)) throw new Error('Invalid username'); await reauth(); await upd('admin_profile', { username: nu.value }, { user_id: ME.user_id }); ME.username = nu.value; await log('Changed username'); toast('Username changed') } catch (e) { toast(e.message, 1) } })])]));
      m.append(box('Change password', [lbl('New password', n1), lbl('Confirm new password', n2), mk('div', { class: 'rowb' }, [btn('Change password', 'p', async () => {
        try { if (n1.value.length < MIN) throw new Error(`Minimum ${MIN} characters`); if (n1.value !== n2.value) throw new Error('Passwords do not match'); await reauth(); const { error } = await sb.auth.updateUser({ password: n1.value }); if (error) throw error; await log('Changed password'); n1.value = n2.value = cur.value = ''; toast('Password changed') } catch (e) { toast(e.message, 1) } }),
        btn('Sign out on all devices', '', async () => { await sb.auth.signOut({ scope: 'global' }); loginView() })])]));
    }
  };

  /* ---------- Projects / Certificates / Internship / Experience ---------- */
  const CFG = {
    pj: ['project', 'Project', [['title', 'Project name'], ['subtitle', 'Short subtitle'], ['description', 'Description', 'ta'], ['url', 'Live demo URL (https://…)'], ['tags', 'Tech used (comma separated)']], true, false],
    ce: ['certificate', 'Certificate', [['title', 'Certificate title']], false, true],
    it: ['internship', 'Internship', [['title', 'Role'], ['subtitle', 'Company / organisation'], ['date_text', 'Duration (e.g. June 2026)'], ['description', 'Work points (one per line)', 'ta']], false, false],
    ex: ['experience', 'Experience item', [['title', 'Skill / experience']], false, false]
  };
  async function itemsView(key, m) {
    const [kind, label, fields, hasImg, hasFile] = CFG[key];
    const { data } = await sb.from('portfolio_items').select('*').eq('kind', kind).order('sort_order').order('created_at'), list = data || [];
    const maxOrder = list.length ? Math.max(...list.map(x => x.sort_order)) : 0;
    m.append(mk('div', { class: 'rowb' }, [btn('+ Add ' + label, 'p', async () => {
      const { error } = await sb.from('portfolio_items').insert({ kind, title: 'New ' + label, sort_order: maxOrder + 1 });
      if (error) return toast(error.message, 1); await log('Added ' + label); refresh();
    })]));
    if (!list.length) m.append(mk('p', { class: 'mu', text: 'Nothing here yet. Click + Add.' }));
    list.forEach((r, i) => {
      const ctl = {}, kids = [];
      fields.forEach(([k, name, type]) => {
        const el = type === 'ta' ? mk('textarea', { rows: '5' }) : mk('input', { type: 'text' });
        el.value = k === 'tags' ? (r.tags || []).join(', ') : (r[k] || ''); ctl[k] = el; kids.push(lbl(name, el));
      });
      const collect = () => {
        const v = {}; fields.forEach(([k]) => { const x = ctl[k].value.trim(); v[k] = k === 'tags' ? x.split(',').map(s => s.trim()).filter(Boolean) : x });
        if (!v.title) throw new Error('Title is required');
        if (v.url && !/^https?:\/\//i.test(v.url)) throw new Error('URL must start with https://');
        return v;
      };
      const swap = async j => { const o = list[j]; if (!o) return; await upd('portfolio_items', { sort_order: o.sort_order }, { id: r.id }); await upd('portfolio_items', { sort_order: r.sort_order }, { id: o.id }); refresh() };
      if (hasImg && r.image_path) kids.push(pvImg(pub(r.image_path)));
      if (hasFile) kids.push(mk('p', { class: 'mu', style: 'font-size:13px', text: r.file_name ? 'File: ' + r.file_name : 'No certificate file uploaded' }));
      const acts = [btn('Save', 'p', async () => { try { await upd('portfolio_items', collect(), { id: r.id }); await log('Updated ' + label + ': ' + ctl.title.value); toast('Saved') } catch (e) { toast(e.message, 1) } })];
      if (hasImg) acts.push(btn(r.image_path ? 'Replace image' : 'Upload image', '', () => picker('.png,.jpg,.jpeg,.webp', async f => {
        const v = collect(), p = await up('site-assets', 'items', f, IMG);
        try { await upd('portfolio_items', { ...v, image_path: p }, { id: r.id }) } catch (e) { await rmf('site-assets', p); throw e }
        await rmf('site-assets', r.image_path); refresh() })));
      if (hasFile) acts.push(btn(r.file_path ? 'Replace file' : 'Upload file', '', () => picker('.pdf,.png,.jpg,.jpeg', async f => {
        const v = collect(), p = await up('site-assets', 'items', f, DOC);
        try { await upd('portfolio_items', { ...v, file_path: p, file_mime: f.type, file_name: f.name.slice(0, 120) }, { id: r.id }) } catch (e) { await rmf('site-assets', p); throw e }
        await rmf('site-assets', r.file_path); refresh() })));
      acts.push(btn('↑', '', () => swap(i - 1)), btn('↓', '', () => swap(i + 1)),
        btn('Delete', 'd', async () => {
          if (!confirm('Delete this ' + label.toLowerCase() + '?')) return;
          const { error } = await sb.from('portfolio_items').delete().eq('id', r.id); if (error) return toast(error.message, 1);
          await rmf('site-assets', r.image_path); await rmf('site-assets', r.file_path); await log('Deleted ' + label); refresh() }));
      m.append(mk('div', { class: 'blk' }, [...kids, mk('div', { class: 'rowb' }, acts)]));
    });
  }
  Object.assign(V, { pj: m => itemsView('pj', m), ce: m => itemsView('ce', m), it: m => itemsView('it', m), ex: m => itemsView('ex', m) });

  sb.auth.onAuthStateChange(ev => { if (ev === 'SIGNED_OUT' && !ME) return });
  const ao = document.getElementById('ao');
  const closeAdmin = () => { ao.classList.remove('show'); document.body.style.overflow = ''; if (location.hash) history.replaceState(null, '', location.pathname + location.search) };
  window.openAdmin = async () => {
    ao.classList.add('show'); document.body.style.overflow = 'hidden';
    const { data: { session } } = await sb.auth.getSession();
    if (session && (linkType === 'invite' || linkType === 'recovery')) return setPwView(linkType === 'invite');
    if (session) return enter(); loginView();
  };
  if (/type=(invite|recovery)|error_description/.test(HASH0) || HASH0 === '#admin') window.openAdmin();
})();

    </script>
</body>

</html>