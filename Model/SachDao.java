/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class SachDao {    
    public static List<Sach> getPaging(int page, int pageSize) throws SQLException, ClassNotFoundException {
        List<Sach> list = new ArrayList<>();
        String sql = "SELECT * FROM sach LIMIT ?, ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, (page - 1) * pageSize);
            stmt.setInt(2, pageSize);

            ResultSet rs = stmt.executeQuery();

             while (rs.next()) {
                Sach sach = new Sach();
                sach.setId(rs.getInt("Id"));
                sach.setTensach(rs.getString("TenSach"));
                sach.setGia(rs.getDouble("Gia"));
                sach.setSoluong(rs.getInt("SoLuong"));
                sach.setHinhanh(rs.getString("Hinh"));
                sach.setTacgia(rs.getString("TacGia"));
                sach.setTomtat(rs.getString("TomTat"));
                list.add(sach);
            }
        }
        return list;
}
    public static int getTotalSach() throws SQLException, ClassNotFoundException {

        String sql = "SELECT COUNT(*) FROM sach";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }
    public static Sach getById(int ma) throws SQLException, ClassNotFoundException {
        String sql = "SELECT * FROM sach WHERE ID=?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stm = conn.prepareStatement(sql)) {
            stm.setInt(1, ma);
            try (ResultSet rs = stm.executeQuery()) {
                if (rs.next()) {
                Sach sach = new Sach();
                sach.setId(rs.getInt("Id"));
                sach.setTensach(rs.getString("TenSach"));
                sach.setGia(rs.getDouble("Gia"));
                sach.setSoluong(rs.getInt("SoLuong"));
                sach.setHinhanh(rs.getString("Hinh"));
                sach.setTacgia(rs.getString("TacGia"));
                sach.setTomtat(rs.getString("TomTat"));

                return sach;
            }
            }
            return null;
        }
    }
        public static List<Sach> getByTen (String ten) throws SQLException, ClassNotFoundException {
        List<Sach> list = new ArrayList<>();
        String sql = "SELECT * FROM Sach WHERE TenSach LIKE ? OR TacGia LIKE ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {     
            String searchPattern = "%" + ten + "%";
            stmt.setString(1, searchPattern); 
            stmt.setString(2, searchPattern);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Sach sach = new Sach();
                    sach.setId(rs.getInt("Id"));
                    sach.setTensach(rs.getString("TenSach"));
                    sach.setGia(rs.getDouble("Gia"));
                    sach.setSoluong(rs.getInt("SoLuong"));
                    sach.setHinhanh(rs.getString("Hinh"));
                    sach.setTacgia(rs.getString("TacGia"));
                    sach.setTomtat(rs.getString("TomTat"));
                    list.add(sach);
                }
            }
        }
        return list;
    }
    public static List<Sach> LocSach(String locGia) throws SQLException, ClassNotFoundException {
        List<Sach> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM sach WHERE 1=1");
        if (locGia != null) {
            if (locGia.equals("duoi100")) {
                sql.append(" AND Gia < 100000");
            } else if (locGia.equals("100den300")) {
                sql.append(" AND Gia >= 100000 AND Gia <= 300000");
            } else if (locGia.equals("tren300")) {
                sql.append(" AND Gia > 300000");
            }
        }
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql.toString());
             ResultSet rs = stmt.executeQuery()) {

             while (rs.next()) {
                Sach sach = new Sach();
                sach.setId(rs.getInt("Id"));
                sach.setTensach(rs.getString("TenSach"));
                sach.setGia(rs.getDouble("Gia"));
                sach.setSoluong(rs.getInt("SoLuong"));
                sach.setHinhanh(rs.getString("Hinh"));
                sach.setTacgia(rs.getString("TacGia"));
                sach.setTomtat(rs.getString("TomTat"));
                list.add(sach);
            }
        }
        return list;
    }
}