<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Student Form</title>

  <style>
    :root{
      --bg1:#0f172a;
      --bg2:#111827;
      --card:#0b1220cc;
      --stroke:#243047;
      --text:#e5e7eb;
      --muted:#9ca3af;
      --accent:#7c3aed;
      --accent2:#22c55e;
      --danger:#ef4444;
      --shadow: 0 20px 60px rgba(0,0,0,.45);
      --radius:16px;
    }

    *{ box-sizing:border-box; }
    body{
      margin:0;
      min-height:100vh;
      display:grid;
      place-items:center;
      color:var(--text);
      font-family: ui-sans-serif, system-ui, -apple-system, Segoe UI, Roboto, Arial, "Noto Sans", "Apple Color Emoji", "Segoe UI Emoji";
      background:
        radial-gradient(1200px 600px at 10% 10%, rgba(124,58,237,.25), transparent 60%),
        radial-gradient(900px 500px at 90% 30%, rgba(34,197,94,.18), transparent 55%),
        radial-gradient(800px 500px at 50% 90%, rgba(59,130,246,.14), transparent 55%),
        linear-gradient(180deg, var(--bg1), var(--bg2));
      overflow-x:hidden;
    }

    /* floating blobs */
    .blob{
      position:fixed;
      width:420px; height:420px;
      border-radius:50%;
      filter: blur(40px);
      opacity:.25;
      z-index:-1;
      animation: float 10s ease-in-out infinite;
    }
    .blob.one{ left:-140px; top:-120px; background:rgba(124,58,237,.9); }
    .blob.two{ right:-160px; top:120px; background:rgba(34,197,94,.85); animation-duration: 12s; }
    .blob.three{ left:30%; bottom:-180px; background:rgba(59,130,246,.85); animation-duration: 14s; }

    @keyframes float{
      0%,100%{ transform: translateY(0) translateX(0) scale(1); }
      50%{ transform: translateY(-22px) translateX(18px) scale(1.06); }
    }

    .wrap{
      width:min(980px, 92vw);
      display:grid;
      grid-template-columns: 1.05fr .95fr;
      gap:22px;
      align-items:stretch;
      animation: pageIn .8s cubic-bezier(.2,.9,.2,1) both;
    }
    @keyframes pageIn{
      from{ opacity:0; transform: translateY(16px); }
      to{ opacity:1; transform: translateY(0); }
    }

    .panel{
      background: linear-gradient(180deg, rgba(11,18,32,.78), rgba(11,18,32,.55));
      border:1px solid rgba(36,48,71,.75);
      box-shadow: var(--shadow);
      border-radius: var(--radius);
      overflow:hidden;
      position:relative;
      backdrop-filter: blur(10px);
    }

    .left{
      padding:26px 26px 22px;
    }

    .brand{
      display:flex;
      align-items:center;
      gap:12px;
      margin-bottom:10px;
    }
    .logo{
      width:44px; height:44px;
      border-radius:12px;
      background:
        radial-gradient(circle at 30% 30%, rgba(255,255,255,.35), transparent 55%),
        linear-gradient(135deg, var(--accent), #2563eb);
      box-shadow: 0 10px 28px rgba(124,58,237,.25);
      position:relative;
      overflow:hidden;
    }
    .logo::after{
      content:"";
      position:absolute;
      inset:-40%;
      background: linear-gradient(120deg, transparent 35%, rgba(255,255,255,.35), transparent 65%);
      transform: rotate(18deg);
      animation: shine 2.4s ease-in-out infinite;
    }
    @keyframes shine{
      0%{ transform: translateX(-40%) rotate(18deg); opacity:.0; }
      40%{ opacity:.7; }
      100%{ transform: translateX(40%) rotate(18deg); opacity:0; }
    }

    h2{
      margin:0;
      font-size: 26px;
      letter-spacing:.2px;
    }
    .subtitle{
      margin:6px 0 18px;
      color:var(--muted);
      line-height:1.4;
      font-size: 14px;
    }

    form{
      display:grid;
      gap:14px;
    }

    .field{
      position:relative;
    }
    .field label{
      display:block;
      font-size:12px;
      color:rgba(229,231,235,.85);
      margin:0 0 6px;
      letter-spacing:.3px;
    }
    .field input{
      width:100%;
      padding: 12px 12px 12px 42px;
      border-radius: 12px;
      border: 1px solid rgba(36,48,71,.9);
      background: rgba(15,23,42,.55);
      color: var(--text);
      outline:none;
      transition: transform .2s ease, border-color .2s ease, box-shadow .2s ease, background .2s ease;
    }
    .field input::placeholder{ color: rgba(156,163,175,.7); }

    .field input:focus{
      border-color: rgba(124,58,237,.85);
      box-shadow: 0 0 0 4px rgba(124,58,237,.18);
      background: rgba(15,23,42,.75);
      transform: translateY(-1px);
    }

    /* icon bubbles (pure CSS) */
    .icon{
      position:absolute;
      left:12px;
      top: 32px;
      width:22px;
      height:22px;
      border-radius: 10px;
      display:grid;
      place-items:center;
      background: rgba(124,58,237,.12);
      border: 1px solid rgba(124,58,237,.25);
      color: rgba(229,231,235,.9);
      font-size: 12px;
      pointer-events:none;
      transition: transform .2s ease, background .2s ease;
    }
    .field:focus-within .icon{
      transform: translateY(-1px) scale(1.06);
      background: rgba(124,58,237,.18);
    }

    .row{
      display:grid;
      grid-template-columns: 1fr 1fr;
      gap:14px;
    }

    .actions{
      display:flex;
      gap:12px;
      align-items:center;
      margin-top:6px;
    }

    button{
      border:none;
      cursor:pointer;
      padding: 12px 14px;
      border-radius: 12px;
      font-weight: 700;
      letter-spacing:.2px;
      transition: transform .18s ease, box-shadow .18s ease, filter .18s ease;
      will-change: transform;
    }

    .btn-primary{
      flex:1;
      color:white;
      background: linear-gradient(135deg, var(--accent), #2563eb);
      box-shadow: 0 14px 30px rgba(124,58,237,.22);
      position:relative;
      overflow:hidden;
    }
    .btn-primary::after{
      content:"";
      position:absolute;
      inset:-40%;
      background: linear-gradient(120deg, transparent 35%, rgba(255,255,255,.35), transparent 65%);
      transform: translateX(-30%) rotate(18deg);
      opacity:.0;
      transition: opacity .2s ease;
    }
    .btn-primary:hover{
      transform: translateY(-1px);
      box-shadow: 0 18px 40px rgba(124,58,237,.28);
    }
    .btn-primary:hover::after{ opacity:1; animation: btnShine 1.2s ease; }
    @keyframes btnShine{
      0%{ transform: translateX(-35%) rotate(18deg); }
      100%{ transform: translateX(35%) rotate(18deg); }
    }

    .btn-secondary{
      color: rgba(229,231,235,.9);
      background: rgba(15,23,42,.55);
      border:1px solid rgba(36,48,71,.9);
    }
    .btn-secondary:hover{ transform: translateY(-1px); filter: brightness(1.08); }

    .hint{
      color: rgba(156,163,175,.85);
      font-size: 12px;
      line-height: 1.4;
    }

    /* Right info panel */
    .right{
      padding:22px 22px 18px;
      display:flex;
      flex-direction:column;
      gap:14px;
    }
    .badge{
      display:inline-flex;
      align-items:center;
      gap:8px;
      padding: 8px 10px;
      width:max-content;
      border-radius: 999px;
      border: 1px solid rgba(36,48,71,.85);
      background: rgba(15,23,42,.55);
      color: rgba(229,231,235,.92);
      font-size:12px;
    }
    .dot{
      width:8px; height:8px; border-radius:50%;
      background: var(--accent2);
      box-shadow: 0 0 0 4px rgba(34,197,94,.12);
      animation: pulse 1.6s ease-in-out infinite;
    }
    @keyframes pulse{
      0%,100%{ transform: scale(1); opacity: .9; }
      50%{ transform: scale(1.35); opacity: 1; }
    }

    .card{
      border-radius: 14px;
      padding: 14px 14px;
      border: 1px solid rgba(36,48,71,.85);
      background: rgba(15,23,42,.45);
      transition: transform .2s ease, border-color .2s ease;
    }
    .card:hover{
      transform: translateY(-2px);
      border-color: rgba(124,58,237,.45);
    }
    .card h3{
      margin:0 0 6px;
      font-size: 14px;
      letter-spacing:.2px;
    }
    .card p{
      margin:0;
      color: rgba(156,163,175,.9);
      font-size: 13px;
      line-height: 1.5;
    }

    .mini{
      display:flex;
      gap:10px;
      align-items:flex-start;
    }
    .mini .pill{
      width:34px;height:34px;border-radius:12px;
      display:grid;place-items:center;
      background: rgba(124,58,237,.12);
      border: 1px solid rgba(124,58,237,.25);
      flex:0 0 auto;
    }

    /* Responsive */
    @media (max-width: 860px){
      .wrap{ grid-template-columns: 1fr; }
      .row{ grid-template-columns: 1fr; }
      .right{ display:none; }
    }

    /* Reduced motion */
    @media (prefers-reduced-motion: reduce){
      *{ animation:none !important; transition:none !important; }
    }
  </style>
</head>

<body>
  <div class="blob one"></div>
  <div class="blob two"></div>
  <div class="blob three"></div>

  <div class="wrap">
    <section class="panel left">
      <div class="brand">
        <div class="logo" aria-hidden="true"></div>
        <div>
          <h2>Student Registration</h2>
          <div class="subtitle">Fill details and submit — data will be saved securely in the database.</div>
        </div>
      </div>

      <form action="student/create" method="post" autocomplete="on">
        <div class="row">
          <div class="field">
            <label for="name">Name</label>
            <span class="icon" aria-hidden="true">N</span>
            <input id="name" type="text" name="name" placeholder="Enter full name" required>
          </div>

          <div class="field">
            <label for="phone">Phone</label>
            <span class="icon" aria-hidden="true">☎</span>
            <input id="phone" type="text" name="phone" placeholder="e.g. 98765 43210">
          </div>
        </div>

        <div class="field">
          <label for="email">Email</label>
          <span class="icon" aria-hidden="true">@</span>
          <input id="email" type="email" name="email" placeholder="name@example.com" required>
        </div>

        <div class="field">
          <label for="password">Password</label>
          <span class="icon" aria-hidden="true">🔒</span>
          <input id="password" type="password" name="password" placeholder="Create a strong password" required>
        </div>

        <div class="field">
          <label for="address">Address</label>
          <span class="icon" aria-hidden="true">⌂</span>
          <input id="address" type="text" name="address" placeholder="House no, Street, City">
        </div>

        <div class="field">
          <label for="dob">Date of Birth</label>
          <span class="icon" aria-hidden="true">📅</span>
          <input id="dob" type="text" name="dob" placeholder="YYYY-MM-DD">
        </div>

        <div class="actions">
          <button class="btn-primary" type="submit">Submit</button>
          <button class="btn-secondary" type="reset">Reset</button>
        </div>

        <div class="hint">
          Tip: Use a real email format. If you're testing, try multiple entries with different emails (email is unique).
        </div>
      </form>
    </section>

    <aside class="panel right">
      <div class="badge"><span class="dot"></span> Live Demo Form</div>

      <div class="card mini">
        <div class="pill">⚡</div>
        <div>
          <h3>Fast & Clean UI</h3>
          <p>Modern layout with smooth transitions, focus states, and responsive design.</p>
        </div>
      </div>

      <div class="card mini">
        <div class="pill">🛡</div>
        <div>
          <h3>Secure by Design</h3>
          <p>PreparedStatement pattern avoids SQL injection. You can add password hashing next.</p>
        </div>
      </div>

      <div class="card mini">
        <div class="pill">🗄</div>
        <div>
          <h3>Database Ready</h3>
          <p>Submit the form to save student details into MySQL via JDBC + Servlet.</p>
        </div>
      </div>

      <div class="card">
        <h3>Next Up</h3>
        <p>Add list / update / delete pages and turn this into a complete CRUD application.</p>
      </div>
    </aside>
  </div>
</body>
</html>
