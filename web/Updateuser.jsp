<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="Entities.Users"%>
<%
    Users p = (Users) request.getAttribute("user");
    if (p == null) {
        out.print("<h3 class='text-danger text-center mt-5'>Không tìm thấy người dùng!</h3>");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/Updatecss.css" rel="stylesheet" type="text/css"/>
</head>
<body>
<div class="container mt-4">
    <div class="sidebar">
        <div class="admin-title">Admin Panel</div>
        <ul class="nav flex-column mt-3">
            <li class="nav-item">
                <a href="Adminservlet" class="nav-link active">📦 Quản lý sản phẩm</a>
            </li>
            <li class="nav-item">
                <a href="Ordersservlet" class="nav-link">🧾 Quản lý đơn hàng</a>
            </li>
            <li class="nav-item">
                <a href="Usersservlet" class="nav-link">👤 Quản lý tài khoản</a>
            </li>
        </ul>
    </div>
    <div class="main-content">
        <div class="form-wrapper">
            <h3 class="text-primary">✏️ Sửa thông tin người dùng</h3>

            <form action="Updateuserservlet" method="post">
                <input type="hidden" name="user_id" value="<%= p.getId() %>" />

                <div class="mb-3">
                    
                    <input type="hidden" name="username" class="form-control" value="<%= p.getUsername() %>" readonly>
                </div>

                <div class="mb-3">
                    
                    <input type="hidden" class="form-control" value="********" readonly>
                </div>

                <div class="mb-3">
                    <label>Họ và tên</label>
                    <input type="text" name="full_name" class="form-control" value="<%= p.getFullname() %>" required>
                </div>

                <div class="mb-3">
                    <label>Email</label>
                    <input type="email" name="email" class="form-control" value="<%= p.getEmail() %>" required>
                </div>

                <div class="mb-3">
                    <label>Vai trò</label>
                    <select name="role" class="form-select" required>
                        <option value="1" <%= (p.getRole()==1) ? "selected" : "" %>>Admin</option>
                        <option value="0" <%= (p.getRole()==0) ? "selected" : "" %>>Customer</option>
                    </select>
                </div>

                <div class="d-flex justify-content-between">
                    <a href="Usersservlet" class="btn btn-secondary">Hủy</a>
                    <button type="submit" class="btn btn-primary">Lưu</button>
                </div>
            </form>
                </div>
            </div>
        </div>
    </body>
</html>
