<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>Add Team</title>
<link rel="stylesheet" type="text/css"
    href="<%=request.getContextPath()%>/css/style.css" />
</head>
<body>
    <div>
        <!-- Formulaire d'ajout d'équipe -->
        <form action="/teams/add" method="post">
            <table>
                <tr>
                    <td>Name:</td>
                    <td><input type="text" name="name" /></td>
                </tr>
                <tr>
                    <td>Budget:</td>
                    <td><input type="text" name="budget" /></td>
                </tr>
                <tr>
                    <td colspan="2">
                        <input type="submit" name="action" value="Save Team" />
                    </td>
                </tr>
            </table>
        </form>

        <!-- Bouton pour retourner à la recherche -->
        <div style="margin-top: 20px;">
            <a href="/teams/search">
                <button type="button">Back to Search</button>
            </a>
        </div>
    </div>
</body>
</html>