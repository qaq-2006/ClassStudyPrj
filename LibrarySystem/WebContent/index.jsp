<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>系统首页</title></head>
<body>
    <h1 style="text-align:center">欢迎进入图书管理系统</h1>
    <div style="text-align:center">
        <a href="${pageContext.request.contextPath}/bookServlet?action=list">进入图书管理</a>
    </div>
</body>
</html>
