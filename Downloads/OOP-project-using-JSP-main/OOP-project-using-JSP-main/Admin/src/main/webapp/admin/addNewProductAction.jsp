<%@page import="project.ConnectionProvider"%>
<%@page import="java.sql.*"%>

<%
// Retrieve parameter values from the request
String id = request.getParameter("id");
String name = request.getParameter("name");
String category = request.getParameter("category");
String price = request.getParameter("price");
String active = request.getParameter("active");

try {
    // Get a connection from the ConnectionProvider
    Connection con = ConnectionProvider.getCon();
    
    // Prepare the SQL statement for insertion
    PreparedStatement ps = con.prepareStatement("INSERT INTO product VALUES (?, ?, ?, ?, ?)");
    
    // Set parameter values in the prepared statement
    ps.setString(1, id);
    ps.setString(2, name);
    ps.setString(3, category);
    ps.setString(4, price);
    ps.setString(5, active);
    
    // Execute the SQL statement
    ps.executeUpdate();
    
    // Redirect to addNewProduct.jsp with success message
    response.sendRedirect("addNewProduct.jsp?msg=done");
} catch (Exception e) {
    // If an exception occurs, redirect to addNewProduct.jsp with error message
    response.sendRedirect("addNewProduct.jsp?msg=wrong");
}
%>
