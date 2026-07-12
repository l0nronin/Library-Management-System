<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
String status = request.getParameter("status");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Issue Book</title>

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
    background:#eef2f7;
}

.container{
    width:650px;
    margin:40px auto;
}

.card{
    background:white;
    padding:35px;
    border-radius:15px;
    box-shadow:0 10px 20px rgba(0,0,0,.15);
}

h1{
    text-align:center;
    color:#1e3c72;
    margin-bottom:30px;
}

.form-group{
    margin-bottom:18px;
}

label{
    display:block;
    margin-bottom:8px;
    font-weight:bold;
    color:#333;
}

input{
    width:100%;
    padding:12px;
    border:1px solid #ccc;
    border-radius:8px;
    font-size:16px;
}

input:focus{
    outline:none;
    border-color:#1976d2;
}

.buttons{
    display:flex;
    justify-content:space-between;
    margin-top:30px;
}

.btn{
    text-decoration:none;
    border:none;
    color:white;
    padding:12px 25px;
    border-radius:8px;
    font-size:16px;
    cursor:pointer;
    font-weight:bold;
}

.issue{
    background:#1976d2;
}

.back{
    background:#616161;
}

.success{
    background:#d4edda;
    color:#155724;
    padding:12px;
    border-radius:8px;
    margin-bottom:20px;
    text-align:center;
}

.fail{
    background:#f8d7da;
    color:#721c24;
    padding:12px;
    border-radius:8px;
    margin-bottom:20px;
    text-align:center;
}

</style>

</head>

<body>

<div class="container">

<div class="card">

<h1>
<i class="fa-solid fa-book-medical"></i>
Issue Book
</h1>

<%
if("success".equals(status)){
%>

<div class="success">
Book Issued Successfully.
</div>

<%
}else if("invalidMID".equals(status)){
%>

<div class="fail">
Invalid Member ID.
</div>
<%
}else if("fail".equals(status)){
%>

<div class="fail">
Failed to Issue Book.
</div>
<%
}else if("invalidBID".equals(status)){
%>

<div class="fail">
Invalid Book ID.
</div>

<%
}else if("notAvailable".equals(status)){
%>

<div class="fail">
Book's not available.
</div>
<%
}
%>

<form action="IssueServlet?action=issue" method="post">

<div class="form-group">
<label>Issue ID</label>
<input type="number" name="issue_id" required>
</div>

<div class="form-group">
<label>Book ID</label>
<input type="number" name="book_id" required>
</div>

<div class="form-group">
<label>Member ID</label>
<input type="number" name="member_id" required>
</div>

<div class="buttons">

<button type="submit" class="btn issue">
<i class="fa-solid fa-book"></i>
Issue Book
</button>

<a href="DashBoardServlet" class="btn back">
<i class="fa-solid fa-arrow-left"></i>
Back
</a>

</div>

</form>

</div>

</div>

</body>
</html>