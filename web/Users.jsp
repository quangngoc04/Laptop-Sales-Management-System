<%@page import="Entities.Users"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Quản lý người dùng</title>
        <meta charset="UTF-8">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
        <link href="css/Usercss.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

    </head>
    <body>
        <div class="d-flex">
            <!-- Sidebar -->
            <div class="sidebar">
                <h4>Admin Panel</h4>
                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a href="Adminservlet" class="nav-link">📦 Quản lý sản phẩm</a>
                    </li>
                    <li class="nav-item">
                        <a href="Ordersservlet" class="nav-link">🧾 Quản lý đơn hàng</a>
                    </li>
                    <li class="nav-item">
                        <a href="Usersservlet" class="nav-link active">👤 Quản lý tài khoản</a>
                    </li>
                </ul>
            </div>

            <!-- Main content -->
            <div class="content-area">
                <div class="content-header">
                    <h3>Danh sách người dùng</h3>
                    <form action="Usersservlet" method="get">
                        <input type="text" name="search" class="form-control form-control-sm"
                               placeholder="Nhập tên người dùng..."
                               value="<%= request.getParameter("search") != null ? request.getParameter("search") : ""%>">
                        <button type="submit" class="btn btn-sm btn-primary">🔍 Tìm</button>
                    </form>
                </div>
                <table class="table table-bordered table-hover shadow-sm align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Tên đăng nhập</th>
                            <th>Email</th>
                            <th>Họ và tên</th>
                            <th>Vai trò</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Users> list = (List<Users>) request.getAttribute("userList");
                            if (list != null && !list.isEmpty()) {
                                for (Users u : list) {
                                    String masked = "*".repeat(u.getPassword().length());
                                    String roleText = (u.getRole() == 1) ? "Admin" : "Customer";
                        %>
                        <tr>
                            <td><%=u.getId()%></td>
                            <td><%=u.getUsername()%></td>
                            <td><%=u.getEmail()%></td>
                            <td><%=u.getFullname()%></td>
                            <td><%=roleText%></td>
                            <td>
                                <a href="Updateuserservlet?id=<%=u.getId()%>" class="btn btn-warning btn-sm">📝 Sửa</a>
                                <a href="Deleteuserservlet?id=<%=u.getId()%>" 
                                   class="btn btn-danger btn-sm"
                                   onclick="return confirm('Bạn có chắc muốn xóa người dùng này không?')">
                                    🗑️ Xóa
                                </a>
                                <a style="background-color: #74ebd5" href="Randompasswordservlet?id=<%= u.getId()%>"
                                   class="btn btn-warning"
                                   onclick="return confirm('Tạo mật khẩu ngẫu nhiên mới cho <%= u.getUsername()%>?');">
                                    🔑 Randomize Password
                                </a>
                            </td>
                        </tr>
                        <%
                            }
                        } else {
                        %>
                        <tr>
                            <td colspan="7" class="text-center text-muted">Không có người dùng nào</td>
                        </tr>
                        <% }%>
                    </tbody>
                </table>
            </div>
        </div>
    </body>
</html>
