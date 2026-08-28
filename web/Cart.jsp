<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="Entities.Products"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Giỏ hàng của bạn</title>
        <link href="css/cssstyle.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        
    </head>
    <body>
        <!-- HEADER -->
        <div class="row header p-2" style="background-color:#3923ad;">
            <div class="col-4">
                <p class="shop text-white m-0"><i class="fa-solid fa-gifts"></i> MyShop</p>
            </div>
            <div class="col-4">
                <form action="Trangchuservlet" method="get" class="d-flex">
                    <input class="form-control me-2" type="text" name="tensp" placeholder="Nhập tên sản phẩm"/>
                    <input class="btn btn-light" type="submit" value="Tìm"/>
                </form>
            </div>
            <%@ page session="true" %>
            <div class="col-4 text-end">
                <%
                    String username = (String) session.getAttribute("username");
                    if (username != null) {
                %>
                <!-- Nếu đã đăng nhập -->
                <div class="dropdown d-inline">
                    <a class="dropdown-toggle text-white text-decoration-none" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="fa-solid fa-user"></i> <%= username%>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item" href="Customerdetailsservlet">Thông tin tài khoản</a></li>
                        <li><a class="dropdown-item" href="Historypurchaseservlet">Lịch sử mua hàng</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item text-danger" href="Logoutservlet">Đăng xuất</a></li>
                    </ul>
                </div>
                <%
                } else {
                %>
                <!-- Nếu chưa đăng nhập -->
                <a href="Loginservlet" class="text-white">Đăng nhập</a> | 
                <a href="Registerservlet" class="text-white">Đăng ký</a>
                <%
                    }
                %>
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
        <h2 class="mb-3">🛒 Giỏ hàng của bạn</h2>
        <%
            List<Map<String, Object>> cartList = (List<Map<String, Object>>) request.getAttribute("cartList");
            Double total = (Double) request.getAttribute("total");
            if (cartList == null || cartList.isEmpty()) {
        %>
        <p>Giỏ hàng trống.</p>
        <a href="Trangchuservlet" class="btn btn-primary">Tiếp tục mua hàng</a>
        <% } else { %>
        <table class="table table-bordered">
            <thead>
                <tr class="table-secondary">
                    <th>Hình ảnh</th>
                    <th>Tên sản phẩm</th>
                    <th>Số lượng</th>
                    <th>Đơn giá</th>
                    <th>Tổng</th>
                    <th></th>
                </tr>
            </thead>
            <tbody>
                <% for (Map<String, Object> item : cartList) {
                        Products p = (Products) item.get("product");
                        int qty = (int) item.get("quantity");
                        double subtotal = (double) item.get("subtotal");
                %>
                <tr>
                    <td>
                        <img src="images/<%= p.getImage()%>"
                             class="img-thumbnail"
                             style="max-width:100px; max-height:80px;">
                    </td>
                    <td><%=p.getName()%></td>
                    <td style="width:150px;">
    <form action="Cartservlet" method="post" class="update-form">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="product_id" value="<%=p.getId()%>">

        <input type="number"
               name="quantity"
               min="1"
               max="<%=p.getQuantity()%>"
               value="<%=qty%>"
               class="form-control form-control-sm"
               style="width:80px;"
               onchange="this.form.submit()">   <!-- 🔥 Tự submit khi thay đổi -->
    </form>
</td>
                    <td><%=String.format("%,.0f", p.getPrice())%> đ</td>
                    <td><%=String.format("%,.0f", subtotal)%> đ</td>
                    <td>
                        <form action="Cartservlet" method="post">
                            <input type="hidden" name="action" value="remove">
                            <input type="hidden" name="product_id" value="<%=p.getId()%>">
                            <button class="btn btn-danger btn-sm">Xoá</button>
                        </form>
                    </td>
                </tr>
                <% }%>
            </tbody>
        </table>
        <h4 class="text-end">Tổng cộng: <span class="text-danger"><%=String.format("%,.0f", total)%> đ</span></h4>
        <div class="d-flex justify-content-between">
            <form action="Cartservlet" method="post">
                <input type="hidden" name="action" value="clear">
                <button class="btn btn-warning">Xoá giỏ hàng</button>
            </form>
            <a href="Trangchuservlet" class="btn btn-primary">Tiếp tục mua hàng</a>
            <a href="Paymentservlet" class="btn btn-primary">Thanh Toán</a>
        </div>
        <% }%>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    </body>
    <% if (request.getAttribute("error") != null) {%>
    <div style="color:red; font-weight:bold; margin:10px 0;">
        <%= request.getAttribute("error")%>
    </div>
    <% }%>

</html>
