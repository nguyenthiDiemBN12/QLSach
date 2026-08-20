<%-- 
    Document   : sidebar
    Created on : Apr 14, 2026, 7:25:57 AM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<form action="hien" method="GET" class="sidebar">
    <h3>Lọc theo giá</h3>

    <label>
        <input type="radio" name="price" value="all" ${param.price == 'all' || empty param.price ? 'checked' : ''}> 
        Tất cả
    </label><br>
    
    <label>
        <input type="radio" name="price" value="duoi100" ${param.price == 'duoi100' ? 'checked' : ''}>
        Dưới 100.000đ
    </label><br>
    
    <label>
        <input type="radio" name="price" value="100den300" ${param.price == '100den300' ? 'checked' : ''}> 
        100.000 - 300.000đ
    </label><br>
    
    <label>
        <input type="radio" name="price" value="tren300" ${param.price == 'tren300' ? 'checked' : ''}> 
        Trên 300.000đ
    </label>

    <hr>

    <h3>Lọc theo ...</h3>

    <button type="submit" class="btn">Áp dụng</button>
</form>