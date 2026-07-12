package com.BYB.controller;

import java.io.IOException;
import java.util.List;

import com.BYB.dao.BookDao;
import com.BYB.model.Book;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/BookServlet")
public class BookServlet extends HttpServlet{
	
	private BookDao bookdao = new BookDao();
	
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws IOException, ServletException {
		String action = req.getParameter("action"); 
		if(("add").equalsIgnoreCase(action)) {
			Book book = new Book();
			book.setBook_id(Integer.parseInt(req.getParameter("book_id")));
			book.setTitle(req.getParameter("title"));
			book.setAuthor(req.getParameter("author"));
			book.setCategory(req.getParameter("category"));
			book.setPublisher(req.getParameter("publisher"));
			int q = Integer.parseInt(req.getParameter("quantity"));
			book.setAvailable(q);
			book.setQuantity(q);
			boolean addbook = bookdao.addBook(book); 
			if(addbook) {
				res.sendRedirect("addBooks.jsp?addstatus=pass");
			}else {
				res.sendRedirect("addBooks.jsp?addstatus=fail");
			}
		}else if(("edit").equalsIgnoreCase(action)) {
			Book book = new Book();
			book.setBook_id(Integer.parseInt(req.getParameter("id")));
			book.setTitle(req.getParameter("title"));
			book.setAuthor(req.getParameter("author"));
			book.setCategory(req.getParameter("category"));
			book.setPublisher(req.getParameter("publisher"));
			int q = Integer.parseInt(req.getParameter("quantity"));
			book.setAvailable(q);
			book.setQuantity(q);
			boolean editBook = bookdao.editBook(book);
			if(editBook) {
				res.sendRedirect("editBook.jsp?edit=pass");
			}else {
				res.sendRedirect("editBook.jsp?edit=fail");
			}
		}else if(("delete").equalsIgnoreCase(action)) {
			int id = Integer.parseInt(req.getParameter("id"));
			bookdao.deleteBook(id);
			res.sendRedirect("manageBooks.jsp");
			
		}
		
	}
	@Override
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException {
		System.out.println("View action called");
		String action = req.getParameter("action"); 
		if(("view").equalsIgnoreCase(action)) {
			List<Book> bookList = bookdao.getAllBooks();
			RequestDispatcher dis = req.getRequestDispatcher("viewbook.jsp");
			req.setAttribute("books", bookList);
			dis.forward(req, res);
		}
	}

}
