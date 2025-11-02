<%@include file="B1.jsp"%>
<jsp:useBean id="ad" class="models.Admin"/>
<jsp:setProperty property="*" name="ad"/>

<%
  
    String msg=ad.EditAdmin();
%>
<h3><%=msg%></h3>
<a href="EditAdmin.jsp">Back</a>
<%@include file="B2.jsp"%>