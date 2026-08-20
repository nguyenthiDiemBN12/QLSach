<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<div class="detail-page">
    <div class="detail-image-box">
        <img src="${pageContext.request.contextPath}/images/${book.hinhanh}" alt="Bìa sách">
    </div>

    <div class="detail-info">
        <h1>${book.tensach}</h1>
        <p class="author-tag">Tác giả: <span>${book.tacgia}</span></p>
        
        <div class="detail-price-large">
            ${book.gia} VND
        </div>

        <div class="summary-box">
            <h3>Tóm tắt nội dung</h3>
            <p class="summary-content">${book.tomtat}</p>
        </div>

        <div class="action-group">
            <a href="${pageContext.request.contextPath}/them?action=add&id=${book.id}" class="btn-add-cart-lg">
                <i class="fa-solid fa-cart-shopping"></i> THÊM VÀO GIỎ HÀNG
            </a>

            <a href="${pageContext.request.contextPath}/hien" class="btn-return">
                <i class="fa-solid fa-arrow-left"></i> Tiếp tục mua sắm
            </a>
        </div>
    </div>
</div>