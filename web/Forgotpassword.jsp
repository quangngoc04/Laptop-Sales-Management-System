<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quên mật khẩu</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body style="background: linear-gradient(135deg, #7AD3C3, #3FA7D6); height: 100vh; display: flex; align-items: center; justify-content: center;">
    <div class="card p-4" style="width:400px; border-radius:15px; box-shadow:0 4px 20px rgba(0,0,0,0.2);">
        <h3 class="text-center mb-3">Quên mật khẩu</h3>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
        <% } %>

        <form action="Forgotpasswordservlet" method="post">
            <div class="mb-3">
                <label>Email:</label>
                <input type="email" name="email" class="form-control" required>
            </div>
            <div class="mb-3">
                <label>Họ và tên:</label>
                <input type="text" name="fullname" class="form-control" required>
            </div>
            <button type="submit" class="btn btn-primary w-100">Xác nhận</button>
        </form>

        <div class="mt-3 text-center">
            <a href="Login.jsp" class="text-white">← Quay lại đăng nhập</a>
        </div>
    </div>
</body>
</html>
