<%@include file="B1.jsp"%>
<%@page import="models.Student"%>
<%
  String email=request.getParameter("H1");
  Student ad=Student.fetchOne(email);
  if(ad!=null)
  {
      String name,contact,address,gender,f_name,m_name,dob;
        name=ad.getName();
        gender=ad.getGender();
        f_name=ad.getF_name();
        m_name=ad.getM_name();
        contact=ad.getContact();
        //email=ad.getEmail();
        address=ad.getAddress();
        dob=ad.getDob();
%>
<form method="post" action="DeleteStudent1.jsp" onsubmit="return confirm('Do you really want to delete')">
    <p>Name:<%=name%></p>
    <p>Address:<%=address%></p>
    <p>Contact:<%=contact%></p>
    <p>Email:<%=email%></p>
    <p>Gender:<%=gender%></p>
    <p>Father's Name<%=f_name%></p>
    <p>Mother's Name:<%=m_name%></p>
    <p>Date of Birth:<%=dob%></p>
    <p><input type="hidden" value="<%=email%>" name="email"/></p>
    <p><input type="submit"  name="B1" id="B1" value="Delete"/></p>
</form>
<%
  }
%>
<%@include file="B2.jsp"%>