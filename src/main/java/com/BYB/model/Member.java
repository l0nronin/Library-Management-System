package com.BYB.model;

public class Member {
    private int memberId;
    private String name;
    private String email;
    private String phone;
    private String address;
    public Member(){}
    public Member(    int memberId,
    String name,
    String email,
    String phone,
    String address){
    	this.address = address;
    	this.email= email;
    	this.phone = phone;
    	this.memberId = memberId;
    	this.name = name;
    }
	public int getMemberId() {
		return memberId;
	}
	public void setMemberId(int memberId) {
		this.memberId = memberId;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPhone() {
		return phone;
	}
	public void setPhone(String phone) {
		this.phone = phone;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
}
