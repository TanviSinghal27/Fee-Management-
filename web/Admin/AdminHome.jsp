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
    
    </p>
    
  </div>
<%
  }
%>




    
</html>
<%@include file="B2.jsp"%>