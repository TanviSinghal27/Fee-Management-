<%@include file="B1.jsp"%>
<jsp:useBean id="ac" class="models.Accountant"/>
<jsp:setProperty property="*" name="ac"/>
<h1>Accountant Registration</h1>
<%
    String msg=ac.insertdata();
%>
    <h2><%=msg%></h2>
    <h3><a href="AddAccountant.jsp">Continue</a></h3>
    <%@include file="B2.jsp"%>