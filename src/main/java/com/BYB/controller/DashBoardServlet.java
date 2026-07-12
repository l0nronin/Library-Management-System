package com.BYB.controller;

import java.io.IOException;

import com.BYB.dao.DashboardDao;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DashBoardServlet")
public class DashBoardServlet extends HttpServlet{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	@Override
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException {
		DashboardDao ddao = new DashboardDao();
		int tBooks = ddao.getTotalBooks();
		int tMems  = ddao.getTotalMembers();
		int tIssue = ddao.getTotalIssue();
		int tAvail = ddao.getTotalAvailable();
		req.setAttribute("tbooks", tBooks);
		req.setAttribute("tmems", tMems);
		req.setAttribute("tissue", tIssue);
		req.setAttribute("tavail", tAvail);
		RequestDispatcher dis = req.getRequestDispatcher("Dashboard.jsp");
		dis.forward(req, res);
	}
	

}
