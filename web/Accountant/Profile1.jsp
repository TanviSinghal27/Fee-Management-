<h1>Profile1.jsp</h1>
<jsp:useBean id="ad" class="models.Accountant"/>
<jsp:setProperty property="*" name="ad"/>
 <%@include file="C1.jsp" %>
<h1>Profile</h1>
<%
    String msg=ad.EditAccountant();
%>
<h2><%=msg%></h2>
<h3><a href="AccountantHome.jsp">Continue</a></h3>
<%@include file="C2.jsp"%>