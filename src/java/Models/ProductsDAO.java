package Models;

import Entities.Products;
import com.mysql.cj.xdevapi.Statement;
import java.io.File;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProductsDAO {

    private Connection conn;

    public ProductsDAO(Connection conn) {
        this.conn = conn;
    }

    public List<Products> getAllProducts() throws SQLException {
        List<Products> list = new ArrayList<>();
        String sql = "SELECT * FROM Products";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            Products p = new Products();
            p.setId(rs.getInt("product_id"));
            p.setName(rs.getString("product_name"));
            p.setDescription(rs.getString("description"));
            p.setPrice(rs.getDouble("price"));
            p.setQuantity(rs.getInt("stock_quantity"));
            p.setCategory(rs.getString("category"));
            p.setBrand(rs.getString("brand"));
            p.setManufacturer(rs.getString("manufacturer"));
            p.setImage(rs.getString("image"));
            list.add(p);
        }
        return list;
    }

    public Products getProductById(int id) {
        String sql = "SELECT * FROM Products WHERE product_id = ?";
        Products p = null;
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                p = new Products(
                        rs.getInt("product_id"),
                        rs.getString("product_name"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getInt("stock_quantity"),
                        rs.getString("category"),
                        rs.getString("brand"),
                        rs.getString("manufacturer"),
                        rs.getString("image")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return p;
    }

    public List<Products> getAllProductsSorted(String sortBy, String order) {
        List<Products> list = new ArrayList<>();
        String sql = "SELECT * FROM Products";

        if (sortBy != null && order != null) {
            if (sortBy.equals("id")) {
                sql += " ORDER BY product_id " + order;
            } else if (sortBy.equals("quantity")) {
                sql += " ORDER BY stock_quantity " + order;
            }
        }

        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Products(
                        rs.getInt("product_id"),
                        rs.getString("product_name"),
rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getInt("stock_quantity"),
                        rs.getString("category"),
                        rs.getString("brand"),
                        rs.getString("manufacturer"),
                        rs.getString("image")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public void insertProduct(Products p) {
        String sql = "INSERT INTO Products (product_name, description, price, stock_quantity, category, brand, manufacturer, image) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, p.getName());
            ps.setString(2, p.getDescription());
            ps.setDouble(3, p.getPrice());
            ps.setInt(4, p.getQuantity());
            ps.setString(5, p.getCategory());
            ps.setString(6, p.getBrand());
            ps.setString(7, p.getManufacturer());
            ps.setString(8, p.getImage());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void updateProduct(Products p) {
        String sql = "UPDATE Products SET product_name=?, description=?, price=?, stock_quantity=?, category=?, brand=?, manufacturer=?, image=? WHERE product_id=?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, p.getName());
            ps.setString(2, p.getDescription());
            ps.setDouble(3, p.getPrice());
            ps.setInt(4, p.getQuantity());
            ps.setString(5, p.getCategory());
            ps.setString(6, p.getBrand());
            ps.setString(7, p.getManufacturer());
            ps.setString(8, p.getImage());
            ps.setInt(9, p.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteProduct(int id) {
        String sqlSelect = "SELECT image FROM Products WHERE product_id = ?";
        String sqlDelete = "DELETE FROM Products WHERE product_id = ?";

        try (PreparedStatement psSelect = conn.prepareStatement(sqlSelect); PreparedStatement psDelete = conn.prepareStatement(sqlDelete)) {

            // 1️⃣ Lấy tên file ảnh từ DB
            psSelect.setInt(1, id);
            ResultSet rs = psSelect.executeQuery();

            String imageName = null;
            if (rs.next()) {
                imageName = rs.getString("image");
            }

            // 2️⃣ Xóa sản phẩm trong DB
            psDelete.setInt(1, id);
            psDelete.executeUpdate();

            // 3️⃣ Xóa file ảnh thật trong thư mục HinhAnh
            if (imageName != null && !imageName.isEmpty()) {
String imagePath = "D:\\NetBeansProjects\\Luyentap\\QLBanHangMayTinh\\web\\images\\" + imageName;
                File imageFile = new File(imagePath);
                if (imageFile.exists()) {
                    boolean deleted = imageFile.delete();
                    if (deleted) {
                        System.out.println("✅ Đã xóa ảnh: " + imageFile.getAbsolutePath());
                    } else {
                        System.out.println("⚠️ Không thể xóa ảnh: " + imageFile.getAbsolutePath());
                    }
                } else {
                    System.out.println("⚠️ Không tìm thấy ảnh để xóa: " + imagePath);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            throw new RuntimeException("Lỗi khi xóa sản phẩm!", e);
        }
    }

    public static void resetProductIds() {
        String dropPK = "ALTER TABLE Products DROP PRIMARY KEY";
        String addNew = "ALTER TABLE Products ADD COLUMN new_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST";
        String dropOld = "ALTER TABLE Products DROP COLUMN product_id";
        String renameNew = "ALTER TABLE Products CHANGE new_id product_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY";

        try (Connection conn = ConnectionDB.getConnection(); java.sql.Statement st = conn.createStatement()) {

            conn.setAutoCommit(false);

            try {
                st.execute(dropPK);   // Bỏ khóa chính cũ
            } catch (Exception e) {
                System.out.println("⚠️ Không có khóa chính để xóa hoặc đã xóa trước đó.");
            }

            st.execute(addNew);
            st.execute(dropOld);
            st.execute(renameNew);

            conn.commit();
            System.out.println("✅ Reset product_id thành công!");

        } catch (Exception e) {
            e.printStackTrace();
            try {
                System.out.println("⚠️ Lỗi xảy ra, rollback thay đổi...");
                ConnectionDB.getConnection().rollback();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
            throw new RuntimeException("❌ Lỗi khi reset lại product_id!", e);
        }
    }

    public List<Products> searchByName(String keyword) {
        List<Products> list = new ArrayList<>();
        String sql = "SELECT * FROM Products WHERE product_name LIKE ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Products(
                        rs.getInt("product_id"),
                        rs.getString("product_name"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getInt("stock_quantity"),
                        rs.getString("category"),
rs.getString("brand"),
                        rs.getString("manufacturer"),
                        rs.getString("image")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public void updateStock(int productId, int newStock) throws Exception {
        String sql = "UPDATE Products SET stock_quantity = ? WHERE product_id = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, newStock);
        ps.setInt(2, productId);
        ps.executeUpdate();
    }

    public void updateStockAfterCancel(int product_id, int qty) {
        String sql = "UPDATE Products SET stock_quantity = stock_quantity + ? WHERE product_id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, qty);
            ps.setInt(2, product_id);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Products> getProductsByPage(int start, int total) throws SQLException {
        List<Products> list = new ArrayList<>();

        String sql = "SELECT * FROM Products LIMIT ?, ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, start);
        ps.setInt(2, total);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            list.add(new Products(
                    rs.getInt("product_id"),
                    rs.getString("product_name"),
                    rs.getString("description"),
                    rs.getDouble("price"),
                    rs.getInt("stock_quantity"),
                    rs.getString("category"),
                    rs.getString("brand"),
                    rs.getString("manufacturer"),
                    rs.getString("image")
            ));
        }
        return list;
    }

    public int getTotalProducts() throws SQLException {
        String sql = "SELECT COUNT(*) FROM Products";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            return rs.getInt(1);
        }
        return 0;
    }

    public List<Products> searchByNamePaging(String name, int page, int pageSize) throws Exception {
        String sql = "SELECT * FROM Products WHERE product_name LIKE ? LIMIT ? OFFSET ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, "%" + name + "%");
        ps.setInt(2, pageSize);
        ps.setInt(3, (page - 1) * pageSize);
        ResultSet rs = ps.executeQuery();

        List<Products> list = new ArrayList<>();
        while (rs.next()) {
            list.add(new Products(
                    rs.getInt("product_id"),
                    rs.getString("product_name"),
                    rs.getString("description"),
                    rs.getDouble("price"),
                    rs.getInt("stock_quantity"),
rs.getString("category"),
                    rs.getString("brand"),
                    rs.getString("manufacturer"),
                    rs.getString("image")
            ));
        }
        return list;
    }

    public int countSearchByName(String name) throws Exception {
        String sql = "SELECT COUNT(*) FROM Products WHERE product_name LIKE ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, "%" + name + "%");
        ResultSet rs = ps.executeQuery();
        rs.next();
        return rs.getInt(1);
    }

    public List<Products> getAllProductsPaging(int page, int pageSize) throws Exception {
        String sql = "SELECT * FROM Products ORDER BY product_id LIMIT ? OFFSET ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, pageSize);
        ps.setInt(2, (page - 1) * pageSize);
        ResultSet rs = ps.executeQuery();
        List<Products> list = new ArrayList<>();
        while (rs.next()) {
            list.add(new Products(
                    rs.getInt("product_id"),
                    rs.getString("product_name"),
                    rs.getString("description"),
                    rs.getDouble("price"),
                    rs.getInt("stock_quantity"),
                    rs.getString("category"),
                    rs.getString("brand"),
                    rs.getString("manufacturer"),
                    rs.getString("image")
            ));
        }
        return list;
    }

    public int countAllProducts() throws Exception {
        String sql = "SELECT COUNT(*) FROM Products";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        rs.next();
        return rs.getInt(1);
    }
    public List<String> getAllCategories() {
        List<String> list = new ArrayList<>();
        String sql = "SELECT DISTINCT category FROM Products";
        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                String cat = rs.getString("category");
                if (cat != null && !cat.isEmpty()) {
                    list.add(cat);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // 2️⃣ Lấy sản phẩm theo Category có phân trang
    public List<Products> getProductsByCategoryPaging(String category, int page, int pageSize) {
        List<Products> list = new ArrayList<>();
        String sql = "SELECT * FROM Products WHERE category = ? LIMIT ? OFFSET ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, category);
            ps.setInt(2, pageSize);
            ps.setInt(3, (page - 1) * pageSize);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Products(
                        rs.getInt("product_id"),
rs.getString("product_name"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getInt("stock_quantity"),
                        rs.getString("category"),
                        rs.getString("brand"),
                        rs.getString("manufacturer"),
                        rs.getString("image")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // 3️⃣ Đếm số lượng sản phẩm theo Category (để tính tổng số trang)
    public int countProductsByCategory(String category) {
        String sql = "SELECT COUNT(*) FROM Products WHERE category = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, category);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}