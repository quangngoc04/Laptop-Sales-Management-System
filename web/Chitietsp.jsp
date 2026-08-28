<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="Entities.Products" %>
<%
    Products p = (Products) request.getAttribute("product");
    if (p == null) {
%>
    <h3>Không tìm thấy sản phẩm.</h3>
<%
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Chi tiết sản phẩm - <%=p.getName()%></title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="css/Chitietspcss.css" rel="stylesheet" type="text/css"/>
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

        <!-- NAV -->
        <div class="row" style="background-color: #6666ff; margin-top: 0;">
            <div class="col">
                <ul class="nav">
                    <li class="nav-item"><a href="Trangchuservlet" class="nav-link text-white">Trang chủ</a></li>
                    <li class="nav-item"><a href="#" class="nav-link text-white">Liên hệ</a></li>
                </ul>
            </div>
        </div>

        <!-- MAIN -->
        <main class="container mt-4">
            <h2 class="mb-4">Thông tin sản phẩm</h2>
            <div class="row align-items-start">
                <div class="col-md-5 text-center">
                    <img src="images/<%=p.getImage()%>" alt="<%=p.getName()%>" 
                         class="img-fluid rounded shadow" style="max-height: 400px; object-fit: cover;">
                </div>
                <div class="col-md-7">
                    <div class="p-3 border rounded bg-light shadow-sm">
                        <h3><b><%=p.getName()%></b></h3>
                        <p><b>Mô tả:</b> <%=p.getDescription()%></p>
                        <p><b>Giá tiền:</b> <span class="text-danger fw-bold"><%=p.getPriceFormat()%> đ</span></p>
                        <p><b>Loại sản phẩm:</b> <%=p.getCategory()%></p>
                        <p><b>Thương hiệu:</b> <%=p.getBrand()%></p>
                        <p><b>Nhà phân phối:</b> <%=p.getManufacturer()%></p>

                        <!-- Form thêm vào giỏ -->
                        <form action="Cartservlet" method="post" class="mt-3">
                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="product_id" value="<%=p.getId()%>">

                            <label for="quantity" class="form-label"><b>Số lượng:</b></label>
                            <div class="input-group mb-3" style="width:180px;">
                                <button type="button" class="btn btn-outline-secondary" id="decrease">−</button>
                                <input type="number" name="quantity" id="quantity" value="1" min="1" class="form-control text-center">
                                <button type="button" class="btn btn-outline-secondary" id="increase">+</button>
                            </div>

                            <button type="submit" class="btn btn-success">
                                <i class="fa-solid fa-cart-plus"></i> Thêm vào giỏ
                            </button>
                        </form>

                        <a href="Trangchuservlet" class="btn btn-secondary mt-3">
                            <i class="fa-solid fa-arrow-left"></i> Quay lại
                        </a>
                    </div>
                </div>
            </div>
        </main>

        <!-- FOOTER -->
        <footer class="text-center text-white p-2 mt-4" style="background-color: #3923ad;">
            <p class="m-0">@2025 MyShop. Liên hệ: support@myshop.vn</p>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

        <script>
            const decreaseBtn = document.getElementById("decrease");
            const increaseBtn = document.getElementById("increase");
            const quantityInput = document.getElementById("quantity");

            decreaseBtn.addEventListener("click", () => {
                let current = parseInt(quantityInput.value);
                if (current > 1) quantityInput.value = current - 1;
            });

            increaseBtn.addEventListener("click", () => {
                let current = parseInt(quantityInput.value);
                quantityInput.value = current + 1;
            });
        </script>
    </body>
</html>
