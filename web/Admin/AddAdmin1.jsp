<%@include file="B1.jsp"%>
<jsp:useBean class="models.Admin" id="ad" />
<jsp:setProperty property="*" name="ad"/>
<%
    String msg=ad.insertdata();
%>
<h1>Status of data:<%=msg%></h1>
<h4><a href="AddAdmin.jsp">Back</h4>
<%@include file="B2.jsp"%>
