<%@include file="B1.jsp"%>
<%@page import="java.util.ArrayList"%>
<%@page import="models.Admin"%>
<h1>Administrator Details</h1>
<table>
    <tr>
    <th>Name</th>
    <th>Address</th>
    <th>Contact</th>
    <th>Email</th>
    <th>Action</th>
    </tr>
<%
    int count=0;
    ArrayList<Admin> data=Admin.Showdata();
    for(int i=0;i<data.size();i++)
    {
        count ++;
        Admin ad=data.get(i);
        String name,contact,email,address;
        name=ad.getAd_name();
        contact=ad.getContact();
        email=ad.getEmail();
        address=ad.getAddress();
%>

    <tr>
        <td><%=name%></td>
        <td><%=address%></td>
        <td><%=contact%></td>   
        <td><%=email%></td>
        
       
        
        
        
            <td>
                <form method="post" action="EditAdmin.jsp">
                <input type="hidden" name="H1" value="<%=email%>"/>
                <input type="submit" name="B1" value="Update"/>
                </form>
            
                <form method="post" action="DeleteAdmin.jsp">
                <input type="hidden" name="H1" value="<%=email%>" />
                <input type="submit" name="B1" value="Delete" />
                </form>
            </td>
        
    </tr>
    

    
    <%
    }
    %>
    
    </table>
    <a href="AdminHome.jsp">Back</a>
<%@include file="B2.jsp"%>