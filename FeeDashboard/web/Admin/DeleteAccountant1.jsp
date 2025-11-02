<jsp:useBean id="ad" class="models.Accountant"/>
<jsp:setProperty property="*" name="ad"/>
<%
  
    String msg=ad.DeleteAccountant();
%>
<h3><%=msg%></h3>