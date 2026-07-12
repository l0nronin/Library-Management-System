<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Confirm Delete</title>
<!-- FontAwesome for the Trash/Warning icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">

<style>
    * { margin:0; padding:0; box-sizing:border-box; font-family:"Segoe UI", sans-serif; }
    body { background:#eef2f7; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
    
    .confirm-card { 
        background: white; 
        padding: 40px; 
        border-radius: 12px; 
        box-shadow: 0 10px 25px rgba(0,0,0,.1); 
        width: 450px; 
        text-align: center; 
    }
    
    .warning-icon { 
        color: #e53935; 
        font-size: 64px; 
        margin-bottom: 20px; 
        animation: pulse 2s infinite;
    }
    
    h2 { color: #333; margin-bottom: 12px; }
    p { color: #666; margin-bottom: 30px; line-height: 1.5; }
    .book-title { font-weight: bold; color: #1e3c72; block; margin-top: 5px; }
    
    .btn-group { display: flex; justify-content: center; gap: 15px; }
    
    .btn { 
        padding: 12px 30px; 
        border: none; 
        border-radius: 8px; 
        font-weight: bold; 
        cursor: pointer; 
        font-size: 16px; 
        text-decoration: none; 
        transition: 0.2s; 
    }
    .btn:hover { transform: translateY(-2px); }
    
    .btn-yes { background: #e53935; color: white; }
    .btn-no { background: #616161; color: white; }
</style>
</head>
<body>

<%
    String bookId = request.getParameter("id");
    String bookTitle = request.getParameter("title");
%>

<div class="confirm-card">
    <div class="warning-icon">
        <i class="fa-solid fa-circle-exclamation"></i>
    </div>
    
    <h2>Are you sure?</h2>
    <p>
        You are about to permanently delete the following book:
        <span class="book-title">"<%= (bookTitle != null) ? bookTitle : "Unknown Title" %>" (ID: <%= bookId %>)</span>
    </p>

    <div class="btn-group">
        <!-- This secure form issues the final POST request to your Servlet -->
        <form action="BookServlet" method="POST">
            <input type="hidden" name="action" value="delete">
            <input type="hidden" name="id" value="<%= bookId %>">
            <button type="submit" class="btn btn-yes">
                <i class="fa-solid fa-trash"></i> Yes, Delete
            </button>
        </form>
        
        <!-- Cancel button simply takes them back to the book list -->
        <a href="BookServlet?action=view" class="btn btn-no">Cancel</a>
    </div>
</div>

</body>
</html>