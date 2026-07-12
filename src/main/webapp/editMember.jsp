<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
String Status = request.getParameter("status");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Member</title>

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

.save{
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
<i class="fa-solid fa-user-plus"></i>
Edit Member
</h1>

<%
if("pass".equals(Status)){
%>

<div class="success">
Member Edited Successfully.
</div>

<%
}
else if("fail".equals(Status)){
%>

<div class="fail">
Failed to edit Member.
</div>

<%
}
%>

<form action="MemberServlet?action=edit" method="post">

<div class="form-group">
<label>Member ID</label>
<input type="number" name="member_id" required>
</div>

<div class="form-group">
<label>Full Name</label>
<input type="text" name="name" required>
</div>

<div class="form-group">
<label>Email</label>
<input type="email" name="email" required>
</div>

<div class="form-group">
<label>Phone Number</label>
<input type="text" name="phone" required>
</div>

<div class="form-group">
<label>Address</label>
<input type="text" name="address" required>
</div>

<div class="buttons">

<button class="btn save" type="submit">
<i class="fa-solid fa-floppy-disk"></i>
Edit Member
</button>

<a href="manageMember.jsp" class="btn back">
<i class="fa-solid fa-arrow-left"></i>
Back
</a>

</div>

</form>

</div>

</div>

</body>
</html>