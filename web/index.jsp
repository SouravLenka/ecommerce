<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, model.Product" %>
<%
    // Initialize product list (normally from DB)
    List<Product> products = (List<Product>) session.getAttribute("products");
    if (products == null) {
        products = new ArrayList<>();
        products.add(new Product(){{
            setId(1); setName("ASUS ROG Strix G17"); setPrice(1200); setImageUrl("images/laptop.jpg"); setDescription("High-end Gaming Laptop");
        }});
        products.add(new Product(){{
            setId(2); setName("Google Pixel 9 Pro XL"); setPrice(699); setImageUrl("images/phone.jpg"); setDescription("Latest Smartphone");
        }});
        products.add(new Product(){{
            setId(3); setName("Apple Airpods Max"); setPrice(199); setImageUrl("images/headphones.jpg"); setDescription("Wireless Headphones");
        }});
        products.add(new Product(){{
            setId(4); setName("Kreo Hawk"); setPrice(59); setImageUrl("images/mouse.jpg"); setDescription("Gaming Mouse");
        }});
        session.setAttribute("products", products);
    }

    // Handle Add to Cart
    String addIdStr = request.getParameter("addId");
    if (addIdStr != null) {
        int addId = Integer.parseInt(addIdStr);
        List<Product> cart = (List<Product>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();
        for (Product p : products) {
            if (p.getId() == addId) {
                cart.add(p);
                break;
            }
        }
        session.setAttribute("cart", cart);
    }

    // Cart count
    List<Product> cart = (List<Product>) session.getAttribute("cart");
    int cartCount = (cart != null) ? cart.size() : 0;
%>

<html>
<head>
    <title>Sera - Home</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #121212; color: #f1f1f1; font-family: 'Segoe UI', Arial, sans-serif; }

        /* Navbar */
        .navbar { background-color: #1f1f1f; box-shadow: 0 2px 8px rgba(0,0,0,0.6); }
        .navbar-brand { font-weight: bold; color: #0d6efd !important; }
        .nav-link { color: #ccc !important; transition: color 0.3s; }
        .nav-link:hover { color: #0d6efd !important; }
        .cart-count { background-color: #dc3545; border-radius: 50%; padding: 2px 8px; font-size: 0.85rem; color: #fff; font-weight: bold; margin-left: 5px; }

        /* Hero Section */
        .hero { text-align: center; padding: 120px 20px; border-radius: 20px; box-shadow: 0 12px 30px rgba(0,0,0,0.6); margin: 30px auto; max-width: 1200px; position: relative; overflow: hidden; background: linear-gradient(135deg, #0d6efd, #6610f2); }
        
        /* Animated floating particles in background */
        .hero::before, .hero::after {
            content: '';
            position: absolute;
            width: 200%; height: 200%;
            top: -50%; left: -50%;
            background-repeat: no-repeat;
            background-size: cover;
            z-index: 0;
        }
        .hero::before {
            background-image: radial-gradient(circle, rgba(255,255,255,0.08) 1px, transparent 1px);
            background-size: 30px 30px;
            animation: particleMove 30s linear infinite;
        }
        .hero::after {
            background-image: radial-gradient(circle, rgba(255,255,255,0.05) 1px, transparent 1px);
            background-size: 50px 50px;
            animation: particleMoveReverse 45s linear infinite;
        }
        @keyframes particleMove { 0% { transform: rotate(0deg) translate(0,0); } 100% { transform: rotate(360deg) translate(0,0); } }
        @keyframes particleMoveReverse { 0% { transform: rotate(360deg) translate(0,0); } 100% { transform: rotate(0deg) translate(0,0); } }

        .hero h1 { font-size: 4rem; font-weight: 800; color: #fff; text-shadow: 2px 2px 10px rgba(0,0,0,0.7); position: relative; animation: fadeInDown 1.2s ease forwards; opacity: 0; z-index: 1; }
        .hero p { font-size: 1.4rem; margin-top: 15px; color: #e0e0e0; position: relative; animation: fadeInUp 1.5s ease forwards; opacity: 0; z-index: 1; }
        .hero .btn { font-weight: 600; padding: 14px 32px; margin-top: 20px; position: relative; animation: popIn 1.8s ease forwards; opacity: 0; z-index: 1; }

        @keyframes fadeInDown { 0% { opacity: 0; transform: translateY(-30px); } 100% { opacity:1; transform: translateY(0); } }
        @keyframes fadeInUp { 0% { opacity: 0; transform: translateY(30px); } 100% { opacity:1; transform: translateY(0); } }
        @keyframes popIn { 0% { opacity:0; transform: scale(0.7); } 100% { opacity:1; transform: scale(1); } }

        .promo { margin-top: 15px; font-size: 1rem; color: #ffd700; font-weight: 500; animation: flashText 2s infinite alternate; }
        @keyframes flashText { 0% { opacity: 0.7; } 100% { opacity: 1; } }

        /* Discount Section */
        .discount-section { display: flex; flex-wrap: wrap; justify-content: center; gap: 20px; margin: 40px 0; }
        .discount-card {
            width: 220px; height: 120px; border-radius: 20px; display: flex; flex-direction: column; align-items: center; justify-content: center;
            color: #fff; font-weight: bold; font-size: 1.2rem; position: relative; overflow: hidden; cursor: pointer;
            background: linear-gradient(135deg, #ff6a00, #ee0979); box-shadow: 0 8px 15px rgba(0,0,0,0.5); transition: transform 0.3s, box-shadow 0.3s, background 0.3s;
        }
        .discount-card:hover { transform: translateY(-8px) scale(1.07); box-shadow: 0 15px 30px rgba(0,0,0,0.7); }
        .discount-card span { font-size: 2rem; color: #fff; animation: pulse 1.5s infinite; }
        @keyframes pulse { 0%, 100% { transform: scale(1); } 50% { transform: scale(1.15); } }

        /* Gradient backgrounds for categories */
        .discount-card:nth-child(2) { background: linear-gradient(135deg, #00c6ff, #0072ff); }
        .discount-card:nth-child(3) { background: linear-gradient(135deg, #ff7eb9, #ff758c); }
        .discount-card:nth-child(4) { background: linear-gradient(135deg, #43e97b, #38f9d7); }

        /* On Sale Products Section */
        .container.my-5 { position: relative; }
        h2.section-title { 
            color: #ffdc00; font-size: 2.5rem; font-weight: 800; text-align: center; 
            text-shadow: 0 0 15px #ffdc00, 0 0 30px #ff7eb9, 0 0 45px #ff758c; margin-bottom: 30px;
        }

        /* Product Cards */
        .card { background-color: #1e1e1e; border-radius: 12px; transition: transform 0.3s, box-shadow 0.3s, background-color 0.3s; }
        .card:hover { transform: translateY(-10px) scale(1.03); box-shadow: 0 15px 30px rgba(0,0,0,0.7); background-color: #272727; }
        .card-img-top { border-radius: 12px 12px 0 0; object-fit: cover; height: 200px; transition: transform 0.3s; }
        .card:hover .card-img-top { transform: scale(1.05); }
        .card-title { color: #0d6efd; font-weight: 600; transition: color 0.3s; }
        .card:hover .card-title { color: #66b0ff; }
        .card-text { color: #f1f1f1; font-weight: 500; }
        .btn-primary { background-color: #0d6efd; border: none; transition: background-color 0.3s, transform 0.2s; }
        .btn-primary:hover { background-color: #0056b3; transform: scale(1.05); }

        @media (max-width: 768px) { 
            .hero h1 { font-size: 2.8rem; } 
            .hero p { font-size: 1rem; } 
            .card-img-top { height: 150px; } 
            .discount-card { width: 45%; height: 120px; }
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">Sera</a>
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="products.jsp">Products</a></li>
                <li class="nav-item"><a class="nav-link" href="cart.jsp">Cart <span class="cart-count"><%= cartCount %></span></a></li>
                <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
                <li class="nav-item"><a class="nav-link" href="register.jsp">Sign Up</a></li>
            </ul>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero text-white">
        <h1>Welcome to Sera</h1>
        <p>Your one-stop shop for gadgets, laptops, gaming gear, earphones, and more!</p>
        <div class="promo">🔥 Huge Discounts on Phones, Laptops, Earphones & Gaming Accessories! 🔥</div>
        <a href="products.jsp" class="btn btn-light btn-lg mt-3">Shop Now</a>
    </section>

    <!-- Discount Showcase Section -->
    <div class="discount-section">
        <div class="discount-card">
            Phones
            <span>20% OFF</span>
        </div>
        <div class="discount-card">
            Laptops
            <span>15% OFF</span>
        </div>
        <div class="discount-card">
            Headphones
            <span>25% OFF</span>
        </div>
        <div class="discount-card">
            Gaming Accessories
            <span>30% OFF</span>
        </div>
    </div>

    <!-- On Sale Products Section -->
    <div class="container my-5">
        <h2 class="section-title">Products On Sale</h2>
        <div class="row g-4">
            <%
                for (Product p : products) {
            %>
            <div class="col-md-3">
                <div class="card p-3">
                    <img src="<%= p.getImageUrl() %>" class="card-img-top" alt="<%= p.getName() %>">
                    <h5 class="card-title mt-2"><%= p.getName() %></h5>
                    <p class="card-text">$<%= p.getPrice() %></p>
                    <a href="index.jsp?addId=<%= p.getId() %>" class="btn btn-primary w-100">Add to Cart</a>
                </div>
            </div>
            <%
                }
            %>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
