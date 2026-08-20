<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="cart-container">
    <h2>Giỏ hàng của bạn</h2>

    <c:if test="${not empty checkoutError}">
        <div class="error-msg">
            <i class="fa-solid fa-circle-exclamation"></i> ${checkoutError}
        </div>
    </c:if>

    <c:choose>
        <c:when test="${empty cartDetails}">
            <div class="empty-message">
                <i class="fa-solid fa-basket-shopping" style="font-size: 50px; color: #ccc; margin-bottom: 15px; display:block;"></i>
                <p>Giỏ hàng của bạn đang trống rỗng!</p>
                <a href="${pageContext.request.contextPath}/hien" class="btn-back" style="text-decoration: none;">Tiếp tục mua sắm</a>
            </div>
        </c:when>
        <c:otherwise>
            <table class="cart-table">
                <thead>
                    <tr>
                        <th style="width: 15%;">Hình ảnh</th>
                        <th style="width: 30%;">Tên sách</th>
                        <th style="width: 15%;">Giá bán</th>
                        <th style="width: 15%;">Số lượng</th>
                        <th style="width: 15%;">Thành tiền</th>
                        <th style="width: 10%;">Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:set var="tongTien" value="0" />
                    <c:forEach var="entry" items="${cartDetails}">
                        <c:set var="thanhTien" value="${entry.key.gia * entry.value}" />
                        <c:set var="tongTien" value="${tongTien + thanhTien}" />
                        <tr>
                            <td>
                             
                                <img src="${pageContext.request.contextPath}/images/${entry.key.hinhanh}" class="cart-img" alt="${entry.key.tensach}">
                            </td>
                            <td class="book-title">${entry.key.tensach}</td>
                            <td><span class="price-text">${entry.key.gia} VND</span></td>
                            <td>
                                <div class="quantity-controls">
                                    <a href="${pageContext.request.contextPath}/them?action=update&id=${entry.key.id}&quantity=${entry.value - 1}" class="btn-qty">-</a>
                                    <input type="number" value="${entry.value}" class="input-qty" 
                                           onchange="window.location.href='${pageContext.request.contextPath}/them?action=update&id=${entry.key.id}&quantity=' + this.value">
                                    <a href="${pageContext.request.contextPath}/them?action=update&id=${entry.key.id}&quantity=${entry.value + 1}" class="btn-qty">+</a>
                                </div>
                            </td>
                            <td><span class="item-total">${thanhTien} VND</span></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/them?action=delete&id=${entry.key.id}" 
                                   class="btn-delete" onclick="return confirm('Bạn có chắc chắn muốn xóa cuốn sách này khỏi giỏ hàng?')">
                                    <i class="fa-solid fa-trash-can"></i> Xóa
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <div class="total-price-box">
                Tổng tiền thanh toán: <span>${tongTien} VND</span>
            </div>

            <div class="cart-actions">
                <a href="${pageContext.request.contextPath}/hien" class="btn-back"><i class="fa-solid fa-arrow-left"></i> Tiếp tục mua sắm</a>
                <a href="${pageContext.request.contextPath}/them?action=checkout" class="btn-checkout"><i class="fa-solid fa-credit-card"></i> Tiến hành thanh toán</a>
            </div>
        </c:otherwise>
    </c:choose>
</div>

