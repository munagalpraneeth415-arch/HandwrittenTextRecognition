<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    background:linear-gradient(135deg,#198754,#0d6efd);
    height:100vh;
}

.card{
    border:none;
    border-radius:20px;
}

</style>

</head>
<body>

<div class="container h-100">

<div class="row h-100 justify-content-center align-items-center">

<div class="col-md-6">

<div class="card shadow-lg">

<div class="card-body p-5">

<h2 class="text-center text-success mb-4">
Create Account
</h2>

<%
String message = (String)request.getAttribute("message");
if(message != null){
%>

<div class="alert alert-danger text-center">
<%=message %>
</div>

<%
}
%>

<form action="register" method="post">

<div class="mb-3">

<label class="form-label">Full Name</label>

<input
type="text"
class="form-control"
name="name"
placeholder="Enter your name"
required>

</div>

<div class="mb-3">

<label class="form-label">Email Address</label>

<input
type="email"
class="form-control"
name="email"
placeholder="Enter your email"
required>

</div>

<div class="mb-3">

<label class="form-label">Password</label>

<input
type="password"
class="form-control"
name="password"
placeholder="Create password"
required>

</div>

<div class="d-grid">

<button
type="submit"
class="btn btn-success btn-lg">

Register

</button>

</div>

</form>

<hr>

<div class="text-center">

Already have an account?

<a href="login.jsp">

Login Here

</a>

</div>

<br>

<div class="text-center">

<a href="index.jsp"
class="btn btn-outline-secondary">

Home

</a>

</div>

</div>

</div>

</div>

</div>

</div>

</body>
</html>