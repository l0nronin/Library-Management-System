package com.BYB.controller;

import java.io.IOException;
import java.util.List;

import com.BYB.dao.MemberDao;
import com.BYB.model.Member;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/MemberServlet")
public class MemberServlet extends HttpServlet{
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private MemberDao memDao = new MemberDao();
	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws IOException {
		String action = req.getParameter("action");
		if(("add").equalsIgnoreCase(action)) {
			Member mem = new Member();
			mem.setMemberId(Integer.parseInt(req.getParameter("member_id")));
			mem.setName(req.getParameter("name"));
			mem.setEmail(req.getParameter("email"));
			mem.setPhone(req.getParameter("phone"));
			mem.setAddress(req.getParameter("address"));
			boolean runAdd = memDao.addMember(mem);
			if(runAdd) {
				res.sendRedirect("addMember.jsp?status=pass");
			}else {
				res.sendRedirect("addMember.jsp?status=fail");
			}
			
		}
		else if(("edit").equalsIgnoreCase(action)) {
			Member mem = new Member();
			mem.setMemberId(Integer.parseInt(req.getParameter("member_id")));
			mem.setName(req.getParameter("name"));
			mem.setEmail(req.getParameter("email"));
			mem.setPhone(req.getParameter("phone"));
			mem.setAddress(req.getParameter("address"));
			boolean runEdit = memDao.editMember(mem);
			if(runEdit) {
				res.sendRedirect("editMember.jsp?status=pass");
			}else {
				res.sendRedirect("editMember.jsp?status=fail");
			}
		}else if(("delete").equalsIgnoreCase(action)) {
			int id = Integer.parseInt(req.getParameter("id"));
			if(memDao.delMem(id)){
			res.sendRedirect("manageMember.jsp");}
			else {res.sendRedirect("Dashboard.jsp");}
		}
	}
	@Override
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException {
		String action = req.getParameter("action");
		if(("view").equalsIgnoreCase(action)) {
		List<Member> members = memDao.viewMembers();
		RequestDispatcher dis = req.getRequestDispatcher("viewMember.jsp");
		req.setAttribute("memList", members);
		dis.forward(req, res);
	}
		}
}
