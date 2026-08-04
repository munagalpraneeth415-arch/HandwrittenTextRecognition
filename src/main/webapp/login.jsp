<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    background:linear-gradient(135deg,#0d6efd,#6f42c1);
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

<div class="col-md-5">

<div class="card shadow-lg">

<div class="card-body p-5">

<h2 class="text-center text-primary mb-4">
Login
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

<form action="login" method="post">

<div class="mb-3">

<label class="form-label">Email</label>

<input type="email"
class="form-control"
name="email"
placeholder="Enter Email"
required>

</div>

<div class="mb-3">

<label class="form-label">Password</label>

<input type="password"
class="form-control"
name="password"
placeholder="Enter Password"
required>

</div>

<div class="d-grid">

<button type="submit"
class="btn btn-primary btn-lg">

Login

</button>

</div>

</form>

<hr>

<div class="text-center">

Don't have an account?

<a href="register.jsp">
Register Here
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