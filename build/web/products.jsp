<%@ page import="java.util.*, model.Product" %>
<%@ page session="true" %>
<%
    // Initialize products if not already in session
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

    // Handle add-to-cart action
    String addIdStr = request.getParameter("id");
    boolean added = "true".equals(request.getParameter("added"));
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
        added = true;
    }

    // Cart count
    List<Product> cart = (List<Product>) session.getAttribute("cart");
    int cartCount = (cart != null) ? cart.size() : 0;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            background-color: #121212;
            color: #f1f1f1;
            font-family: 'Segoe UI', Arial, sans-serif;
        }
        .navbar { background-color: #1f1f1f; }
        .container { max-width: 1200px; margin-top: 30px; }
        h2 { color: #0d6efd; text-align: center; margin-bottom: 30px; }

        /* Navbar brand "Sera" styling */
        .sera-brand {
            font-size: 1.8rem;
            font-weight: 700;
            color: #0d6efd;
            position: relative;
            padding: 5px 10px;
            border-radius: 8px;
            transition: all 0.3s ease;
        }
        .sera-brand::after {
            content: '';
            position: absolute;
            bottom: -4px;
            left: 0;
            width: 100%;
            height: 3px;
            background: #0d6efd;
            border-radius: 3px;
            opacity: 0;
            transform: scaleX(0);
            transition: all 0.3s ease;
        }
        .sera-brand:hover {
            color: #66b0ff;
            background: rgba(13,110,253,0.1);
            box-shadow: 0 0 10px rgba(13,110,253,0.5);
            text-decoration: none;
        }
        .sera-brand:hover::after {
            opacity: 1;
            transform: scaleX(1);
        }

        .card { 
            background-color: #1e1e1e; 
            border-radius: 12px; 
            transition: transform 0.2s, box-shadow 0.2s; 
        }
        .card:hover { 
            transform: translateY(-5px); 
            box-shadow: 0 10px 20px rgba(0,0,0,0.6); 
        }
        .card-img-top { border-radius: 12px 12px 0 0; object-fit: cover; height: 200px; }
        .card-title { color: #0d6efd; font-weight: 600; }
        .card-text { color: #f1f1f1; font-weight: 500; }
        .btn-primary { background-color: #0d6efd; border: none; transition: background-color 0.2s; }
        .btn-primary:hover { background-color: #0056b3; }
        .alert-success { background-color: #198754; color: #fff; border-radius: 8px; text-align: center; }
        .cart-count { color: #0d6efd; font-weight: bold; }
        @media (max-width: 768px) { .card-img-top { height: 150px; } }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand sera-brand" href="index.jsp">Sera</a>
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="products.jsp">Products</a></li>
                <li class="nav-item"><a class="nav-link" href="cart.jsp">Cart (<span class="cart-count"><%= cartCount %></span>)</a></li>
                <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
                <li class="nav-item"><a class="nav-link" href="register.jsp">Sign Up</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <h2>All Products</h2>

        <% if (added) { %>
            <div class="alert alert-success">Product added to cart!</div>
        <% } %>

        <div class="row g-4">
            <%
                if (products.isEmpty()) {
                    out.println("<p class='text-center text-secondary'>No products available.</p>");
                } else {
                    for (Product p : products) {
            %>
                <div class="col-md-3">
                    <div class="card p-3">
                        <img src="<%= p.getImageUrl() %>" class="card-img-top" alt="<%= p.getName() %>">
                        <h5 class="card-title mt-2"><%= p.getName() %></h5>
                        <p class="card-text">$<%= p.getPrice() %></p>
                        <p class="card-text"><%= p.getDescription() %></p>
                        <a href="products.jsp?id=<%= p.getId() %>&added=true" class="btn btn-primary">Add to Cart</a>
                    </div>
                </div>
            <%
                    }
                }
            %>
        </div>
    </div>
</body>
</html>
