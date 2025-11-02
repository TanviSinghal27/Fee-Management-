<h1>Profile</h1>
<%@page import="models.Admin"%>
<%@include file="B1.jsp"%>

<%
   Admin ad=Admin.fetchOne(e1);
   if(ad!=null)
   {
       String name,address,contact;
       name=ad.getAd_name();
       address=ad.getAddress();
       contact=ad.getContact();
    
%>
    <form method="post" action="Profile1.jsp">
        <p>Name:<input name="ad_name" type="text" value="<%=name%>"/></p>
        <p>Address:<input name="address" type="text" value="<%=address%>"/></p>
        <p>Contact:<input name="contact" type="text" value="<%=contact%>"/></p>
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
    <p><a href="AdminHome.jsp">B A C K</a></p>
 <%@include file="B2.jsp"%>