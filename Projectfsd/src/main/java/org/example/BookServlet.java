package org.example;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public class BookServlet extends HttpServlet {

    private final BookService bookService;

    public BookServlet(BookService bookService) {
        this.bookService = bookService;
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        String path = request.getPathInfo();

        if (path == null || path.equals("/")) {
            request.setAttribute("books", bookService.findAll());
            request.getRequestDispatcher("/WEB-INF/jsp/books.jsp")
                    .forward(request, response);
            return;
        }

        if (path.equals("/new")) {
            request.setAttribute("book", new Book());
            request.getRequestDispatcher("/WEB-INF/jsp/book-form.jsp")
                    .forward(request, response);
            return;
        }

        if (path.startsWith("/edit/")) {
            Long id = Long.parseLong(path.substring("/edit/".length()));
            Book book = bookService.findById(id).orElse(null);

            if (book == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            request.setAttribute("book", book);
            request.getRequestDispatcher("/WEB-INF/jsp/book-form.jsp")
                    .forward(request, response);
            return;
        }

        if (path.startsWith("/delete/")) {
            Long id = Long.parseLong(path.substring("/delete/".length()));
            bookService.deleteById(id);
            response.sendRedirect(request.getContextPath() + "/books");
            return;
        }

        response.sendError(HttpServletResponse.SC_NOT_FOUND);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws IOException {

        request.setCharacterEncoding("UTF-8");

        String idValue = request.getParameter("id");
        Book book = new Book();

        if (idValue != null && !idValue.isBlank()) {
            book.setId(Long.parseLong(idValue));
        }

        book.setTitle(request.getParameter("title"));
        book.setAuthor(request.getParameter("author"));
        book.setCategory(request.getParameter("category"));

        String copiesValue = request.getParameter("copies");
        book.setCopies(Integer.parseInt(copiesValue));

        bookService.save(book);

        response.sendRedirect(request.getContextPath() + "/books");
    }
}