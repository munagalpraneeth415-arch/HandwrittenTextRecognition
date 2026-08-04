<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
String email = (String) session.getAttribute("userEmail");

if(email == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Upload Image</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    background:linear-gradient(135deg,#0d6efd,#6610f2);
    min-height:100vh;
}

.upload-card{
    margin-top:70px;
    border-radius:20px;
    border:none;
}

.upload-box{
    border:3px dashed #0d6efd;
    border-radius:15px;
    padding:40px;
    background:#f8f9fa;
    cursor:pointer;
    transition:.3s;
}

.upload-box:hover{
    background:#e9ecef;
}

#preview{
    max-width:250px;
    margin-top:20px;
    display:none;
    border-radius:10px;
    border:2px solid #ddd;
}

</style>

</head>

<body>

<div class="container">

<div class="row justify-content-center">

<div class="col-lg-6">

<div class="card shadow-lg upload-card">

<div class="card-body p-5">

<h2 class="text-center text-primary mb-3">

📤 Upload Handwritten Image

</h2>

<p class="text-center text-muted">

Select a handwritten image to extract text using OCR.

</p>

<form action="upload" method="post" enctype="multipart/form-data">

<label class="upload-box w-100 text-center">

<h3>📁</h3>

<h5>Choose Image</h5>

<p>Click here to browse your image</p>

<input
type="file"
name="image"
accept="image/*"
required
class="form-control"
onchange="previewImage(event)">

</label>

<div class="text-center">

<img id="preview">

</div>

<div class="d-grid mt-4">

<button class="btn btn-primary btn-lg">

Upload & Extract Text

</button>

</div>

</form>

<div class="text-center mt-4">

<a href="dashboard.jsp"
class="btn btn-success">

⬅ Back to Dashboard

</a>

</div>

</div>

</div>

</div>

</div>

</div>

<script>

function previewImage(event){

const img=document.getElementById("preview");

img.src=URL.createObjectURL(event.target.files[0]);

img.style.display="block";

}

</script>

</body>
</html>