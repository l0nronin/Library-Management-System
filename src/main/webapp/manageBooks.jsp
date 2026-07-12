<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Books</title>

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
    width:90%;
    margin:40px auto;
}

h1{
    color:#1e3c72;
    margin-bottom:35px;
    text-align:center;
}

.menu{

    display:grid;

    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));

    gap:30px;

}

.card{

    background:white;

    padding:35px;

    border-radius:18px;

    text-align:center;

    box-shadow:0 10px 25px rgba(0,0,0,.12);

    transition:.3s;

}

.card:hover{

    transform:translateY(-8px);

}

.card i{

    font-size:65px;

    color:#1e3c72;

    margin-bottom:20px;

}

.card h2{

    color:#1e3c72;

    margin-bottom:15px;

}

.card p{

    color:#666;

    margin-bottom:25px;

    line-height:26px;

}

.btn{

    display:inline-block;

    text-decoration:none;

    color:white;

    padding:12px 25px;

    border-radius:8px;

    font-weight:bold;

    transition:.3s;

}

.btn:hover{

    transform:scale(1.05);

}

.add{
    background:#1976d2;
}

.view{
    background:#43a047;
}

.edit{
    background:#ff9800;
}

.delete{
    background:#e53935;
}

.back{
    background:#616161;
}

</style>

</head>

<body>

<div class="container">

<h1>

<i class="fa-solid fa-book"></i>

Manage Books

</h1>

<div class="menu">

<div class="card">

<i class="fa-solid fa-square-plus"></i>

<h2>Add Book</h2>

<p>

Register a new book into the library database.

</p>

<a href="addBooks.jsp" class="btn add">

Add Book

</a>

</div>

<div class="card">

<i class="fa-solid fa-book-open"></i>

<h2>View Books</h2>

<p>

Display every book currently available in the library.

</p>

<a href="BookServlet?action=view" class="btn view">

View Books

</a>

</div>


</div>

<div style="text-align:center;margin-top:45px;">

<a href="DashBoardServlet" class="btn back">

<i class="fa-solid fa-arrow-left"></i>

Back to Dashboard

</a>

</div>

</div>

</body>
</html>