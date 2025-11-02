<%@include file="B1.jsp"%>
<h3>Edit Accountant</h3>
<%@page import="models.Accountant"%>
<%
  String email=request.getParameter("H1");
  Accountant ad=Accountant.fetchOne(email);
  if(ad!=null)
  {
      String name,contact,address;
        name=ad.getAc_name();
        contact=ad.getContact();
        address=ad.getAddress();
       // email=ad.getEmail();
%>
<form method="post" action="EditAccountant1.jsp">
    <p>Name<br/><input type="text" id="t1" value="<%=name%>" name="ac_name"/></p>
    <p>Address<br/><input type="text" id="t2" value="<%=address%>" name="address"/></p>
    <p>Contact<br/><input type="text" id="t3" value="<%=contact%>" name="contact"/></p>
    <p>Email<br/><input type="email" id="t4" value="<%=email%>" name="email"/></p>
    <p><input type="hidden" value="<%=email%>" name="email"/></p>
    <p><input type="submit"  name="B1" id="B1" value="Update"/></p>
</form>
 <%
  }
 %>
 <%@include file="B2.jsp"%>