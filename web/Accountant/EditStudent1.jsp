<jsp:useBean id="ad" class="models.Student"/>
<jsp:setProperty property="*" name="ad"/>

<%
  
    String msg=ad.EditStudent();
%>
<h3><%=msg%></h3>