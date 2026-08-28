<%-- 
    Document   : Admin
    Created on : Oct 4, 2025, 3:32:12 PM
    Author     : Admin
--%>

<%@page import="Entities.Products"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Panel</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link href="css/Admincss.css" rel="stylesheet" type="text/css"/>
</head>
<body>
<div class="d-flex">
    <!-- Sidebar -->
    <div class="sidebar">
        <h4>Admin Panel</h4>
        <ul class="nav flex-column">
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

    <!-- Main content -->
    <div class="content-area">
        <div class="content-header">
            <h3>Danh sách người dùng</h3>
            <a href="addProduct.jsp" class="btn btn-primary">+ Thêm sản phẩm</a>
            <form action="Adminservlet" method="get">
                <input type="text" name="search" class="form-control form-control-sm"
                       placeholder="Nhập tên sản phẩm..."
                       value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                <button type="submit" class="btn btn-sm btn-primary">🔍 Tìm</button>
            </form>
        </div>
        
        <table class="table table-bordered table-hover shadow-sm align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Tên sản phẩm</th>
                    <th>Hình ảnh</th>
                    <th>Giá</th>
                    <th>Số Lượng Tồn</th>
                    <th>Danh mục</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<Products> list = (List<Products>) request.getAttribute("listProducts");
                    if (list != null && !list.isEmpty()) {
                        for (Products p : list) {
                %>
                <tr>
                    <td><%=p.getId()%></td>
                    <td><%=p.getName()%></td>
                    <td>
                        <%
                            String imgPath = (p.getImage() != null && !p.getImage().isEmpty())
                                ? "images/" + p.getImage()
                                : "images/no-image.jpg"; 
                        %>
                        <img src="<%=imgPath%>" alt="Ảnh sản phẩm">
                    </td>
                    <td><%=String.format("%,.0f đ", p.getPrice())%></td>
                    <td><%=p.getQuantity()%></td>
                    <td><%=p.getCategory()%></td>
                    <td>
                        <a href="Updateservlet?id=<%=p.getId()%>" class="btn btn-warning btn-sm">Sửa</a>
                        <a href="Deleteservlet?product_id=<%=p.getId()%>" class="btn btn-danger btn-sm">Xóa</a>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="6" class="text-center text-muted">Không có sản phẩm nào</td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>