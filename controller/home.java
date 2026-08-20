/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import Model.Sach;
import Model.SachDao;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.SQLException;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author admin
 */
@WebServlet(name = "home", urlPatterns = {"/hien"})
public class home extends HttpServlet {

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
            out.println("<title>Servlet home</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet home at " + request.getContextPath() + "</h1>");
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
        response.setContentType("text/html; charset=UTF-8");
            String action = request.getParameter("action");

        try {
            if (action != null && action.equals("detail")) {
                int id = Integer.parseInt(request.getParameter("id"));
                Sach s = SachDao.getById(id); 

                request.setAttribute("book", s);
                request.setAttribute("view", "/includes/bookDetail.jsp");
            }
        
            else {
                String price = request.getParameter("price");
                String search = request.getParameter("search");
                List<Sach> dsSach;

                if (search != null && !search.trim().isEmpty()) {
                    dsSach = SachDao.getByTen(search.trim());

                } else if (price != null && !price.equals("all")) {
                    dsSach = SachDao.LocSach(price);
                } 
            
            else {
                int page = 1;
                int pageSize = 4;
                String pageParam = request.getParameter("page");
                if (pageParam != null) {
                    page = Integer.parseInt(pageParam);
                }
                dsSach = SachDao.getPaging(page, pageSize);
                
                int sosach = SachDao.getTotalSach();
                int soTr = (int) Math.ceil((double) sosach / pageSize);
                request.setAttribute("currentPage", page);
                request.setAttribute("totalPage", soTr);
            }

            request.setAttribute("dsSach", dsSach);
            request.setAttribute("view", "/includes/homeContent.jsp");
        }
    } catch (Exception e) {
        e.printStackTrace();

        request.setAttribute("errorMsg", "Đã xảy ra lỗi, vui lòng thử lại.");
        request.setAttribute("view", "/includes/homeContent.jsp");
    }
    RequestDispatcher rd = request.getRequestDispatcher("/view/base.jsp");
    rd.forward(request, response);
}

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
