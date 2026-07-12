package com.BYB.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.BYB.util.DBconnection;

public class DashboardDao {
	private String totalBook = "select count(*) as TotalBook from bookinfo";
	private String totalMember = "select count(*) as TotalMember from memberinfo";
	private String totalIssue = "select count(*) as TotalIssue from issuebook where status = ? ";
	private String availableBooks = "SELECT SUM(available) FROM BookInfo"; 
	public int getTotalBooks() {
	    try(Connection con = DBconnection.getConnection();
	        PreparedStatement ps = con.prepareStatement(totalBook)){
	        ResultSet rs = ps.executeQuery();
	        if(rs.next()){
	            return rs.getInt("TotalBook");
	        }

	    }catch(Exception e){
	        e.printStackTrace();
	    }

	    return 0;
	}
	public int getTotalMembers() {
	    try(Connection con = DBconnection.getConnection();
	        PreparedStatement ps = con.prepareStatement(totalMember)){

	        ResultSet rs = ps.executeQuery();

	        if(rs.next()){
	            return rs.getInt("TotalMember");
	        }

	    }catch(Exception e){
	        e.printStackTrace();
	    }

	    return 0;
	}
	public int getTotalIssue() {
	    try(Connection con = DBconnection.getConnection();
	        PreparedStatement ps = con.prepareStatement(totalIssue)){

	        ResultSet rs = ps.executeQuery();

	        if(rs.next()){
	            return rs.getInt("TotalIssue");
	        }

	    }catch(Exception e){
	        e.printStackTrace();
	    }

	    return 0;
	}
	public int getTotalAvailable() {
	    try(Connection con = DBconnection.getConnection();
	        PreparedStatement ps = con.prepareStatement(availableBooks)){

	        ResultSet rs = ps.executeQuery();

	        if(rs.next()){
	            return rs.getInt(1);
	        }

	    }catch(Exception e){
	        e.printStackTrace();
	    }

	    return 0;
	}

}
