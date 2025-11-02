<h1>Profile</h1>
<%@page import="models.Student"%>
<%@include file="D1.jsp"%>

<%
   Student ad=Student.fetchOne(e1);
   if(ad!=null)
   {
       String name,contact,email,address,gender,f_name,m_name,dob;
        name=ad.getName();
        gender=ad.getGender();
        f_name=ad.getF_name();
        m_name=ad.getM_name();
        contact=ad.getContact();
        email=ad.getEmail();
        address=ad.getAddress();
        dob=ad.getDob();
    
%>
<form method="post" action="Profiile1.jsp">
        <p>Name:<input name="name" type="text" value="<%=name%>"/></p>
        <p>Gender :<input name="gender" placeholder="Enter your gender" type="text" value="<%=gender%>"></p>
        <p>Father's Name :<input name="f_name" placeholder="Enter your father's name" type="text" value="<%=f_name%>"></p>
        <p>Mother's Name :<input name="m_name" placeholder="Enter your mother's name" type="text" value="<%=m_name%>" ></p>
        <p>Address:<input name="address" type="text" value="<%=address%>"/></p>
        <p>Contact:<input name="contact" type="text" value="<%=contact%>"/></p>
        <p>Date of Birth:<input name="dob" readonly type="text" value="<%=dob%>"/></p>
        <p>Email:<input name="email" readonly type="text" value="<%=e1%>"/></p>
        <p>
            <input type="submit" name="B1" value="Save changes"/>
        </p>
        
    </form>
        <%
    }
    else
    {
        %>
        <h3>No data found</h3>
        <%
    }
    %>
    <p><a href="StudentHome.jsp">B A C K</a></p>
 <%@include file="D2.jsp"%>