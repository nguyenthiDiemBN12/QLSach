<%-- 
    Document   : header
    Created on : Apr 14, 2026, 7:25:33 AM
    Author     : admin
--%>
<%-- 
    Document   : header
    Created on : Apr 14, 2026, 7:25:33 AM
    Author     : admin
--%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<div class="header-content">
    <a href="${pageContext.request.contextPath}/hien" class="logo">
        <img src="${pageContext.request.contextPath}/icon/book.png" width="50" alt="logo">
        <span>Sách Hay</span>
    </a>  

    <form action="${pageContext.request.contextPath}/hien" method="GET" class="search-bar">
        <input type="text" name="search" value="${param.search}" placeholder="Nhập tiêu đề sách...">
        <button type="submit"><i class="fa-solid fa-magnifying-glass"></i></button>
    </form>

    <div class="user-actions">
        <c:choose>
            
            <c:when test="${empty sessionScope.user}">
               
                <a href="${pageContext.request.contextPath}/view/dangNhap.jsp" class="btn-login">
                    <i class="fa-solid fa-circle-user"></i> Đăng nhập
                </a>
                
                <a href="${pageContext.request.contextPath}/view/dangKy.jsp" class="btn-register">
                    <i class="fa-solid fa-user-plus"></i> Đăng ký
                </a>
            </c:when>
            
            <c:otherwise>
                <span class="welcome-user">
                        Chào, <b>${sessionScope.user.tenDangNhap}</b>
                </span>
                <a href="${pageContext.request.contextPath}/them?action=logout" class="btn-logout">
                    <i class="fa-solid fa-right-from-bracket"></i> Đăng xuất
                </a>
            </c:otherwise>
        </c:choose>

        <a href="${pageContext.request.contextPath}/them?action=view" class="cart">
            <i class="fa-solid fa-cart-shopping"></i>
            <span class="badge">${not empty sessionScope.cartSize ? sessionScope.cartSize : 0}</span>
        </a>
    </div>
</div>