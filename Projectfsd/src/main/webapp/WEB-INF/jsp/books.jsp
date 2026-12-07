<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Library Management</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 1000px;
            margin: 40px auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #cccccc;
            padding: 10px;
            text-align: left;
        }

        th {
            background: #eeeeee;
        }
    </style>
</head>
<body>

<h1>Library Management System</h1>

<p>
    <a href="${pageContext.request.contextPath}/books/new">Add a book</a>
</p>

<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Author</th>
        <th>Category</th>
        <th>Copies</th>
        <th>Actions</th>
    </tr>
    </thead>

    <tbody>
    <c:forEach var="book" items="${books}">
        <tr>
            <td>${book.id}</td>
            <td><c:out value="${book.title}"/></td>
            <td><c:out value="${book.author}"/></td>
            <td><c:out value="${book.category}"/></td>
            <td>${book.copies}</td>
            <td>
                <a href="${pageContext.request.contextPath}/books/edit/${book.id}">
                    Edit
                </a>

                <a href="${pageContext.request.contextPath}/books/delete/${book.id}"
                   onclick="return confirm('Delete this book?')">
                    Delete
                </a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

</body>
</html>