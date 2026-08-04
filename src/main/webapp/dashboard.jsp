<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
String userName = (String) session.getAttribute("userName");
String userEmail = (String) session.getAttribute("userEmail");

if(userEmail == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    background:linear-gradient(135deg,#0d6efd,#6f42c1);
    min-height:100vh;
}

.card{
    border:none;
    border-radius:20px;
    transition:0.3s;
}

.card:hover{
    transform:translateY(-5px);
}

.action-btn{
    width:100%;
    font-size:18px;
    padding:12px;
}

</style>

</head>
<body>

<div class="container py-5">

<div class="row justify-content-center">

<div class="col-lg-8">

<div class="card shadow-lg">

<div class="card-body p-5">

<h2 class="text-center text-primary">
Welcome, <%= userName %> 👋
</h2>

<p class="text-center text-muted">
Handwritten Text Recognition System
</p>

<hr>

<div class="row g-4 mt-3">

<div class="col-md-4">

<div class="card shadow-sm text-center p-3">

<h4>📤</h4>

<h5>Upload</h5>

<p>Upload handwritten image for OCR.</p>

<a href="upload.jsp"
class="btn btn-primary action-btn">

Upload Image

</a>

</div>

</div>

<div class="col-md-4">

<div class="card shadow-sm text-center p-3">

<h4>📜</h4>

<h5>History</h5>

<p>View all extracted OCR history.</p>

<a href="history.jsp"
class="btn btn-success action-btn">

View History

</a>

</div>

</div>

<div class="col-md-4">

<div class="card shadow-sm text-center p-3">

<h4>🚪</h4>

<h5>Logout</h5>

<p>Logout from your account safely.</p>

<a href="logout"
class="btn btn-danger action-btn">

Logout

</a>

</div>

</div>

</div>

<hr class="mt-5">

<div class="text-center">

<p class="text-secondary">

Logged in as

<strong><%= userEmail %></strong>

</p>

</div>

</div>

</div>

</div>

</div>

</div>

</body>
</html>