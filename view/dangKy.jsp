<%-- 
    Document   : dangKy
    Created on : Jun 2, 2026, 12:14:29 AM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Đăng ký thành viên - Sách Hay</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body class="auth-body"> <div class="auth-container">
    <div class="auth-header">
        <a href="${pageContext.request.contextPath}/hien">
            <i class="fa-solid fa-book-open"></i> Sách Hay
        </a>
        <h2>Đăng ký tài khoản mới</h2>
    </div>
    <% if (request.getAttribute("error") != null) { %>
        <div style="color: #e74c3c; background: #fde8e8; padding: 10px; border-radius: 4px; margin-bottom: 15px; font-size: 13px;">
            <i class="fa-solid fa-circle-exclamation"></i> <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form action="${pageContext.request.contextPath}/them?action=register" method="POST">
        <div class="auth-group">
            <label><i class="fa-solid fa-user"></i> Tên đăng nhập</label>
            <input type="text" name="txtUser" placeholder="Tên tài khoản viết liền không dấu..." required autofocus>
        </div>

        <div class="auth-group">
            <label><i class="fa-solid fa-id-card"></i> Họ và tên</label>
            <input type="text" name="txtFullName" placeholder="Nhập họ và tên của bạn..." required>
        </div>

        <div class="auth-group">
            <label><i class="fa-solid fa-envelope"></i> Email</label>
            <input type="email" name="txtEmail" placeholder="example@gmail.com" required>
        </div>

        <div class="auth-group">
            <label><i class="fa-solid fa-lock"></i> Mật khẩu</label>
            <input type="password" name="txtPass" placeholder="Nhập mật khẩu an toàn..." required>
        </div>

        <div class="auth-group">
            <label><i class="fa-solid fa-shield-halved"></i> Xác nhận mật khẩu</label>
            <input type="password" name="txtRePass" placeholder="Nhập lại mật khẩu..." required>
        </div>

        <button type="submit" class="btn-auth-submit">
            <i class="fa-solid fa-user-plus"></i> Đăng ký ngay
        </button>
    </form>

    <div class="auth-footer">
        <a href="${pageContext.request.contextPath}/view/dangNhap.jsp"><i class="fa-solid fa-right-to-bracket"></i> Đã có tài khoản?</a>
        <a href="${pageContext.request.contextPath}/hien" style="color: #7f8c8d;"><i class="fa-solid fa-arrow-left"></i> Trang chủ</a>
    </div>
</div>

</body>
</html>