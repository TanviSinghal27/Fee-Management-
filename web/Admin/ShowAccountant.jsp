<%@include file="B1.jsp"%>
<%@page import="java.util.ArrayList"%>
<%@page import="models.Accountant"%>
<h1>Accountant Details</h1>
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
    ArrayList<Accountant> data=Accountant.Showdata();
    for(int i=0;i<data.size();i++)
    {
        count ++;
        Accountant ad=data.get(i);
        String name,contact,email,address;
        name=ad.getAc_name();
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
                <form method="post" action="EditAccountant.jsp">
                <input type="hidden" name="H1" value="<%=email%>"/>
                <input type="submit" name="B1" value="Update"/>
                </form>
            
                <form method="post" action="DeleteAccountant.jsp">
                <input type="hidden" name="H1" value="<%=email%>" />
                <input type="submit" name="B1" value="Delete" />
                </form>
            </td>
        
    </tr>
    

    
    <%
    }
    %>
    
    </table>

<%@include file="B2.jsp"%>