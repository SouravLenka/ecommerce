<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Sign Up</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color:#121212; color:#fff; font-family:'Segoe UI', Arial, sans-serif; overflow-x:hidden; }

        .background-tech { position:fixed; top:0; left:0; width:100%; height:100%; background: linear-gradient(135deg,#0d6efd,#6610f2,#0d6efd); background-size:400% 400%; animation: gradientMove 15s ease infinite; z-index:-1; clip-path: polygon(0 0, 100% 0, 100% 50%, 0 100%); }
        @keyframes gradientMove { 0%{background-position:0% 50%;} 50%{background-position:100% 50%;} 100%{background-position:0% 50%;} }

        .form-container { max-width:450px; margin:80px auto; padding:35px; background:rgba(30,30,30,0.95); border-radius:15px; box-shadow:0 10px 30px rgba(0,0,0,0.6); position:relative; text-align:center; }

        h2 { color:#0d6efd; text-align:center; margin-bottom:20px; text-shadow:1px 1px 5px rgba(0,0,0,0.5); }
        .form-control { background:#1e1e1e; border:1px solid #333; color:#f1f1f1; }
        .form-control:focus { background:#2a2a2a; border-color:#0d6efd; box-shadow:0 0 5px #0d6efd; }

        .btn-primary { background-color:#0d6efd; border:none; font-weight:600; transition:background-color 0.3s, transform 0.2s; }
        .btn-primary:hover { background-color:#0056b3; transform:scale(1.05); }

        a.text-info { color:#0d6efd; transition:color 0.3s; }
        a.text-info:hover { color:#66b0ff; }

        .btn-home { 
            position: absolute;
            top: 20px;
            left: 20px;
            z-index: 2;
            color: #fff;
            border: none;
            padding: 8px 15px;
            font-weight: 600;
            border-radius: 5px;
            transition: transform 0.2s, background-color 0.3s; 
        }
        .btn-home:hover { background-color:#6F8FAF; transform: scale(1.05); }

        @media (max-width:576px) { .form-container { margin:40px 20px; padding:25px; } }
    </style>
</head>
<body>
    <div class="background-tech"></div>

    <!-- Floating Home Button -->
    <a href="index.jsp" class="btn-home">Home</a>

    <div class="container">
        <div class="form-container">
            <h2>Create Account</h2>
            <form action="RegisterServlet" method="post">
                <div class="mb-3"><label>Name</label><input type="text" class="form-control" name="name" required></div>
                <div class="mb-3"><label>Email</label><input type="email" class="form-control" name="email" required></div>
                <div class="mb-3"><label>Password</label><input type="password" class="form-control" name="password" required></div>
                <div class="mb-3"><label>Phone</label><input type="text" class="form-control" name="phone"></div>
                <button type="submit" class="btn btn-primary w-100">Sign Up</button>
            </form>
            <p class="mt-3 text-center">Already have an account? <a href="login.jsp" class="text-info">Login</a></p>
        </div>
    </div>
</body>
</html>
