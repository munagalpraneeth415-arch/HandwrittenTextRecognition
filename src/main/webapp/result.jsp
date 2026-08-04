<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
String text = (String) request.getAttribute("text");

if(text == null){
    text = "";
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>OCR Result</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    background:linear-gradient(135deg,#0d6efd,#6610f2);
    min-height:100vh;
}

.result-card{
    margin-top:50px;
    border:none;
    border-radius:20px;
}

textarea{
    resize:none;
    height:350px;
    font-size:17px;
}

</style>

</head>

<body>

<div class="container">

<div class="row justify-content-center">

<div class="col-lg-8">

<div class="card shadow-lg result-card">

<div class="card-body p-5">

<h2 class="text-center text-primary">

OCR Recognition Result

</h2>

<p class="text-center text-muted">

Extracted text from your handwritten image

</p>

<hr>

<textarea
id="ocrText"
class="form-control"
readonly><%= text %></textarea>

<div class="row mt-4">

<div class="col-md-3 d-grid mb-2">

<button
class="btn btn-success"
onclick="copyText()">

📋 Copy

</button>

</div>

<div class="col-md-3 d-grid mb-2">

<a
class="btn btn-primary"
href="<%=request.getContextPath()%>/download?text=<%=java.net.URLEncoder.encode(text,"UTF-8")%>">

📥 Download

</a>

</div>

<div class="col-md-3 d-grid mb-2">

<a
href="upload.jsp"
class="btn btn-warning">

📤 Upload Again

</a>

</div>

<div class="col-md-3 d-grid mb-2">

<a
href="dashboard.jsp"
class="btn btn-secondary">

🏠 Dashboard

</a>

</div>

</div>

</div>

</div>

</div>

</div>

</div>

<script>

function copyText(){

var copy=document.getElementById("ocrText");

copy.select();

copy.setSelectionRange(0,99999);

navigator.clipboard.writeText(copy.value);

alert("Text copied successfully!");

}

</script>

</body>
</html>