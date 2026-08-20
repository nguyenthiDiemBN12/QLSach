<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Đăng nhập hệ thống - Sách Hay</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body class="auth-body">

<div class="auth-container">
    <div class="auth-header">
        <a href="${pageContext.request.contextPath}/hien">
            <i class="fa-solid fa-book-open"></i> Sách Hay
        </a>
        <h2>Đăng nhập tài khoản</h2>
    </div>

    <%-- Thông báo lỗi đăng nhập nếu có --%>
    <% if (request.getAttribute("error") != null) { %>
        <div style="color: #e74c3c; background: #fde8e8; padding: 10px; border-radius: 4px; margin-bottom: 15px; font-size: 13px;">
            <i class="fa-solid fa-circle-exclamation"></i> <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form action="${pageContext.request.contextPath}/them?action=login" method="POST">
        <div class="auth-group">
            <label><i class="fa-solid fa-user"></i> Tài khoản</label>
            <input type="text" name="txtUser" placeholder="Nhập tên tài khoản..." required autofocus>
        </div>
        <div class="auth-group">
            <label><i class="fa-solid fa-envelope"></i> Email</label>
            <input type="email" name="txtEmail" placeholder="example@gmail.com" required>
        </div>
        <div class="auth-group">
            <label><i class="fa-solid fa-lock"></i> Mật khẩu</label>
            <input type="password" name="txtPass" placeholder="Nhập mật khẩu..." required>
        </div>

        <button type="submit" class="btn-auth-submit">
            <i class="fa-solid fa-right-to-bracket"></i> Đăng nhập ngay
        </button>
    </form>

    <div class="auth-footer">
        <a href="${pageContext.request.contextPath}/view/dangKy.jsp"><i class="fa-solid fa-user-plus"></i> Tạo tài khoản mới</a>
        <a href="${pageContext.request.contextPath}/hien" style="color: #7f8c8d;"><i class="fa-solid fa-arrow-left"></i> Trang chủ</a>
    </div>
</div>

</body>
</html>