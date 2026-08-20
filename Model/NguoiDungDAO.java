/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class NguoiDungDAO {

  
    public static NguoiDung checkLogin(String username, String email, String password) throws SQLException, ClassNotFoundException {
        String sql = "SELECT * FROM NguoiDung WHERE TenDangNhap = ? AND Email = ? AND MatKhau = ?";    
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {         
            stmt.setString(1, username);
            stmt.setString(2, email);
            stmt.setString(3, password);       
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    NguoiDung nd = new NguoiDung();
                    nd.setTenDangNhap(rs.getString("TenDangNhap"));
                    nd.setMatKhau(rs.getString("MatKhau"));
                    nd.setHoTen(rs.getString("HoTen"));
                    nd.setEmail(rs.getString("Email"));
                    return nd; 
                }
            }
        }
        return null; 
    }

    public static boolean isExist(String username) throws SQLException, ClassNotFoundException {
        String sql = "SELECT * FROM NguoiDung WHERE TenDangNhap = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {     
            stmt.setString(1, username);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next();
            }
        }
    }

 
    public static boolean register(String username, String password, String fullname, String email) throws SQLException, ClassNotFoundException {
        if (isExist(username)) return false;   
        String sql = "INSERT INTO NguoiDung (TenDangNhap, MatKhau, HoTen, Email) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {  
            stmt.setString(1, username);
            stmt.setString(2, password);
            stmt.setString(3, fullname);
            stmt.setString(4, email);
            return stmt.executeUpdate() > 0;
        }
    }
}