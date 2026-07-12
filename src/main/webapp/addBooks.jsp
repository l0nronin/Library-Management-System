<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Book</title>
<% String addstatus = request.getParameter("addstatus"); %>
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
    margin:50px auto;
    background:white;
    border-radius:15px;
    padding:35px;
    box-shadow:0 10px 25px rgba(0,0,0,.15);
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
    font-size:15px;
}

input:focus{
    outline:none;
    border-color:#1976d2;
    box-shadow:0 0 8px rgba(25,118,210,.2);
}

.buttons{
    margin-top:30px;
    display:flex;
    justify-content:center;
    gap:15px;
}

.btn{
    padding:12px 25px;
    border:none;
    border-radius:8px;
    color:white;
    font-weight:bold;
    text-decoration:none;
    cursor:pointer;
    transition:.3s;
}

.btn:hover{
    transform:translateY(-2px);
}

.add{
    background:#1976d2;
}

.reset{
    background:#757575;
}

.back{
    background:#43a047;
}

</style>

</head>
<body>

<div class="container">

<h1>
<i class="fa-solid fa-book-medical"></i>
Add New Book
</h1>
<%
if("pass".equals(addstatus)){
%>

<div style="padding:12px;
background:#d4edda;
color:#155724;
border:1px solid #c3e6cb;
border-radius:6px;
margin-bottom:20px;
text-align:center;
font-weight:bold;">

✔ Book Added Successfully!

</div>

<%
}
else if("fail".equals(addstatus)){
%>

<div style="padding:12px;
background:#f8d7da;
color:#721c24;
border:1px solid #f5c6cb;
border-radius:6px;
margin-bottom:20px;
text-align:center;
font-weight:bold;">

✖ Failed to Add Book!

</div>

<%
}
%>
<form action="BookServlet?action=add" method="post">

<div class="form-group">
<label>Book Id</label>
<input type="number" name="book_id" min="1" required>
</div>

<div class="form-group">
<label>Book Title</label>
<input type="text" name="title" required>
</div>

<div class="form-group">
<label>Author</label>
<input type="text" name="author" required>
</div>

<div class="form-group">
<label>Category</label>
<input type="text" name="category" required>
</div>

<div class="form-group">
<label>Publisher</label>
<input type="text" name="publisher" required>
</div>

<div class="form-group">
<label>Quantity</label>
<input type="number" name="quantity" min="1" required>
</div>


<div class="buttons">

<button type="submit" class="btn add">
<i class="fa-solid fa-plus"></i> Add Book
</button>

<button type="reset" class="btn reset">
<i class="fa-solid fa-rotate-right"></i> Reset
</button>

<a href="DashBoardServlet" class="btn back">
<i class="fa-solid fa-arrow-left"></i> Dashboard
</a>

</div>

</form>

</div>

</body>
</html>