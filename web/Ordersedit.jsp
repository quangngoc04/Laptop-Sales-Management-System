<%@page contentType="text/html; charset=UTF-8"%>
<%@page import="Entities.Orders"%>
<%@page import="java.util.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Chỉnh sửa đơn hàng</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
        <style>
            body {
                background-color: #f8f9fa;
                font-family: 'Segoe UI';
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
                padding: 40px 60px;
                max-width: 1100px;
                margin: auto;
            }
            .card {
                padding: 25px 35px;
                border-radius: 12px;
                box-shadow: 0 3px 8px rgba(0,0,0,0.1);
                margin-bottom: 40px;
            }
            .btn-save {
                background-color: #198754;
                color: white;
                border: none;
                padding: 10px 25px;
                border-radius: 8px;
            }
            .btn-delete {
                background-color: #dc3545;
                color: white;
                border: none;
                padding: 6px 12px;
                border-radius: 6px;
            }
            .btn-cancel {
                background-color: #6c757d;
                color: white;
                border: none;
                padding: 10px 25px;
                border-radius: 8px;
            }
            th, td {
                text-align: center;
                vertical-align: middle;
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
            <h2 class="text-center mb-4">✏️ Chỉnh sửa đơn hàng</h2>

            <!-- 🟢 FORM LƯU THAY ĐỔI -->
            <form action="Ordersservlet" method="post">
                <input type="hidden" name="action" value="update">
                <%
                    Orders o = (Orders) request.getAttribute("order");
                    List<Map<String, Object>> detailsList = (List<Map<String, Object>>) request.getAttribute("detailsList");
                %>

                <input type="hidden" name="order_id" value="<%= o.getOrder_id()%>">

                <!-- Thông tin đơn hàng -->
                <div class="card">
                    <h4>📋 Thông tin đơn hàng</h4>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label>Họ tên</label>
                            <input name="name" value="<%= o.getName()%>" class="form-control">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label>Số điện thoại</label>
                            <input name="tel" value="<%= o.getTel()%>" class="form-control">
                        </div>
                    </div>
                    <div class="mb-3">
                        <label>Địa chỉ</label>
                        <input name="address" value="<%= o.getAddress()%>" class="form-control">
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label>Ngày đặt</label>
                            <input type="datetime-local" name="date"
                                   value="<%= new java.text.SimpleDateFormat("yyyy-MM-dd'T'HH:mm").format(o.getDate())%>"
                                   class="form-control">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label>Trạng thái</label>
                            <select name="status" class="form-select">
                                <option value="pending" <%= "pending".equals(o.getStatus()) ? "selected" : ""%>>Pending</option>
                                <option value="processing" <%= "processing".equals(o.getStatus()) ? "selected" : ""%>>Processing</option>
                                <option value="completed" <%= "completed".equals(o.getStatus()) ? "selected" : ""%>>Completed</option>
                                <option value="cancelled" <%= "cancelled".equals(o.getStatus()) ? "selected" : ""%>>Cancelled</option>
                            </select>
                        </div>
                    </div>
                </div>

                <!-- Chi tiết sản phẩm -->
                <div class="card">
                    <h4>🧾 Sản phẩm trong đơn hàng</h4>
                    <table class="table table-bordered align-middle">
                        <thead class="table-dark">
                            <tr>
                                <th>Tên sản phẩm</th>
                                <th>Số lượng</th>
                                <th>Giá (đ)</th>
                                <th>Tổng (đ)</th>
                                <th>Xoá</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                if (detailsList != null && !detailsList.isEmpty()) {
                                    for (Map<String, Object> d : detailsList) {
                                        int productId = (Integer) d.get("product_id");
                                        String productName = (String) d.get("product_name");
                                        int quantity = (Integer) d.get("quantity");
                                        double price = (Double) d.get("price");
                                        double subtotal = (Double) d.get("subtotal");
                            %>
                            <tr>
                                <td><%= productName%></td>
                                <td>
                                    <input type="number" min="1"
                                           name="quantity_<%= productId%>"
                                           value="<%= quantity%>"
                                           class="form-control text-center quantity"
                                           data-price="<%= price%>">
                                </td>
                                <td><%= String.format("%,.0f", price)%></td>
                                <td class="total"><%= String.format("%,.0f", subtotal)%></td>
                                <td>
                                    <a href="Ordersservlet?action=deleteDetail&order_id=<%= o.getOrder_id()%>&product_id=<%= productId%>"
                                       class="btn btn-delete btn-sm">🗑</a>
                                </td>
                            </tr>
                            <% }
                            } else { %>
                            <tr><td colspan="5" class="text-center text-muted">Không có sản phẩm nào trong đơn hàng này.</td></tr>
                            <% }%>
                        </tbody>
                    </table>
                </div>

                <!-- Nút Lưu -->
                <div class="text-center mb-5">
                    <button type="submit" class="btn btn-save">💾 Lưu thay đổi</button>
                    <a href="Ordersservlet" class="btn btn-cancel">❌ Huỷ</a>
                </div>
            </form>

            <!-- 🟣 FORM RIÊNG để thêm sản phẩm -->
            <div class="card">
                <h5>➕ Thêm sản phẩm mới</h5>
                <form action="Ordersservlet" method="post" class="row align-items-center">
                    <input type="hidden" name="action" value="addProduct">
                    <input type="hidden" name="order_id" value="<%= o.getOrder_id()%>">

                    <div class="col-md-8">
                        <select name="product_id" class="form-select" required>
                            <option selected disabled value="">-- Chọn sản phẩm muốn thêm --</option>
                            <%
                                List<Entities.Products> availableProducts
                                        = (List<Entities.Products>) request.getAttribute("availableProducts");
                                if (availableProducts != null && !availableProducts.isEmpty()) {
                                    for (Entities.Products p : availableProducts) {
                            %>
                            <option value="<%= p.getId()%>"><%= p.getName()%></option>
                            <%
                                }
                            } else {
                            %>
                            <option disabled>(Không còn sản phẩm nào chưa có trong đơn này)</option>
                            <% }%>
                        </select>
                    </div>

                    <div class="col-md-4 text-start">
                        <button type="submit" class="btn btn-primary">➕ Thêm vào đơn hàng</button>
                    </div>
                </form>
            </div>

        </div>

        <script>
            // Tự động cập nhật tổng tiền khi thay đổi số lượng
            document.querySelectorAll(".quantity").forEach(input => {
                input.addEventListener("input", e => {
                    const price = parseFloat(input.dataset.price);
                    const qty = parseInt(input.value);
                    const totalCell = input.closest("tr").querySelector(".total");
                    totalCell.textContent = (price * qty).toLocaleString("vi-VN");
                });
            });
        </script>
    </body>
</html>
