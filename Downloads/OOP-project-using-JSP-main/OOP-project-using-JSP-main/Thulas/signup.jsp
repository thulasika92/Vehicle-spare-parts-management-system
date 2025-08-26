<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="css/signup-style.css">
    <title>Signup</title>
</head>
<body>

<div id='container'>

    <div class='signup'>
    <form action="signupAction.jsp" method="post" onsubmit="return validateForm()">
        <input id="name" type="text" name="name" placeholder="Enter Name" required>
        <input id="email" type="email" name="email" placeholder="Enter Email" required>
        <input id="mobileNumber" type="text" name="mobileNumber" placeholder="Enter Mobile Number" required>
        <select name="securityQuestion" required>
            <option value="What was your first car?">What was your first car?</option>
            <option value="What is the name of your first pet?">What is the name of your first pet?</option>
            <option value="What elementary school did you attend?">What elementary school did you attend?</option>
            <option value="What is the name of the town where you were born?">What is the name of the town where you were born?</option>
        </select>
        <input type="text" name="answer" placeholder="Enter Answer" required>
        <input type="password" name="password" placeholder="Enter Password" required>
        <input type="submit" value="signup">
    </form>

    <h2><a href="login.jsp">Login</a></h2>
</div>

<script>
    function validateForm() {
        var name = document.getElementById("name").value;
        var mobileNumber = document.getElementById("mobileNumber").value;
        var namePattern = /^[a-zA-Z\s]+$/;
        var mobileNumberPattern = /^\d+$/;

        if (!namePattern.test(name)) {
            alert("Please enter only alphabets and spaces for the name.");
            return false;
        }

        if (!mobileNumberPattern.test(mobileNumber)) {
            alert("Please enter only numbers for the mobile number.");
            return false;
        }

        return true;
    }
</script>

    
    <div class='whysign'>
        <%
            String msg = request.getParameter("msg");
            if ("valid".equals(msg)) {
        %>
            <h1>Successfully Registered !</h1>
        <% } %>

        <%
            if ("invalid".equals(msg)) {
        %>
            <h1>Something went wrong</h1>
        <% } %>

        <h1>Niruthan</h1>
        <h2>Vehicle Spare part management</h2>
        <p>To sell or to buy all the vehicle spare parts</p>
    </div>

</div>

</body>
</html>
