<h1>Profile1</h1>
<jsp:useBean id="ad" class="models.Student"/>
<jsp:setProperty property="*" name="ad"/>
 <%@include file="B1.jsp" %>
<h1>Profile</h1>
<%
    String msg=ad.EditStudent();
%>
<h2><%=msg%></h2>
<h3><a href="StudentHome.jsp">Continue</a></h3>
<%@include file="B2.jsp"%>