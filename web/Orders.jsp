<%@page contentType="text/html; charset=UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="Entities.Orders"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>
<%@page import="java.math.BigDecimal"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Quản lý đơn hàng - Admin Panel</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

        <style>
            /* ===== Tổng thể ===== */
            html, body {
                height: 100%;
                margin: 0;
                font-family: 'Segoe UI', Roboto, sans-serif;
                background-color: #f8f9fa;
            }

            .d-flex {
                min-height: 100vh;
            }

            /* ===== Sidebar ===== */
            .sidebar {
                position: fixed;
                top: 0;
                left: 0;
                width: 245px;
                height: 100vh;
                background: linear-gradient(180deg, #212529, #343a40);
                color: #fff;
                padding: 25px 15px;
            }

            .sidebar h4 {
                text-align: center;
                margin-bottom: 30px;
                font-weight: bold;
                letter-spacing: 1px;
                border-bottom: 2px solid #495057;
                padding-bottom: 10px;
            }

            .sidebar .nav-link {
                color: #adb5bd;
                border-radius: 8px;
                margin-bottom: 8px;
                transition: 0.3s;
                padding: 10px 15px;
            }

            .sidebar .nav-link:hover,
            .sidebar .nav-link.active {
                background-color: #495057;
                color: #fff;
            }

            /* ===== Nội dung chính ===== */
            .content-area {
                margin-left: 245px;
                padding: 40px;
                width: calc(100% - 245px);
            }

            .content-area h3 {
                color: #212529;
                font-weight: 600;
                margin-bottom: 25px;
            }

            /* ===== Ô tìm kiếm ===== */
            .search-container {
                display: flex;
                justify-content: flex-end;
                margin-bottom: 25px;
                gap: 10px;
            }

            .search-container input {
                width: 260px;
                border-radius: 8px;
                padding: 10px 15px;
                font-size: 15px;
            }

            .search-container button,
            .search-container a {
                border-radius: 8px;
                font-size: 15px;
                padding: 8px 20px;
            }

            /* ===== Bảng ===== */
            .table-container {
                background: #fff;
                border-radius: 10px;
                overflow: hidden;
                box-shadow: 0 3px 8px rgba(0, 0, 0, 0.05);
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            thead tr {
                background-color: #212529;
                color: #fff;
            }

            th, td {
                text-align: center;
                padding: 12px 15px;
            }

            tbody tr:hover {
                background-color: #f1f3f5;
                transition: 0.2s;
            }

            /* ===== Trạng thái ===== */
            .status {
                font-weight: 600;
                padding: 4px 10px;
                border-radius: 6px;
                display: inline-block;
                min-width: 100px;
            }

            .status.pending {
                background: #fff3cd;
                color: #856404;
            }
            .status.processing {
                background: #cfe2ff;
                color: #084298;
            }
            .status.completed {
                background: #d1e7dd;
                color: #0f5132;
            }
            .status.cancelled {
                background: #f8d7da;
                color: #842029;
            }

            /* ===== Nút chi tiết ===== */
            .btn-detail {
                background-color: #e2e8f0;
                color: #000;
                border: none;
                padding: 6px 14px;
                border-radius: 6px;
                text-decoration: none;
                transition: 0.3s;
            }

            .btn-detail:hover {
                background-color: #0b5ed7;
                color: #fff;
            }

            /* ===== Thống kê ===== */
            .summary-box {
                margin-top: 30px;
                background: #e9f7ef;
                border: 1px solid #b2dfdb;
                color: #0f5132;
                border-radius: 10px;
                padding: 15px 25px;
                text-align: center;
                box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            }

            .summary-box h5 {
                font-weight: 600;
                margin-bottom: 10px;
            }

            .summary-box b {
                color: #0b5ed7;
            }

            .no-data {
                text-align: center;
                color: #6c757d;
                padding: 20px;
            }
            btn-edit {
                background-color: #e2e8f0;
                color: #000;
                border: none;
                padding: 6px 14px;
                border-radius: 6px;
                text-decoration: none;
                transition: 0.3s;
            }

            .btn-edit:hover {
                background-color: #ffcd39;
                color: #212529;
            }

            .btn-delete {
                background-color: #f8d7da;
                color: #842029;
                border: none;
                padding: 6px 14px;
                border-radius: 6px;
                text-decoration: none;
                transition: 0.3s;
                margin-left: 5px;
            }

            .btn-delete:hover {
                background-color: #dc3545;
                color: #fff;
            }
        </style>
    </head>
    <body>
        <div class="d-flex">
            <!-- Sidebar -->
            <div class="sidebar">
                <h4>Admin Panel</h4>
                <ul class="nav flex-column">
                    <li class="nav-item"><a href="Adminservlet" class="nav-link">📦 Quản lý sản phẩm</a></li>
                    <li class="nav-item"><a href="Ordersservlet" class="nav-link active">🧾 Quản lý đơn hàng</a></li>
                    <li class="nav-item"><a href="Usersservlet" class="nav-link">👤 Quản lý tài khoản</a></li>
                </ul>
            </div>

            <!-- Nội dung chính -->
            <div class="content-area">
                <h3>🧾 Danh sách đơn hàng</h3>

                <!-- Tìm kiếm -->
                <form action="Orderssearchservlet" method="get" class="search-container">
                    <input type="text" name="keyword"
                           class="form-control"
                           placeholder="🔍 Nhập mã hoặc tên người dùng..."
                           value="${searchKeyword != null ? searchKeyword : ''}">
                    <button type="submit" class="btn btn-primary">Tìm kiếm</button>
                    <a href="Ordersservlet" class="btn btn-outline-secondary">↩️ Làm mới</a>
                </form>

                <!-- Bảng danh sách -->
                <div class="table-container">
                    <table class="table table-bordered table-hover align-middle">
                        <thead>
                            <tr>
                                <th>Mã đơn</th>
                                <th>Mã người dùng</th>
                                <th>Họ tên</th>
                                <th>SĐT</th>
                                <th>Trạng thái</th>
                                <th>Tổng tiền</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                List<Orders> list = (List<Orders>) request.getAttribute("orderList");
                                if (list != null && !list.isEmpty()) {
                                    NumberFormat nf = NumberFormat.getInstance(new Locale("vi", "VN"));
                                    for (Orders o : list) {
                                        String status = o.getStatus() != null ? o.getStatus().toLowerCase() : "pending";
                            %>
                            <tr>
                                <td><%= o.getOrder_id()%></td>
                                <td><%= o.getUser_id()%></td>
                                <td><%= o.getName()%></td>
                                <td><%= o.getTel()%></td>
                                <td><span class="status <%=status%>"><%= o.getStatus()%></span></td>
                                <td><%= nf.format(o.getTotal())%> đ</td>
                                <td>
                                    <a href="Orderdetailsservlet?id=<%= o.getOrder_id()%>" class="btn-detail">🔍 Xem</a>
                                    <a href="Ordersservlet?action=edit&order_id=<%= o.getOrder_id()%>" class="btn btn-warning btn-sm">
                                        ✏️ Sửa
                                    </a>
                                    <a href="Orderdeleteservlet?id=<%= o.getOrder_id()%>" 
                                       class="btn-delete"
                                       onclick="return confirm('Bạn có chắc muốn xóa đơn hàng #<%= o.getOrder_id()%> không?');">
                                        🗑️ Xóa
                                    </a>

                                </td>
                            </tr>
                            <% }
                    } else { %>
                            <tr><td colspan="7" class="no-data">Không có đơn hàng nào</td></tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>

                <!-- Thống kê -->
                <%
                    Integer totalOrders = (Integer) request.getAttribute("totalOrders");
                    Double totalAmount = (Double) request.getAttribute("totalAmount");
                    String searchKeyword = (String) request.getAttribute("searchKeyword");

                    if (searchKeyword != null && totalOrders != null && totalAmount != null) {

                %>
                <div class="summary-box">
                    <h5>Kết quả cho: <b><%= searchKeyword%></b></h5>
                    <p>Tổng số đơn hàng hợp lệ (không tính hủy): <b><%= totalOrders%></b></p>
                    <p>Tổng số tiền đã mua: 
                        <b><%= NumberFormat.getInstance(new Locale("vi", "VN")).format(totalAmount)%> đ</b>
                    </p>
                </div>
                <% }%>
            </div>
        </div>
    </body>
</html>




<--<!-- INSERT INTO `orders`(`user_id`, `total`, `order_date`, `name`, `tel`, `address`, `status`) VALUES 
(5,0,'2025-10-10','Minh Đức','0923456789','Đà Nẵng','cancelled') -->