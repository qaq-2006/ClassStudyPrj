<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>新增图书</title></head>
<body>
    <h3 style="text-align:center">新增图书</h3>
    <form action="${pageContext.request.contextPath}/bookServlet" method="post" style="text-align:center;">
        <input type="hidden" name="action" value="save">
        书名：<input type="text" name="bookName" required><br><br>
        作者：<input type="text" name="author"><br><br>
        价格：<input type="number" step="0.01" name="price" required><br><br>
        库存：<input type="number" name="stock" required><br><br>
        <input type="submit" value="保存"> 
        <a href="${pageContext.request.contextPath}/bookServlet?action=list">返回</a>
    </form>
</body>
</html>
