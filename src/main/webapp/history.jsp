<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.handwritten.dao.RecognitionDAO"%>
<%@ page import="com.handwritten.model.Recognition"%>

<%
String email = (String) session.getAttribute("userEmail");

if(email == null){
    response.sendRedirect("login.jsp");
    return;
}

RecognitionDAO dao = new RecognitionDAO();
List<Recognition> historyList = dao.getHistory(email);
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>OCR History</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    background:linear-gradient(135deg,#0d6efd,#6610f2);
    min-height:100vh;
}

.card{
    border:none;
    border-radius:20px;
}

.table td{
    vertical-align:middle;
}

pre{
    margin:0;
    white-space:pre-wrap;
    word-wrap:break-word;
}

.search-box{
    max-width:350px;
}

</style>

</head>

<body>

<div class="container py-5">

<div class="card shadow-lg">

<div class="card-body">

<h2 class="text-center text-primary mb-4">

OCR History

</h2>

<div class="row mb-3">

<div class="col-md-6">

<input
type="text"
id="searchInput"
class="form-control search-box"
placeholder="Search by Image Name..."
onkeyup="searchTable()">

</div>

<div class="col-md-6 text-end">

<a href="dashboard.jsp" class="btn btn-success">

🏠 Dashboard

</a>

</div>

</div>

<div class="table-responsive">

<table class="table table-bordered table-hover text-center" id="historyTable">

<thead class="table-primary">

<tr>

<th>ID</th>
<th>Image Name</th>
<th>Extracted Text</th>
<th>Upload Date</th>
<th>Action</th>

</tr>

</thead>

<tbody>

<%
if(historyList.isEmpty()){
%>

<tr>

<td colspan="5">

No OCR history found.

</td>

</tr>

<%
}else{

for(Recognition r : historyList){
%>

<tr>

<td><%=r.getId()%></td>

<td><%=r.getImageName()%></td>

<td>

<pre><%=r.getExtractedText()%></pre>

</td>

<td><%=r.getUploadDate()%></td>

<td>

<a
href="deleteHistory?id=<%=r.getId()%>"
class="btn btn-danger btn-sm"
onclick="return confirm('Are you sure you want to delete this record?')">

Delete

</a>

</td>

</tr>

<%
}
}
%>

</tbody>

</table>

</div>

</div>

</div>

</div>

<script>

function searchTable(){

let input=document.getElementById("searchInput").value.toUpperCase();

let table=document.getElementById("historyTable");

let tr=table.getElementsByTagName("tr");

for(let i=1;i<tr.length;i++){

let td=tr[i].getElementsByTagName("td")[1];

if(td){

let txt=td.textContent || td.innerText;

if(txt.toUpperCase().indexOf(input)>-1){

tr[i].style.display="";

}
else{

tr[i].style.display="none";

}

}

}

}

</script>

</body>
</html>