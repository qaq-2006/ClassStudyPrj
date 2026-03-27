<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>用户管理</title>
    <style>
        table { width: 80%; border-collapse: collapse; margin: 20px auto; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: center; }
        th { background-color: #f2f2f2; }
        .nav { text-align: center; margin: 10px; }
        .nav a { margin: 0 10px; text-decoration: none; color: #333; font-weight: bold;}
    </style>
</head>
<body>
    <div class="nav">
        <a href="${pageContext.request.contextPath}/bookServlet?action=list">图书管理</a> | 
        <a href="${pageContext.request.contextPath}/userServlet?action=list">用户管理</a>
    </div>

    <h2 style="text-align:center">用户列表</h2>
    <div style="text-align:center; margin-bottom:10px;">
        <a href="${pageContext.request.contextPath}/userServlet?action=add">新增用户</a>
    </div>

    <table>
        <tr>
            <th>ID</th><th>用户名</th><th>邮箱</th><th>角色</th><th>操作</th>
        </tr>
        <c:forEach items="${userList}" var="user">
            <tr>
                <td>${user.id}</td>
                <td>${user.username}</td>
                <td>${user.email}</td>
                <td>${user.role}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/userServlet?action=delete&id=${user.id}" 
                       onclick="return confirm('确定删除吗？')">删除</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
