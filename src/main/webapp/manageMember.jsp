<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Members</title>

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
    width:92%;
    margin:40px auto;
}

.heading{
    text-align:center;
    color:#1e3c72;
    margin-bottom:40px;
}

.heading h1{
    font-size:52px;
}

.cards{
    display:flex;
    justify-content:center;
    gap:40px;
    flex-wrap:wrap;
}

.card{
    width:340px;
    background:white;
    border-radius:18px;
    padding:35px;
    text-align:center;
    box-shadow:0 10px 22px rgba(0,0,0,.15);
    transition:.3s;
}

.card:hover{
    transform:translateY(-8px);
}

.card i{
    font-size:80px;
    color:#1e3c72;
    margin-bottom:25px;
}

.card h2{
    color:#1e3c72;
    margin-bottom:15px;
}

.card p{
    color:#666;
    line-height:30px;
    font-size:19px;
    margin-bottom:25px;
}

.btn{
    display:inline-block;
    padding:14px 35px;
    border-radius:8px;
    color:white;
    text-decoration:none;
    font-weight:bold;
    font-size:18px;
    transition:.3s;
}

.btn:hover{
    transform:scale(1.05);
}

.add{
    background:#2196f3;
}

.view{
    background:#4caf50;
}

.back{
    display:inline-block;
    margin-top:50px;
    padding:14px 35px;
    background:#616161;
    color:white;
    text-decoration:none;
    border-radius:8px;
    font-weight:bold;
}

.back:hover{
    background:#424242;
}

.footer{
    text-align:center;
    margin-top:45px;
    color:gray;
}

</style>

</head>
<body>

<div class="container">

<div class="heading">
<h1>
<i class="fa-solid fa-users"></i>
Manage Members
</h1>
</div>

<div class="cards">

<div class="card">

<i class="fa-solid fa-user-plus"></i>

<h2>Add Member</h2>

<p>
Register a new library member into the system.
</p>

<a href="addMember.jsp" class="btn add">
Add Member
</a>

</div>

<div class="card">

<i class="fa-solid fa-address-book"></i>

<h2>View Members</h2>

<p>
Display, edit and remove registered library members.
</p>

<a href="MemberServlet?action=view" class="btn view">
View Members
</a>

</div>

</div>

<div style="text-align:center;">
<a href="DashBoardServlet" class="back">
<i class="fa-solid fa-arrow-left"></i>
Back to Dashboard
</a>
</div>

<div class="footer">
<hr style="margin:35px 0;">
Library Management System © 2026
</div>

</div>

</body>
</html>