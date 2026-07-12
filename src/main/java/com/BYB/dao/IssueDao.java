package com.BYB.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.BYB.model.Issue;
import com.BYB.util.DBconnection;

public class IssueDao {
	private String search = "select * from issuebook where issue_id = ?";
	private String insert = "insert into IssueBook(issue_id,book_id,member_id,issue_date,due_date,return_date,status) values (?,?,?,?,?,?,?)";
	public boolean issueBook(Issue i) {
		try(Connection con = DBconnection.getConnection();
			PreparedStatement ps = con.prepareStatement(insert)	){
			ps.setInt(1,i.getIssueId());
			ps.setInt(2, i.getBookId());
			ps.setInt(3, i.getMemberId());
			ps.setDate(4, i.getIssueDate());
			ps.setDate(5, i.getDueDate());
			ps.setDate(6,i.getReturnDate());
			ps.setString(7, i.getStatus());
			int rowsAffected = ps.executeUpdate();
			return rowsAffected>0;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}
	public int returnBookId(int id) {
		try(Connection con  = DBconnection.getConnection();
				PreparedStatement ps = con.prepareStatement(search)	){
				ps.setInt(1,id);
				ResultSet rs = ps.executeQuery();
				rs.next();
				return rs.getInt("book_id");
				
			} catch (SQLException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
			return -1;
	}

}
