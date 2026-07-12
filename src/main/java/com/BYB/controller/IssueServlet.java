package com.BYB.controller;

import java.io.IOException;
import java.time.LocalDate;

import com.BYB.dao.BookDao;
import com.BYB.dao.IssueDao;
import com.BYB.dao.MemberDao;
import com.BYB.model.Issue;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/IssueServlet") 
public class IssueServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
		String action = req.getParameter("action");
		IssueDao idao = new IssueDao();
		MemberDao mdao = new MemberDao();
		BookDao bdao = new BookDao();
		
		if (("issue").equalsIgnoreCase(action)) {
			int iID = Integer.parseInt(req.getParameter("issue_id"));
			int bID = Integer.parseInt(req.getParameter("book_id"));
			int mID = Integer.parseInt(req.getParameter("member_id"));
			
			LocalDate localIssueDate = LocalDate.now();
			LocalDate localDueDate = localIssueDate.plusDays(14);
			
			Issue issueBook = new Issue();
			issueBook.setBookId(bID);
			issueBook.setIssueId(iID);
			issueBook.setMemberId(mID);
			issueBook.setIssueDate(java.sql.Date.valueOf(localIssueDate));
			issueBook.setDueDate(java.sql.Date.valueOf(localDueDate));
			issueBook.setReturnDate(null); 
			issueBook.setStatus("Issued");
			int available = bdao.getAvailable(bID);
			if(mdao.search(mID)==false) {
			res.sendRedirect("IssueBook.jsp?status=invalidMID");	
			}
			else if(bdao.search(bID)==false) {
				res.sendRedirect("IssueBook.jsp?status=invalidBID");
			}
			else if(available<=0) {
				res.sendRedirect("IssueBook.jsp?status=notAvailable");
			}
			else if (idao.issueBook(issueBook)) {
				available--;
				bdao.bookIssue(bID, available);
				res.sendRedirect("IssueBook.jsp?status=success");
			} else {
				res.sendRedirect("IssueBook.jsp?status=fail");
			}
		}
	}
}
