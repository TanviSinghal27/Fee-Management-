<%@include file="B1.jsp"%>
<jsp:useBean class="models.Course" id="ad" />
<jsp:setProperty property="*" name="ad"/>
<%
    String c_id=request.getParameter("H1");
    String st_id=request.getParameter("H2");
    String msg=ad.inserttransactiondata(c_id,st_id);
%>

<h1>Status of data:<%=msg%></h1>
<h4><a href="AddAdmin.jsp">Back</h4>
<%@include file="B2.jsp"%>
