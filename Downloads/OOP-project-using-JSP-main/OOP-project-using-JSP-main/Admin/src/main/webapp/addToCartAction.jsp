<%@page import="project.ConnectionProvider"%>
<%@page import="java.sql.*"%>

<%
String email = session.getAttribute("email").toString();
String product_id = request.getParameter("id");
int quantity = 1;
int product_price = 0;
int product_total = 0;
int cart_total = 0;
int z = 0;

try {
    Connection con = ConnectionProvider.getCon();
    Statement st = con.createStatement();

    // Fetch details from the database
    ResultSet rs = st.executeQuery("SELECT * FROM product WHERE id='" + product_id + "'");
    while (rs.next()) {
        product_price = rs.getInt(4);
        product_total = product_price;
    }
   
    ResultSet rs1 = st.executeQuery("SELECT * FROM cart WHERE product_id='" + product_id + "' AND email='" + email + "' AND address IS NULL");
    while (rs1.next()) {
        cart_total = rs1.getInt(5);
        cart_total += product_total;
        quantity = rs1.getInt(3);
        quantity++;
        z = 1;
    }

    if (z == 1) {
        st.executeUpdate("UPDATE cart SET total=" + cart_total + ", quantity=" + quantity + " WHERE product_id='" + product_id + "' AND email='" + email + "' AND address IS NULL");
        response.sendRedirect("home.jsp?msg=exist");
    }
    if(z==0)
    {
        // Insert new product into the cart
        PreparedStatement ps = con.prepareStatement("INSERT INTO cart(email, product_id, quantity, price, total) VALUES (?, ?, ?, ?, ?)");
        ps.setString(1, email);
        ps.setString(2, product_id);
        ps.setInt(3, quantity);
        ps.setInt(4, product_price);
        ps.setInt(5, product_total);
        ps.executeUpdate();
        ps.close();
        response.sendRedirect("home.jsp?msg=added");
    }

} catch (Exception e) {
    System.out.println(e);
    response.sendRedirect("home.jsp?msg=invalid");
}
%>
