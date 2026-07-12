package com.BYB.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.BYB.model.User;
import com.BYB.util.DBconnection;

public class UserDao {
	public UserDao() {}
	Connection con = DBconnection.getConnection();
	private String authenticate = "select * from UserInfo where email = ? and password = ?"; 
	public User login(String email,String pass){
		try (PreparedStatement ps = con.prepareStatement(authenticate);){
			ps.setString(1, email);
			ps.setString(2, pass);
			ResultSet rs = ps.executeQuery();
			if(rs.next()) {
				User user = new User();
				user.setEmail(email);
				user.setPassword(pass);
				user.setUserId(rs.getInt("user_id"));
				user.setUsername(rs.getString("username"));
				return user;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}
}
