<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thêm sản phẩm mới</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link href="css/addproductcss.css" rel="stylesheet" type="text/css"/>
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
    <div class="main-content container-fluid">
        <h3 class="text-primary mb-4">➕ Thêm sản phẩm mới</h3>

        <div class="form-wrapper">
            <form action="${pageContext.request.contextPath}/Addproductservlet" 
                  method="post" enctype="multipart/form-data" class="row g-3">

                <div class="col-md-6">
                    <label class="form-label fw-bold">Tên sản phẩm:</label>
                    <input type="text" name="name" class="form-control" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label fw-bold">Giá (VNĐ):</label>
                    <input type="number" name="price" class="form-control" step="0.01" required>
                </div>

                <div class="col-md-12">
                    <label class="form-label fw-bold">Mô tả:</label>
                    <textarea name="description" class="form-control" rows="3"></textarea>
                </div>

                <div class="col-md-4">
                    <label class="form-label fw-bold">Số lượng:</label>
                    <input type="number" name="stock_quantity" class="form-control" min="0" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label fw-bold">Danh mục:</label>
                    <input type="text" name="category" class="form-control" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label fw-bold">Thương hiệu:</label>
                    <input type="text" name="brand" class="form-control">
                </div>

                <div class="col-md-6">
                    <label class="form-label fw-bold">Nhà cung cấp:</label>
                    <input type="text" name="manufacturer" class="form-control">
                </div>

                <div class="col-md-6">
                    <label class="form-label fw-bold">Chọn ảnh sản phẩm:</label>
                    <input type="file" id="imageInput" name="image" class="form-control" accept="image/*" required>
                </div>

                <div class="col-md-12 preview-container">
                    <img id="previewImage" src="#" alt="Xem trước ảnh sản phẩm" style="max-width:200px; display:none;">
                </div>

                <div class="col-12 text-center mt-5">
                    <button type="submit" class="btn btn-success px-5 py-2 me-3">💾 Lưu sản phẩm</button>
                    <a href="Adminservlet" class="btn btn-secondary px-5 py-2">⬅ Quay lại</a>
                </div>
            </form>
        </div>

        <footer>
            &copy; 2025 MyShop Admin Panel | Liên hệ: support@myshop.vn
        </footer>
    </div>
</div>

<script>
    const imgInput = document.getElementById("imageInput");
    const imgPreview = document.getElementById("previewImage");

    imgInput.addEventListener("change", () => {
        const file = imgInput.files[0];
        if (file) {
            const reader = new FileReader();
            reader.onload = (e) => {
                imgPreview.src = e.target.result;
                imgPreview.style.display = "block";
            };
            reader.readAsDataURL(file);
        } else {
            imgPreview.style.display = "none";
        }
    });
</script>
</body>
</html>
