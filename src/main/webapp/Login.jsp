<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
String status = request.getParameter("status");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Library Management - Login</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Segoe UI,Arial,sans-serif;
}

body{

    height:100vh;

    display:flex;
    justify-content:center;
    align-items:center;

    background:linear-gradient(135deg,#0f4c81,#3b82f6);
}

.container{

    width:900px;
    height:550px;

    background:white;

    border-radius:20px;

    overflow:hidden;

    display:flex;

    box-shadow:0 20px 40px rgba(0,0,0,.3);

}

/* LEFT */

.left{

    flex:1;

    background:linear-gradient(135deg,#1e3c72,#2a5298);

    color:white;

    display:flex;

    flex-direction:column;

    justify-content:center;

    align-items:center;

    padding:40px;

}

.left h1{

    font-size:40px;

    margin-bottom:15px;

}

.left p{

    text-align:center;

    line-height:28px;

    opacity:.9;

}

.left .icon{

    font-size:90px;

    margin-bottom:25px;

}

/* RIGHT */

.right{

    flex:1;

    display:flex;

    justify-content:center;

    align-items:center;

}

.form-box{

    width:80%;

}

.form-box h2{

    color:#1e3c72;

    margin-bottom:30px;

    text-align:center;

}

.input-group{

    margin-bottom:20px;

}

.input-group label{

    display:block;

    margin-bottom:8px;

    font-weight:bold;

}

.input-group input{

    width:100%;

    padding:12px;

    border:1px solid #ccc;

    border-radius:8px;

    outline:none;

    font-size:15px;

    transition:.3s;

}

.input-group input:focus{

    border-color:#1e88e5;

    box-shadow:0 0 8px rgba(30,136,229,.3);

}

button{

    width:100%;

    padding:13px;

    background:#1e88e5;

    color:white;

    border:none;

    border-radius:8px;

    font-size:17px;

    cursor:pointer;

    transition:.3s;

}

button:hover{

    background:#1565c0;

}

.message{

    margin-bottom:20px;

    text-align:center;

    color:red;

    font-weight:bold;

}

.success{

    color:green;

}

.footer{

    margin-top:20px;

    text-align:center;

    color:#666;

    font-size:14px;

}

</style>

</head>

<body>

<div class="container">

    <div class="left">

        <div class="icon">📚</div>

        <h1>Library Management</h1>

        <p>

            Manage Books, Members,<br>

            Issue and Return Books Easily.<br><br>

            Welcome Back Admin!

        </p>

    </div>

    <div class="right">

        <div class="form-box">

            <h2>Login</h2>

            <%
            if("invalid".equals(status)){
            %>

            <div class="message">
                Invalid Email or Password
            </div>

            <%
            }

            if("logout".equals(status)){
            %>

            <div class="message success">
                Logged Out Successfully
            </div>

            <%
            }

            if("updated".equals(status)){
            %>

            <div class="message success">
                Profile Updated Successfully
            </div>

            <%
            }
            %>

            <form action="LoginServlet" method="post">

                <div class="input-group">

                    <label>Email</label>

                    <input type="email"
                           name="email"
                           placeholder="Enter Email"
                           required>

                </div>

                <div class="input-group">

                    <label>Password</label>

                    <input type="password"
                           name="password"
                           placeholder="Enter Password"
                           required>

                </div>

                <button type="submit">
                    Login
                </button>

            </form>

            <div class="footer">

                Library Management System © 2026

            </div>

        </div>

    </div>

</div>

</body>

</html>