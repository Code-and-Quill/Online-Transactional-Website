<%@page import="com.mysql.cj.x.protobuf.MysqlxNotice.GroupReplicationStateChangedOrBuilder"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Log Out</title>
<link rel="stylesheet" href="bootstrap.min.css" >
</head>
<body>
<div class="container">
<%
session.invalidate();
%>

<hr>
<%response.sendRedirect("index.html"); %>
</div>
</body>
</html>