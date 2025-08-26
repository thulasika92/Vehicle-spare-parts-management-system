<%@page import="project.ConnectionProvider" %>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Delete Product</title>
    <link rel="stylesheet" href="../css/deleteProductStyle.css">
</head>
<body>
<%
    // Retrieve the "id" parameter from the request
    String id = request.getParameter("id");
%>

<h2>Delete Product</h2>
<p>Are you sure you want to delete this product?</p>
<form action="deleteProductAction.jsp" method="post">
    <input type="hidden" name="id" value="<%= id %>">
    <button type="submit">Confirm Delete</button>
    <a href="allProductEditProduct.jsp">Cancel</a>
</form>

</body>
</html>
