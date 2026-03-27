<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>新增用户</title></head>
<body>
    <h3 style="text-align:center">新增用户</h3>
    <form action="${pageContext.request.contextPath}/userServlet" method="post" style="text-align:center;">
        <input type="hidden" name="action" value="save">
        用户名：<input type="text" name="username" required><br><br>
        密码：<input type="password" name="password" required><br><br>
        邮箱：<input type="email" name="email"><br><br>
        角色：
        <select name="role">
            <option value="user">普通用户</option>
            <option value="admin">管理员</option>
        </select><br><br>
        <input type="submit" value="保存"> 
        <a href="${pageContext.request.contextPath}/userServlet?action=list">返回</a>
    </form>
</body>
</html>
 	