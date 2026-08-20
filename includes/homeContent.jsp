<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<div class="content">
    <h2>Chào mừng đến với  SÁCH HAY （づ￣3￣）づ╭❤️～</h2>
    
    <div class="book-list">
        <c:forEach var="s" items="${dsSach}">
            <div class="book-item">
                <img src="${pageContext.request.contextPath}/images/${s.hinhanh}">

                <h3>${s.tensach}</h3>

                <p class="price">${s.gia} VND</p>

                <a href="hien?action=detail&id=${s.id}" class="btn-xem-chi-tiet">Xem chi tiết</a>
            </div>
        </c:forEach>
    </div>

    
    <div class="pagination">      
        <c:if test="${currentPage > 1}">
            <a href="hien?page=${currentPage - 1}" class="nav-btn">⇇ Trước</a>
        </c:if>

  
        <c:forEach begin="1" end="${totalPage}" var="i">
            <a href="hien?page=${i}" 
               class="${i == currentPage ? 'active' : ''}">
                ${i}
            </a>
        </c:forEach>

   
        <c:if test="${currentPage < totalPage}">
            <a href="hien?page=${currentPage + 1}" class="nav-btn">Sau ◗◗</a>
        </c:if>

    </div>
</div>