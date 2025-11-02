<jsp:useBean id="ad" class="models.Accountant"/>
<jsp:setProperty property="*" name="ad"/>

<%
  
    String msg=ad.EditAccountant();
%>
<h3><%=msg%></h3>