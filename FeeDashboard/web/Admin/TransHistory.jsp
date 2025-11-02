<%@page import="java.util.ArrayList"%>
<%@page import="models.Course"%>
<h1>Student Details</h1>
<table>
    <tr>
    <th>id</th>
    <th>Student Id</th>
    <th>Course Id</th>
    <th>Amount</th>
    <th>Deposit Date</th>
    <th>Payment Method</th>
    </tr>
    
<%
    int count=0;
    ArrayList<Course> data=Course.TransactionData();
    for(int i=0;i<data.size();i++)
    {
        count ++;
        Course ad=data.get(i);
        String id,c_id,s_id,amount,dep_date,payment_method;
        id=ad.getT_id();
        c_id=ad.getC_id();
        s_id=ad.getSt_id();
        amount=ad.getAmount();
        dep_date=ad.getDep_date();
        payment_method=ad.getPayment_date();
        
%>

    <tr>
        <td><%=id%></td>
        <td><%=c_id%></td>
        <td><%=s_id%></td>
        <td><%=amount%></td>
        <td><%=dep_date%></td>
        <td><%=payment_method%></td>   
    </tr>
    

    
    <%
    }
    %>
    
    </table>

