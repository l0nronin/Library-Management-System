package com.BYB.model;

public class Book {
	private String title;
	private int book_id;
	private String author;
	private String category;
	private String publisher;
	private int quantity;
	private int available;
	public Book(){}
	public String getTitle() {
		return title;
	}
	public Book(String title, int book_id, String author, String category, String publisher, int quantity,
			int available) {
		this.title = title;
		this.book_id = book_id;
		this.author = author;
		this.category = category;
		this.publisher = publisher;
		this.quantity = quantity;
		this.available = available;
	}
	public void setTitle(String title) {
		this.title = title;
	}
	public int getBook_id() {
		return book_id;
	}
	public void setBook_id(int book_id) {
		this.book_id = book_id;
	}
	public String getAuthor() {
		return author;
	}
	public void setAuthor(String author) {
		this.author = author;
	}
	public String getCategory() {
		return category;
	}
	public void setCategory(String category) {
		this.category = category;
	}
	public String getPublisher() {
		return publisher;
	}
	public void setPublisher(String publisher) {
		this.publisher = publisher;
	}
	public int getQuantity() {
		return quantity;
	}
	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}
	public int getAvailable() {
		return available;
	}
	public void setAvailable(int available) {
		this.available = available;
	}
}
