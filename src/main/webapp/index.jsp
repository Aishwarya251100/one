<!doctype html>
<html lang="en" data-theme="light">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="theme-color" content="#f7f6f2">
<title>NexusShop — Discover your next favourite</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
<style>
/* ============ Design tokens ============ */
:root{
  --ink:#171a20; --ink-2:#3b4250; --muted:#6b7280; --paper:#f7f6f2; --surface:#ffffff;
  --line:#e6e4dd; --line-strong:#d4d1c7; --brand:#d65b43; --brand-2:#b84430; --brand-soft:#fbeae5;
  --gold:#e5a63e; --green:#1f8a5b; --green-soft:#e6f4ec;
  --shadow-sm:0 1px 2px #171a2010, 0 1px 3px #171a2014;
  --shadow-md:0 8px 24px #171a2018;
  --shadow-lg:0 18px 50px #171a2026;
  --radius-sm:10px; --radius:16px; --radius-lg:24px;
  --max:1240px; --header-h:76px;
  --font-body:"DM Sans",system-ui,-apple-system,"Segoe UI",sans-serif;
  --font-head:"Manrope",var(--font-body);
  --focus:0 0 0 3px #d65b4355;
}
html[data-theme="dark"]{
  color-scheme:dark;
  --ink:#f2f3f5; --ink-2:#c9ced6; --muted:#9aa2ae; --paper:#11151b; --surface:#1a212b;
  --line:#2b323c; --line-strong:#3a424e; --brand:#f0785f; --brand-2:#ff927b; --brand-soft:#3a2622;
  --gold:#f0b354; --green:#5fd39a; --green-soft:#1c3329;
  --shadow-sm:0 1px 2px #0006; --shadow-md:0 8px 24px #0008; --shadow-lg:0 18px 50px #000a;
  --focus:0 0 0 3px #f0785f66;
}
*{box-sizing:border-box}
html{scroll-behavior:smooth;scroll-padding-top:calc(var(--header-h) + 16px)}
body{
  margin:0;background:var(--paper);color:var(--ink);font-family:var(--font-body);
  font-size:16px;line-height:1.6;-webkit-font-smoothing:antialiased;
  transition:background .25s,color .25s;
}
h1,h2,h3,h4{font-family:var(--font-head);line-height:1.15;letter-spacing:-.02em;margin:0}
p{margin:0}
button,input,select{font:inherit;color:inherit}
button{cursor:pointer;background:none;border:0;padding:0}
a{color:inherit;text-decoration:none}
img{display:block;max-width:100%}
ul{list-style:none;margin:0;padding:0}
:focus-visible{outline:none;box-shadow:var(--focus);border-radius:8px}
.sr-only{position:absolute;width:1px;height:1px;padding:0;margin:-1px;overflow:hidden;clip:rect(0 0 0 0);white-space:nowrap;border:0}
.container{width:min(var(--max),calc(100% - 40px));margin-inline:auto}
.skip-link{position:absolute;left:12px;top:-60px;z-index:100;background:var(--ink);color:var(--paper);
  padding:10px 16px;border-radius:10px;font-weight:700;transition:top .2s}
.skip-link:focus{top:12px}

/* ============ Announcement ============ */
.announcement{background:var(--ink);color:var(--paper);text-align:center;padding:10px 16px;font-size:13px;letter-spacing:.02em}
.announcement b{color:var(--gold)}

