<%@page contentType="text/html; charset=UTF-8"%>
<%@page import="Entities.Orders"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.*"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chi tiết đơn hàng - Admin Panel</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Roboto, sans-serif;
            margin: 0;
        }
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            width: 250px;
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
            font-size: 16px;
        }
        .sidebar .nav-link:hover,
        .sidebar .nav-link.active {
            background-color: #495057;
            color: #fff;
        }
        .content {
            margin-left: 250px;
            padding: 40px 50px;
        }
        .order-info-card, .order-items-card {
            background: #fff;
            padding: 30px 50px;
            border-radius: 12px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.15);
            max-width: 1100px;
            margin: 0 auto 40px auto;
        }
        .order-info-card h3, .order-items-card h4 {
            text-align: center;
            font-weight: 700;
            margin-bottom: 25px;
            color: #212529;
        }
        .order-detail p {
            font-size: 16px;
            margin: 10px 0;
            line-height: 1.7;
            border-bottom: 1px solid #f1f1f1;
            padding-bottom: 6px;
        }
        .order-detail b {
            width: 220px;
            display: inline-block;
            color: #333;
        }
        .btn-container {
            text-align: center;
            margin-top: 35px;
        }
        .btn-back {
            background: #0d6efd;
            color: white;
            border: none;
            padding: 10px 24px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 500;
            box-shadow: 0 3px 6px rgba(13,110,253,0.3);
            transition: all 0.25s ease;
            text-decoration: none;
        }
        .btn-back:hover {
            background: #0b5ed7;
            transform: translateY(-2px);
            box-shadow: 0 5px 12px rgba(13,110,253,0.4);
        }
        .no-data {
            text-align: center;
            color: #dc3545;
            font-weight: 500;
            font-size: 18px;
        }
    </style>
</head>
<body>
    <div class="sidebar">
        <h4>Admin Panel</h4>
        <ul class="nav flex-column">
            <li class="nav-item">
                <a href="Adminservlet" class="nav-link">📦 Quản lý sản phẩm</a>
            </li>
            <li class="nav-item">
                <a href="Ordersservlet" class="nav-link active">🧾 Quản lý đơn hàng</a>
            </li>
            <li class="nav-item">
                <a href="Usersservlet" class="nav-link">👤 Quản lý tài khoản</a>
            </li>
        </ul>
    </div>

    <div class="content">

        <!-- ===== Thông tin đơn hàng ===== -->
        <div class="order-info-card">
            <h3>📋 Thông tin đơn hàng</h3>
            <%
                Orders o = (Orders) request.getAttribute("order");
                if (o != null) {
                    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");
            %>
            <div class="order-detail">
                <p><b>Mã đơn hàng:</b> <%= o.getOrder_id() %></p>
                <p><b>Mã người dùng:</b> <%= o.getUser_id() %></p>
                <p><b>Họ tên:</b> <%= o.getName() %></p>
                <p><b>Số điện thoại:</b> <%= o.getTel() %></p>
                <p><b>Địa chỉ:</b> <%= o.getAddress() %></p>
                <p><b>Ngày đặt hàng:</b> <%= (o.getDate() != null) ? sdf.format(o.getDate()) : "" %></p>
                <p><b>Trạng thái:</b> <%= o.getStatus() %></p>
                <p><b>Tổng tiền:</b> <%= String.format("%,.0f đ", o.getTotal()) %></p>
            </div>
            <% } else { %>
                <p class="no-data">Không có thông tin đơn hàng!</p>
            <% } %>
        </div>

        <!-- ===== Chi tiết sản phẩm trong đơn hàng ===== -->
        <div class="order-items-card">
            <h4>🧾 Chi tiết sản phẩm trong đơn hàng</h4>
            <%
                List<Map<String, Object>> orderDetails = (List<Map<String, Object>>) request.getAttribute("orderDetails");
                if (orderDetails != null && !orderDetails.isEmpty()) {
            %>
            <table class="table table-bordered table-striped align-middle text-center">
                <thead class="table-dark">
                    <tr>
                        <th>Tên sản phẩm</th>
                        <th>Số lượng</th>
                        <th>Giá (đ)</th>
                        <th>Tổng (đ)</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Map<String, Object> row : orderDetails) { %>
                        <tr>
                            <td><%= row.get("product_name") %></td>
                            <td><%= row.get("quantity") %></td>
                            <td><%= String.format("%,.0f", row.get("price")) %></td>
                            <td><%= String.format("%,.0f", row.get("subtotal")) %></td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
            <% } else { %>
                <p class="no-data">Không có chi tiết sản phẩm nào cho đơn hàng này!</p>
            <% } %>
        </div>

        <div class="btn-container">
            <a href="Ordersservlet" class="btn-back">⬅️ Quay lại danh sách</a>
        </div>
    </div>
</body>
</html>
