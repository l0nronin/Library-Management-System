<%@page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@page import="java.util.List"%>
<%@page import="com.BYB.model.Member"%>

<%
List<Member> members = (List<Member>)request.getAttribute("memList");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Members</title>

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
    border-radius:12px;
    overflow:hidden;
    box-shadow:0 10px 20px rgba(0,0,0,.12);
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

.action-btn{
    display:inline-block;
    padding:8px 16px;
    text-decoration:none;
    color:white;
    border-radius:6px;
    margin:0 3px;
    font-size:14px;
}

.edit{
    background:#ff9800;
}

.delete{
    background:#e53935;
}

.empty{
    text-align:center;
    padding:30px;
    color:#666;
    font-size:18px;
}

</style>

</head>

<body>

<div class="container">

<div class="header">

<h1>
<i class="fa-solid fa-users"></i>
Library Members
</h1>

<div>

<a href="addMember.jsp" class="btn add">
<i class="fa-solid fa-user-plus"></i>
Add Member
</a>

<a href="manageMember.jsp" class="btn back">
<i class="fa-solid fa-arrow-left"></i>
Back
</a>

</div>

</div>

<table>

<tr>

<th>Member ID</th>
<th>Name</th>
<th>Email</th>
<th>Phone</th>
<th>Address</th>
<th>Actions</th>

</tr>

<%
if(members != null && !members.isEmpty()){

for(Member m : members){
%>

<tr>

<td><%=m.getMemberId()%></td>

<td><%=m.getName()%></td>

<td><%=m.getEmail()%></td>

<td><%=m.getPhone()%></td>

<td><%=m.getAddress()%></td>

<td>

<a href="editMember.jsp"
class="action-btn edit">

<i class="fa-solid fa-pen"></i>
Edit

</a>

<a href="deleteMember.jsp?id=<%=m.getMemberId()%>&name=<%=java.net.URLEncoder.encode(m.getName(), "UTF-8")%>" 
   class="action-btn delete">
    <i class="fa-solid fa-trash"></i> Delete
</a>

</td>

</tr>

<%
}
}else{
%>

<tr>

<td colspan="6" class="empty">

No members found.

</td>

</tr>

<%
}
%>

</table>

</div>

</body>
</html>