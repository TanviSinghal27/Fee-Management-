<%@include file="B1.jsp"%>
<%@page import="java.util.ArrayList"%>
<%@page import="models.Course"%>
<h1>Student Details</h1>
<table>
    <tr>
    <th>Student Id</th>
    
    
    <th>Amount</th>
    <th>Deposit Date</th>
    <th>Payment Method</th>
    <th>Student name</th>
  <th>Course name</th>
    
    
    </tr>
    
<%
    int count=0;
    ArrayList<Course> data=Course.TransactionAll();
    for(int i=0;i<data.size();i++)
    {
        count ++;
        Course ad=data.get(i);
        String s_id,amount,dep_date,payment_method,name,c_name;
        s_id=ad.getSt_id();
        amount=ad.getAmount();
        dep_date=ad.getDep_date();
        payment_method=ad.getPayment_date();
        name=ad.getName();
        c_name=ad.getC_name();
        
%>

    <tr>
        <td><%=s_id%></td>
        <td><%=amount%></td>
        <td><%=dep_date%></td>
        <td><%=payment_method%></td>   
        <td><%=name%></td>
        <td><%=c_name%></td>
    </tr>
    

    
    <%
    }
    %>
    
    </table>

<%@include file="B2.jsp"%>