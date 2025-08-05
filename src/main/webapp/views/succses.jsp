<%@page import="com.cjc.app.studentmanagementsystem.model.Student"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Succes Page</title>
<script type="text/javascript">

function deleteData(){
	alert('Delete Function called');
	document.myForm.action="delete";
	document.myForm.submit();
}
function updateData(){
	alert('update Function called');
	document.myForm.action="update";
	document.myForm.submit();
	
}



</script>
</head>
<body>
<h1>WELCOME TO SUCCESS PAGE</h1>
<%List<Student>student =(List<Student>)request.getAttribute("data"); %>
<form name="myForm">
<table align="center" border="1">
<thead style="width:150px; height: 45px;font-family: sans-serif;">
<tr>
<th>SELECT</th>
<th>STUDENT ROLLNO</th>
<th>FIST NAME</th>
<th>LAST NAME</th>
<th>ADDRESS</th>
<th>GENDER</th>
<th>BIRTH DATE</th>
<th>MOBILE NO</th>
<th>EMAIL ID</th>
<th>PASSWORD</th>
<th>DISTRICT</th>

</tr>
</thead>
<tbody style="color: black">
<% for(Student stu:student){%>
<tr>
<td><input type="radio" name="rollno" value="<%=stu.getRollno()%>"></td>
<td><%=stu.getRollno() %>
<td><%=stu.getFistName() %>
<td><%=stu.getLastName() %>
<td><%=stu.getAddress() %>
<td><%=stu.getGender() %>
<td><%=stu.getBirthDate() %>
<td><%=stu.getMobileNo() %>
<td><%=stu.getEmailId() %>
<td><%=stu.getPassword() %>
<td><%=stu.getDistrict() %>
</tr>
<%} %>
</tbody>

</table>
<div align="center">
<button style="background-color: red;color: white;" onclick="deleteData()">DELETE</button>&nbsp;&nbsp;
<button style="background-color: green;color: white;"onclick="updateData()">UPDATE</button>
</div>


</form>
</body>
</html>