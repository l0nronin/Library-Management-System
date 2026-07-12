<%@page import="java.util.List"%>
<%@page import="com.BYB.model.Book"%>

<%
List<Book> books = (List<Book>)request.getAttribute("books");
String action = request.getParameter("action");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Books</title>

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

.header{
display:flex;
justify-content:space-between;
align-items:center;
margin-bottom:30px;
}

.header h1{
color:#1e3c72;
}

.btn{
display:inline-block;
padding:12px 22px;
text-decoration:none;
border-radius:8px;
color:white;
font-weight:bold;
transition:.3s;
}

.btn:hover{
transform:translateY(-2px);
}

.add{
background:#1976d2;
}

.back{
background:#616161;
}

table{
width:100%;
border-collapse:collapse;
background:white;
box-shadow:0 10px 20px rgba(0,0,0,.12);
border-radius:12px;
overflow:hidden;
}

th{
background:#1e3c72;
color:white;
padding:15px;
}

td{
padding:14px;
text-align:center;
border-bottom:1px solid #ddd;
}

tr:nth-child(even){
background:#f8f8f8;
}

tr:hover{
background:#eef6ff;
}

.edit{

background:#ff9800;

}

.delete{

background:#e53935;

}

.action-btn{

padding:8px 16px;

border-radius:6px;

text-decoration:none;

color:white;

font-size:14px;

margin:0 3px;

display:inline-block;

}

</style>

</head>

<body>

<div class="container">

<div class="header">

<h1>

<i class="fa-solid fa-book"></i>

Library Books

</h1>

<div>

<a href="addBooks.jsp" class="btn add">

<i class="fa-solid fa-plus"></i>

Add Book

</a>

<a href="manageBooks.jsp" class="btn back">

<i class="fa-solid fa-arrow-left"></i>

Back

</a>

</div>

</div>

<table>

<tr>

<th>ID</th>

<th>Title</th>

<th>Author</th>

<th>Category</th>

<th>Publisher</th>

<th>Quantity</th>

<th>Available</th>

<th>Actions</th>

</tr>

<%
if(books!=null){

for(Book b : books){
%>

<tr>

<td><%=b.getBook_id()%></td>

<td><%=b.getTitle()%></td>

<td><%=b.getAuthor()%></td>

<td><%=b.getCategory()%></td>

<td><%=b.getPublisher()%></td>

<td><%=b.getQuantity()%></td>

<td><%=b.getAvailable() %></td>

<td>

<a href="editBook.jsp?id=<%=b.getBook_id()%>"
class="action-btn edit">

<i class="fa-solid fa-pen"></i>

Edit

</a>

<a href="deleteBook.jsp?id=<%=b.getBook_id()%>&title=<%=java.net.URLEncoder.encode(b.getTitle(), "UTF-8")%>" 
   class="action-btn delete">
    <i class="fa-solid fa-trash"></i> Delete
</a>

</td>

</tr>

<%
}
}
%>

</table>

</div>

</body>
</html>