<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>ExamPro – Online Examination System</title>
<link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet"/>
<style>
*,*::before,*::after{box-sizing:border-box;margin:0;padding:0}
:root{
  --ink:#0d1117;
  --ink2:#3a4050;
  --ink3:#6b7280;
  --bg:#ffffff;
  --bg2:#f5f6f8;
  --bg3:#eef0f5;
  --accent:#2563EB;
  --accent2:#1d4ed8;
  --accent-light:#eff4ff;
  --green:#10b981;
  --green-light:#ecfdf5;
  --amber:#f59e0b;
  --amber-light:#fffbeb;
  --radius:12px;
  --radius-lg:20px;
}
html{scroll-behavior:smooth}
body{font-family:'Outfit',sans-serif;color:var(--ink);background:var(--bg);line-height:1.6;overflow-x:hidden}

/* HEADER */
header{position:fixed;top:0;left:0;right:0;z-index:1000;background:rgba(255,255,255,0.92);backdrop-filter:blur(12px);border-bottom:1px solid rgba(0,0,0,0.07);padding:0 2rem}
.nav-inner{max-width:1200px;margin:0 auto;display:flex;align-items:center;height:68px;gap:2rem}
.logo{font-family:'Space Grotesk',sans-serif;font-weight:800;font-size:1.25rem;color:var(--ink);text-decoration:none;display:flex;align-items:center;gap:10px;white-space:nowrap}
.logo-icon{width:36px;height:36px;background:var(--accent);border-radius:10px;display:flex;align-items:center;justify-content:center}
.logo-icon svg{width:20px;height:20px;fill:none;stroke:#fff;stroke-width:2.2;stroke-linecap:round;stroke-linejoin:round}
.nav-links{display:flex;align-items:center;gap:0.25rem;margin-left:auto}
.nav-links a{font-size:0.9rem;font-weight:500;color:var(--ink2);text-decoration:none;padding:6px 14px;border-radius:8px;transition:all 0.2s}
.nav-links a:hover,.nav-links a.active{color:var(--accent);background:var(--accent-light)}
.dropdown{position:relative}
.dropdown-menu{display:none;position:absolute;top:calc(100% + 8px);right:0;background:#fff;border:1px solid rgba(0,0,0,0.08);border-radius:var(--radius);padding:6px;min-width:180px;box-shadow:0 8px 24px rgba(0,0,0,0.1)}
.dropdown:hover .dropdown-menu{display:block}
.dropdown-menu a{display:block;padding:8px 14px;font-size:0.875rem;color:var(--ink2);border-radius:8px;transition:all 0.2s}
.dropdown-menu a:hover{background:var(--accent-light);color:var(--accent)}
.btn-signup{background:var(--accent);color:#fff!important;padding:8px 20px!important;border-radius:50px!important;font-weight:500;transition:all 0.2s!important}
.btn-signup:hover{background:var(--accent2)!important;transform:translateY(-1px)}

/* HERO */
.hero{min-height:100vh;display:flex;align-items:center;justify-content:center;padding:100px 2rem 60px;position:relative;overflow:hidden;background:var(--ink)}
.hero-bg{position:absolute;inset:0;background:radial-gradient(ellipse 80% 60% at 60% 40%, #1e3a8a 0%, #0d1117 60%)}
.hero-grid{position:absolute;inset:0;background-image:linear-gradient(rgba(255,255,255,0.03) 1px,transparent 1px),linear-gradient(90deg,rgba(255,255,255,0.03) 1px,transparent 1px);background-size:48px 48px}
.hero-glow{position:absolute;width:600px;height:600px;border-radius:50%;background:radial-gradient(circle,rgba(37,99,235,0.3) 0%,transparent 70%);top:50%;left:55%;transform:translate(-50%,-50%);pointer-events:none}
.hero-inner{max-width:1200px;margin:0 auto;position:relative;z-index:2;display:grid;grid-template-columns:1fr 1fr;gap:4rem;align-items:center}
.hero-badge{display:inline-flex;align-items:center;gap:8px;background:rgba(37,99,235,0.15);border:1px solid rgba(37,99,235,0.3);color:#93c5fd;font-size:0.8rem;font-weight:500;padding:6px 14px;border-radius:50px;margin-bottom:1.5rem;letter-spacing:0.03em}
.hero-badge span{width:6px;height:6px;border-radius:50%;background:#60a5fa;animation:pulse 2s infinite}
@keyframes pulse{0%,100%{opacity:1}50%{opacity:0.4}}
.hero h1{font-family:'Space Grotesk',sans-serif;font-size:4.2rem;font-weight:800;line-height:1.05;color:#fff;margin-bottom:1.25rem;letter-spacing:-2px}
.hero h1 em{font-style:normal;color:#60a5fa}
.hero p{font-size:1.1rem;color:rgba(255,255,255,0.6);line-height:1.8;margin-bottom:2rem;max-width:480px}
.hero-actions{display:flex;gap:12px;flex-wrap:wrap}
.btn-primary{display:inline-flex;align-items:center;gap:8px;background:var(--accent);color:#fff;padding:13px 28px;border-radius:50px;font-weight:500;font-size:0.95rem;text-decoration:none;transition:all 0.25s;border:none;cursor:pointer}
.btn-primary:hover{background:var(--accent2);transform:translateY(-2px);box-shadow:0 8px 24px rgba(37,99,235,0.4)}
.btn-ghost{display:inline-flex;align-items:center;gap:8px;background:rgba(255,255,255,0.08);color:rgba(255,255,255,0.85);padding:13px 28px;border-radius:50px;font-weight:500;font-size:0.95rem;text-decoration:none;transition:all 0.25s;border:1px solid rgba(255,255,255,0.15)}
.btn-ghost:hover{background:rgba(255,255,255,0.15)}
.hero-card{background:rgba(255,255,255,0.04);border:1px solid rgba(255,255,255,0.1);border-radius:var(--radius-lg);padding:2rem;backdrop-filter:blur(8px)}
.stats-grid{display:grid;grid-template-columns:1fr 1fr;gap:1rem}
.stat-item{background:rgba(255,255,255,0.04);border:1px solid rgba(255,255,255,0.08);border-radius:var(--radius);padding:1.25rem;text-align:center}
.stat-num{font-family:'Space Grotesk',sans-serif;font-size:2rem;font-weight:800;color:#fff;display:block}
.stat-label{font-size:0.8rem;color:rgba(255,255,255,0.45);margin-top:4px}
.feature-pills{display:flex;flex-wrap:wrap;gap:8px;margin-top:1.5rem}
.pill{display:flex;align-items:center;gap:6px;background:rgba(255,255,255,0.05);border:1px solid rgba(255,255,255,0.1);color:rgba(255,255,255,0.7);font-size:0.78rem;padding:6px 12px;border-radius:50px}
.pill-dot{width:6px;height:6px;border-radius:50%;background:var(--green)}

/* SECTIONS */
section{padding:90px 2rem}
.container{max-width:1200px;margin:0 auto}
.section-label{display:inline-block;font-size:0.75rem;font-weight:600;letter-spacing:0.08em;text-transform:uppercase;color:var(--accent);background:var(--accent-light);padding:5px 14px;border-radius:50px;margin-bottom:1rem}
.section-title{font-family:'Space Grotesk',sans-serif;font-size:2.5rem;font-weight:800;color:var(--ink);line-height:1.2;margin-bottom:1rem}
.section-sub{font-size:1.05rem;color:var(--ink3);max-width:560px;line-height:1.8}

/* ABOUT */
.about-grid{display:grid;grid-template-columns:1fr 1fr;gap:5rem;align-items:center}
.about-img-wrap{position:relative}
.about-img-wrap img{width:100%;border-radius:var(--radius-lg);object-fit:cover;height:420px}
.about-badge{position:absolute;bottom:-20px;right:-20px;background:#fff;border:1px solid rgba(0,0,0,0.08);border-radius:var(--radius);padding:1rem 1.25rem;box-shadow:0 8px 32px rgba(0,0,0,0.1);display:flex;align-items:center;gap:12px}
.about-badge-icon{width:40px;height:40px;border-radius:10px;background:var(--green-light);display:flex;align-items:center;justify-content:center;font-size:1.25rem}
.about-badge-text strong{display:block;font-size:1.1rem;font-weight:700;color:var(--ink)}
.about-badge-text span{font-size:0.78rem;color:var(--ink3)}
.checklist{list-style:none;margin-top:1.5rem;display:flex;flex-direction:column;gap:0.75rem}
.checklist li{display:flex;align-items:flex-start;gap:10px;font-size:0.95rem;color:var(--ink2)}
.check{width:20px;height:20px;border-radius:50%;background:var(--green-light);display:flex;align-items:center;justify-content:center;flex-shrink:0;margin-top:2px}
.check svg{width:11px;height:11px;stroke:var(--green);stroke-width:2.5;fill:none}

/* STATS BAND */
.stats-band{background:var(--ink);padding:60px 2rem}
.stats-band-inner{max-width:1200px;margin:0 auto;display:grid;grid-template-columns:repeat(4,1fr);gap:2rem;text-align:center}
.band-stat-num{font-family:'Space Grotesk',sans-serif;font-size:2.75rem;font-weight:800;color:#fff;display:block}
.band-stat-label{font-size:0.875rem;color:rgba(255,255,255,0.45);margin-top:6px}
.band-stat-num em{font-style:normal;color:#60a5fa}

/* WHY US */
.why-us{background:var(--bg2)}
.why-grid{display:grid;grid-template-columns:1fr 2fr;gap:4rem;align-items:start}
.why-cta-card{background:var(--accent);border-radius:var(--radius-lg);padding:2.5rem;color:#fff;position:sticky;top:90px}
.why-cta-card h3{font-family:'Space Grotesk',sans-serif;font-size:1.75rem;font-weight:800;margin-bottom:1rem;line-height:1.2}
.why-cta-card p{font-size:0.9rem;opacity:0.8;line-height:1.8;margin-bottom:1.75rem}
.btn-white{display:inline-flex;align-items:center;gap:8px;background:#fff;color:var(--accent);padding:11px 24px;border-radius:50px;font-weight:600;font-size:0.875rem;text-decoration:none;transition:all 0.2s}
.btn-white:hover{transform:translateY(-2px);box-shadow:0 6px 20px rgba(0,0,0,0.15)}
.icon-cards{display:flex;flex-direction:column;gap:1rem}
.icon-card{background:#fff;border:1px solid rgba(0,0,0,0.07);border-radius:var(--radius);padding:1.5rem;display:flex;align-items:flex-start;gap:1.25rem;transition:all 0.25s}
.icon-card:hover{border-color:var(--accent);transform:translateX(6px)}
.icon-card-icon{width:48px;height:48px;border-radius:12px;background:var(--accent-light);display:flex;align-items:center;justify-content:center;flex-shrink:0;font-size:1.4rem}
.icon-card h4{font-family:'Space Grotesk',sans-serif;font-weight:700;font-size:1rem;color:var(--ink);margin-bottom:4px}
.icon-card p{font-size:0.875rem;color:var(--ink3);line-height:1.6}

/* TECH STACK */
.tech-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(140px,1fr));gap:1rem;margin-top:3rem}
.tech-item{background:#fff;border:1px solid rgba(0,0,0,0.07);border-radius:var(--radius);padding:1.25rem 1rem;text-align:center;transition:all 0.25s;cursor:default}
.tech-item:hover{border-color:var(--accent);background:var(--accent-light);transform:translateY(-3px);box-shadow:0 8px 24px rgba(37,99,235,0.1)}
.tech-item .tech-icon{font-size:1.75rem;display:block;margin-bottom:8px}
.tech-item span{font-size:0.825rem;font-weight:600;color:var(--ink2)}

/* COURSES */
.courses-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:1.5rem;margin-top:3rem}
.course-card{border:1px solid rgba(0,0,0,0.08);border-radius:var(--radius-lg);overflow:hidden;background:#fff;transition:all 0.25s}
.course-card:hover{transform:translateY(-6px);box-shadow:0 20px 48px rgba(0,0,0,0.1)}
.course-card img{width:100%;height:200px;object-fit:cover}
.course-body{padding:1.25rem}
.course-meta{display:flex;justify-content:space-between;align-items:center;margin-bottom:0.75rem}
.course-tag{font-size:0.72rem;font-weight:600;letter-spacing:0.04em;text-transform:uppercase;padding:4px 10px;border-radius:6px;background:var(--accent-light);color:var(--accent)}
.course-price{font-family:'Space Grotesk',sans-serif;font-weight:700;font-size:1.1rem;color:var(--ink)}
.course-card h3{font-family:'Space Grotesk',sans-serif;font-size:1.05rem;font-weight:700;color:var(--ink);margin-bottom:8px}
.course-card p{font-size:0.85rem;color:var(--ink3);line-height:1.6;margin-bottom:1rem}
.course-footer{display:flex;align-items:center;justify-content:space-between;padding-top:0.875rem;border-top:1px solid var(--bg3)}
.trainer{display:flex;align-items:center;gap:8px}
.trainer-avatar{width:30px;height:30px;border-radius:50%;object-fit:cover;border:2px solid var(--bg3)}
.trainer span{font-size:0.8rem;font-weight:500;color:var(--ink2)}
.course-stats{display:flex;gap:10px;font-size:0.78rem;color:var(--ink3)}

/* FOOTER */
footer{background:var(--ink);color:rgba(255,255,255,0.6);padding:70px 2rem 30px}
.footer-inner{max-width:1200px;margin:0 auto}
.footer-grid{display:grid;grid-template-columns:2fr 1fr 1fr 2fr;gap:3rem;margin-bottom:3rem}
.footer-brand h3{font-family:'Space Grotesk',sans-serif;font-size:1.2rem;font-weight:800;color:#fff;margin-bottom:1rem}
.footer-brand p{font-size:0.875rem;line-height:1.8;max-width:260px}
.footer-col h4{font-size:0.8rem;font-weight:600;letter-spacing:0.06em;text-transform:uppercase;color:rgba(255,255,255,0.4);margin-bottom:1rem}
.footer-col ul{list-style:none;display:flex;flex-direction:column;gap:8px}
.footer-col ul a{font-size:0.875rem;color:rgba(255,255,255,0.55);text-decoration:none;transition:color 0.2s}
.footer-col ul a:hover{color:#fff}
.newsletter-form{display:flex;gap:0;margin-top:12px;border-radius:50px;overflow:hidden;border:1px solid rgba(255,255,255,0.15)}
.newsletter-form input{flex:1;background:rgba(255,255,255,0.06);border:none;padding:11px 18px;color:#fff;font-size:0.875rem;outline:none;font-family:'DM Sans',sans-serif}
.newsletter-form input::placeholder{color:rgba(255,255,255,0.35)}
.newsletter-form button{background:var(--accent);color:#fff;border:none;padding:11px 20px;cursor:pointer;font-weight:500;font-size:0.875rem;transition:background 0.2s;font-family:'DM Sans',sans-serif;white-space:nowrap}
.newsletter-form button:hover{background:var(--accent2)}
.footer-bottom{border-top:1px solid rgba(255,255,255,0.08);padding-top:1.5rem;display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:1rem}
.footer-bottom p{font-size:0.8rem}
.social-links{display:flex;gap:8px}
.social-link{width:34px;height:34px;border-radius:8px;background:rgba(255,255,255,0.07);border:1px solid rgba(255,255,255,0.1);display:flex;align-items:center;justify-content:center;color:rgba(255,255,255,0.6);text-decoration:none;font-size:0.85rem;transition:all 0.2s}
.social-link:hover{background:var(--accent);border-color:var(--accent);color:#fff}

/* BACK TO TOP */
.back-top{position:fixed;bottom:24px;right:24px;width:42px;height:42px;border-radius:50%;background:var(--accent);color:#fff;display:none;align-items:center;justify-content:center;text-decoration:none;box-shadow:0 4px 16px rgba(37,99,235,0.4);transition:all 0.2s;z-index:999}
.back-top.show{display:flex}
.back-top:hover{transform:translateY(-3px)}

/* RESPONSIVE */
@media(max-width:900px){
  .hero-inner,.about-grid,.why-grid,.footer-grid{grid-template-columns:1fr}
  .hero{padding:120px 1.5rem 60px}
  .hero h1{font-size:2.5rem}
  .hero-card{display:none}
  .stats-band-inner{grid-template-columns:1fr 1fr}
  .courses-grid{grid-template-columns:1fr}
  .about-img-wrap img{height:280px}
  .about-badge{display:none}
}
@media(max-width:600px){
  .nav-links .nav-links{display:none}
  .section-title{font-size:1.75rem}
  .hero h1{font-size:2rem}
  .stats-band-inner{grid-template-columns:1fr 1fr}
}
</style>
</head>
<body>

<!-- HEADER -->
<header>
  <div class="nav-inner">
    <a href="index.aspx" class="logo">
      <div class="logo-icon">
        <svg viewBox="0 0 24 24"><path d="M9 5H7a2 2 0 0 0-2 2v12a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V7a2 2 0 0 0-2-2h-2"/><rect x="9" y="3" width="6" height="4" rx="2"/><path d="m9 12 2 2 4-4"/></svg>
      </div>
      ExamPro
    </a>
    <nav class="nav-links">
      <a href="index.aspx" class="active">Home</a>
      <div class="dropdown">
        <a href="#">Login ▾</a>
        <div class="dropdown-menu">
          <a href="teacherLogin.aspx">Teacher Login</a>
          <a href="studentLogin.aspx">Student Login</a>
          <a href="LoginForAdmin.aspx">Admin Login</a>
        </div>
      </div>
      <a href="createyouraccount.aspx" class="btn-signup">Sign Up </a>
    </nav>
  </div>
</header>

<!-- HERO -->
<section class="hero">
  <div class="hero-bg"></div>
  <div class="hero-grid"></div>
  <div class="hero-glow"></div>
  <div class="hero-inner">
    <div>
      <div class="hero-badge"><span></span> Trusted by 1,200+ students</div>
      <h1>Smarter <em>Online Exams</em> for Modern Learning</h1>
      <p>A seamless, secure platform for conducting online examinations with real-time monitoring, automated grading, and instant results — built for students and teachers alike.</p>
      <div class="hero-actions">
        <a href="createyouraccount.aspx" class="btn-primary">
          <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><path d="M5 12h14M12 5l7 7-7 7"/></svg>
          Get Started Free
        </a>
        <a href="#about" class="btn-ghost">Learn More</a>
      </div>
    </div>
    <div class="hero-card">
      <div class="stats-grid">
        <div class="stat-item">
          <span class="stat-num">720+</span>
          <div class="stat-label">Active Students</div>
        </div>
        <div class="stat-item">
          <span class="stat-num">72+</span>
          <div class="stat-label">Courses</div>
        </div>
        <div class="stat-item">
          <span class="stat-num">50+</span>
          <div class="stat-label">Live Events</div>
        </div>
        <div class="stat-item">
          <span class="stat-num">25+</span>
          <div class="stat-label">Expert Trainers</div>
        </div>
      </div>
      <div class="feature-pills">
        <div class="pill"><div class="pill-dot"></div> Auto-graded results</div>
        <div class="pill"><div class="pill-dot"></div> Real-time monitoring</div>
        <div class="pill"><div class="pill-dot"></div> Any device</div>
        <div class="pill"><div class="pill-dot"></div> Instant reports</div>
      </div>
    </div>
  </div>
</section>

<!-- STATS BAND -->
<div class="stats-band">
  <div class="stats-band-inner">
    <div>
      <span class="band-stat-num"><em>1200+</em></span>
      <div class="band-stat-label">Students enrolled</div>
    </div>
    <div>
      <span class="band-stat-num"><em>72+</em></span>
      <div class="band-stat-label">Available courses</div>
    </div>
    <div>
      <span class="band-stat-num"><em>50+</em></span>
      <div class="band-stat-label">Exam events held</div>
    </div>
    <div>
      <span class="band-stat-num"><em>25+</em></span>
      <div class="band-stat-label">Expert trainers</div>
    </div>
  </div>
</div>

<!-- ABOUT -->
<section id="about">
  <div class="container">
    <div class="about-grid">
      <div class="about-img-wrap">
        <img src="assets/img/about.jpg" alt="Online examination platform"/>
        <div class="about-badge">
          <div class="about-badge-icon">🎓</div>
          <div class="about-badge-text">
            <strong>World Class</strong>
            <span>Teaching facility</span>
          </div>
        </div>
      </div>
      <div>
        <div class="section-label">About the Platform</div>
        <h2 class="section-title">Built for Teachers.<br/>Designed for Students.</h2>
        <p class="section-sub">Our platform provides a seamless and secure way to conduct online examinations with real-time monitoring and instant results — ensuring efficiency, transparency, and accuracy.</p>
        <ul class="checklist">
          <li>
            <div class="check"><svg viewBox="0 0 12 12"><polyline points="2,6 5,9 10,3"/></svg></div>
            Conduct exams anytime, anywhere — on any device
          </li>
          <li>
            <div class="check"><svg viewBox="0 0 12 12"><polyline points="2,6 5,9 10,3"/></svg></div>
            Automated result generation and performance analytics
          </li>
          <li>
            <div class="check"><svg viewBox="0 0 12 12"><polyline points="2,6 5,9 10,3"/></svg></div>
            Easy-to-use interface for both students and teachers
          </li>
          <li>
            <div class="check"><svg viewBox="0 0 12 12"><polyline points="2,6 5,9 10,3"/></svg></div>
            Secure exam sessions with real-time monitoring
          </li>
        </ul>
        <a href="createyouraccount.aspx" class="btn-primary" style="margin-top:2rem;width:fit-content">Start Your Journey →</a>
      </div>
    </div>
  </div>
</section>

<!-- WHY US -->
<section id="why-us" class="why-us">
  <div class="container">
    <div class="why-grid">
      <div class="why-cta-card">
        <div class="section-label" style="background:rgba(255,255,255,0.15);color:#fff">Why Choose Us?</div>
        <h3>Everything you need to run great exams</h3>
        <p>Join thousands of learners and educators who trust ExamPro for seamless, secure online examinations.</p>
        <a href="#" class="btn-white">Learn More →</a>
      </div>
      <div class="icon-cards">
        <div class="icon-card">
          <div class="icon-card-icon">♾️</div>
          <div>
            <h4>Lifetime Access</h4>
            <p>Get unlimited access to all exam materials, results, and course history. Your data stays secure and accessible forever.</p>
          </div>
        </div>
        <div class="icon-card">
          <div class="icon-card-icon">🖥️</div>
          <div>
            <h4>Hybrid Learning</h4>
            <p>Combine digital courses with virtual classroom training. Take exams from home or in the classroom — your choice.</p>
          </div>
        </div>
        <div class="icon-card">
          <div class="icon-card-icon">📜</div>
          <div>
            <h4>Earn Certificates</h4>
            <p>Complete courses and receive verified certificates. Showcase your skills with credentials that matter.</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- TECH STACK -->
<section id="features">
  <div class="container">
    <div class="section-label">Technologies</div>
    <h2 class="section-title">Topics & Technologies Covered</h2>
    <div class="tech-grid">
      <div class="tech-item"><span class="tech-icon">⚙️</span><span>C</span></div>
      <div class="tech-item"><span class="tech-icon">🔧</span><span>C++</span></div>
      <div class="tech-item"><span class="tech-icon">🟣</span><span>C#</span></div>
      <div class="tech-item"><span class="tech-icon">🌐</span><span>ASP.NET</span></div>
      <div class="tech-item"><span class="tech-icon">🗄️</span><span>SQL Server</span></div>
      <div class="tech-item"><span class="tech-icon">☕</span><span>Java</span></div>
      <div class="tech-item"><span class="tech-icon">🐍</span><span>Python</span></div>
      <div class="tech-item"><span class="tech-icon">🐘</span><span>PHP</span></div>
      <div class="tech-item"><span class="tech-icon">⚛️</span><span>React</span></div>
      <div class="tech-item"><span class="tech-icon">🏗️</span><span>ASP.NET MVC</span></div>
      <div class="tech-item"><span class="tech-icon">🟡</span><span>JavaScript</span></div>
      <div class="tech-item"><span class="tech-icon">🎨</span><span>Bootstrap</span></div>
    </div>
  </div>
</section>

<!-- COURSES -->
<section id="courses" style="background:var(--bg2)">
  <div class="container">
    <div class="section-label">Learning</div>
    <h2 class="section-title">Popular Courses</h2>
    <p class="section-sub">Explore our most in-demand courses, crafted by expert instructors to help you grow.</p>
    <div class="courses-grid">
      <div class="course-card">
        <img src="assets/img/course-1.jpg" alt="Web Development"/>
        <div class="course-body">
          <div class="course-meta">
            <span class="course-tag">Web Dev</span>
            <span class="course-price">₹ 15000</span>
          </div>
          <h3>Website Design Fundamentals</h3>
          <p>Learn the art of modern web design from layout to deployment with hands-on projects.</p>
          <div class="course-footer">
            <div class="trainer">
              <img src="assets/img/trainers/trainer-1.jpg" class="trainer-avatar" alt="Antonio"/>
              <span>Antonio</span>
            </div>
            <div class="course-stats">
              <span>👤 50</span>
              <span>❤️ 65</span>
            </div>
          </div>
        </div>
      </div>
      <div class="course-card">
        <img src="assets/img/course-2.jpg" alt="SEO Marketing"/>
        <div class="course-body">
          <div class="course-meta">
            <span class="course-tag">Marketing</span>
            <span class="course-price">₹ 25000</span>
          </div>
          <h3>Search Engine Optimization</h3>
          <p>Master SEO strategies that drive real traffic, build authority, and grow your business online.</p>
          <div class="course-footer">
            <div class="trainer">
              <img src="assets/img/trainers/trainer-2.jpg" class="trainer-avatar" alt="Lana"/>
              <span>Lana</span>
            </div>
            <div class="course-stats">
              <span>👤 35</span>
              <span>❤️ 42</span>
            </div>
          </div>
        </div>
      </div>
      <div class="course-card">
        <img src="assets/img/course-3.jpg" alt="Copywriting"/>
        <div class="course-body">
          <div class="course-meta">
            <span class="course-tag">Content</span>
            <span class="course-price">₹ 18000</span>
          </div>
          <h3>Copywriting Mastery</h3>
          <p>Write compelling content that converts — from landing pages to email campaigns and beyond.</p>
          <div class="course-footer">
            <div class="trainer">
              <img src="assets/img/trainers/trainer-3.jpg" class="trainer-avatar" alt="Brandon"/>
              <span>Brandon</span>
            </div>
            <div class="course-stats">
              <span>👤 20</span>
              <span>❤️ 85</span>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- FOOTER -->
<footer>
  <div class="footer-inner">
    <div class="footer-grid">
      <div class="footer-brand">
        <h3>ExamPro</h3>
        <p>A modern online examination platform built for the next generation of learners and educators.</p>
        <p style="margin-top:1rem">📍 Sangli, Maharashtra, India<br/>📞 +91 9970850072<br/>✉️ imran0072@exampro.in</p>
      </div>
      <div class="footer-col">
        <h4>Quick Links</h4>
        <ul>
          <li><a href="index.aspx">Home</a></li>
          <li><a href="createyouraccount.aspx">Sign Up</a></li>
          <li><a href="studentLogin.aspx">Student Login</a></li>
          <li><a href="teacherLogin.aspx">Teacher Login</a></li>
        </ul>
      </div>
      <div class="footer-col">
        <h4>Platform</h4>
        <ul>
          <li><a href="#">How it works</a></li>
          <li><a href="#">Features</a></li>
          <li><a href="#">Courses</a></li>
          <li><a href="#">Contact</a></li>
        </ul>
      </div>
     
    </div>
    <div class="footer-bottom">
      <p>© 2026 ExamPro. All Rights Reserved. Designed by <a href="index.aspx" style="color:var(--accent);text-decoration:none">Imran & Affan </a></p>
      <div class="social-links">
        <a href="#" class="social-link" aria-label="Twitter">𝕏</a>
       <a href="https://facebook.com/imransutar72"
   class="social-link"
   aria-label="Facebook">f</a>
        <a href="https://instagram.com/imransutar72"
   class="social-link"
   aria-label="Instagram">📷</a>
      <a href="https://linkedin.com/in/imransutar"
   class="social-link"
   aria-label="LinkedIn">in</a>
      </div>
    </div>
  </div>
</footer>

<!-- BACK TO TOP -->
<a href="#" class="back-top" id="backTop" aria-label="Back to top">↑</a>

<script>
    const backTop = document.getElementById('backTop');
    window.addEventListener('scroll', () => {
        backTop.classList.toggle('show', window.scrollY > 400);
    });
    backTop.addEventListener('click', e => {
        e.preventDefault();
        window.scrollTo({ top: 0, behavior: 'smooth' });
    });
</script>
</body>
</html>