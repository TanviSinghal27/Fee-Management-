<jsp:useBean id="ad" class="models.Admin"/>
<jsp:setProperty property="*" name="ad"/>
<%
  
    String msg=ad.DeleteAdmin();
%>
<h3><%=msg%></h3>
<a href="DeleteAdmin.jsp">Back</a>