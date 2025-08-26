<%--<%@page errorPage="error.jsp"%> --%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="../css/home-style.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<script src='https://kit.fontawesome.com/a076d05399.js'></script>
</head>
    <!--Header-->
    <br>
    <div class="topnav sticky">
    <%String email=session.getAttribute("email").toString();%>
   
            <center><h2>Staff management system</h2></center>
            <a href="addNewProduct.jsp">Add New Employee<i class='fas fa-plus-square'></i></a>
            <a href="allProductEditProduct.jsp">Edit employee details<i class='fab fa-elementor'></i></a>
            <a href="">Messages Received <i class='fas fa-comment-alt'></i></a>
            <a href="../logout.jsp">Logout <i class='fas fa-share-square'></i></a>
          </div>
           <br>
           <!--table-->
