<%@page import="com.cjc.app.studentmanagementsystem.model.Student"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

<%Student student=(Student)request.getAttribute("stu") ;%>
<h1>WELCOM TO UPDATE DETAILS PAGE</h1>
<hr><BR><BR>
<div align="center">
<form action="edit" method="post">
<input type="hidden" name="rollno" value="<%=student.getRollno()%>">
<input type="hidden" name="gender" value="<%=student.getGender()%>">
<input type="hidden" name="district" value="<%=student.getDistrict() %>"  >

<table border="1" style="background-color: beige;color: black;">
<tr>
<td>
<label>Fist Name:</label>
</td>
<td>
<input type="text" name="fistName" value="<%=student.getFistName()%>">

</td>




</tr>
<tr>
<td>
<label>Last Name :</label>
</td>
<td>
<input type="text" name="lastName" value="<%=student.getLastName()%>">

</td>




</tr>
<tr>
<td>
<label>Date Of Birth :</label>
</td>
<td>
<input type="date" name="birthDate" value="<%=student.getBirthDate()%>" max="2010-01-01" min="1980-01-01">
</td>
</tr>

<tr>
<td>
<label>Mobile No :</label>
</td>
<td>
<input type="tel" name="mobileNo" value="<%=student.getMobileNo()%>">
</td>
</tr>

<tr>
<td>
<label>Email Id:</label>
</td>
<td>
 <input type="email" name="emailId" value="<%=student.getEmailId() %>"
    pattern="[a-z0-9._%+\-]+@[a-z0-9.\-]+\.[a-z]{2,}$" title="Invalid Email Id">
</td>
</tr>
<tr>
<td>
<label>Password :</label>
</td>
<td>
    <input type="password" name="password" value="<%=student.getPassword() %>"
    pattern="(?=.*\d)(?=.*[a-z])(?=.*[A-Z]).{8,}"
    title="Must contain at least one number and one uppercase and lowercase letter,and at least 8 or more characters">
</td>
</tr>

<tr>
<td>
<label>Address :</label>
</td>
<td>
    <Input name="address" value="<%=student.getAddress() %>"></input>
</td>
</tr>
</table>
<input type="submit" value="UPDATE" style="background-color: blue;color: white;">
</form>
</div>
</body>
</html>