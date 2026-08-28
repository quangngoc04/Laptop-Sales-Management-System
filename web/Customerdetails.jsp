<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Entities.Users"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Thông tin tài khoản</title>
        <link href="css/cssstyle.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <%@ page session="true" %>
        <% 
            String username = (String) session.getAttribute("username");
            Users user = (Users) request.getAttribute("user");
        %>

        <!-- HEADER -->
        <div class="row header p-2" style="background-color:#3923ad;">
            <div class="col-4">
                <p class="shop text-white m-0"><i class="fa-solid fa-gifts"></i> MyShop</p>
            </div>
            <div class="col-4 text-center">
                <h5 class="text-white m-0">Thông tin tài khoản</h5>
            </div>
            <div class="col-4 text-end">
                <% if (username != null) { %>
                <div class="dropdown d-inline">
                    <a class="dropdown-toggle text-white text-decoration-none" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="fa-solid fa-user"></i> <%= username %>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item" href="Customerdetailsservlet">Thông tin tài khoản</a></li>
                        <li><a class="dropdown-item" href="Historypurchaseservlet">Lịch sử mua hàng</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item text-danger" href="Logoutservlet">Đăng xuất</a></li>
                    </ul>
                </div>
                <% } %>
                <a href="Cartservlet?action=view" class="text-white me-3">
                    <i class="fa-solid fa-cart-shopping"></i> Giỏ hàng
                </a>
            </div>
        </div>

        <!-- NAVIGATION -->
        <div class="row" style="background-color: #6666ff; margin-top: 0;">
            <div class="col">
                <ul class="nav">
                    <li class="nav-item"><a href="Trangchuservlet" class="nav-link text-white">Trang chủ</a></li>
                    <li class="nav-item"><a href="#" class="nav-link text-white">Liên hệ</a></li>
                </ul>
            </div>
        </div>

        <!-- MAIN CONTENT -->
        <main class="container mt-4">
            <% if (user != null) { %>
            <div class="card shadow-lg mx-auto" style="max-width: 600px;">
                <div class="card-header text-center bg-primary text-white">
                    <h5 class="m-0">Cập nhật thông tin tài khoản</h5>
                </div>
                <div class="card-body p-4">
                    <form action="Customerdetailsservlet" method="post">
                        <div class="mb-3">
                            <label class="form-label fw-bold">Tên đăng nhập</label>
                            <input type="text" name="username" class="form-control" value="<%=user.getUsername()%>" readonly>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Mật khẩu</label>
                            <input type="text" name="password" class="form-control" value="<%=user.getPassword()%>">
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Email</label>
                            <input type="email" name="email" class="form-control" value="<%=user.getEmail()%>">
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Họ và tên</label>
                            <input type="text" name="full_name" class="form-control" value="<%=user.getFullname()%>">
                        </div>
                        <div class="text-center mt-4">
                            <button type="submit" class="btn btn-success me-2">
                                <i class="fa-solid fa-floppy-disk"></i> Lưu thay đổi
                            </button>
                            <a href="Trangchuservlet" class="btn btn-secondary">
                                <i class="fa-solid fa-arrow-left"></i> Quay lại trang chủ
                            </a>
                        </div>
                    </form>
                </div>
            </div>
            <% } else { %>
            <div class="alert alert-danger text-center mt-5">
                Không tìm thấy thông tin người dùng.
            </div>
            <% } %>
        </main>

        <!-- FOOTER -->
        <footer class="text-center p-2 text-white mt-4" style="background-color:#3923ad;">
            <p class="m-0">@2025 MyShop. Liên hệ: support@myshop.vn</p>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
