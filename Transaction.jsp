<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
    <%@ page import="mybeans.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Transaction</title>
<link rel="stylesheet" href="bootstrap.min.css">
</head>
<body>
<div class="container">
<br>
<h2>Transactions List</h2>
<hr>
<%
String username=session.getAttribute("username").toString();

Connection con;
PreparedStatement pst;
ResultSet rs;
Class.forName("com.mysql.cj.jdbc.Driver");
con=DriverManager.getConnection("jdbc:mysql://localhost:3306/Flashpay?user=root&password=Tanishq123");
pst=con.prepareStatement("select * from Transferlog where From_Acc=? or  To_Acc=?");
pst.setString(1,username);
pst.setString(2,username);
rs=pst.executeQuery();

if(rs.next())
{
	%>
		<table class="table table-bordered table-hover">
		<tr style="background:azure">
		<th>Transaction Number
		<th>From Account
		<th>To Account
		<th>Amount
		<th>Detail
		<th>Date
		</tr>
		<tr>
		<td><%=rs.getString("Transaction_No") %>
		<td><%=rs.getString("From_Acc") %>
		<td><%=rs.getString("To_Acc") %>
		<td><%=rs.getDouble("Amount") %>
		<td><%=rs.getString("Details") %>
		<td><%=rs.getString("Transaction_Date") %>
		</tr>
		</table>
	<%
}
%>
</div>
</body>
</html>