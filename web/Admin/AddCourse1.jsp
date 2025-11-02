<%@include file="B1.jsp"%>
<jsp:useBean id="ac" class="models.Course"/>
<jsp:setProperty property="*" name="ac"/>
<h1>Course Registration</h1>
<%
    String msg=ac.insertdata();
%>
    <h2><%=msg%></h2>
    <h3><a href="AddCourse.jsp">Continue</a></h3>
    <%@include file="B2.jsp"%>