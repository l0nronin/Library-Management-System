package com.BYB.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.BYB.model.Book;
import com.BYB.util.DBconnection;

public class BookDao {
	public BookDao(){}
	private String delete = "delete from BookInfo where book_id = ?";
	private String addQuery = "insert into BookInfo(book_id,title,author,category,publisher,quantity,available) values(?,?,?,?,?,?,?)";
	private String selectAll = "select * from BookInfo";
	private String edit = "update BookInfo set title = ?,author=?,category=?,publisher=?,quantity=?,available=? where book_id = ?";
	private String search = "select * from BookInfo where book_id=?";
	private String reduce = "update BookInfo set available = ? where book_id = ?";
	//ADD Book
	public boolean addBook(Book book){
		try(Connection con  = DBconnection.getConnection();
				PreparedStatement ps = con.prepareStatement(addQuery)) {
			ps.setInt(1,book.getBook_id());
			ps.setString(2,book.getTitle());
			ps.setString(3,book.getAuthor());
			ps.setString(4,book.getCategory());
			ps.setString(5,book.getPublisher());
			ps.setInt(6,book.getQuantity());
			ps.setInt(7,book.getQuantity());
			int rowsAffected = ps.executeUpdate();
			return rowsAffected > 0;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}	
	//edit(update book)
	public boolean editBook(Book book) {
		try(Connection con  = DBconnection.getConnection();
				PreparedStatement ps = con.prepareStatement(edit)){
			ps.setString(1,book.getTitle());
			ps.setString(2,book.getAuthor());
			ps.setString(3,book.getCategory());
			ps.setString(4,book.getPublisher());
			ps.setInt(5,book.getQuantity());
			ps.setInt(6,book.getQuantity());
			ps.setInt(7,book.getBook_id());
			int rowsAffected = ps.executeUpdate();
			return rowsAffected>0;
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return false;
	}
	//delete
	public boolean deleteBook(int id) {
		try(Connection con = DBconnection.getConnection();
			PreparedStatement ps  =con.prepareStatement(delete);){
			ps.setInt(1, id);
			int del = ps.executeUpdate();
			return del>0;
		} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		return false;
	}
	
	
	//viewBook
	public List<Book> getAllBooks(){
		List<Book> books = new ArrayList<Book>();
		try(Connection con  = DBconnection.getConnection();
				PreparedStatement ps = con.prepareStatement(selectAll)){
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				int bookID = rs.getInt("book_id");
				String title = rs.getString("title");
				String author = rs.getString("author");
				String cat = rs.getString("category");
				String publisher = rs.getString("publisher");
				int q = rs.getInt("quantity");
				int a = rs.getInt("available");
				books.add(new Book(title,bookID,author,cat,publisher,q,a));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return books;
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
	public boolean isReturned(int id) {
		try(Connection con  = DBconnection.getConnection();
				PreparedStatement ps = con.prepareStatement(search)	){
				ps.setInt(1,id);
				ResultSet rs = ps.executeQuery();
				rs.next();
				return (("returned").equalsIgnoreCase(rs.getString("status")));
				
			} catch (SQLException e) {
					e.printStackTrace();
				}
			return false;
	}
	
	public void bookIssue(int id,int available) {
		try (Connection con = DBconnection.getConnection();
			PreparedStatement ps = con.prepareStatement(reduce)	){
			ps.setInt(1, available);
			ps.setInt(2, id);
			ps.executeUpdate();
		} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
	}
	public int getAvailable(int id) {
		try(Connection con  = DBconnection.getConnection();
			PreparedStatement ps = con.prepareStatement(search)	){
			ps.setInt(1,id);
			ResultSet rs = ps.executeQuery();
			rs.next();
			return rs.getInt("available");
			
		} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		return -1;
	}
	

}
