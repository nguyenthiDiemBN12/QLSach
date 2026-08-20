<%-- 
    Document   : base
    Created on : Apr 14, 2026, 7:23:52 AM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Sách Hay</title>

    <!-- CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/main.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/banner.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/content.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/form.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/box.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/detail.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cart.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>

<body>
    <jsp:include page="/includes/header.jsp" />
    
    <main id="content" style="display: flex;">
        <jsp:include page="/includes/sidebar.jsp" />
        
        <jsp:include page="${view}" />
    </main>

    <jsp:include page="/includes/footer.jsp" />
</body>
</html>
