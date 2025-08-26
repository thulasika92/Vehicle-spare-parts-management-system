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
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
<style>
    body {
        background-color: #f5f5f5; /* Cool Gray background */
        font-family: Arial, sans-serif;
        color: #555555; /* Slightly lighter gray text */
    }

    header {
        text-align: center;
        background-color: #7a5d7c80; /* Dark gray header background */
        box-shadow: 0 4px 6px #cccccc; /* Soft light gray shadow */
        height: 150px; /* Increase the height to your desired size */
        padding: 20px;
    }

    .navbar {
        background-color: #2a4d69;
        height: 60px; /* Adjust the height */
        max-width: 100%;
        padding: 0 20px; 
        display: flex;
        justify-content: space-between; /* Align items at the ends */
        align-items: center;
    }

    .navbar-brand {
        color: blue;
        font-size: 36px; /* Adjust the font size */
    }

    .navbar-nav .nav-link {
        color: black;
        text-align: left;
    }
    .navbar-nav li a {
        color: black;
        font-size: 18px; /* Adjust the font size for menu items */
    }
    .container {
        background-color: #797c87; /* Light gray background for container */
        margin-top: 20px;
        padding: 30px;
    }

    .card {
        border: 2px solid #ccc;
        border-radius: 15px;
        box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.3);
    }

    .card-body {
        background-color: #d6c8c8; /* Light gray background for card body */
        padding: 20px;
    }

    h2 {
        text-align: center;
    }

    .form-group {
        margin: 10px 0;
    }

    label {
        font-weight: bold;
    }

    input[type="text"] {
        width: 100%;
        padding: 10px;
        border: 2px solid #999; /* Adjust border thickness and color */
        border-radius: 5px;
    }

    button {
        background-color: #ff6347;
        color: #fff;
        border: none;
        border-radius: 5px;
        padding: 10px 20px;
        font-size: 18px;
        cursor: pointer;
    }

    button:hover {
        background-color: #cc413a; /* Slightly darker shade of red */
    }

    html, body {
        height: 100%;
    }

    footer {
        position: fixed;
        left: 0;
        bottom: 0;
        width: 100%;
        background-color: #d6c8c8;
        box-shadow: 0 -4px 6px #cccccc;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 60px;
    }

    .list-inline {
        list-style: none;
        padding: 0;
        margin: 0;
    }

    .list-inline li {
        display: inline;
        margin: 0 10px;
    }

    .list-inline a {
        text-decoration: none;
        color: #fff;
        font-size: 24px; /* Adjust the icon size */
    }

    .list-inline a:hover {
        color: #007BFF;
    }

    p {
        color: white;
        font-size: 16px;
    }
</style>

<script>
    function validateEmail() {
        var emailInput = document.getElementsByName('Email')[0].value;
        var regex = /^[A-Za-z0-9._%+-]+@gmail\.com$/; // Regular expression to match Gmail addresses
        if (!regex.test(emailInput)) {
            alert("Email must end with @gmail.com");
            return false; // Prevent form submission
        }
        return true; // Allow form submission
    }
</script>
</head>
<body>

<header>
    <nav class="navbar navbar-expand-md navbar-dark">
        <div>
            <a href="https://www.javaguides.net" class="navbar-brand">Help desk</a>
        </div>
        <ul class="navbar-nav">
            <li><a href="<%=request.getContextPath()%>/list" class="nav-link">List</a></li>
        </ul>
    </nav>
</header>

<div class="container col-md-6">
    <div class="card">
        <div class="card-body">
            <c:if test="${user != null}">
                <form action="update" method="post">
            </c:if>
            <c:if test="${user == null}">
                <form action="<%=request.getContextPath()%>/insert" method="POST" onsubmit="return validateEmail();">
            </c:if>

            <h2>
                <c:if test="${user != null}">Edit Ticket Detail</c:if>
                <c:if test="${user == null}">Send new message</c:if>
            </h2>

            <c:if test="${user != null}">
                <input type="hidden" name="ID" value="<c:out value='${user.ID}' />" />
            </c:if>
            
            <fieldset class="form-group">
                <label>Name</label>
                <input type="text" value="<c:out value='${user.name}' />" class="form-control" name="Name" pattern="[A-Za-z ]+" title="Please enter alphabets only" required>
            </fieldset>

            <fieldset class="form-group">
                <label>Email</label>
                <input type="text" value="<c:out value='${user.email}' />" class="form-control" name="Email" placeholder="ffqzr@gmail.com" required>
            </fieldset>

            <fieldset class="form-group">
                <label>Telephone Number</label>
                <input type="text" value="<c:out value='${user.subject}' />" class="form-control" name="Subject" pattern="[0-9]+" title="Please enter numbers only" required>
            </fieldset>

            <fieldset class="form-group">
                <label>Message</label>
                <input type="text" value="<c:out value='${user.message}' />" class="form-control" name="Message" required>
            </fieldset>

            <button type="submit" class="btn btn-success">Save</button>
            </form>
        </div>
    </div>
</div>

<footer>
    <div class="container text-center">
        <ul class="list-inline">
            <li class="list-inline-item">
                <a href="https://www.facebook.com"><i class="fab fa-facebook"></i></a>
            </li>
            <li class="list-inline-item">
                <a href="https://twitter.com"><i class="fab fa-twitter"></i></a>
            </li>
            <li class="list-inline-item">
                <a href="https://www.linkedin.com"><i class="fab fa-linkedin"></i></a>
            </li>
        </ul>
    </div>
</footer>

</body>
</html>