/* ============ Header ============ */
header{
  position:sticky;top:0;z-index:50;background:color-mix(in srgb,var(--paper) 88%,transparent);
  backdrop-filter:blur(16px);border-bottom:1px solid var(--line);
  transition:background .25s,border-color .25s;
}
.header{height:var(--header-h);display:flex;align-items:center;gap:16px}
.brand{display:flex;align-items:center;gap:10px;font:800 22px/1 var(--font-head);letter-spacing:-.04em;white-space:nowrap;flex-shrink:0}
.brand-mark{width:38px;height:38px;border-radius:12px;background:var(--brand);color:#fff;display:grid;place-items:center;font-size:16px}
.brand em{font-style:normal;color:var(--brand)}
.main-nav{display:flex;gap:4px;margin-left:8px}
.main-nav a{padding:10px 14px;border-radius:10px;font-size:15px;font-weight:600;color:var(--ink-2);transition:background .15s,color .15s}
.main-nav a:hover{background:var(--brand-soft);color:var(--brand-2)}
.header-tools{display:flex;align-items:center;gap:8px;margin-left:auto}
.search{display:flex;align-items:center;gap:8px;height:44px;width:240px;padding:0 16px;
  background:var(--surface);border:1px solid var(--line);border-radius:999px;color:var(--muted);transition:border-color .15s,box-shadow .15s}
.search:focus-within{border-color:var(--brand);box-shadow:var(--focus)}
.search input{flex:1;min-width:0;border:0;background:none;outline:none;font-size:14px;color:var(--ink)}
.search input::placeholder{color:var(--muted)}
.icon-btn{position:relative;width:44px;height:44px;border-radius:50%;border:1px solid var(--line);
  background:var(--surface);color:var(--ink);display:grid;place-items:center;font-size:16px;
  transition:background .15s,color .15s,border-color .15s}
.icon-btn:hover{background:var(--ink);color:var(--paper);border-color:var(--ink)}
.badge{position:absolute;top:-4px;right:-4px;min-width:20px;height:20px;padding:0 5px;border-radius:999px;
  background:var(--brand);color:#fff;font-size:11px;font-weight:800;display:grid;place-items:center;
  border:2px solid var(--paper)}
.badge[hidden]{display:none}
.menu-btn{display:none}

/* Mobile drawer nav */
.nav-drawer{position:fixed;inset:0;z-index:60;pointer-events:none}
.nav-drawer .scrim{position:absolute;inset:0;background:#0008;opacity:0;transition:opacity .25s}
.nav-drawer .panel{position:absolute;top:0;left:0;bottom:0;width:min(320px,85vw);background:var(--surface);
  padding:20px;transform:translateX(-100%);transition:transform .3s cubic-bezier(.2,.8,.2,1);
  display:flex;flex-direction:column;gap:8px;box-shadow:var(--shadow-lg);overflow-y:auto}
.nav-drawer.open{pointer-events:auto}
.nav-drawer.open .scrim{opacity:1}
.nav-drawer.open .panel{transform:none}
.nav-drawer .panel a{padding:14px 12px;border-radius:12px;font-size:16px;font-weight:600;color:var(--ink)}
.nav-drawer .panel a:hover{background:var(--brand-soft);color:var(--brand-2)}
.drawer-head{display:flex;align-items:center;justify-content:space-between;margin-bottom:8px}
.drawer-head .brand{font-size:20px}

/* ============ Hero ============ */
.hero{padding:28px 0 8px}
.hero-panel{position:relative;min-height:520px;border-radius:var(--radius-lg);overflow:hidden;
  background:#17201f;display:flex;align-items:center}
.hero-panel::before{content:"";position:absolute;inset:0;
  background:linear-gradient(95deg,#0c1616f2 0%,#0c1616cc 42%,#0c16161a 100%),
             url("https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=1800&q=88") center/cover}
.hero-copy{position:relative;max-width:620px;padding:64px 7%;color:#fff}
.eyebrow{display:inline-block;font-size:12px;font-weight:800;letter-spacing:.14em;text-transform:uppercase;color:var(--gold)}
.hero h1{font-size:clamp(38px,5.6vw,68px);font-weight:800;letter-spacing:-.045em;margin:18px 0 16px}
.hero h1 span{color:var(--gold)}
.hero p{font-size:17px;line-height:1.7;color:#ffffffd9;max-width:44ch;margin-bottom:28px}
.btn{display:inline-flex;align-items:center;justify-content:center;gap:10px;min-height:48px;
  padding:12px 24px;border-radius:999px;font-size:15px;font-weight:700;transition:transform .15s,background .15s,box-shadow .15s}
.btn:hover{transform:translateY(-2px)}
.btn:active{transform:none}
.btn-primary{background:var(--brand);color:#fff;box-shadow:0 8px 20px #d65b4340}
.btn-primary:hover{background:var(--brand-2)}
.btn-ghost{background:var(--surface);color:var(--ink);border:1px solid var(--line)}
.btn-ghost:hover{border-color:var(--ink)}
.btn-block{width:100%}
.hero-note{margin-top:32px;font-size:14px;color:#ffffffc7}
.hero-note strong{color:#fff}

/* ============ Benefits ============ */
.benefits{display:grid;grid-template-columns:repeat(4,1fr);gap:12px;padding:20px 0 8px}
.benefit{display:flex;align-items:center;gap:12px;padding:14px 16px;background:var(--surface);
  border:1px solid var(--line);border-radius:var(--radius)}
.benefit i{flex-shrink:0;width:44px;height:44px;border-radius:14px;background:var(--brand-soft);
  color:var(--brand);display:grid;place-items:center;font-size:17px}
.benefit strong{display:block;font-size:14px;font-weight:700}
.benefit small{font-size:12.5px;color:var(--muted)}

/* ============ Sections ============ */
.section{padding:56px 0}
.section-head{display:flex;align-items:flex-end;justify-content:space-between;gap:20px;margin-bottom:28px;flex-wrap:wrap}
.kicker{font-size:12px;font-weight:800;letter-spacing:.14em;text-transform:uppercase;color:var(--brand)}
.section h2{font-size:clamp(26px,3.2vw,38px);font-weight:800;margin-top:8px}
.sub{font-size:15px;color:var(--muted);margin-top:8px;max-width:60ch}
.link{font-size:14px;font-weight:700;color:var(--brand-2);display:inline-flex;align-items:center;gap:6px;
  padding:8px 4px;border-radius:8px;white-space:nowrap}
.link:hover{color:var(--brand)}

/* ============ Categories ============ */
.categories{display:grid;grid-template-columns:repeat(6,1fr);gap:14px}
.category{background:var(--surface);border:1px solid var(--line);border-radius:var(--radius);
  padding:22px 12px;text-align:center;display:flex;flex-direction:column;align-items:center;gap:6px;
  transition:transform .2s,box-shadow .2s,border-color .2s}
.category:hover{transform:translateY(-4px);border-color:var(--brand);box-shadow:var(--shadow-md)}
.category i{width:56px;height:56px;border-radius:18px;background:var(--brand-soft);color:var(--brand);
  display:grid;place-items:center;font-size:21px;margin-bottom:6px}
.category strong{font-size:14px;font-weight:700}
.category small{font-size:12.5px;color:var(--muted)}

/* ============ Toolbar ============ */
.toolbar{display:flex;align-items:center;justify-content:space-between;gap:16px;margin-bottom:20px;flex-wrap:wrap}
.filters{display:flex;gap:8px;flex-wrap:wrap}
.filter{min-height:40px;padding:8px 18px;border-radius:999px;border:1px solid var(--line);
  background:var(--surface);font-size:14px;font-weight:600;color:var(--ink-2);
  transition:background .15s,color .15s,border-color .15s}
.filter:hover{border-color:var(--ink)}
.filter.active{background:var(--ink);border-color:var(--ink);color:var(--paper)}
.sort{height:40px;padding:0 36px 0 16px;border-radius:999px;border:1px solid var(--line);
  background:var(--surface);font-size:14px;font-weight:600;appearance:none;
  background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='8'%3E%3Cpath d='M1 1l5 5 5-5' stroke='%236b7280' stroke-width='2' fill='none' stroke-linecap='round'/%3E%3C/svg%3E");
  background-repeat:no-repeat;background-position:right 14px center}

/* ============ Products ============ */
.products{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:20px}
.product{background:var(--surface);border:1px solid var(--line);border-radius:var(--radius);
  overflow:hidden;display:flex;flex-direction:column;transition:transform .2s,box-shadow .2s}
.product:hover{transform:translateY(-4px);box-shadow:var(--shadow-md)}
.photo{position:relative;aspect-ratio:4/3;background:var(--line);overflow:hidden}
.photo img{width:100%;height:100%;object-fit:cover;transition:transform .45s}
.product:hover .photo img{transform:scale(1.05)}
.tag{position:absolute;top:12px;left:12px;padding:5px 11px;border-radius:999px;background:var(--surface);
  color:var(--ink);font-size:11px;font-weight:800;letter-spacing:.04em;box-shadow:var(--shadow-sm)}
.tag.sale{background:var(--brand);color:#fff}
.wish{position:absolute;top:10px;right:10px;width:38px;height:38px;border-radius:50%;
  background:color-mix(in srgb,var(--surface) 92%,transparent);color:var(--ink-2);
  display:grid;place-items:center;font-size:15px;box-shadow:var(--shadow-sm);transition:color .15s,transform .15s}
.wish:hover{transform:scale(1.08)}
.wish.on{color:var(--brand)}
.info{padding:16px;display:flex;flex-direction:column;gap:6px;flex:1}
.cat{font-size:11px;font-weight:800;letter-spacing:.1em;text-transform:uppercase;color:var(--muted)}
.name{font-size:15px;font-weight:700;line-height:1.35}
.rating{font-size:13px;color:var(--gold);display:flex;align-items:center;gap:6px}
.rating span{color:var(--muted);font-size:12.5px}
.price-row{display:flex;align-items:baseline;gap:10px;margin-top:4px}
.price{font-family:var(--font-head);font-size:19px;font-weight:800}
.old{font-size:13.5px;color:var(--muted);text-decoration:line-through}
.add{margin-top:10px;min-height:42px;border-radius:12px;border:1px solid var(--line-strong);
  background:var(--paper);font-size:14px;font-weight:700;color:var(--ink);
  display:flex;align-items:center;justify-content:center;gap:8px;transition:background .15s,color .15s,border-color .15s}
.add:hover{background:var(--ink);color:var(--paper);border-color:var(--ink)}
.empty{grid-column:1/-1;text-align:center;padding:56px 24px;background:var(--surface);
  border:1px dashed var(--line-strong);border-radius:var(--radius);color:var(--muted);font-size:15px}

/* ============ Editorial ============ */
.editorial{display:grid;grid-template-columns:1fr 1fr;gap:20px}
.editorial-card{position:relative;height:340px;border-radius:var(--radius-lg);overflow:hidden;display:block}
.editorial-card img{width:100%;height:100%;object-fit:cover;transition:transform .5s}
.editorial-card:hover img{transform:scale(1.05)}
.editorial-card::after{content:"";position:absolute;inset:0;background:linear-gradient(0deg,#0c1515d9 0%,transparent 65%)}
.editorial-copy{position:absolute;left:28px;right:28px;bottom:26px;color:#fff;z-index:1}
.editorial-copy small{font-size:12px;font-weight:800;letter-spacing:.14em;text-transform:uppercase;color:var(--gold)}
.editorial-copy h3{font-size:26px;font-weight:800;margin:8px 0 6px}
.editorial-copy span{font-size:14px;font-weight:600}

/* ============ Deal ============ */
.deal{display:grid;grid-template-columns:1fr 1fr;border-radius:var(--radius-lg);overflow:hidden;
  background:var(--green-soft);min-height:360px}
html[data-theme="dark"] .deal{background:#1d2b28}
.deal-copy{padding:48px 8%;display:flex;flex-direction:column;justify-content:center;align-items:flex-start}
.deal-copy h2{font-size:clamp(28px,3.6vw,42px);font-weight:800;letter-spacing:-.03em;margin:12px 0}
.deal-copy p{font-size:15px;color:var(--ink-2);max-width:44ch;line-height:1.7}
.deal-price{font-family:var(--font-head);font-size:28px;font-weight:800;margin:18px 0 10px}
.deal-price del{font-family:var(--font-body);font-size:15px;font-weight:500;color:var(--muted);margin-left:8px}
.timer{display:flex;gap:10px;margin:8px 0 24px}
.time{min-width:64px;padding:10px 6px;border-radius:12px;background:var(--surface);text-align:center;box-shadow:var(--shadow-sm)}
.time b{display:block;font-family:var(--font-head);font-size:20px;font-weight:800;line-height:1.1}
.time small{font-size:10.5px;font-weight:700;letter-spacing:.08em;text-transform:uppercase;color:var(--muted)}
.deal-photo{min-height:280px}
.deal-photo img{width:100%;height:100%;object-fit:cover}

/* ============ Reviews ============ */
.reviews{display:grid;grid-template-columns:repeat(3,1fr);gap:20px}
.review{background:var(--surface);border:1px solid var(--line);border-radius:var(--radius);padding:24px}
.stars{color:var(--gold);font-size:14px;letter-spacing:2px}
.review blockquote{margin:14px 0 18px;font-size:15px;line-height:1.7;color:var(--ink-2)}
.person{font-size:14px;font-weight:700}
.person small{display:block;font-size:12.5px;font-weight:400;color:var(--muted)}

/* ============ Newsletter ============ */
.newsletter{background:var(--ink);color:var(--paper);border-radius:var(--radius-lg);
  padding:44px 6%;display:flex;align-items:center;justify-content:space-between;gap:32px;flex-wrap:wrap}
.newsletter h2{font-size:clamp(24px,2.6vw,32px);font-weight:800;margin-bottom:6px}
.newsletter p{font-size:14.5px;color:#cfd3d8}
html[data-theme="dark"] .newsletter p{color:#aab2bc}
.newsletter .kicker{color:var(--gold)}
.newsletter-form{display:flex;gap:10px;width:min(460px,100%)}
.newsletter input{flex:1;min-width:0;height:48px;padding:0 18px;border-radius:999px;
  border:1px solid #ffffff30;background:#ffffff12;color:#fff;font-size:14px;outline:none}
.newsletter input::placeholder{color:#b9c0c8}
.newsletter input:focus{border-color:var(--brand);box-shadow:var(--focus)}
.message{min-height:20px;margin-top:8px;font-size:13.5px;color:#8fe3b8}

/* ============ Footer ============ */
footer{padding:52px 0 26px;border-top:1px solid var(--line);margin-top:40px}
.footer-grid{display:grid;grid-template-columns:2fr 1fr 1fr 1fr;gap:36px;padding-bottom:32px}
.footer-about p{font-size:14px;color:var(--muted);max-width:32ch;line-height:1.75;margin-top:14px}
.footer-col b{display:block;font-size:14px;font-weight:700;margin-bottom:12px}
.footer-col a{display:block;font-size:14px;color:var(--muted);padding:6px 0}
.footer-col a:hover{color:var(--brand)}
.footer-bottom{border-top:1px solid var(--line);padding-top:18px;display:flex;
  justify-content:space-between;gap:12px;flex-wrap:wrap;font-size:13px;color:var(--muted)}

/* ============ Cart drawer ============ */
.cart-drawer{position:fixed;inset:0;z-index:70;pointer-events:none}
.cart-drawer .scrim{position:absolute;inset:0;background:#0009;opacity:0;transition:opacity .25s}
.cart-drawer .panel{position:absolute;top:0;right:0;bottom:0;width:min(420px,92vw);
  background:var(--surface);transform:translateX(100%);transition:transform .3s cubic-bezier(.2,.8,.2,1);
  display:flex;flex-direction:column;box-shadow:var(--shadow-lg)}
.cart-drawer.open{pointer-events:auto}
.cart-drawer.open .scrim{opacity:1}
.cart-drawer.open .panel{transform:none}
.cart-head{display:flex;align-items:center;justify-content:space-between;padding:20px 22px;border-bottom:1px solid var(--line)}
.cart-head h3{font-size:19px;font-weight:800}
.cart-items{flex:1;overflow-y:auto;padding:16px 22px;display:flex;flex-direction:column;gap:14px}
.cart-item{display:flex;gap:14px;align-items:center}
.cart-item img{width:68px;height:68px;border-radius:12px;object-fit:cover;flex-shrink:0}
.cart-item-info{flex:1;min-width:0}
.cart-item-info strong{display:block;font-size:14px;font-weight:700;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.cart-item-info small{font-size:13px;color:var(--muted)}
.qty{display:inline-flex;align-items:center;gap:4px;margin-top:6px;border:1px solid var(--line);border-radius:999px;padding:2px}
.qty button{width:28px;height:28px;border-radius:50%;font-size:14px;font-weight:700;display:grid;place-items:center}
.qty button:hover{background:var(--brand-soft);color:var(--brand-2)}
.qty span{min-width:22px;text-align:center;font-size:13px;font-weight:700}
.cart-item-price{font-family:var(--font-head);font-weight:800;font-size:15px;white-space:nowrap}
.cart-remove{color:var(--muted);font-size:13px;margin-top:4px;text-decoration:underline}
.cart-remove:hover{color:var(--brand)}
.cart-foot{border-top:1px solid var(--line);padding:20px 22px;display:flex;flex-direction:column;gap:14px}
.cart-total{display:flex;justify-content:space-between;font-size:17px;font-weight:800;font-family:var(--font-head)}
.cart-empty{text-align:center;color:var(--muted);padding:48px 20px;font-size:15px}

/* ============ Toast ============ */
.toast{position:fixed;left:50%;bottom:24px;transform:translate(-50%,16px);z-index:90;
  background:var(--ink);color:var(--paper);padding:14px 22px;border-radius:999px;
  font-size:14px;font-weight:600;box-shadow:var(--shadow-lg);opacity:0;pointer-events:none;
  transition:opacity .2s,transform .2s;max-width:calc(100vw - 32px);text-align:center}
.toast.show{opacity:1;transform:translate(-50%,0)}

/* ============ Responsive ============ */
@media (max-width:1080px){
  .main-nav{display:none}
  .menu-btn{display:grid}
  .search{width:200px}
  .products{grid-template-columns:repeat(3,minmax(0,1fr))}
  .categories{grid-template-columns:repeat(3,1fr)}
  .benefits{grid-template-columns:repeat(2,1fr)}
  .footer-grid{grid-template-columns:1.5fr 1fr 1fr}
}
@media (max-width:760px){
  :root{--header-h:66px}
  .container{width:calc(100% - 32px)}
  .search{width:44px;padding:0;justify-content:center;border-radius:50%}
  .search input{display:none}
  .hero{padding-top:16px}
  .hero-panel{min-height:440px;border-radius:20px}
  .hero-panel::before{background:linear-gradient(100deg,#0c1616f0 0%,#0c1616b8 55%,#0c16163d 100%),
    url("https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=1000&q=85") center/cover}
  .hero-copy{padding:36px 24px}
  .hero p{font-size:15.5px}
  .benefits{grid-template-columns:1fr 1fr;gap:10px}
  .benefit{padding:12px}
  .benefit i{width:38px;height:38px;font-size:15px}
  .benefit strong{font-size:13px}
  .benefit small{font-size:11.5px}
  .section{padding:40px 0}
  .categories{grid-template-columns:repeat(3,1fr);gap:10px}
  .category{padding:16px 8px}
  .category i{width:46px;height:46px;font-size:18px}
  .category small{display:none}
  .products{grid-template-columns:repeat(2,minmax(0,1fr));gap:12px}
  .info{padding:12px}
  .name{font-size:13.5px}
  .price{font-size:16px}
  .add{min-height:40px;font-size:13px}
  .toolbar{flex-direction:column;align-items:stretch}
  .filters{overflow-x:auto;flex-wrap:nowrap;padding-bottom:4px;-webkit-overflow-scrolling:touch}
  .filter{flex-shrink:0}
  .sort{width:100%}
  .editorial{grid-template-columns:1fr}
  .editorial-card{height:260px}
  .deal{grid-template-columns:1fr}
  .deal-photo{min-height:220px;order:-1}
  .deal-copy{padding:28px 22px}
  .reviews{grid-template-columns:1fr}
  .newsletter{flex-direction:column;align-items:flex-start;padding:32px 22px}
  .newsletter-form{flex-direction:column;width:100%}
  .newsletter-form .btn{width:100%}
  .footer-grid{grid-template-columns:1fr 1fr;gap:24px}
  .footer-about{grid-column:1/-1}
}
@media (max-width:400px){
  .brand{font-size:19px}
  .brand-mark{width:34px;height:34px}
  .hero h1{font-size:36px}
  .categories{grid-template-columns:repeat(2,1fr)}
  .products{grid-template-columns:1fr}
}
@media (prefers-reduced-motion:reduce){
  *,*::before,*::after{scroll-behavior:auto!important;transition:none!important;animation:none!important}
}
</style>
</head>
<body>
<a class="skip-link" href="#products">Skip to products</a>

<div class="announcement">A LITTLE SOMETHING EXTRA — <b>FREE SHIPPING</b> ON YOUR FIRST ORDER</div>

<header>
  <div class="container header">
    <button class="icon-btn menu-btn" id="menuToggle" aria-label="Open navigation menu" aria-expanded="false" aria-controls="navDrawer">
      <i class="fa-solid fa-bars" aria-hidden="true"></i>
    </button>

    <a class="brand" href="#top" aria-label="NexusShop home">
      <span class="brand-mark" aria-hidden="true"><i class="fa-solid fa-n"></i></span>
      <span>Nexus<em>Shop.</em></span>
    </a>

    <nav class="main-nav" aria-label="Main navigation">
      <a href="#top">Home</a>
      <a href="#categories">Categories</a>
      <a href="#products">Shop</a>
      <a href="#story">Our edit</a>
      <a href="#reviews">Reviews</a>
    </nav>

    <div class="header-tools">
      <label class="search" aria-label="Search products">
        <i class="fa-solid fa-magnifying-glass" aria-hidden="true"></i>
        <input id="searchInput" type="search" placeholder="Search products…" autocomplete="off">
      </label>
      <button class="icon-btn" id="themeToggle" aria-label="Switch to dark theme" title="Switch theme">
        <i class="fa-solid fa-moon" aria-hidden="true"></i>
      </button>
      <button class="icon-btn" id="wishlistTop" aria-label="View wishlist">
        <i class="fa-regular fa-heart" aria-hidden="true"></i>
        <span class="badge" id="wishCount" hidden>0</span>
      </button>
      <button class="icon-btn" id="cartButton" aria-label="Open shopping bag">
        <i class="fa-solid fa-bag-shopping" aria-hidden="true"></i>
        <span class="badge" id="cartCount" hidden>0</span>
      </button>
    </div>
  </div>
</header>

<!-- Mobile nav drawer -->
<div class="nav-drawer" id="navDrawer" aria-hidden="true">
  <div class="scrim" data-close-nav></div>
  <div class="panel" role="dialog" aria-modal="true" aria-label="Navigation">
    <div class="drawer-head">
      <span class="brand"><span class="brand-mark" aria-hidden="true"><i class="fa-solid fa-n"></i></span>Nexus<em>Shop.</em></span>
      <button class="icon-btn" data-close-nav aria-label="Close navigation"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
    </div>
    <a href="#top">Home</a>
    <a href="#categories">Categories</a>
    <a href="#products">Shop</a>
    <a href="#story">Our edit</a>
    <a href="#reviews">Reviews</a>
  </div>
</div>

<main id="top">
  <!-- Hero -->
  <section class="hero">
    <div class="container">
      <div class="hero-panel">
        <div class="hero-copy">
          <span class="eyebrow">The good things edit · 2026</span>
          <h1>Find your<br>next <span>favourite.</span></h1>
          <p>Thoughtful finds, everyday icons and little luxuries. Explore a collection made to make the everyday feel a little more special.</p>
          <a class="btn btn-primary" href="#products">Explore the collection <i class="fa-solid fa-arrow-right" aria-hidden="true"></i></a>
          <div class="hero-note">✦ &nbsp; Loved by <strong>12k+ happy shoppers</strong></div>
        </div>
      </div>
    </div>
  </section>

  <!-- Benefits -->
  <div class="container">
    <div class="benefits">
      <div class="benefit"><i class="fa-solid fa-truck-fast" aria-hidden="true"></i><div><strong>Free delivery</strong><small>On orders over $50</small></div></div>
      <div class="benefit"><i class="fa-solid fa-arrow-rotate-left" aria-hidden="true"></i><div><strong>Easy returns</strong><small>30-day return window</small></div></div>
      <div class="benefit"><i class="fa-solid fa-shield-heart" aria-hidden="true"></i><div><strong>Secure checkout</strong><small>Your details stay safe</small></div></div>
      <div class="benefit"><i class="fa-solid fa-headset" aria-hidden="true"></i><div><strong>Here to help</strong><small>Friendly customer care</small></div></div>
    </div>
  </div>

  <!-- Categories -->
  <section class="section" id="categories">
    <div class="container">
      <div class="section-head">
        <div>
          <span class="kicker">A world of good finds</span>
          <h2>Shop by category</h2>
          <p class="sub">A little inspiration for whatever you're into.</p>
        </div>
        <a class="link" href="#products">Explore all <i class="fa-solid fa-arrow-right" aria-hidden="true"></i></a>
      </div>
      <div class="categories" id="categoryGrid"></div>
    </div>
  </section>

  <!-- Products -->
  <section class="section" id="products">
    <div class="container">
      <div class="section-head">
        <div>
          <span class="kicker">Picked for you</span>
          <h2>The latest &amp; greatest</h2>
          <p class="sub">Good design, great quality, and pieces you'll reach for again.</p>
        </div>
        <a class="link" href="#products" id="clearFilters">See everything <i class="fa-solid fa-arrow-right" aria-hidden="true"></i></a>
      </div>

      <div class="toolbar">
        <div class="filters" id="filters" role="group" aria-label="Filter products by category">
          <button class="filter active" data-filter="All" aria-pressed="true">All finds</button>
          <button class="filter" data-filter="Fashion" aria-pressed="false">Fashion</button>
          <button class="filter" data-filter="Tech" aria-pressed="false">Tech</button>
          <button class="filter" data-filter="Accessories" aria-pressed="false">Accessories</button>
          <button class="filter" data-filter="Home" aria-pressed="false">Home</button>
        </div>
        <select class="sort" id="sortSelect" aria-label="Sort products">
          <option value="featured">Sort: Featured</option>
          <option value="low">Price: Low to high</option>
          <option value="high">Price: High to low</option>
        </select>
      </div>

      <div class="products" id="productGrid" aria-live="polite"></div>
    </div>
  </section>

  <!-- Editorial -->
  <section class="section" id="story">
    <div class="container">
      <div class="section-head">
        <div>
          <span class="kicker">A little inspiration</span>
          <h2>Make room for good things.</h2>
          <p class="sub">Considered collections for every corner of your life.</p>
        </div>
      </div>
      <div class="editorial">
        <a class="editorial-card" href="#products">
          <img src="https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&w=1000&q=85" alt="Curated fashion collection" loading="lazy">
          <div class="editorial-copy"><small>Wear it well</small><h3>Everyday, elevated.</h3><span>Discover the edit →</span></div>
        </a>
        <a class="editorial-card" href="#products">
          <img src="https://images.unsplash.com/photo-1494438639946-1ebd1d20bf85?auto=format&fit=crop&w=1000&q=85" alt="Beautiful home details" loading="lazy">
          <div class="editorial-copy"><small>Live beautifully</small><h3>Details make a home.</h3><span>Find your little luxuries →</span></div>
        </a>
      </div>
    </div>
  </section>

  <!-- Deal -->
  <section class="section" id="deals">
    <div class="container">
      <div class="deal">
        <div class="deal-copy">
          <span class="kicker">The can't-miss moment</span>
          <h2>A little tech.<br>A lot of magic.</h2>
          <p>Powerful performance meets beautifully simple design. Make this week's standout find yours.</p>
          <div class="deal-price">$999 <del>$1,199</del></div>
          <div class="timer" aria-label="Deal ends in">
            <div class="time"><b id="hours">23</b><small>Hours</small></div>
            <div class="time"><b id="minutes">59</b><small>Mins</small></div>
            <div class="time"><b id="seconds">59</b><small>Secs</small></div>
          </div>
          <button class="btn btn-primary" id="dealButton">Add the deal to bag <i class="fa-solid fa-arrow-right" aria-hidden="true"></i></button>
        </div>
        <div class="deal-photo">
          <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1100&q=85" alt="Premium laptop on a desk" loading="lazy">
        </div>
      </div>
    </div>
  </section>

  <!-- Reviews -->
  <section class="section" id="reviews">
    <div class="container">
      <div class="section-head">
        <div>
          <span class="kicker">Kind words</span>
          <h2>Good things get shared.</h2>
          <p class="sub">A few notes from the NexusShop community.</p>
        </div>
      </div>
      <div class="reviews">
        <article class="review">
          <div class="stars" aria-label="5 out of 5 stars">★★★★★</div>
          <blockquote>“Beautifully curated products and a really smooth shopping experience. My new favourite place to browse.”</blockquote>
          <div class="person">Olivia Bennett<small>Verified customer</small></div>
        </article>
        <article class="review">
          <div class="stars" aria-label="5 out of 5 stars">★★★★★</div>
          <blockquote>“The quality exceeded my expectations. Everything arrived quickly and felt thoughtfully packaged.”</blockquote>
          <div class="person">James Wilson<small>Verified customer</small></div>
        </article>
        <article class="review">
          <div class="stars" aria-label="5 out of 5 stars">★★★★★</div>
          <blockquote>“Easy to find what I needed, lovely design, and genuinely helpful service. I'll definitely be back.”</blockquote>
          <div class="person">Sophia Carter<small>Verified customer</small></div>
        </article>
      </div>
    </div>
  </section>

  <!-- Newsletter -->
  <section class="section">
    <div class="container">
      <div class="newsletter">
        <div>
          <span class="kicker">A good email, occasionally</span>
          <h2>Stay in the know.</h2>
          <p>Fresh finds, thoughtful ideas and 10% off your first order.</p>
        </div>
        <div>
          <form class="newsletter-form" id="newsletterForm">
            <input id="newsletterEmail" type="email" placeholder="Your email address" aria-label="Your email address" required>
            <button class="btn btn-primary" type="submit">Count me in →</button>
          </form>
          <div class="message" id="newsletterMessage" role="status"></div>
        </div>
      </div>
    </div>
  </section>
</main>

<footer>
  <div class="container">
    <div class="footer-grid">
      <div class="footer-about">
        <a class="brand" href="#top">
          <span class="brand-mark" aria-hidden="true"><i class="fa-solid fa-n"></i></span>
          <span>Nexus<em>Shop.</em></span>
        </a>
        <p>Good finds for good days. Discover thoughtful essentials, everyday favourites and a little inspiration for wherever life takes you.</p>
      </div>
      <div class="footer-col">
        <b>Explore</b>
        <a href="#products">New arrivals</a>
        <a href="#categories">Categories</a>
        <a href="#deals">Special offers</a>
        <a href="#story">Our edit</a>
      </div>
      <div class="footer-col">
        <b>Customer care</b>
        <a href="#reviews">Reviews</a>
        <a href="#top">Shipping &amp; delivery</a>
        <a href="#top">Returns &amp; exchanges</a>
        <a href="#top">Contact us</a>
      </div>
      <div class="footer-col">
        <b>Say hello</b>
        <a href="mailto:hello@nexusshop.example">hello@nexusshop.example</a>
        <a href="#top">Monday – Friday</a>
        <a href="#top">9:00 AM – 6:00 PM</a>
      </div>
    </div>
    <div class="footer-bottom">
      <span>© <span id="year"></span> NexusShop. All good things reserved.</span>
      <span>Made for the everyday.</span>
    </div>
  </div>
</footer>

<!-- Cart drawer -->
<div class="cart-drawer" id="cartDrawer" aria-hidden="true">
  <div class="scrim" data-close-cart></div>
  <div class="panel" role="dialog" aria-modal="true" aria-labelledby="cartTitle">
    <div class="cart-head">
      <h3 id="cartTitle">Your bag</h3>
      <button class="icon-btn" data-close-cart aria-label="Close shopping bag"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button>
    </div>
    <div class="cart-items" id="cartItems"></div>
    <div class="cart-foot" id="cartFoot" hidden>
      <div class="cart-total"><span>Total</span><span id="cartTotal">$0</span></div>
      <button class="btn btn-primary btn-block" id="checkoutBtn">Checkout <i class="fa-solid fa-arrow-right" aria-hidden="true"></i></button>
    </div>
  </div>
</div>

<div class="toast" id="toast" role="status" aria-live="polite"></div>

<script>
(function () {
  "use strict";

  /* ---------- Data ---------- */
  const products = [
    {id:1, name:"The Everyday Leather Tote", category:"Fashion", price:89, old:119, rating:4.9, reviews:128, tag:"BESTSELLER", image:"https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=700&q=85"},
    {id:2, name:"Studio Wireless Headphones", category:"Tech", price:149, old:189, rating:4.8, reviews:96, tag:"POPULAR", image:"https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=700&q=85"},
    {id:3, name:"Minimal Ceramic Table Set", category:"Home", price:54, old:69, rating:4.7, reviews:74, tag:"NEW", image:"https://images.unsplash.com/photo-1578749556568-bc2c40e68b61?auto=format&fit=crop&w=700&q=85"},
    {id:4, name:"Classic Everyday Sneakers", category:"Fashion", price:78, old:99, rating:4.9, reviews:211, tag:"", image:"https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=700&q=85"},
    {id:5, name:"Sculpted Desk Lamp", category:"Home", price:64, old:82, rating:4.6, reviews:58, tag:"SALE", image:"https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=700&q=85"},
    {id:6, name:"Modern Timepiece", category:"Accessories", price:125, old:159, rating:4.8, reviews:87, tag:"LIMITED", image:"https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=700&q=85"},
    {id:7, name:"Compact Instant Camera", category:"Tech", price:99, old:129, rating:4.7, reviews:103, tag:"TRENDING", image:"https://images.unsplash.com/photo-1516035069371-29a1b244cc32?auto=format&fit=crop&w=700&q=85"},
    {id:8, name:"Soft Knit Weekend Throw", category:"Home", price:48, old:65, rating:4.9, reviews:142, tag:"", image:"https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=700&q=85"}
  ];

  const categories = [
    ["Fashion","fa-shirt","Style essentials"],
    ["Tech","fa-headphones","Smart everyday"],
    ["Accessories","fa-gem","Finishing touches"],
    ["Home","fa-house","Make it yours"],
    ["Beauty","fa-spa","Feel-good finds"],
    ["Gifts","fa-gift","Made to delight"]
  ];

  /* ---------- State ---------- */
  let filter = "All";
  let wishlist = new Set();
  let cart = new Map(); // id -> qty
  let toastTimer;
  let lastFocus = null;

  const $ = (sel, root = document) => root.querySelector(sel);
  const productGrid = $("#productGrid");
  const searchInput = $("#searchInput");

  /* ---------- Helpers ---------- */
  function money(n) { return "$" + n.toLocaleString("en-US"); }

  function toast(message) {
    const el = $("#toast");
    el.textContent = message;
    el.classList.add("show");
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => el.classList.remove("show"), 2400);
  }

  function cartCount() {
    let n = 0;
    cart.forEach(q => n += q);
    return n;
  }

  function updateBadges() {
    const c = cartCount();
    const cartBadge = $("#cartCount");
    cartBadge.textContent = c;
    cartBadge.hidden = c === 0;
    $("#cartButton").setAttribute("aria-label", c ? `Open shopping bag, ${c} item${c === 1 ? "" : "s"}` : "Open shopping bag");

    const w = wishlist.size;
    const wishBadge = $("#wishCount");
    wishBadge.textContent = w;
    wishBadge.hidden = w === 0;
  }

  /* ---------- Focus trap for drawers ---------- */
  function trapFocus(container, event) {
    if (event.key !== "Tab") return;
    const focusable = container.querySelectorAll(
      'a[href], button:not([disabled]), input:not([disabled]), select:not([disabled]), [tabindex]:not([tabindex="-1"])'
    );
    if (!focusable.length) return;
    const first = focusable[0], last = focusable[focusable.length - 1];
    if (event.shiftKey && document.activeElement === first) { event.preventDefault(); last.focus(); }
    else if (!event.shiftKey && document.activeElement === last) { event.preventDefault(); first.focus(); }
  }

  function openOverlay(el, focusTarget) {
    lastFocus = document.activeElement;
    el.classList.add("open");
    el.setAttribute("aria-hidden", "false");
    document.body.style.overflow = "hidden";
    const focusEl = focusTarget || el.querySelector("button, a, input");
    if (focusEl) focusEl.focus();
  }

  function closeOverlay(el) {
    el.classList.remove("open");
    el.setAttribute("aria-hidden", "true");
    if (!document.querySelector(".nav-drawer.open, .cart-drawer.open")) {
      document.body.style.overflow = "";
    }
    if (lastFocus && document.contains(lastFocus)) lastFocus.focus();
  }

  /* ---------- Render categories ---------- */
  function renderCategories() {
    $("#categoryGrid").innerHTML = categories.map(([name, icon, sub]) =>
      `<button class="category" data-category="${name}">
        <i class="fa-solid ${icon}" aria-hidden="true"></i>
        <strong>${name}</strong>
        <small>${sub}</small>
      </button>`
    ).join("");
  }

  /* ---------- Render products ---------- */
  function filteredList() {
    const query = searchInput.value.trim().toLowerCase();
    let list = products.filter(p =>
      (filter === "All" || p.category === filter) &&
      (p.name + " " + p.category).toLowerCase().includes(query)
    );
    const sort = $("#sortSelect").value;
    if (sort === "low") list = [...list].sort((a, b) => a.price - b.price);
    if (sort === "high") list = [...list].sort((a, b) => b.price - a.price);
    return list;
  }

  function productCard(p) {
    const saved = wishlist.has(p.id);
    return `<article class="product">
      <div class="photo">
        <img src="${p.image}" alt="${p.name}" loading="lazy">
        ${p.tag ? `<span class="tag ${p.tag === "SALE" ? "sale" : ""}">${p.tag}</span>` : ""}
        <button class="wish ${saved ? "on" : ""}" data-wish="${p.id}" aria-label="${saved ? "Remove" : "Add"} ${p.name} ${saved ? "from" : "to"} wishlist" aria-pressed="${saved}">
          <i class="${saved ? "fa-solid" : "fa-regular"} fa-heart" aria-hidden="true"></i>
        </button>
      </div>
      <div class="info">
        <div class="cat">${p.category}</div>
        <div class="name">${p.name}</div>
        <div class="rating">★ <span>${p.rating} (${p.reviews} reviews)</span></div>
        <div class="price-row">
          <span class="price">${money(p.price)}</span>
          ${p.old ? `<span class="old">${money(p.old)}</span>` : ""}
        </div>
        <button class="add" data-add="${p.id}">
          <i class="fa-solid fa-plus" aria-hidden="true"></i> Add to bag
        </button>
      </div>
    </article>`;
  }

  function renderProducts() {
    const list = filteredList();
    productGrid.innerHTML = list.length
      ? list.map(productCard).join("")
      : `<div class="empty">No finds just yet. Try another search or category.</div>`;
  }

  function setFilter(value) {
    filter = value;
    document.querySelectorAll(".filter").forEach(b => {
      const active = b.dataset.filter === value;
      b.classList.toggle("active", active);
      b.setAttribute("aria-pressed", String(active));
    });
    renderProducts();
  }

  /* ---------- Cart ---------- */
  function addToCart(id, qty = 1) {
    cart.set(id, (cart.get(id) || 0) + qty);
    updateBadges();
    renderCart();
  }

  function setQty(id, qty) {
    if (qty <= 0) cart.delete(id);
    else cart.set(id, qty);
    updateBadges();
    renderCart();
  }

  function renderCart() {
    const itemsEl = $("#cartItems");
    const foot = $("#cartFoot");
    if (cart.size === 0) {
      itemsEl.innerHTML = `<div class="cart-empty">Your bag is waiting for something lovely.</div>`;
      foot.hidden = true;
      return;
    }
    let total = 0;
    itemsEl.innerHTML = [...cart.entries()].map(([id, qty]) => {
      const p = products.find(x => x.id === id);
      if (!p) return "";
      total += p.price * qty;
      return `<div class="cart-item">
        <img src="${p.image}" alt="${p.name}">
        <div class="cart-item-info">
          <strong>${p.name}</strong>
          <small>${money(p.price)} each</small>
          <div class="qty">
            <button data-qty="${id}" data-delta="-1" aria-label="Decrease quantity of ${p.name}">−</button>
            <span aria-live="polite">${qty}</span>
            <button data-qty="${id}" data-delta="1" aria-label="Increase quantity of ${p.name}">+</button>
          </div>
          <div><button class="cart-remove" data-remove="${id}">Remove</button></div>
        </div>
        <div class="cart-item-price">${money(p.price * qty)}</div>
      </div>`;
    }).join("");
    $("#cartTotal").textContent = money(total);
    foot.hidden = false;
  }

  /* ---------- Wishlist view ---------- */
  function showWishlist() {
    searchInput.value = "";
    setFilter("All");
    const saved = products.filter(p => wishlist.has(p.id));
    productGrid.innerHTML = saved.length
      ? saved.map(productCard).join("")
      : `<div class="empty">Your wishlist is ready for its first lovely find.</div>`;
    document.getElementById("products").scrollIntoView({ behavior: "smooth" });
  }

  /* ---------- Event wiring ---------- */
  $("#categoryGrid").addEventListener("click", e => {
    const btn = e.target.closest("[data-category]");
    if (!btn) return;
    setFilter(btn.dataset.category);
    document.getElementById("products").scrollIntoView({ behavior: "smooth" });
  });

  $("#filters").addEventListener("click", e => {
    const btn = e.target.closest("[data-filter]");
    if (btn) setFilter(btn.dataset.filter);
  });

  productGrid.addEventListener("click", e => {
    const addBtn = e.target.closest("[data-add]");
    if (addBtn) {
      const id = Number(addBtn.dataset.add);
      const p = products.find(x => x.id === id);
      addToCart(id);
      toast(`${p.name} added to your bag`);
      return;
    }
    const wishBtn = e.target.closest("[data-wish]");
    if (wishBtn) {
      const id = Number(wishBtn.dataset.wish);
      const p = products.find(x => x.id === id);
      if (wishlist.has(id)) {
        wishlist.delete(id);
        toast(`Removed ${p.name} from wishlist`);
      } else {
        wishlist.add(id);
        toast(`Saved ${p.name} to your wishlist`);
      }
      updateBadges();
      renderProducts();
    }
  });

  searchInput.addEventListener("input", renderProducts);
  $("#sortSelect").addEventListener("change", renderProducts);

  $("#clearFilters").addEventListener("click", e => {
    e.preventDefault();
    searchInput.value = "";
    setFilter("All");
  });

  $("#wishlistTop").addEventListener("click", showWishlist);

  $("#dealButton").addEventListener("click", () => {
    addToCart(7);
    toast("The special deal was added to your bag");
  });

  /* Cart drawer */
  const cartDrawer = $("#cartDrawer");
  $("#cartButton").addEventListener("click", () => {
    renderCart();
    openOverlay(cartDrawer, cartDrawer.querySelector("[data-close-cart]"));
  });
  cartDrawer.addEventListener("click", e => {
    if (e.target.closest("[data-close-cart]")) closeOverlay(cartDrawer);
    const qtyBtn = e.target.closest("[data-qty]");
    if (qtyBtn) {
      const id = Number(qtyBtn.dataset.qty);
      const delta = Number(qtyBtn.dataset.delta);
      setQty(id, (cart.get(id) || 0) + delta);
      return;
    }
    const removeBtn = e.target.closest("[data-remove]");
    if (removeBtn) {
      const id = Number(removeBtn.dataset.remove);
      const p = products.find(x => x.id === id);
      setQty(id, 0);
      toast(`Removed ${p ? p.name : "item"} from your bag`);
    }
  });
  cartDrawer.addEventListener("keydown", e => trapFocus(cartDrawer.querySelector(".panel"), e));

  $("#checkoutBtn").addEventListener("click", () => {
    toast("Checkout is a demo — your bag is saved for now.");
  });

  /* Mobile nav drawer */
  const navDrawer = $("#navDrawer");
  const menuToggle = $("#menuToggle");
  function openNav() {
    openOverlay(navDrawer, menuToggle);
    menuToggle.setAttribute("aria-expanded", "true");
  }
  function closeNav() {
    closeOverlay(navDrawer);
    menuToggle.setAttribute("aria-expanded", "false");
  }
  menuToggle.addEventListener("click", () => {
    if (navDrawer.classList.contains("open")) closeNav(); else openNav();
  });
  navDrawer.addEventListener("click", e => {
    if (e.target.closest("[data-close-nav]")) closeNav();
    if (e.target.closest("a")) closeNav();
  });
  navDrawer.addEventListener("keydown", e => trapFocus(navDrawer.querySelector(".panel"), e));

  document.addEventListener("keydown", e => {
    if (e.key === "Escape") {
      if (cartDrawer.classList.contains("open")) closeOverlay(cartDrawer);
      if (navDrawer.classList.contains("open")) closeNav();
    }
  });

  /* Newsletter */
  $("#newsletterForm").addEventListener("submit", e => {
    e.preventDefault();
    const email = $("#newsletterEmail");
    if (!email.checkValidity()) { email.reportValidity(); return; }
    $("#newsletterMessage").textContent = "You're on the list — keep an eye on your inbox!";
    email.value = "";
  });

  /* Countdown */
  let seconds = 24 * 60 * 60;
  function tick() {
    $("#hours").textContent = String(Math.floor(seconds / 3600)).padStart(2, "0");
    $("#minutes").textContent = String(Math.floor((seconds % 3600) / 60)).padStart(2, "0");
    $("#seconds").textContent = String(seconds % 60).padStart(2, "0");
    if (seconds > 0) seconds--;
  }
  tick();
  setInterval(tick, 1000);

  /* Theme */
  const themeToggle = $("#themeToggle");
  const savedTheme = localStorage.getItem("nexusshop-theme");
  const initialTheme = savedTheme || (window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light");

  function applyTheme(theme) {
    document.documentElement.dataset.theme = theme;
    const dark = theme === "dark";
    themeToggle.innerHTML = `<i class="fa-solid ${dark ? "fa-sun" : "fa-moon"}" aria-hidden="true"></i>`;
    const label = dark ? "Switch to light theme" : "Switch to dark theme";
    themeToggle.setAttribute("aria-label", label);
    themeToggle.title = label;
    document.querySelector('meta[name="theme-color"]').content = dark ? "#11151b" : "#f7f6f2";
  }
  applyTheme(initialTheme);
  themeToggle.addEventListener("click", () => {
    const next = document.documentElement.dataset.theme === "dark" ? "light" : "dark";
    applyTheme(next);
    localStorage.setItem("nexusshop-theme", next);
  });

  /* Init */
  $("#year").textContent = new Date().getFullYear();
  renderCategories();
  renderProducts();
  updateBadges();
  renderCart();
})();
</script>
</body>
</html>
