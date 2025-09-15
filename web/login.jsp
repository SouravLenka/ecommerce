<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Sera - Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            margin: 0;
            height: 100vh;
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #121212;
            color: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;
        }

        /* Background tech elements */
        .bg-tech { position: absolute; top:0; left:0; width:100%; height:100%; z-index:0; overflow:hidden; }
        .line { position:absolute; background: rgba(13,110,253,0.3); width:2px; height:100%; animation: slide 10s linear infinite; }
        .line:nth-child(1){ left:10%; animation-delay:0s; }
        .line:nth-child(2){ left:30%; animation-delay:2s; }
        .line:nth-child(3){ left:50%; animation-delay:4s; }
        .line:nth-child(4){ left:70%; animation-delay:6s; }
        .line:nth-child(5){ left:90%; animation-delay:8s; }
        @keyframes slide { 0%{top:-100%;} 100%{top:100%;} }

        .circle { position:absolute; border-radius:50%; background: rgba(13,110,253,0.2); width:80px; height:80px; animation: float 15s linear infinite; }
        .circle:nth-child(6){ top:20%; left:15%; animation-delay:0s; }
        .circle:nth-child(7){ top:60%; left:70%; animation-delay:5s; }
        .circle:nth-child(8){ top:40%; left:50%; animation-delay:10s; }
        @keyframes float { 0%{transform:translateY(0) translateX(0);} 50%{transform:translateY(-20px) translateX(15px);} 100%{transform:translateY(0) translateX(0);} }

        /* Form container */
        .form-container {
            position: relative;
            z-index:1;
            width:400px;
            padding:40px;
            background:#1e1e1e;
            border-radius:15px;
            box-shadow:0 10px 25px rgba(0,0,0,0.6);
            text-align:center;
            animation: fadeIn 1s ease forwards;
        }
        @keyframes fadeIn { 0%{opacity:0; transform:translateY(-20px);} 100%{opacity:1; transform:translateY(0);} }

        h2 { color:#0d6efd; margin-bottom: 20px; }
        label { font-weight:500; }
        .btn-primary { background-color:#0d6efd; border:none; font-weight:600; transition: transform 0.2s, background-color 0.3s, box-shadow 0.3s; }
        .btn-primary:hover { background-color:#0056b3; transform:scale(1.05); box-shadow:0 5px 15px rgba(0,0,0,0.4); }
        a.text-info:hover { text-decoration:underline; color:#66b0ff; }

        /* Floating Home button */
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
        .btn-home:hover { background-color: #6F8FAF; transform: scale(1.05); }

        @media(max-width:768px){ body{flex-direction:column; justify-content:flex-start; padding-top:50px;} .form-container{width:90%;} }
    </style>
</head>
<body>
    <!-- Background -->
    <div class="bg-tech">
        <div class="line"></div><div class="line"></div><div class="line"></div><div class="line"></div><div class="line"></div>
        <div class="circle"></div><div class="circle"></div><div class="circle"></div>
    </div>

    <!-- Floating Home Button -->
    <a href="index.jsp" class="btn-home">Home</a>

    <!-- Form -->
    <div class="form-container">
        <h2>Login</h2>
        <form action="LoginServlet" method="post">
            <div class="mb-3">
                <label>Email</label>
                <input type="email" class="form-control" name="email" required>
            </div>
            <div class="mb-3">
                <label>Password</label>
                <input type="password" class="form-control" name="password" required>
            </div>
            <button type="submit" class="btn btn-primary w-100">Login</button>
        </form>
        <p class="mt-3">Don’t have an account? <a href="register.jsp" class="text-info">Sign Up</a></p>
    </div>
</body>
</html>
