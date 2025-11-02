<jsp:useBean id="ac" class="models.Accountant"/>
<jsp:setProperty property="*" name="ac"/>
<h1>Change Password</h1>
<%@include file="B1.jsp"%>
<%
    
    String msg=ac.ChangePass(e1);
%>
    <h2><%=msg%></h2>
  <%@include file="B2.jsp"%>  