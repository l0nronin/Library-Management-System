<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
String status = request.getParameter("status");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Return Book</title>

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
width:600px;
margin:50px auto;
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
margin-bottom:20px;
}

label{
display:block;
margin-bottom:8px;
font-weight:bold;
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
margin-top:25px;
}

.btn{
padding:12px 24px;
border:none;
border-radius:8px;
color:white;
font-weight:bold;
text-decoration:none;
cursor:pointer;
}

.return{
background:#43a047;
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

<i class="fa-solid fa-arrow-rotate-left"></i>

Return Book

</h1>

<%
if("pass".equals(status)){
%>

<div class="success">

Book Returned Successfully.

</div>

<%
}
else if("fail".equals(status)){
%>

<div class="fail">

Unable to Return Book.

</div>
<%
}
%>

<form action="ReturnBookServlet?action=return" method="post">

<div class="form-group">

<label>Issue ID</label>

<input
type="number"
name="id"
required>

</div>

<div class="buttons">

<button
type="submit"
class="btn return">

<i class="fa-solid fa-check"></i>

Return Book

</button>

<a
href="DashBoardServlet"
class="btn back">

<i class="fa-solid fa-arrow-left"></i>

Back

</a>

</div>

</form>

</div>

</div>

</body>

</html>