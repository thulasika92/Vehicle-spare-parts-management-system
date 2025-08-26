<%@page import="project.ConnectionProvider" %>
<%@page import="java.sql.*" %>
<%
try {
    // Retrieve the "id" parameter from the request
    String id = request.getParameter("id");
    
    // Establish a database connection
    Connection con = ConnectionProvider.getCon();
    PreparedStatement ps = con.prepareStatement("DELETE FROM product WHERE id = ?");
    ps.setString(1, id);
    
    // Execute the delete statement
    int rowsAffected = ps.executeUpdate();
    
    if (rowsAffected > 0) {
        // Redirect to a success page or display a success message
        response.sendRedirect("allProductEditProduct.jsp?msg=Product deleted successfully");
    } else {
        // Redirect to an error page or display an error message
        response.sendRedirect("allProductEditProduct.jsp?msg=Failed to delete product");
    }
} catch(Exception e) {
    // Print the exception if there is an error
    e.printStackTrace();
    // Redirect to an error page or display an error message
    response.sendRedirect("allProductEditProduct.jsp?msg=An error occurred while deleting product");
}
%>
