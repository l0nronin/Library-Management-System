package com.BYB.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.time.LocalDate;

import com.BYB.util.DBconnection;

public class ReturnDao {
	private String returnIssue = "update issuebook set status = ?, return_date =? where issue_id = ?";
	private String returnBook  = "update bookInfo set available = ? where book_id=?  ";
	BookDao bdao = new BookDao();
	IssueDao idao = new IssueDao();
	public boolean returnTheBook(int iId) {
		try(Connection con = DBconnection.getConnection();
			PreparedStatement ps1 = con.prepareStatement(returnIssue);
			PreparedStatement ps2 = con.prepareStatement(returnBook);){
			int bId = idao.returnBookId(iId);
			if(bId<=0) {
				return false;
			}
			int available = bdao.getAvailable(bId);
			available++;
			if(bdao.isReturned(bId)) {
				return false;
			}
			ps1.setString(1, "returned");
			Date date = java.sql.Date.valueOf(LocalDate.now());
			ps1.setDate(2, date);
			ps1.setInt(3, iId);
			int row1 = ps1.executeUpdate();
			ps2.setInt(1,available);
			ps2.setInt(2, bId);
			int row2 = ps2.executeUpdate();
			if(row1>0&&row2>0) {
				return true;
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return false;
	}
}
