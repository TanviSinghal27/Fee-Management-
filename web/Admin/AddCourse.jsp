<html>

<%@page import="models.Student"%>
<%@include file="B1.jsp"%>

<%
   String id=request.getParameter("H1");
%>
    <h1>Register Course</h1>
    <form method="post" action="AddCourse1.jsp">
        <p>Name:<input type="text" id="t1" name="c_name" placeholder="Enter your name here"/></p>
        <p>Fee:<input type="text" id="t2" name="fee" placeholder="Enter your fee amount here"/></p>
        <p>Join date:<input type="text" id="t3" name="join_date" placeholder="Enter your join date here"/></p>
        <p>Student id:<input type="text" id="t4" name="st_id" placeholder="Enter your student id here"  value="<%=id%>"/></p>
        <p><button type="submit" id="btn1">Register</button></p>
    </form>
</html>
