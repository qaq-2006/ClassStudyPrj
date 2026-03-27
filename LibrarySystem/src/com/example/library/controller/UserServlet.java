package com.example.library.controller;

import com.example.library.dao.UserDao;
import com.example.library.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/userServlet")
public class UserServlet extends HttpServlet {
    private UserDao userDao = new UserDao();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");

        if ("list".equals(action) || action == null) {
            // 查询所有用户
            List<User> users = userDao.getAllUsers();
            request.setAttribute("userList", users);
            request.getRequestDispatcher("/WEB-INF/jsp/user_list.jsp").forward(request, response);
        } else if ("add".equals(action)) {
            // 跳转到添加页面
            request.getRequestDispatcher("/WEB-INF/jsp/user_add.jsp").forward(request, response);
        } else if ("save".equals(action)) {
            // 执行添加
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String email = request.getParameter("email");
            String role = request.getParameter("role");
            
            User user = new User();
            user.setUsername(username);
            user.setPassword(password);
            user.setEmail(email);
            user.setRole(role);
            
            userDao.addUser(user);
            response.sendRedirect(request.getContextPath() + "/userServlet?action=list");
        } else if ("delete".equals(action)) {
            // 执行删除
            int id = Integer.parseInt(request.getParameter("id"));
            userDao.deleteUser(id);
            response.sendRedirect(request.getContextPath() + "/userServlet?action=list");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}
