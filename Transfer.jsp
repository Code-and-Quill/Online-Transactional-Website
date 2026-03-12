<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="mybeans.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Transfer Result</title>
</head>
<body>
<h2>Transfer Result</h2>
<hr>

<%
String fromacc,toacc;
double amt;
String det;

fromacc=request.getParameter("fromacc");
toacc=request.getParameter("toacc");
amt=Double.parseDouble(request.getParameter("amt"));
det=request.getParameter("det");

Transfer mt=new Transfer();
mt.setFromacc(fromacc);
mt.setToacc(toacc);
mt.setAmt(amt);
mt.setDet(det);
%>

Funds Transfer Status : <%=mt.getStatus()%>
<br><br>
<a href="index.jsp">Home</a>


</body>
</html>