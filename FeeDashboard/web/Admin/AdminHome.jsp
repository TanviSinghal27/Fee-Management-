<%@page import="models.Admin"%>
<%@include file="B1.jsp"%>

<html>
    <h1>Welcome to Administrator Portal</h1>
<%  
    Admin ad=Admin.fetchOne(e1);
    if(ad!=null)
    {
          String name,address,contact;
          name=ad.getAd_name();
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




    <a href="AddAdmin.jsp">Add Administrator</a>
    <a href="ShowAdmin.jsp">Show Administrator</a>
    <a href="AddStudent.jsp">Add Student</a>
    <a href="ShowStudent.jsp">Manage Student</a>
    <a href="AddAccountant.jsp">Add Accountant</a>
    <a href="ShowAccountant.jsp">Manage Accountant</a>
    <a href="TransHistory.jsp">Transaction History</a>
    <a href="../LogOut.jsp">LogOut</a>
</html>