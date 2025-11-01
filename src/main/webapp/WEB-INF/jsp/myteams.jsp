<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>Teams Management</title>
<link rel="stylesheet" type="text/css"
	href="<%=request.getContextPath()%>/css/style.css" />
</head>
<body>
	<div>
		<div style="margin-bottom: 20px;">
			<a href="/teams/add">
				<button type="button">Add Team</button>
			</a>
		</div>
		<form action="/teams/search" method="post">
			<table>
				<tr>
					<td>Mot Clé:</td>
					<td><input type="text" name="motCle" value="${motC}" /></td>
					<td><input type="submit" name="action" value="search" /></td>
				</tr>
			</table>
		</form>

		<!-- Tableau des équipes (EXISTANT) -->
		<table class="tabteams">
			<tr>
				<th>REF</th>
				<th>Name</th>
				<th>Budget</th>
			</tr>
			<c:forEach items="${teams}" var="t">
				<tr>
					<td>${t.idTeam}</td>
					<td>${t.name}</td>
					<td>${t.budget}</td>
					<td><a onclick="return confirm('Please Confirm')"
						href="/teams/delete?ref=${t.idTeam}&mc=${motC}"> Delete </a></td>
					<td><a
						href="/teams/edit?ref=${t.idTeam}&name=${t.name}&budget=${t.budget}&edit=0&mc=${motC}">Edit</a>
					</td>
				</tr>
			</c:forEach>
		</table>
	</div>
</body>
</html>