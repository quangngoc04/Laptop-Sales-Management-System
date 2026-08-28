<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="Entities.Orders"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lịch sử mua hàng</title>
    <link href="css/cssstyle.css" rel="stylesheet" type="text/css"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <%@ page session="true" %>
    <% String username = (String) session.getAttribute("username"); %>

    <!-- HEADER -->
    <div class="row header p-2" style="background-color:#3923ad;">
        <div class="col-4">
            <p class="shop text-white m-0"><i class="fa-solid fa-gifts"></i> MyShop</p>
        </div>
        <div class="col-4 text-center">
            <h5 class="text-white m-0">Lịch sử mua hàng</h5>
        </div>
        <div class="col-4 text-end">
            <% if (username != null) { %>
            <div class="dropdown d-inline">
                <a class="dropdown-toggle text-white text-decoration-none" href="#" data-bs-toggle="dropdown">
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

    <!-- NAV -->
    <div class="row" style="background-color: #6666ff;">
        <div class="col">
            <ul class="nav">
                <li class="nav-item"><a href="Trangchuservlet" class="nav-link text-white">Trang chủ</a></li>
                <li class="nav-item"><a href="#" class="nav-link text-white">Liên hệ</a></li>
            </ul>
        </div>
    </div>

    <!-- MAIN CONTENT -->
    <main class="container mt-4">
        <h4 class="mb-3">Các đơn hàng của bạn</h4>
        <%
            List<Orders> orders = (List<Orders>) request.getAttribute("orders");
            if (orders != null && !orders.isEmpty()) {
        %>
        <table class="table table-striped table-hover align-middle shadow-sm">
            <thead class="table-primary">
                <tr>
                    <th>Mã đơn hàng</th>
                    <th>Ngày đặt</th>
                    <th>Tổng tiền (đ)</th>
                    <th>Trạng thái</th>
                    <th>Chi tiết</th>
                </tr>
            </thead>
            <tbody>
                <% for (Orders o : orders) { %>
                <tr>
                    <td><%= o.getOrder_id()%></td>
                    <td><%= o.getDate()%></td>
                    <td><%= String.format("%,.0f", o.getTotal()) %></td>
                    <td><span class="badge bg-info text-dark"><%= o.getStatus() %></span></td>
                    <td>
                        <a href="Purchasedetailsservlet?order_id=<%=o.getOrder_id()%>" class="btn btn-sm btn-primary">
                            <i class="fa-solid fa-eye"></i> Xem chi tiết
                        </a>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <% } else { %>
        <div class="alert alert-warning text-center">Bạn chưa có đơn hàng nào.</div>
        <% } %>
        <div class="text-center mt-3">
            <a href="Trangchuservlet" class="btn btn-secondary">
                <i class="fa-solid fa-arrow-left"></i> Quay lại trang chủ
            </a>
        </div>
    </main>

    <!-- FOOTER -->
    <footer class="text-center p-2 text-white mt-4" style="background-color:#3923ad;">
        <p class="m-0">@2025 MyShop. Liên hệ: support@myshop.vn</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
