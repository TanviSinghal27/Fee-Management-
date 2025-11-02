<%@include file="C1.jsp"%>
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
<form method="post" action="EditStudent1.jsp">
    <p>Name<br/><input type="text" id="t1" value="<%=name%>" name="ad_name"/></p>
    <p>Address<br/><input type="text" id="t2" value="<%=address%>" name="address"/></p>
    <p>Contact<br/><input type="text" id="t3" value="<%=contact%>" name="contact"/></p>
    <p>Gender :<input placeholder="Enter your gender" type="text" value="<%=gender%>" id="t5" name="gender"></p>
    <p>Father's Name :<input name="f_name" placeholder="Enter your father's name" type="text" value="<%=f_name%>" id="t6" ></p>
    <p>Mother's Name :<input name="m_name" placeholder="Enter your mother's name" type="text" value="<%=m_name%>" id="t7" ></p>
    <p>DOB:<input name="dob" type="text" value="<%=dob%>" id="t8" placeholder="DD/MM/YYYY"/></p>
    <p>Email<br/><input type="email" id="t4" value="<%=email%>" name="email"/></p>
    <p><input type="hidden" value="<%=email%>" name="email"/></p>
    <p><input type="submit"  name="B1" id="B1" value="Update"/></p>
</form>
 <%
  }
 %>
 <%@include file="C2.jsp"%>