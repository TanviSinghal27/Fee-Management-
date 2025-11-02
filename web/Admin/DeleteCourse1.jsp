<%@include file="B1.jsp"%>
<jsp:useBean id="ad" class="models.Course"/>
<jsp:setProperty property="*" name="ad"/>
<%
    String cid=ad.getC_id();
    String msg=ad.DeleteCourse(cid);
%>
<h3><%=msg%></h3>
<a href="DeleteCourse.jsp">Back</a>
<%@include file="B2.jsp"%>