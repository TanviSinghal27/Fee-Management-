<%@include file="B1.jsp"%>
<jsp:useBean id="ad" class="models.Student"/>
<jsp:setProperty property="*" name="ad"/>
<%
  
    String msg=ad.DeleteStudent();
%>
<h3><%=msg%></h3>
<%@include file="B2.jsp"%>