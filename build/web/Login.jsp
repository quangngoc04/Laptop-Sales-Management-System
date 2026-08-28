<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập trang chủ</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

    <style>
        /* ======= BACKGROUND TECHNOLOGY ======= */
        body {
            background: linear-gradient(135deg, #1e1e2f, #0d0d1a, #1b1b3a);
            background-size: 300% 300%;
            animation: bgMove 10s infinite alternate ease-in-out;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: "Segoe UI", sans-serif;
            color: #fff;
        }

        

        /* ======= LOGIN BOX ======= */
        .login-box {
            background: rgba(255, 255, 255, 0.07);
            border-radius: 18px;
            padding: 40px;
            width: 420px;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.15);
            box-shadow: 0px 0px 25px rgba(0, 174, 255, 0.35);
            animation: fadeIn 0.7s ease;
        }

        /* Fade In */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-25px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h3 {
            font-weight: 700;
            color: #00a8ff;
            text-shadow: 0px 0px 10px rgba(0, 174, 255, 0.6);
        }

        /* ======= LABELS ======= */
        .form-label {
            font-weight: 500;
            color: #dcdcdc;
        }

        /* ======= INPUT ======= */
        .form-control {
            background: rgba(255,255,255,0.1);
            color: white;
            border: 1px solid rgba(255,255,255,0.2);
        }
        .form-control:focus {
            background: rgba(255,255,255,0.15);
            border-color: #00a8ff;
            box-shadow: 0 0 10px rgba(0, 174, 255, 0.6);
            color: white;
        }

        /* ======= BUTTON ======= */
        .btn-primary {
            background: #00a8ff;
            border: none;
            font-weight: 600;
            padding: 10px;
            box-shadow: 0px 0px 15px rgba(0, 174, 255, 0.5);
            transition: 0.25s;
        }

        .btn-primary:hover {
            background: #6ab9ff;
            box-shadow: 0px 0px 20px rgba(0, 200, 255, 0.8);
        }

        /* LINKS */
        a {
            color: #00a8ff;
            text-shadow: 0px 0px 5px rgba(0, 174, 255, 0.5);
        }
        a:hover {
            color: #6ab9ff;
        }

        /* MESSAGE BOX */
        .msg {
            border-radius: 8px;
            font-weight: 500;
        }
    </style>
</head>
<body>

    <div class="login-box">
        <h3 class="text-center mb-4">🔐 Đăng nhập hệ thống</h3>

        <% 
            String msg = request.getParameter("msg");
            if ("registered".equals(msg)) {
        %>
            <div class="alert alert-success msg text-center">
                🎉 Đăng ký thành công! Vui lòng đăng nhập.
            </div>
        <% } else if ("error".equals(msg)) { %>
            <div class="alert alert-danger msg text-center">
                ❌ Sai tên đăng nhập hoặc mật khẩu!
            </div>
        <% } %>

        <form action="Loginservlet" method="post">
            <div class="mb-3">
                <label class="form-label">Tên đăng nhập</label>
                <input type="text" name="username" class="form-control" required placeholder="Nhập tên đăng nhập...">
            </div>

            <div class="mb-3">
                <label class="form-label">Mật khẩu</label>
                <input type="password" name="password" class="form-control" required placeholder="Nhập mật khẩu...">
            </div>

            <div class="d-grid mb-3">
                <button type="submit" class="btn btn-primary">Đăng nhập</button>
            </div>
            
            <p class="text-danger">${error}</p>

            <p class="text-center mt-2">
                Chưa có tài khoản? <a href="Registerservlet">Đăng ký ngay</a>
            </p>

            <p class="text-center mt-3">
                <a href="Forgotpassword.jsp" class="text-decoration-none">Quên mật khẩu?</a>
            </p>
        </form>
    </div>

</body>
</html>
