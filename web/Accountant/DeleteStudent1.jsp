<%@include file="C1.jsp"%>
<jsp:useBean id="ad" class="models.Student"/>
<jsp:setProperty property="*" name="ad"/>
<%
  
    String msg=ad.DeleteStudent();
%>
<h3><%=msg%></h3>
<%@include file="C2.jsp"%>