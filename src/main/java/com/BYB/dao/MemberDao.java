package com.BYB.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.BYB.model.Member;
import com.BYB.util.DBconnection;

public class MemberDao {
	private String add = "insert into MemberInfo(member_id,name,email,phone,address) values (?,?,?,?,?)";
	private String view = "select * from MemberInfo";
	private String edit= "update MemberInfo set name =? , email=?,phone=?,address=? where member_id=?";
	private String del = "delete from MemberInfo where member_id=?";
	private String search = "select * from MemberInfo where member_id=?";
	public boolean addMember(Member m) {
		try(Connection con = DBconnection.getConnection();
			PreparedStatement ps = con.prepareStatement(add);){
			ps.setInt(1,m.getMemberId());
			ps.setString(2, m.getName());
			ps.setString(3,m.getEmail());
			ps.setString(4, m.getPhone());
			ps.setString(5, m.getAddress());
			int run = ps.executeUpdate();
			return run>0;
		} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		return false;
	}
	public List<Member> viewMembers(){
		List<Member> members = new ArrayList<>();
		try(Connection con = DBconnection.getConnection();
			PreparedStatement ps = con.prepareStatement(view)){
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				int id = rs.getInt("member_id");
				String name = rs.getString("name");
				String email = rs.getString("email");
				String phone = rs.getString("phone");
				String address = rs.getString("address");
				members.add(new Member(id,name,email,phone,address));
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return members;
	}
	public boolean editMember(Member m) {
		try(Connection con = DBconnection.getConnection();
			PreparedStatement ps = con.prepareStatement(edit)){
			ps.setString(1,m.getName());
			ps.setString(2,m.getEmail());
			ps.setString(3,m.getPhone());
			ps.setString(4,m.getAddress());
			ps.setInt(5,m.getMemberId());
			int rowsAffected = ps.executeUpdate();
			return rowsAffected > 0;
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return false;
	}
	public boolean delMem(int id) {
		try(Connection con = DBconnection.getConnection();
			PreparedStatement ps = con.prepareStatement(del)){
			ps.setInt(1, id);
			int rowsAffected = ps.executeUpdate();
			return rowsAffected>0;
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return false;
	}
	
	public boolean search(int id) {
		try(Connection con = DBconnection.getConnection();
			PreparedStatement ps = con.prepareStatement(search)){
			ps.setInt(1, id);
			ResultSet rs = ps.executeQuery();
			if(rs.next()) {
				return true;
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return false;
	}
	
	
	
	
	
	
	
	
}
