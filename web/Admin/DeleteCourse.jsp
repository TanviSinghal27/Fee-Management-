<%@include file="B1.jsp"%>
<%@page import="models.Course"%>
<h1>Delete Course</h1>
<%
  String id=request.getParameter("H1");
  Course ad=Course.fetchOne(id);
  if(ad!=null)
  {
      String c_id,c_name,fee,join_date,st_id;
      c_id=ad.getC_id();
      c_name=ad.getC_name();
      fee=ad.getFee();
      join_date=ad.getJoin_date();
      st_id=ad.getSt_id();
%>
<form method="post" action="DeleteCourse1.jsp" onsubmit="return confirm('Do you really want to delete')">
    <p>C_id:<%=c_id%></p>
    <p>C_name:<%=c_name%></p>
    <p>Fee:<%=fee%></p>
    <p>Join Date:<%=join_date%></p>
    <p>Student id:<%=st_id%></p>
    <p><input type="hidden" value="<%=c_id%>" name="c_id"/></p>
    <p><input type="submit"  name="B1" id="B1" value="Delete"/></p>
</form>
<%
  }
%>
<a href="ShowCourse.jsp">Back</a>
<%@include file="B2.jsp"%>