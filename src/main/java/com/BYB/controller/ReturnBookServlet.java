package com.BYB.controller;

import java.io.IOException;


import com.BYB.dao.ReturnDao;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ReturnBookServlet")
public class ReturnBookServlet extends HttpServlet{
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws IOException {
		String action = req.getParameter("action");
		int issue_id = Integer.parseInt(req.getParameter("id"));
		ReturnDao rdao = new ReturnDao();
		if(("return").equalsIgnoreCase(action)) {
			if(rdao.returnTheBook(issue_id)) {
				res.sendRedirect("ReturnBook.jsp?status=pass");
			}else {
				res.sendRedirect("ReturnBook.jsp?status=fail");
			}
		}
				
	}
	}
