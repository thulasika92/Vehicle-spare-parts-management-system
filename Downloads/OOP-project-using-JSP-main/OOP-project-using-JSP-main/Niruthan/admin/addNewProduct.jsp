<%@ page import="project.ConnectionProvider" %>
<%@ page import="java.sql.*" %>
<%@ include file="adminHeader.jsp" %>
<%@ include file="../footer.jsp" %>

<html>
<head>
    <link rel="stylesheet" href="../css/addNewProduct-style.css">
    <title>Add New Product</title>
</head>
<body>

<%

String msg = request.getParameter("msg");


if ("done".equals(msg)) {
%>
    <h3 class="alert">Product Added Successfully!</h3>
<%
}


if ("wrong".equals(msg)) {
%>
    <h3 class="alert">Something went wrong! Try Again!</h3>
<%
}


int id = 1;
try {
    // Attempt to retrieve the maximum product ID from the database
    Connection con = ConnectionProvider.getCon();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT MAX(id) FROM product"); 
    if (rs.next()) {
        
        id = rs.getInt(1) + 1;
    }
} catch(Exception e) {
    
    e.printStackTrace();
}
%>

<form action="addNewProductAction.jsp" method="post" onsubmit="return validateForm()">
    <h3 style="color: yellow;">Product ID: <%= id %></h3>
    <input type="hidden" name="id" value="<%= id %>">
    
    <div class="left-div">
        <h3>Enter Name</h3>
        <input id="name" class="input-style" type="text" name="name" placeholder="Enter Name" required>
        <span id="nameError" style="color: red;"></span>
        <hr>
    </div>
    
    <div class="right-div">
        <h3>Enter Category</h3>
        <input id="category" class="input-style" type="text" name="category" placeholder="Enter Category" required>
        <span id="categoryError" style="color: red;"></span>
        <hr>
    </div>
    
    <div class="left-div">
        <h3>Enter Price</h3>
        <input id="price" class="input-style" type="number" name="price" placeholder="Enter Price" required>
        <span id="priceError" style="color: red;"></span>
        <hr>
    </div>
    
    <div class="right-div">
        <h3>Active</h3>
        <select class="input-style" name="active">
            <option value="Yes">Yes</option>
            <option value="No">No</option>
        </select>
        <hr>
    </div>
    
    <button class="button">Save <i class='far fa-arrow-alt-circle-right'></i></button>
</form>

<script>
    function validateForm() {
        var name = document.getElementById("name").value;
        var category = document.getElementById("category").value;
        var price = document.getElementById("price").value;
        var namePattern = /^[a-zA-Z\s]+$/;
        var pricePattern = /^\d+$/;

        if (!namePattern.test(name)) {
            document.getElementById("nameError").innerHTML = "Please enter only alphabets and spaces for the name.";
            return false;
        } else {
            document.getElementById("nameError").innerHTML = "";
        }

        if (!namePattern.test(category)) {
            document.getElementById("categoryError").innerHTML = "Please enter only alphabets and spaces for the category.";
            return false;
        } else {
            document.getElementById("categoryError").innerHTML = "";
        }

        if (!pricePattern.test(price)) {
            document.getElementById("priceError").innerHTML = "Please enter only numbers for the price.";
            return false;
        } else {
            document.getElementById("priceError").innerHTML = "";
        }

        return true;
    }
</script>


</body>
</html>
