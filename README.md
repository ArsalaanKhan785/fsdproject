# Library Management System

A beginner-friendly web application for managing a library's book records.

## Features

- Add a book
- View all books
- Edit book details
- Delete a book

Each book has a title, author, category, and number of copies.

## Technologies

- Java 21
- Spring Boot and Spring MVC
- Java Servlet
- JSP
- Spring Data JPA
- MySQL
- Maven

## Requirements

- JDK 21
- MySQL Server
- IntelliJ IDEA

## Database setup

Create the database in MySQL:

```sql
CREATE DATABASE library_db;
```

Then edit `src/main/resources/application.properties` with your local MySQL username and password. Do not upload your real database password to GitHub.

This project uses port `8081` because port `8080` is already in use. The application creates the book table automatically when it starts.

## Run the project

1. Open the project in IntelliJ IDEA.
2. Wait for Maven to load the dependencies.
3. Make sure MySQL is running and `library_db` exists.
4. Run `LibraryManagementApplication.java`.
5. Open [http://localhost:8081/books](http://localhost:8081/books) in a browser.

Click **Add a book** to create a record.

## Project structure

```text
src/main/java/org/example       Java application, Servlet, and JPA classes
src/main/resources               Application configuration
src/main/webapp/WEB-INF/jsp      JSP pages
pom.xml                          Maven dependencies
```
