/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

/**
 *
 * @author admin
 */
public class Sach {
    private int id;
    private String tensach;
    private double gia;
    private int soluong;
    private String hinhanh;
    private String tomtat;
    private String tacgia;
    
    public Sach() {
    }

    public Sach(int id, String tensach, double gia, int soluong, String hinhanh, String tomtat, String tacgia) {
        this.id = id;
        this.tensach = tensach;
        this.gia = gia;
        this.soluong = soluong;
        this.hinhanh = hinhanh;
        this.tomtat = tomtat;
        this.tacgia = tacgia;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTensach() {
        return tensach;
    }

    public void setTensach(String tensach) {
        this.tensach = tensach;
    }

    public double getGia() {
        return gia;
    }

    public void setGia(double gia) {
        this.gia = gia;
    }

    public int getSoluong() {
        return soluong;
    }

    public void setSoluong(int soluong) {
        this.soluong = soluong;
    }

    public String getHinhanh() {
        return hinhanh;
    }

    public void setHinhanh(String hinhanh) {
        this.hinhanh = hinhanh;
    }

    public String getTomtat() {
        return tomtat;
    }

    public void setTomtat(String tomtat) {
        this.tomtat = tomtat;
    }

    public String getTacgia() {
        return tacgia;
    }

    public void setTacgia(String tacgia) {
        this.tacgia = tacgia;
    }
    
    

   
}
    