<%@include file="B1.jsp"%>
<jsp:useBean id="ad" class="models.Accountant"/>
<jsp:setProperty property="*" name="ad"/>
<%
  
    String msg=ad.DeleteAccountant();
%>
<h3><%=msg%></h3>
<%@include file="B2.jsp"%>