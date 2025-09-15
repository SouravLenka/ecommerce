<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, model.Product" %>
<%
    // --- Remove item from cart if removeId parameter exists ---
    String removeIdStr = request.getParameter("removeId");
    if (removeIdStr != null) {
        int removeId = Integer.parseInt(removeIdStr);
        List<Product> cart = (List<Product>) session.getAttribute("cart");
        if (cart != null) {
            for (Iterator<Product> it = cart.iterator(); it.hasNext(); ) {
                Product p = it.next();
                if (p.getId() == removeId) {
                    it.remove();
                    break;
                }
            }
            session.setAttribute("cart", cart);
        }
        response.sendRedirect("cart.jsp");
    }

    // --- Get cart list and count ---
    List<Product> cart = (List<Product>) session.getAttribute("cart");
    int cartCount = (cart != null) ? cart.size() : 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sera - Cart</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #121212;
            color: #f1f1f1;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        .navbar { background-color: #1f1f1f; }
        .navbar-brand { color: #0d6efd !important; font-weight: bold; }
        .nav-link { color: #ccc !important; transition: color 0.3s; }
        .nav-link:hover { color: #0d6efd !important; }

        .cart-count {
            background-color: #dc3545;
            border-radius: 50%;
            padding: 2px 8px;
            font-size: 0.85rem;
            color: #fff;
            font-weight: bold;
            margin-left: 5px;
        }

        h2 { color: #0d6efd; margin-bottom: 30px; text-align: center; }

        .table {
            background-color: #1e1e1e;
            border-radius: 12px;
            color: #f1f1f1;
        }
        .table thead { background-color: #2c2c2c; }
        .table th, .table td { text-align: center; vertical-align: middle; border-color: #2c2c2c; }
        .table-striped tbody tr:nth-of-type(odd) { background-color: #252525; }

        .btn-danger { background-color: #dc3545; border: none; transition: background-color 0.2s; }
        .btn-danger:hover { background-color: #a71d2a; }
        .btn-success { background-color: #198754; border: none; transition: background-color 0.2s; }
        .btn-success:hover { background-color: #0f5132; }

        h4 { color: #0d6efd; }

        p.empty-cart { text-align: center; font-size: 1.2rem; color: #ccc; }

        .checkout-wrapper {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            margin-top: 20px;
        }

        /* Modal */
        .modal-backdrop-custom {
            position: fixed;
            top:0; left:0; right:0; bottom:0;
            background: rgba(0,0,0,0.8);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 1050;
        }
        .qr-modal {
            background-color: #222;
            padding: 30px;
            border-radius: 15px;
            text-align: center;
            color: #fff;
            position: relative;
            width: 300px;
        }
        .qr-code {
            width: 220px;
            height: 220px;
            background: #fff;
            border-radius: 8px;
            margin: 20px auto;
            position: relative;
            overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #000;
            font-weight: bold;
            font-size: 1.2rem;
            box-shadow: 0 0 15px rgba(0,0,0,0.5);
            transition: opacity 0.5s ease;
        }
        .qr-code::before {
            content: '';
            position: absolute;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background-image: 
                radial-gradient(#000 10%, transparent 11%),
                radial-gradient(#000 10%, transparent 11%),
                radial-gradient(#000 10%, transparent 11%);
            background-size: 20px 20px;
            background-position: 0 0, 10px 10px, 5px 5px;
            filter: blur(1.5px);
            opacity: 0.7;
        }
        .scan-line {
            position: absolute;
            top: -5%;
            left: 0;
            width: 100%;
            height: 5%;
            background: rgba(0, 255, 0, 0.4);
            animation: scan 2s linear infinite;
        }
        @keyframes scan {
            0% { top: -5%; }
            100% { top: 100%; }
        }

        /* Payment success message */
        .payment-success {
            display: none;
            font-size: 1.4rem;
            font-weight: bold;
            margin-top: 15px;
            color: #0f0;
            animation: fadeIn 1s ease forwards;
        }

        @keyframes fadeIn {
            0% { opacity: 0; transform: scale(0.8); }
            100% { opacity: 1; transform: scale(1); }
        }

        /* Confetti */
        .confetti {
            position: absolute;
            width: 10px;
            height: 10px;
            border-radius: 50%;
            pointer-events: none;
            opacity: 0.9;
            animation: confettiFall 3s linear forwards;
        }
        @keyframes confettiFall {
            0% { transform: translateY(0) rotate(0deg); opacity: 1; }
            100% { transform: translateY(400px) rotate(720deg); opacity: 0; }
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
                <li class="nav-item">
                    <a class="nav-link" href="cart.jsp">Cart
                        <span class="cart-count"><%= cartCount %></span>
                    </a>
                </li>
                <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
                <li class="nav-item"><a class="nav-link" href="register.jsp">Sign Up</a></li>
            </ul>
        </div>
    </nav>

    <!-- Cart Section -->
    <div class="container mt-5">
        <h2>Your Cart</h2>
        <%
            if (cart == null || cart.isEmpty()) {
        %>
            <p class="empty-cart">Your cart is empty.</p>
        <%
            } else {
                double total = 0;
        %>
            <table class="table table-striped mt-3">
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Price</th>
                        <th>Quantity</th>
                        <th>Subtotal</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (Product p : cart) {
                            double subtotal = p.getPrice();
                            total += subtotal;
                    %>
                        <tr>
                            <td><%= p.getName() %></td>
                            <td>$<%= p.getPrice() %></td>
                            <td>1</td>
                            <td>$<%= subtotal %></td>
                            <td>
                                <a href="cart.jsp?removeId=<%= p.getId() %>" class="btn btn-danger btn-sm">Remove</a>
                            </td>
                        </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
            <div class="checkout-wrapper">
                <h4 class="me-3">Total: $<%= total %></h4>
                <button class="btn btn-success" id="checkoutBtn">Proceed to Checkout</button>
            </div>
        <%
            }
        %>
    </div>

    <!-- QR Code Modal -->
    <div class="modal-backdrop-custom" id="qrModal" style="display:none;">
        <div class="qr-modal">
            <h4>Scan QR Code to Pay</h4>
            <div class="qr-code" id="qrCode">QR CODE
                <div class="scan-line"></div>
            </div>
            <div class="payment-success" id="paymentSuccess">
                🎉 Thanks for shopping! Your order is confirmed! 🎉
            </div>
        </div>
    </div>

    <script>
        const checkoutBtn = document.getElementById('checkoutBtn');
        const qrModal = document.getElementById('qrModal');
        const qrCode = document.getElementById('qrCode');
        const paymentSuccess = document.getElementById('paymentSuccess');

        function createConfetti() {
            for (let i = 0; i < 50; i++) {
                const confetti = document.createElement('div');
                confetti.classList.add('confetti');
                confetti.style.left = Math.random() * window.innerWidth + 'px';
                confetti.style.backgroundColor = `hsl(${Math.random()*360}, 70%, 60%)`;
                confetti.style.animationDuration = (2 + Math.random()*2) + 's';
                document.body.appendChild(confetti);
                setTimeout(() => confetti.remove(), 4000);
            }
        }

        checkoutBtn && checkoutBtn.addEventListener('click', () => {
            qrModal.style.display = 'flex';
            qrCode.style.display = 'flex';
            paymentSuccess.style.display = 'none';

            setTimeout(() => {
                qrCode.style.display = 'none';
                paymentSuccess.style.display = 'block';
                createConfetti();
            }, 4000); // 4s delay for demo, adjust as needed
        });

        qrModal.addEventListener('click', (e) => {
            if(e.target === qrModal) {
                qrModal.style.display = 'none';
                qrCode.style.display = 'flex';
                paymentSuccess.style.display = 'none';
            }
        });
    </script>
</body>
</html>
