<h1>Profile1.jsp</h1>
<jsp:useBean id="ad" class="models.Admin"/>
<jsp:setProperty property="*" name="ad"/>
 <%@include file="B1.jsp" %>
<h1>Profile</h1>
<%
    String msg=ad.EditAdmin();
%>
<h2><%=msg%></h2>
<h3><a href="AdminHome.jsp">Continue</a></h3>
<%@include file="B2.jsp"%>