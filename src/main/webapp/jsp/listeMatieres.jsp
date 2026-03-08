<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Matières et Notes</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 20px;
        }

        h2 {
            text-align: center;
            color: #D57800;
        }

        table {
            width: 80%;
            margin: 20px auto;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }

        th {
            background-color: #D57800;
            color: #fff;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        a {
            display: inline-block;
            text-decoration: none;
            background-color: #D57800;
            color: white;
            padding: 8px 15px;
            border-radius: 4px;
            margin: 20px auto;
        }

        a:hover {
            background-color: #b45c00;
        }
    </style>
</head>
<body>
<h2>Matières et notes de l'étudiant : ${etudiantId}</h2>

<p style="text-align:center; font-weight:bold; font-size:1.2em;">
    Moyenne des notes : ${moyenne}
</p>


<table>
    <tr>
        <th>Code</th>
        <th>Note</th>
        <th>Mention</th>
    </tr>
    <c:forEach var="n" items="${notes}">
        <tr>
            <td>${n.codeMatiere}</td>
            <td>${n.note}</td>
            <td>${n.mention}</td>
        </tr>
    </c:forEach>
</table>

<div style="text-align:center;">
    <a href="etudiants">Retour à la liste des étudiants</a>
</div>

</body>
</html>
