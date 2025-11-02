<%@page import="models.Student"%>
<%@include file="D1.jsp"%>

<html>
    <h1>Welcome to Student Portal</h1>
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
  <div style="width: 500; height:auto; float: left">
        <h2><%= name %></h2>
    
    <p>
        Gender:<%=gender%><br/>
        Father's Name<%=f_name%><br/>
        Mother's Name:<%=m_name%><br/>
        Address:<%=address%><br/>
        Contact:<%=contact%><br/>
        Date of Birth:<%=dob%><br/>
            Email :  <%= e1 %>
    <p> 
        <a href="Profile.jsp" style="color: #007bff">
        <button>Change</button>
        </a>
    </p>
    
  </div>
<%
  }
%>

<a href="../LogOut.jsp">LogOut</a>
</html>