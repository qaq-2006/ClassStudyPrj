package com.example.library.controller;

import com.example.library.dao.BookDao;
import com.example.library.model.Book;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/bookServlet")
public class BookServlet extends HttpServlet {
    private BookDao bookDao = new BookDao();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");

        if ("list".equals(action) || action == null) {
            // 查询所有图书
            List<Book> books = bookDao.getAllBooks();
            request.setAttribute("bookList", books);
            request.getRequestDispatcher("/WEB-INF/jsp/book_list.jsp").forward(request, response);
        } else if ("add".equals(action)) {
            // 跳转到添加页面
            request.getRequestDispatcher("/WEB-INF/jsp/book_add.jsp").forward(request, response);
        } else if ("save".equals(action)) {
            // 执行添加
            String name = request.getParameter("bookName");
            String author = request.getParameter("author");
            double price = Double.parseDouble(request.getParameter("price"));
            int stock = Integer.parseInt(request.getParameter("stock"));
            
            Book book = new Book();
            book.setBookName(name);
            book.setAuthor(author);
            book.setPrice(price);
            book.setStock(stock);
            
            bookDao.addBook(book);
            response.sendRedirect(request.getContextPath() + "/bookServlet?action=list");
        } else if ("delete".equals(action)) {
            // 执行删除
            int id = Integer.parseInt(request.getParameter("id"));
            bookDao.deleteBook(id);
            response.sendRedirect(request.getContextPath() + "/bookServlet?action=list");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
