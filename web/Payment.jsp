<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="Entities.Products"%> <!-- Import Class Products -->
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Thanh toán</title>
        <link href="css/cssstyle.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

        <style>
            body {
                background-color: #f8f9fa;
            }
            .header {
                background-color: #3923ad;
            }
            .nav-bg {
                background-color: #6666ff;
            }
            .checkout-container {
                background: white;
                border-radius: 10px;
                box-shadow: 0 0 15px rgba(0,0,0,0.1);
                padding: 30px;
            }
            /* Căn giữa nội dung trong bảng */
            .table-summary td, .table-summary th {
                vertical-align: middle;
                font-size: 14px; /* Giảm nhẹ cỡ chữ để bảng gọn hơn */
            }
        </style>
    </head>
    <body>
        <%
            // Lấy danh sách giỏ hàng và tổng tiền từ request
            List<Map<String, Object>> cart = (List<Map<String, Object>>) request.getAttribute("cartList");
            Double reqTotal = (Double) request.getAttribute("total");
            double total = (reqTotal != null) ? reqTotal : 0.0;

            // Tính lại tổng tiền nếu cần (hoặc dùng giá trị từ Servlet gửi sang)
            if (cart != null && reqTotal == null) {
                for (Map<String, Object> item : cart) {
                    total += (double) item.get("subtotal");
                }
            }
            session.setAttribute("cart_total", total);
        %>

        <!-- HEADER (Giữ nguyên) -->
        <div class="container-fluid header p-2">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-md-4 col-12 mb-2 mb-md-0">
                        <p class="shop text-white m-0 fs-5 fw-bold"><i class="fa-solid fa-gifts"></i> MyShop</p>
                    </div>
                    <div class="col-md-4 col-12 mb-2 mb-md-0">
                        <form action="Trangchuservlet" method="get" class="d-flex">
                            <input class="form-control me-2" type="text" name="tensp" placeholder="Nhập tên sản phẩm..."/>
                            <button class="btn btn-light" type="submit"><i class="fa-solid fa-magnifying-glass"></i></button>
                        </form>
                    </div>
                    <%@ page session="true" %>
                    <div class="col-md-4 col-12 text-md-end text-center">
                        <% String username = (String) session.getAttribute("username");
                            if (username != null) {%>
                        <div class="dropdown d-inline me-3">
                            <a class="dropdown-toggle text-white text-decoration-none" href="#" role="button" data-bs-toggle="dropdown">
                                <i class="fa-solid fa-user"></i> <%= username%>
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end">
                                <li><a class="dropdown-item" href="Customerdetailsservlet">Thông tin tài khoản</a></li>
                                <li><a class="dropdown-item" href="Historypurchaseservlet">Lịch sử mua hàng</a></li>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item text-danger" href="Logoutservlet">Đăng xuất</a></li>
                            </ul>
                        </div>
                        <% } else { %>
                        <span class="text-white">
                            <a href="Loginservlet" class="text-white text-decoration-none">Đăng nhập</a> | 
                            <a href="Registerservlet" class="text-white text-decoration-none">Đăng ký</a>
                        </span>
                        <% } %>
                        <a href="Cartservlet?action=view" class="text-white text-decoration-none ms-2">
                            <i class="fa-solid fa-cart-shopping fa-lg"></i>
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- NAVIGATION -->
        <div class="container-fluid nav-bg">
            <div class="container">
                <ul class="nav">
                    <li class="nav-item"><a href="Trangchuservlet" class="nav-link text-white ps-0">Trang chủ</a></li>
                    <li class="nav-item"><a href="#" class="nav-link text-white">Liên hệ</a></li>
                </ul>
            </div>
        </div>

        <!-- MAIN CONTENT -->
        <div class="container my-5">
            <form action="Paymentservlet" method="post">
                <div class="row">
                    <!-- Cột trái: Thông tin giao hàng -->
                    <div class="col-lg-6 mb-4">
                        <div class="checkout-container h-100">
                            <h3 class="mb-4 text-primary"><i class="fa-solid fa-truck-fast"></i> Thông Tin Giao Hàng</h3>

                            <div class="mb-3">
                                <label for="fullName" class="form-label fw-bold">Họ và tên</label>
                                <input type="text" class="form-control" id="fullName" name="name" required placeholder="Nguyễn Văn A">
                            </div>
                            <div class="mb-3">
                                <label for="phoneNumber" class="form-label fw-bold">Số điện thoại</label>
                                <input type="tel" class="form-control" id="phoneNumber" name="tel" required placeholder="09xxxxxxx">
                            </div>
                            <div class="mb-3">
                                <label for="address" class="form-label fw-bold">Địa chỉ nhận hàng</label>
                                <input type="text" class="form-control" id="address" name="address" required placeholder="Số nhà, đường, quận/huyện...">
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Ghi chú</label>
                                <textarea class="form-control" rows="2" name="note"></textarea>
                            </div>
                        </div>
                    </div>

                    <!-- Cột phải: Đơn hàng (Đã sửa theo yêu cầu) -->
                    <div class="col-lg-6 mb-4">
                        <div class="checkout-container h-100">
                            <h3 class="mb-4 text-primary"><i class="fa-solid fa-receipt"></i> Đơn Hàng Của Bạn</h3>

                            <div class="table-responsive">
                                <!-- Bảng hiển thị chi tiết giống code bạn gửi -->
                                <table class="table table-bordered table-summary">
                                    <thead class="table-light text-center">
                                        <tr>
                                            <th>Ảnh</th>
                                            <th>Sản phẩm</th>
                                            <th>Đơn giá</th>
                                            <th>SL</th>
                                            <th>Thành tiền</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <%
                                            if (cart != null && !cart.isEmpty()) {
                                                for (Map<String, Object> item : cart) {
                                                    // Lấy đối tượng Product từ map
                                                    Products p = (Products) item.get("product");
                                                    int qty = (int) item.get("quantity");
                                                    double subtotal = (double) item.get("subtotal");
                                        %>
                                        <tr>
                                            <td class="text-center">
                                                <!-- Hiển thị ảnh nhỏ -->
                                                <img src="images/<%= p.getImage()%>" 
                                                     class="img-thumbnail" 
                                                     style="width: 50px; height: 50px; object-fit: cover;">
                                            </td>
                                            <td><%= p.getName()%></td>
                                            <td class="text-end text-nowrap"><%= String.format("%,.0f", p.getPrice())%></td>
                                            <td class="text-center"><%= qty%></td>
                                            <td class="text-end text-nowrap fw-bold"><%= String.format("%,.0f", subtotal)%></td>
                                        </tr>
                                        <%
                                            }
                                        } else {
                                        %>
                                        <tr>
                                            <td colspan="5" class="text-center">Giỏ hàng trống</td>
                                        </tr>
                                        <%
                                            }
                                        %>
                                    </tbody>
                                </table>
                            </div>

                            <hr>

                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <span class="fs-5 fw-bold text-secondary">Tổng thanh toán:</span>
                                <span class="fs-4 fw-bold text-danger"><%= String.format("%,.0f", total)%> VNĐ</span>
                            </div>

                            <div class="d-grid gap-2">
                                <button type="submit" class="btn btn-success btn-lg">
                                    Xác Nhận Thanh Toán
                                </button>
                                <a href="Cartservlet?action=view" class="btn btn-outline-secondary">
                                    Quay lại giỏ hàng
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </form>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>