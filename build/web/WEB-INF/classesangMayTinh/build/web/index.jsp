<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="Entities.Products"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Trang chủ</title>
        <meta charset="UTF-8">
        <link href="css/cssstyle.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

        <style>
    /* HEADER trắng + xanh */
   .header {
    background-color: #111;
    border-bottom: 2px solid #222;
}
.shop {
    color: #d4af37;
    font-weight: bold;
}

/* NAVIGATION */
.nav-bar {
    background-color: #000;
}
.nav-bar .nav-link {
    color: #d4af37 !important;
    font-weight: 500;
}
.nav-bar .nav-link:hover {
    background: rgba(212,175,55,0.15);
    border-radius: 6px;
}

/* CARD */
.card {
    border-radius: 14px;
    border: 1px solid #2c2c2c;
    background-color: #181818;
    color: white;
    transition: 0.25s;
}
.card:hover {
    transform: translateY(-6px);
    box-shadow: 0 6px 18px rgba(255, 215, 0, 0.25);
}

/* PRICE */
.card-text.text-danger {
    color: #d4af37 !important;
}

/* BUTTONS */
.btn-primary {
    background-color: #d4af37 !important;
    border-color: #d4af37 !important;
    color: black !important;
    font-weight: bold;
}
.btn-primary:hover {
    background-color: #c19a2e !important;
}

.btn-success {
    background-color: #2ecc71 !important;
    border-color: #2ecc71 !important;
    font-weight: bold;
}

/* PAGINATION */
.pagination .page-link {
    color: #d4af37;
    background-color: #111;
    border-radius: 6px;
    margin: 0 3px;
    border: 1px solid #333;
}
.pagination .page-item.active .page-link {
    background-color: #d4af37;
    border-color: #d4af37;
    color: black;
    font-weight: bold;
}
.pagination .page-link:hover {
    background-color: #d4af37;
    color: black;
}

/* FOOTER */
footer {
    background-color: #000;
    color: #d4af37;
}
</style>

    </head>
    <body>

        <!-- HEADER -->
        <div class="row header p-3 text-white">
            <div class="col-4">
                <p class="shop m-0 fs-4 fw-bold">
                    <i class="fa-solid fa-gifts"></i> MyShop
                </p>
            </div>

            <div class="col-4">
                <form action="Trangchuservlet" method="get" class="d-flex">
                    <input class="form-control me-2" type="text" name="tensp" placeholder="Nhập tên sản phẩm"/>
                    <button class="btn btn-light fw-bold">Tìm</button>
                </form>
            </div>

            <%@ page session="true" %>
            <div class="col-4 text-end">
                <%
                    String username = (String) session.getAttribute("username");
                    if (username != null) {
                %>

                <!-- Logged -->
                <div class="dropdown d-inline">
                    <a class="dropdown-toggle text-white fw-bold text-decoration-none" href="#" data-bs-toggle="dropdown">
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
                <!-- Not logged -->
                <a href="Loginservlet" class="text-white fw-bold">Đăng nhập</a> | 
                <a href="Registerservlet" class="text-white fw-bold">Đăng ký</a>
                <% } %>

                <a href="Cartservlet?action=view" class="text-white fw-bold ms-3">
                    <i class="fa-solid fa-cart-shopping"></i> Giỏ hàng
                </a>
            </div>
        </div>

        <!-- NAVIGATION -->
        <div class="row nav-bar p-2">
            <div class="col">
                <ul class="nav">
                    <li class="nav-item"><a href="Trangchuservlet" class="nav-link text-white fw-bold">Trang chủ</a></li>
                    <li class="nav-item"><a href="#" class="nav-link text-white fw-bold">Liên hệ</a></li>
                </ul>
            </div>
        </div>

        <!-- MAIN CONTENT -->
        <main class="container mt-4">
            <h2 class="fw-bold mb-3 text-primary">Danh sách sản phẩm</h2>

            <div class="row">
                <%
                    List<Products> list = (List<Products>) request.getAttribute("listProducts");
                    if (list != null && !list.isEmpty()) {
                        for (Products p : list) {
                %>

                <div class="col-md-3 mb-4">
                    <div class="card h-100 text-center shadow-sm">
                        <div style="height:200px; overflow:hidden;">
                            <img src="images/<%=p.getImage()%>" class="card-img-top" style="object-fit:cover; height:100%;">
                        </div>

                        <div class="card-body d-flex flex-column">
                            <h5 class="card-title fw-bold"><%=p.getName()%></h5>
                            <p class="card-text text-danger fw-bold fs-5"><%=p.getPriceFormat()%> đ</p>

                            <div class="mt-auto">
                                <a href="Chitietspservlet?id=<%=p.getId()%>" class="btn btn-primary w-100 mb-2 fw-bold">
                                    Xem chi tiết
                                </a>

                                <form action="Cartservlet" method="post" class="d-flex">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="product_id" value="<%=p.getId()%>">

                                    <input type="number" name="quantity" value="1" min="1"
                                           class="form-control text-center me-2" style="width: 70px;">

                                    <button type="submit" class="btn btn-success fw-bold">
                                        <i class="fa-solid fa-cart-plus"></i> Thêm
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>

                <% 
                        }
                    } else {
                %>
                <p class="text-danger fw-bold">Không có sản phẩm nào để hiển thị.</p>
                <% } %>
            </div>
        </main>

        <!-- PAGINATION -->
        <div class="d-flex justify-content-center mt-4">
            <nav aria-label="Page navigation">
                <ul class="pagination">
                    <% 
                        int currentPage = (int) request.getAttribute("currentPage");
                        int totalPages = (int) request.getAttribute("totalPages");
                    %>

                    <li class="page-item <%= currentPage <= 1 ? "disabled" : "" %>">
                        <a class="page-link" href="Trangchuservlet?page=<%= currentPage - 1 %>">«</a>
                    </li>

                    <% for (int i = 1; i <= totalPages; i++) { %>
                    <li class="page-item <%= (i == currentPage) ? "active" : "" %>">
                        <a class="page-link" href="Trangchuservlet?page=<%= i %>"><%= i %></a>
                    </li>
                    <% } %>

                    <li class="page-item <%= currentPage >= totalPages ? "disabled" : "" %>">
                        <a class="page-link" href="Trangchuservlet?page=<%= currentPage + 1 %>">»</a>
                    </li>
                </ul>
            </nav>
        </div>

        <!-- FOOTER -->
        <footer class="text-center p-3 text-white mt-4">
            <p class="m-0 fw-bold">@2025 MyShop • Liên hệ: support@myshop.vn</p>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    </body>
</html>
