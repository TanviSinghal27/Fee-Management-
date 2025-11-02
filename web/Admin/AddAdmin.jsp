<%@include file="B1.jsp"%>
<html>
    <h1>Register Administrator</h1>
    <form method="post" action="AddAdmin1.jsp">
        <p>Name<input type="text" id="t1" name="ad_name" placeholder="Enter your name here"/></p>
        <p>Address<input type="text" id="t2" name="address" placeholder="Enter your address here"/></p>
        <p>Contact<input type="text" id="t3" name="contact" placeholder="Enter your contact here"/></p>
        <p>Email<input type="text" id="t4" name="email" placeholder="Enter your email here"/></p>
        <p>Password<input type="text" id="t5" name="pass" placeholder="Enter your password here"/></p>
        <p><button type="submit" id="btn1">Register</button></p>
        <p><a href="AdminHome.jsp">Back</p>
    </form>
</html>
<%@include file="B2.jsp"%>
