<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Error</title>

<style>
  :root{
    --bg1:#0f172a;
    --bg2:#111827;
    --card:#0b1220cc;
    --danger:#ef4444;
    --accent:#7c3aed;
    --text:#e5e7eb;
    --muted:#9ca3af;
    --shadow:0 20px 60px rgba(0,0,0,.45);
    --radius:18px;
  }

  *{ box-sizing:border-box; }

  body{
    margin:0;
    min-height:100vh;
    display:grid;
    place-items:center;
    font-family: system-ui, -apple-system, Segoe UI, Roboto, Arial;
    color:var(--text);
    background:
      radial-gradient(900px 500px at 10% 10%, rgba(239,68,68,.25), transparent 60%),
      radial-gradient(800px 500px at 90% 30%, rgba(124,58,237,.25), transparent 55%),
      linear-gradient(180deg, var(--bg1), var(--bg2));
  }

  .card{
    width:min(460px, 92vw);
    background:linear-gradient(180deg, rgba(11,18,32,.85), rgba(11,18,32,.65));
    border:1px solid rgba(36,48,71,.8);
    border-radius:var(--radius);
    box-shadow:var(--shadow);
    padding:32px 28px;
    text-align:center;
    animation: shakeIn .7s cubic-bezier(.2,.9,.2,1);
    backdrop-filter: blur(10px);
  }

  @keyframes shakeIn{
    0%{ transform: translateY(20px) scale(.9); opacity:0; }
    40%{ transform: translateX(-6px); }
    60%{ transform: translateX(6px); }
    100%{ transform: translateY(0) scale(1); opacity:1; }
  }

  .cross{
    width:72px;
    height:72px;
    border-radius:50%;
    display:grid;
    place-items:center;
    margin:0 auto 16px;
    background:rgba(239,68,68,.15);
    border:2px solid var(--danger);
    box-shadow:0 0 0 6px rgba(239,68,68,.15);
    font-size:36px;
    animation: pulse 1.5s ease-in-out infinite;
  }

  @keyframes pulse{
    0%,100%{ transform: scale(1); }
    50%{ transform: scale(1.12); }
  }

  h2{
    margin:10px 0 8px;
    font-size:26px;
    color:#fecaca;
  }

  .msg{
    margin:0 0 18px;
    color:var(--muted);
    font-size:14px;
    line-height:1.5;
    word-break: break-word;
  }

  .actions{
    display:flex;
    gap:12px;
    justify-content:center;
    flex-wrap:wrap;
  }

  a{
    padding:12px 18px;
    border-radius:12px;
    text-decoration:none;
    font-weight:700;
    color:white;
    background:linear-gradient(135deg, var(--accent), #2563eb);
    box-shadow:0 14px 30px rgba(124,58,237,.3);
    transition:transform .2s ease, box-shadow .2s ease;
  }

  a.secondary{
    background:rgba(15,23,42,.6);
    border:1px solid rgba(36,48,71,.8);
    box-shadow:none;
  }

  a:hover{
    transform: translateY(-2px);
    box-shadow:0 18px 40px rgba(124,58,237,.45);
  }

  a.secondary:hover{
    box-shadow:none;
    filter:brightness(1.1);
  }

</style>
</head>

<body>

  <div class="card">
    <div class="cross">✖</div>

    <h2>Something went wrong</h2>

    <div class="msg">
      ${error}
    </div>

    <div class="actions">
      <a href="student-form.jsp">🔙 Go Back</a>
      <a class="secondary" href="student-form.jsp">🔁 Try Again</a>
    </div>
  </div>

</body>
</html>
