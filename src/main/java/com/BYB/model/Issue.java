package com.BYB.model;

import java.sql.Date;

public class Issue {
	   private int issueId;
	   private int bookId;
	   private int memberId;
	   private Date issueDate;
	   private Date dueDate;
	   private Date returnDate;
	   private String status;
	   public Issue() {}
	   Issue( int issueId,
	    int bookId,
	    int memberId,
	    Date issueDate,
	    Date dueDate,
	    Date returnDate,
	    String status){
		   this.bookId = bookId;
		   this.dueDate = dueDate;
		   this.issueDate=issueDate;
		   this.issueId = issueId;
		   this.memberId = memberId;
		   this.returnDate = returnDate;
		   this.status = status;
		   
	   }
	   public int getIssueId() {
		   return issueId;
	   }
	   public void setIssueId(int issueId) {
		   this.issueId = issueId;
	   }
	   public int getBookId() {
		   return bookId;
	   }
	   public void setBookId(int bookId) {
		   this.bookId = bookId;
	   }
	   public int getMemberId() {
		   return memberId;
	   }
	   public void setMemberId(int memberId) {
		   this.memberId = memberId;
	   }
	   public Date getIssueDate() {
		   return issueDate;
	   }
	   public void setIssueDate(Date issueDate) {
		   this.issueDate = issueDate;
	   }
	   public Date getDueDate() {
		   return dueDate;
	   }
	   public void setDueDate(Date dueDate) {
		   this.dueDate = dueDate;
	   }
	   public Date getReturnDate() {
		   return returnDate;
	   }
	   public void setReturnDate(Date returnDate) {
		   this.returnDate = returnDate;
	   }
	   public String getStatus() {
		   return status;
	   }
	   public void setStatus(String status) {
		   this.status = status;
	   }
}
