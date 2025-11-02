<%@include file="B1.jsp"%>
<jsp:useBean id="ac" class="models.Student"/>
<jsp:setProperty property="*" name="ac"/>
<h1>Student Registration</h1>
<%
    String msg=ac.insertdata();
%>
    <h2><%=msg%></h2>
    <h3><a href="AddStudent.jsp">Continue</a></h3>
    <%@include file="B2.jsp"%>