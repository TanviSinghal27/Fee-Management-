<%@include file="B1.jsp"%>
<h3>EditAdmin.jsp</h3>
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
<form method="post" action="EditAdmin1.jsp">
    <p>Name<br/><input type="text" id="t1" value="<%=name%>" name="ad_name"/></p>
    <p>Address<br/><input type="text" id="t2" value="<%=address%>" name="address"/></p>
    <p>Contact<br/><input type="text" id="t3" value="<%=contact%>" name="contact"/></p>
    <p>Email<br/><input type="email" id="t4" value="<%=email%>" name="email"/></p>
    <p><input type="hidden" value="<%=email%>" name="email"/></p>
    <p><input type="submit"  name="B1" id="B1" value="Update"/></p>
</form>
 <%
  }
 %>
 
 <a href="ShowAdmin.jsp">Back</a>
 <%@include file="B2.jsp"%>