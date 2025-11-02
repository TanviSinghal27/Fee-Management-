<%@page import="models.Accountant"%>
<%@include file="C1.jsp"%>

<html>
    <h1>Welcome to Accountant Portal</h1>
<%  
    Accountant ad=Accountant.fetchOne(e1);
    if(ad!=null)
    {
          String name,address,contact;
          name=ad.getAc_name();
          address=ad.getAddress();
          contact=ad.getContact();
          
%>
  <div style="width: 500; height:auto; float: left">
        <h2><%= name %></h2>
    
    <p>
        Address : <%=address%><br>
        Contact :  <%=contact%><br>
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

<a href="AddStudent.jsp">Register Student</a>
<a href="ChangePasswod.jsp">Change Password </a>
<a href="../LogOut.jsp">LogOut</a>