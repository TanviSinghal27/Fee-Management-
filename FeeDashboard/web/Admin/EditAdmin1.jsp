<jsp:useBean id="ad" class="models.Admin"/>
<jsp:setProperty property="*" name="ad"/>

<%
  
    String msg=ad.EditAdmin();
%>
<h3><%=msg%></h3>
<a href="EditAdmin.jsp">Back</a>