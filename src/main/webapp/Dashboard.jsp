<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession"%>
<%
HttpSession sessionObj = request.getSession(false);

if(sessionObj == null || sessionObj.getAttribute("username") == null){
    response.sendRedirect("Login.jsp");
    return;
}

String username = (String)sessionObj.getAttribute("username");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Library Dashboard</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:"Segoe UI",sans-serif;
}

body{
    display:flex;
    background:#eef2f7;
    min-height:100vh;
}

/* Sidebar */

.sidebar{

    width:260px;

    background:#1e3c72;

    color:white;

    display:flex;

    flex-direction:column;

    padding:30px 20px;

    position:fixed;

    top:0;

    left:0;

    bottom:0;

}

.logo{

    text-align:center;

    font-size:30px;

    font-weight:bold;

    margin-bottom:45px;

}

.logo i{

    color:#ffd54f;

}

.sidebar a{

    text-decoration:none;

    color:white;

    padding:15px;

    margin:8px 0;

    border-radius:10px;

    font-size:17px;

    transition:.3s;

}

.sidebar a i{

    width:28px;

}

.sidebar a:hover{

    background:white;

    color:#1e3c72;

    padding-left:28px;

}

/* Main */

.main{

    margin-left:260px;

    width:calc(100% - 260px);

    padding:35px;

}

.topbar{

    display:flex;

    justify-content:space-between;

    align-items:center;

    margin-bottom:35px;

}

.topbar h1{

    color:#1e3c72;

    font-size:34px;

}

.user{

    font-size:18px;

    font-weight:bold;

    color:#444;

}

.user i{

    color:#1e88e5;

}

/* Statistic Cards */

.cards{

    display:grid;

    grid-template-columns:repeat(auto-fit,minmax(220px,1fr));

    gap:25px;

    margin-bottom:40px;

}

.card{

    color:white;

    padding:28px;

    border-radius:16px;

    box-shadow:0 10px 25px rgba(0,0,0,.18);

    transition:.3s;

}

.card:hover{

    transform:translateY(-8px);

}

.card h2{

    font-size:42px;

    margin-bottom:12px;

}

.card p{

    font-size:18px;

    color:white;

}

.card:nth-child(1){

    background:#1976d2;

}

.card:nth-child(2){

    background:#43a047;

}

.card:nth-child(3){

    background:#fb8c00;

}

.card:nth-child(4){

    background:#8e24aa;

}

/* Menu Cards */

.menu{

    display:grid;

    grid-template-columns:repeat(auto-fit,minmax(240px,1fr));

    gap:30px;

}

.menu-card{

    background:white;

    border-radius:18px;

    padding:35px;

    text-align:center;

    box-shadow:0 10px 25px rgba(0,0,0,.12);

    transition:.3s;

}

.menu-card:hover{

    transform:translateY(-8px);

}

.menu-card h2{

    font-size:55px;

    color:#1e3c72;

    margin-bottom:20px;

}

.menu-card h3{

    color:#1e3c72;

    margin-bottom:15px;

}

.menu-card p{

    color:#666;

    line-height:25px;

    margin-bottom:22px;

}

.btn{

    display:inline-block;

    text-decoration:none;

    color:white;

    padding:12px 26px;

    border-radius:8px;

    font-weight:bold;

    transition:.3s;

    box-shadow:0 6px 15px rgba(0,0,0,.2);

}

.btn:hover{

    transform:scale(1.05);

}

.books{

    background:#2196f3;

}

.members{

    background:#4caf50;

}

.issue{

    background:#ff9800;

}

.return{

    background:#8e24aa;

}

.logout{

    background:#f44336;

}

.footer{

    margin-top:50px;

    text-align:center;

    color:gray;

    font-size:15px;

}

</style>

</head>

<body>

<div class="sidebar">

<div class="logo">

<i class="fa-solid fa-book-open"></i> Library

</div>

<a href="DashBoardServlet">

<i class="fa-solid fa-house"></i>

Dashboard

</a>

<a href="manageBooks.jsp">

<i class="fa-solid fa-book"></i>

Manage Books

</a>

<a href="manageMember.jsp">

<i class="fa-solid fa-users"></i>

Manage Members

</a>

<a href="IssueBook.jsp">

<i class="fa-solid fa-book-medical"></i>

Issue Book

</a>

<a href="ReturnBook.jsp">

<i class="fa-solid fa-arrow-rotate-left"></i>

Return Book

</a>

<a href="LogoutServlet">

<i class="fa-solid fa-right-from-bracket"></i>

Logout

</a>

</div>

<div class="main">

<div class="topbar">

<h1>

<i class="fa-solid fa-book"></i>

Library Dashboard

</h1>

<div class="user">

<i class="fa-solid fa-user"></i>

Welcome, <%=username%>

</div>

</div>

<div class="cards">

<div class="card">

<h2><%=request.getAttribute("tbooks") %></h2>

<p>Total Books</p>

</div>

<div class="card">

<h2><%= request.getAttribute("tmems") %></h2>

<p>Total Members</p>

</div>

<div class="card">

<h2><%= request.getAttribute("tissue") %></h2>

<p>Issued Books</p>

</div>

<div class="card">

<h2><%= request.getAttribute("tavail") %></h2>

<p>Available Books</p>

</div>

</div>

<div class="menu">
<div class="menu-card">

    <h2>
        <i class="fa-solid fa-book-open"></i>
    </h2>

    <h3>Manage Books</h3>

    <p>
        Add, Update, Delete and Search books in the library.
    </p>

    <a href="manageBooks.jsp" class="btn books">
        Open
    </a>

</div>

<div class="menu-card">

    <h2>
        <i class="fa-solid fa-users"></i>
    </h2>

    <h3>Manage Members</h3>

    <p>
        Register, Update and Manage all library members.
    </p>

    <a href="manageMember.jsp" class="btn members">
        Open
    </a>

</div>

<div class="menu-card">

    <h2>
        <i class="fa-solid fa-book-medical"></i>
    </h2>

    <h3>Issue Book</h3>

    <p>
        Issue books to members and maintain issue records.
    </p>

    <a href="IssueBook.jsp" class="btn issue">
        Issue
    </a>

</div>

<div class="menu-card">

    <h2>
        <i class="fa-solid fa-arrow-rotate-left"></i>
    </h2>

    <h3>Return Book</h3>

    <p>
        Return issued books and update availability.
    </p>

    <a href="ReturnBook.jsp" class="btn return">
        Return
    </a>

</div>

<div class="menu-card">

    <h2>
        <i class="fa-solid fa-right-from-bracket"></i>
    </h2>

    <h3>Logout</h3>

    <p>
        End your current session securely.
    </p>

    <a href="LogoutServlet" class="btn logout">
        Logout
    </a>

</div>

</div>

<div class="footer">

    <hr style="margin-bottom:25px;">

    <p>
        <i class="fa-solid fa-book"></i>
        Library Management System © 2026
    </p>

    <br>

    <p>
        Developed by <strong>BenzeneKing</strong>
    </p>

</div>

</div>

</body>
</html>