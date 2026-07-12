package com.BYB.controller;

import java.io.IOException;

import com.BYB.dao.UserDao;
import com.BYB.model.User;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet{
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws IOException {
		String email = req.getParameter("email");
		String pass = req.getParameter("password");
		UserDao dao = new UserDao();
		User user = dao.login(email, pass);
		if(user!=null) {
			HttpSession s = req.getSession();
			s.setAttribute("username",user.getUsername());
			res.sendRedirect("DashBoardServlet");
		}
		else {
			res.sendRedirect("Login.jsp?status=invalid");
		}
	}
}
