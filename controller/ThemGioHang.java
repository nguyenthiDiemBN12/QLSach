/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import Model.NguoiDung;
import Model.Sach;
import Model.SachDao;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 *
 * @author admin
 */
@WebServlet(name = "ThemGioHang", urlPatterns = {"/them"})
public class ThemGioHang extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet ThemGioHang</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ThemGioHang at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        HttpSession session = request.getSession();

        // 1. THÊM SẢN PHẨM VÀO GIỎ HÀNG
        if ("add".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
                if (cart == null) {
                    cart = new LinkedHashMap<>();
                }
                cart.put(id, cart.getOrDefault(id, 0) + 1);
                session.setAttribute("cart", cart);

                int totalQuantity = cart.values().stream().mapToInt(Integer::intValue).sum();
                session.setAttribute("cartSize", totalQuantity);

                String referer = request.getHeader("Referer");
                response.sendRedirect(referer != null ? referer : request.getContextPath() + "/hien");

            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/hien");
            }
        // 1B. XÓA SẢN PHẨM KHỎI GIỎ HÀNG
        } else if ("delete".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
                if (cart != null) {
                    cart.remove(id); 
                    session.setAttribute("cart", cart);
                    
                    int totalQuantity = cart.values().stream().mapToInt(Integer::intValue).sum();
                    session.setAttribute("cartSize", totalQuantity);
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
            response.sendRedirect(request.getContextPath() + "/them?action=view");

        // 1C. CẬP NHẬT SỐ LƯỢNG (TĂNG/GIẢM/Ô NHẬP)
        } else if ("update".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                int quantity = Integer.parseInt(request.getParameter("quantity"));
                
                Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
                if (cart != null && cart.containsKey(id)) {
                    if (quantity <= 0) {
                        cart.remove(id); 
                    } else {
                        cart.put(id, quantity); 
                    }
                    session.setAttribute("cart", cart);
                    
                    int totalQuantity = cart.values().stream().mapToInt(Integer::intValue).sum();
                    session.setAttribute("cartSize", totalQuantity);
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
            response.sendRedirect(request.getContextPath() + "/them?action=view");
        // 2. XEM GIỎ HÀNG
        } else if ("view".equals(action)) {
            loadCartDetails(request, session);
            request.getRequestDispatcher("/view/base.jsp").forward(request, response);

        // 3. ĐĂNG XUẤT
        }else if ("logout".equals(action)) {
            session.removeAttribute("user");
            response.sendRedirect(request.getContextPath() + "/hien");

        // 4. TIẾN HÀNH THANH TOÁN (ÉP SANG KIỂU ĐỐI TƯỢNG NGUOIDUNG)
        } else if ("checkout".equals(action)) {
            // Thay đổi từ String sang Object NguoiDung
            NguoiDung loggedInUser = (NguoiDung) session.getAttribute("user");

            if (loggedInUser == null) {
                request.setAttribute("checkoutError", "Bạn cần phải đăng nhập hệ thống để thực hiện thanh toán hóa đơn!");
                loadCartDetails(request, session);
                request.getRequestDispatcher("/view/base.jsp").forward(request, response);
            } else {
                session.removeAttribute("cart");
                session.removeAttribute("cartSize");
                response.setContentType("text/html;charset=UTF-8");
                response.getWriter().println(
                    "<script>alert('Đặt hàng và thanh toán thành công! Xin cảm ơn.'); window.location='" + request.getContextPath() + "/hien';</script>"
                );
            }

        } else {
            response.sendRedirect(request.getContextPath() + "/hien");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        HttpSession session = request.getSession();

        // 1. XỬ LÝ ĐĂNG NHẬP MỚI (Có Object NguoiDung và Email)
        if ("login".equals(action)) {
            String user = request.getParameter("txtUser");
            String email = request.getParameter("txtEmail"); // Hứng trường Email mới chèn
            String pass = request.getParameter("txtPass");

            try {
                // Gọi hàm checkLogin với 3 tham số và nhận về đối tượng NguoiDung
                NguoiDung nd = Model.NguoiDungDAO.checkLogin(user, email, pass);

                if (nd != null) {
                    session.setAttribute("user", nd); // Lưu toàn bộ Object người dùng vào session
                    
                    String referer = request.getHeader("Referer");
                    response.sendRedirect(referer != null && !referer.contains("dangNhap") ? referer : request.getContextPath() + "/hien");
                } else {
                    request.setAttribute("error", "Sai tài khoản, email hoặc mật khẩu hệ thống!");
                    request.getRequestDispatcher("/view/dangNhap.jsp").forward(request, response);
                }
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "Lỗi kết nối hệ thống dữ liệu!");
                request.getRequestDispatcher("/view/dangNhap.jsp").forward(request, response);
            }
        }
        
        // 2. XỬ LÝ ĐĂNG KÝ TÀI KHOẢN MỚI
        else if ("register".equals(action)) {
            String user = request.getParameter("txtUser");
            String pass = request.getParameter("txtPass");
            String rePass = request.getParameter("txtRePass");
            String fullName = request.getParameter("txtFullName");
            String email = request.getParameter("txtEmail");

            if (!pass.equals(rePass)) {
                request.setAttribute("error", "Mật khẩu nhập lại không trùng khớp!");
                request.getRequestDispatcher("/view/dangKy.jsp").forward(request, response);
                return;
            }

            try {
                if (Model.NguoiDungDAO.register(user, pass, fullName, email)) {
                    response.getWriter().println(
                        "<script>alert('Đăng ký tài khoản thành công! Thử đăng nhập ngay.'); window.location='" + request.getContextPath() + "/view/dangNhap.jsp';</script>"
                    );
                } else {
                    request.setAttribute("error", "Tên đăng nhập này đã có người sử dụng!");
                    request.getRequestDispatcher("/view/dangKy.jsp").forward(request, response);
                }
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "Đã có lỗi xảy ra trong quá trình đăng ký!");
                request.getRequestDispatcher("/view/dangKy.jsp").forward(request, response);
            }
        }
    }

    /**
     * Hàm phụ trợ lấy chi tiết thông tin sách trong giỏ hàng
     */
    private void loadCartDetails(HttpServletRequest request, HttpSession session) {
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        Map<Sach, Integer> cartDetails = new LinkedHashMap<>();

        if (cart != null) {
            try {
                for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                    Sach s = SachDao.getById(entry.getKey());
                    if (s != null) {
                        cartDetails.put(s, entry.getValue());
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        request.setAttribute("cartDetails", cartDetails);
        request.setAttribute("view", "/includes/cart.jsp");
    }
}