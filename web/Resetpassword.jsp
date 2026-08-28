<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đặt lại mật khẩu</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea, #764ba2);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', sans-serif;
        }

        .card {
            width: 400px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
            padding: 30px;
            animation: fadeIn 0.5s ease-in-out;
        }

        h3 {
            color: #333;
            font-weight: 600;
            margin-bottom: 20px;
            text-align: center;
        }

        .form-control {
            border-radius: 10px;
            padding: 10px 15px;
        }

        .btn-primary {
            background: linear-gradient(90deg, #667eea, #764ba2);
            border: none;
            border-radius: 10px;
            padding: 10px;
            font-weight: 600;
            transition: all 0.3s;
        }

        .btn-primary:hover {
            background: linear-gradient(90deg, #5a67d8, #6b46c1);
            transform: scale(1.02);
        }

        .alert {
            font-size: 0.9rem;
            padding: 8px;
            border-radius: 10px;
        }

        a {
            text-decoration: none;
            color: #667eea;
            transition: color 0.2s;
        }

        a:hover {
            color: #5a67d8;
            text-decoration: underline;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

    <div class="card">
        <h3>🔐 Đặt lại mật khẩu</h3>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
        <% } else if (request.getAttribute("success") != null) { %>
            <div class="alert alert-success"><%= request.getAttribute("success") %></div>
        <% } %>

        <form action="Resetpasswordservlet" method="post">
            <input type="hidden" name="userId" value="${param.userId}">

            <div class="mb-3">
                <label for="password" class="form-label fw-semibold">Mật khẩu mới:</label>
                <input type="password" id="password" name="password" class="form-control" placeholder="Nhập mật khẩu mới" required>
            </div>

            <div class="mb-3">
                <label for="confirm_password" class="form-label fw-semibold">Nhập lại mật khẩu:</label>
                <input type="password" id="confirm_password" name="confirm_password" class="form-control" placeholder="Nhập lại mật khẩu" required>
            </div>

            <button type="submit" class="btn btn-primary w-100">Xác nhận</button>
        </form>

        <div class="mt-3 text-center">
            <a href="Login.jsp">← Quay lại đăng nhập</a>
        </div>
    </div>

</body>
</html>
