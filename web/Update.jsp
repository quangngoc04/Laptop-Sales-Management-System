<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="Entities.Products"%>

<%
    Products p = (Products) request.getAttribute("product");
    if (p == null) {
        out.print("<h3 class='text-danger text-center mt-5'>Không tìm thấy sản phẩm!</h3>");
        return;
    }
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Sửa sản phẩm</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link href="css/Updatecss.css" rel="stylesheet" type="text/css"/>
</head>
<body>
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
            <h3 class="text-primary">✏️ Sửa thông tin sản phẩm</h3>

            <form action="Updateservlet" method="post" enctype="multipart/form-data">
                <input type="hidden" name="product_id" value="<%= p.getId() %>" />
                <input type="hidden" name="oldImage" value="<%= p.getImage() %>" />

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Tên sản phẩm</label>
                        <input type="text" class="form-control" name="product_name" value="<%= p.getName() %>" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Danh mục</label>
                        <input type="text" class="form-control" name="category" value="<%= p.getCategory() %>">
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold">Mô tả</label>
                    <textarea class="form-control" name="description" rows="3"><%= p.getDescription() %></textarea>
                </div>

                <div class="row mb-3">
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Giá (VNĐ)</label>
                        <input type="number" step="0.01" class="form-control" name="price" value="<%= p.getPrice() %>" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Số lượng tồn</label>
                        <input type="number" class="form-control" name="stock_quantity" value="<%= p.getQuantity()%>" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Thương hiệu</label>
                        <input type="text" class="form-control" name="brand" value="<%= p.getBrand() %>">
                    </div>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Nhà sản xuất</label>
                        <input type="text" class="form-control" name="manufacturer" value="<%= p.getManufacturer() %>">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label fw-bold">Ảnh sản phẩm mới</label>
                        <input type="file" class="form-control" name="image">
                        <div class="text-center mt-2">
                        <p class="fw-semibold">Ảnh hiện tại:</p>
                            <img id="previewImage" src="images/<%= p.getImage() %>" alt="Xem trước ảnh">
                        </div>
                    </div>
                </div>

                <div class="form-buttons d-flex justify-content-between mt-4">
                    <a href="Adminservlet" class="btn btn-secondary">← Quay lại</a>
                    <button type="submit" class="btn btn-primary">💾 Lưu thay đổi</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>