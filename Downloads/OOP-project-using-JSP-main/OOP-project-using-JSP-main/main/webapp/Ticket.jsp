<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
<title>Help desk</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css"
	integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T"
	crossorigin="anonymous">
	<style>
    body {
        background-color: #f5f5f5;
        font-family: Arial, sans-serif;
    }

    header {
        text-align: center;
    }

    .navbar {
        background-color: #4bb1b1;
    }

    .navbar-brand {
        color: white;
        font-size: 24px;
    }

    .navbar-nav .nav-link {
        color: white;
    }

    .container {
        margin-top: 20px;
    }

    h3 {
        text-align: center;
    }

    .btn-success {
        background-color: #48335a80;
        color: white;
        border: none;
    }

    .btn-success:hover {
        background-color: #c247ff; /* Slightly darker shade of red */
    }

    .table {
        width: 100%;
        border-collapse: collapse;
    }

    th, td {
        border: 1px solid #ccc;
        padding: 8px;
        text-align: left;
    }

    th {
        background-color: #2d134b;
        color: white;
    }

    tr:nth-child(even) {
        background-color: #f2f2f2;
    }

    tr:hover {
        background-color: #ddd;
    }

    a {
        text-decoration: none;
        color: #007BFF;
    }

    a:hover {
        text-decoration: underline;
    }
</style>
	
</head>
<body>

	<header>
		<nav class="navbar navbar-expand-md navbar-dark"
			style="background-color: #391949  ">
			<div>
				<a href="https://www.javaguides.net" class="navbar-brand"> Help desk </a>
			</div>

			<ul class="navbar-nav">
				<li><a href="<%=request.getContextPath()%>/list"
					class="nav-link"></a></li>
			</ul>
		</nav>
	</header>
	<br>

	<div class="row">
		<!-- <div class="alert alert-success" *ngIf='message'>{{message}}</div> -->

		<div class="container">
			<h3 class="text-center">All Users</h3>
			<hr>
			
			<div class="container">
    <div class="d-flex justify-content-between align-items-center">
        <form action="<%=request.getContextPath()%>/search" method="GET" class="form-inline">
            <div class="form-group">
                <input type="text" class="form-control" name="searchKeyword" placeholder="Search by Email or ID">
            </div>
            <button type="submit" class="btn btn-primary">Search</button>
        </form>
        <a href="<%=request.getContextPath()%>/new" class="btn btn-success">Contact us</a>
    </div>
</div>
			<br>
			<table class="table table-bordered">
				<thead>
					<tr>
						<th>ID</th>
						<th>Name</th>
						<th>Email</th>
						<th>Telephone number</th>
						<th>Message</th>
						<th>Actions</th>
					</tr>
				</thead>
				<tbody>
					<!--   for (Todo todo: todos) {  -->
					<c:forEach var="user" items="${listUser}">

						<tr>
							<td><c:out value="${user.ID}" /></td>
							<td><c:out value="${user.name}" /></td>
							<td><c:out value="${user.email}" /></td>
							<td><c:out value="${user.subject}" /></td>
							<td><c:out value="${user.message}" /></td>
							<td><a href="edit?ID=<c:out value='${user.ID}' />">Edit</a>
								&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a
								href="delete?ID=<c:out value='${user.ID}' />">Delete</a></td>
						</tr>
					</c:forEach>
					<!-- } -->
				</tbody>

			</table>
			
		</div>
	</div>
</body>
</html>



