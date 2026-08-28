<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chi tiết đơn hàng</title>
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
            <h5 class="text-white m-0">Chi tiết lịch sử mua hàng</h5>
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

<%
    List<Map<String, Object>> details =
        (List<Map<String, Object>>) request.getAttribute("productList");

    double totalOrder = 0;
    if (details != null) {
        for (Map<String, Object> row : details) {
            totalOrder += (double) row.get("subtotal");
        }
    }
%>

<div class="container mt-4">
    <h3 class="mb-3">Chi tiết đơn hàng</h3>

    <% if (details != null && !details.isEmpty()) { %>

    <table class="table table-bordered table-striped align-middle shadow-sm">
        <thead class="table-primary">
            <tr>
                <th style="width:120px;">Hình ảnh</th>
                <th>Tên sản phẩm</th>
                <th>Số lượng</th>
                <th>Giá</th>
                <th>Thành tiền</th>
            </tr>
        </thead>
        <tbody>
            <% for (Map<String, Object> row : details) { %>
            <tr>
                <td>
                    <img src="images/<%= row.get("image") %>"
                         class="img-thumbnail"
                         style="max-width:100px; max-height:80px;">
                </td>
                <td><%= row.get("product_name") %></td>
                <td><%= row.get("quantity") %></td>
                <td><%= String.format("%,.0f", (double) row.get("price")) %></td>
                <td><%= String.format("%,.0f", (double) row.get("subtotal")) %></td>
            </tr>
            <% } %>
        </tbody>
    </table>

    <!-- TOTAL -->
    <div class="text-end mt-3">
        <h4>Tổng đơn hàng: 
            <span class="text-danger"><%= String.format("%,.0f", totalOrder) %> đ</span>
        </h4>
    </div>

    <% } else { %>
    <div class="alert alert-warning text-center mt-5">
        Không có sản phẩm nào trong đơn hàng này.
    </div>
    <% } %>

    <div class="text-center mt-4">
        <a href="Historypurchaseservlet" class="btn btn-secondary">
            <i class="fa-solid fa-arrow-left"></i> Quay lại lịch sử mua hàng
        </a>
    </div>

</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
