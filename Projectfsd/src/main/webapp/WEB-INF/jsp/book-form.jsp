<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Details</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 40px auto;
        }

        label {
            display: block;
            margin-top: 15px;
        }

        input {
            box-sizing: border-box;
            width: 100%;
            padding: 9px;
            margin-top: 5px;
        }

        button {
            margin-top: 20px;
            padding: 10px 16px;
        }
    </style>
</head>
<body>

<h1>Add or Edit Book</h1>

<form action="${pageContext.request.contextPath}/books/save" method="post">

    <input type="hidden" name="id" value="${book.id}">

    <label for="title">Title</label>
    <input id="title" name="title"
           value="<c:out value='${book.title}'/>" required>

    <label for="author">Author</label>
    <input id="author" name="author"
           value="<c:out value='${book.author}'/>" required>

    <label for="category">Category</label>
    <input id="category" name="category"
           value="<c:out value='${book.category}'/>" required>

    <label for="copies">Number of copies</label>
    <input id="copies" name="copies" type="number" min="0"
           value="${book.copies}" required>

    <button type="submit">Save book</button>
</form>

<p>
    <a href="${pageContext.request.contextPath}/books">
        Back to book list
    </a>
</p>

</body>
</html>