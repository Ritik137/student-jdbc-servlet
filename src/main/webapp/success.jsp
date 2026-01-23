<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Success</title>

<style>
  :root{
    --bg1:#0f172a;
    --bg2:#111827;
    --card:#0b1220cc;
    --accent:#22c55e;
    --accent2:#7c3aed;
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
      radial-gradient(900px 500px at 10% 10%, rgba(34,197,94,.25), transparent 60%),
      radial-gradient(800px 500px at 90% 30%, rgba(124,58,237,.25), transparent 55%),
      linear-gradient(180deg, var(--bg1), var(--bg2));
  }

  .card{
    width:min(420px, 92vw);
    background:linear-gradient(180deg, rgba(11,18,32,.85), rgba(11,18,32,.65));
    border:1px solid rgba(36,48,71,.8);
    border-radius:var(--radius);
    box-shadow:var(--shadow);
    padding:32px 28px;
    text-align:center;
    animation: pop .6s cubic-bezier(.2,.9,.2,1);
    backdrop-filter: blur(10px);
  }

  @keyframes pop{
    from{ transform: scale(.9) translateY(20px); opacity:0; }
    to{ transform: scale(1) translateY(0); opacity:1; }
  }

  .check{
    width:72px;
    height:72px;
    border-radius:50%;
    display:grid;
    place-items:center;
    margin:0 auto 16px;
    background:rgba(34,197,94,.15);
    border:2px solid var(--accent);
    box-shadow:0 0 0 6px rgba(34,197,94,.15);
    animation: pulse 1.6s ease-in-out infinite;
    font-size:36px;
  }

  @keyframes pulse{
    0%,100%{ transform: scale(1); }
    50%{ transform: scale(1.1); }
  }

  h2{
    margin:10px 0 6px;
    font-size:26px;
    color:#bbf7d0;
  }

  p{
    margin:0 0 18px;
    color:var(--muted);
    font-size:14px;
  }

  .count{
    font-size:15px;
    margin-bottom:22px;
    color:#e5e7eb;
  }

  a{
    display:inline-block;
    padding:12px 18px;
    border-radius:12px;
    text-decoration:none;
    font-weight:700;
    color:white;
    background:linear-gradient(135deg, var(--accent2), #2563eb);
    box-shadow:0 14px 30px rgba(124,58,237,.3);
    transition:transform .2s ease, box-shadow .2s ease;
  }

  a:hover{
    transform: translateY(-2px);
    box-shadow:0 18px 40px rgba(124,58,237,.45);
  }

</style>
</head>

<body>

  <div class="card">
    <div class="check">✔</div>

    <h2>Saved Successfully</h2>
    <p>Your data has been stored safely</p>

    <div class="count">
      Rows inserted: <strong>${rows}</strong>
    </div>

    <a href="student-form.jsp">➕ Add Another Student</a>
  </div>

</body>
</html>
