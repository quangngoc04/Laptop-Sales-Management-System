<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="Entities.Products"%>

<%
    Products p = (Products) request.getAttribute("product");
    if (p == null) {
        out.print("<h3 class='text-danger text-center mt-5'>Không tìm thấy sản phẩm để xóa!</h3>");
        return;
    }
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Xác nhận xóa sản phẩm</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body>
<div class="d-flex">
    <!-- Sidebar -->
    <div class="bg-dark text-white p-3" style="width: 220px; min-height: 100vh;">
        <h4>Admin Panel</h4>
        <ul class="nav flex-column">
            <li class="nav-item"><a href="Adminservlet" class="nav-link text-white">Quản lý sản phẩm</a></li>
            <li class="nav-item"><a href="Ordersservlet" class="nav-link text-white">Quản lý đơn hàng</a></li>
            <li class="nav-item"><a href="Usersservlet" class="nav-link text-white">Quản lý tài khoản</a></li>
        </ul>
    </div>

    <!-- Main content -->
    <div class="container-fluid p-4">
        <h3 class="text-danger mb-4 fw-bold text-center">⚠️ Xác nhận xóa sản phẩm</h3>
        <div class="border rounded bg-white shadow-sm p-4 mx-auto" style="max-width: 700px;">
           <div class="text-center mb-3">
    <%
        // Nếu sản phẩm có tên ảnh -> ghép thêm thư mục "HinhAnh/"
        String imagePath = (p.getImage() != null && !p.getImage().isEmpty())
            ? "images/" + p.getImage()
            : "images/no-image.jpg";
    %>
    <a href="<%= imagePath %>" target="_blank" title="Xem ảnh lớn">
        <img src="<%= imagePath %>"
             alt="Ảnh sản phẩm"
             style="max-height: 250px; border-radius: 10px; cursor: pointer; box-shadow: 0 2px 8px rgba(0,0,0,0.2);">
    </a>
    <p class="text-muted mt-2">📷 Nhấn vào ảnh để xem lớn</p>
</div>
            <h5 class="text-center"><strong><%= p.getName() %></strong></h5>
            <p><strong>Mô tả:</strong> <%= p.getDescription() %></p>
            <p><strong>Giá:</strong> <%= p.getPrice() %> đ</p>
            <p><strong>Số lượng:</strong> <%= p.getQuantity()%></p>
            <p><strong>Danh mục:</strong> <%= p.getCategory() %></p>
            <p><strong>Thương hiệu:</strong> <%= p.getBrand() %></p>

            <div class="alert alert-warning text-center mt-4">
                ⚠️ Bạn có chắc chắn muốn <span class="fw-bold text-danger">xóa sản phẩm này</span>?<br>
                Hành động này <u>không thể hoàn tác</u>!
            </div>

            <form action="Deleteservlet" method="post" class="text-center mt-4">
                <input type="hidden" name="product_id" value="<%= p.getId() %>">
                <a href="Adminservlet" class="btn btn-secondary px-4">❌ Hủy / Quay lại</a>
                <button type="submit" class="btn btn-danger px-4">🗑️ Xác nhận xóa</button>
            </form>
        </div>
    </div>
</div>
</body>
</html>