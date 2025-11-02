<%@include file="B1.jsp"%>
<%@page import="models.Admin"%>
<%
  String email=request.getParameter("H1");
  Admin ad=Admin.fetchOne(email);
  if(ad!=null)
  {
      String name,contact,address;
        name=ad.getAd_name();
        contact=ad.getContact();
        address=ad.getAddress();
       // email=ad.getEmail();
%>
<form method="post" action="DeleteAdmin1.jsp" onsubmit="return confirm('Do you really want to delete')">
    <p>Name:<%=name%></p>
    <p>Address:<%=address%></p>
    <p>Contact:<%=contact%></p>
    <p>Email:<%=email%></p>
    <p><input type="hidden" value="<%=email%>" name="email"/></p>
    <p><input type="submit"  name="B1" id="B1" value="Delete"/></p>
</form>
<%
  }
%>
<a href="ShowAdmin.jsp">Back</a>
<%@include file="B2.jsp"%>