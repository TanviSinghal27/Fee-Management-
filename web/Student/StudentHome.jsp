<%@page import="models.Student"%>
<%@page import="java.util.ArrayList"%>
<%@page import="models.Course"%>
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
    
    </p>
    
  </div>
            
    <h1>Transaction History</h1>
    
        <table>
            <tr>
            <th>Amount</th>
            <th>Deposit Date</th>
            <th>Payment Method</th>
            </tr>

        <%
            int count=0;
            ArrayList<Course> data=Course.TransactionDataofStudent(e1);
            for(int i=0;i<data.size();i++)
            {
                count ++;
                Course a=data.get(i);
                String amount,dep_date,payment_method;
                amount=a.getAmount();
                dep_date=a.getDep_date();
                payment_method=a.getPayment_date();

        %>

            <tr>
                <td><%=amount%></td>
                <td><%=dep_date%></td>
                <td><%=payment_method%></td>   
            </tr>



            <%
            }
            %>

    </table>
            
    <h1>Course Details</h1>
        <table>
                <tr>
                <th>Name</th>
                <th>Fee</th>
                <th>Join Date</th>
                </tr>
        <%
    int count1=0;
    ArrayList<Course> data1=Course.CourseByEmail(e1);
    for(int j=0;j<data1.size();j++)
    {
        count1 ++;
        Course b=data1.get(j);
        String c_name,fee,join_date,st_id;
        c_name=b.getC_name();
        fee=b.getFee();
        join_date=b.getJoin_date();
        
        
%>

    <tr>
        <td><%=c_name%></td>
        <td><%=fee%></td>
        <td><%=join_date%></td>
        
    </tr>
   

    
    <%
    }
    %>
        </table>

    <h1>Show due and paid</h1>
            <table>
                    <tr>
                    <th>Total fee</th>
                    <th>Paid Amount</th>
                    <th>Residual Amount</th>
                    </tr>
            <%
                int count2=0;
                ArrayList<Course> data5=Course.DueMy(email);
                for(int j=0;j<data5.size();j++)
                {
                    count2 ++;
                    Course z=data5.get(j);
                    String total,paid;
                    int a,b,due;
                    total=z.getFee();
                    paid=z.getAmount();
                    a=Integer.parseInt(total);
                    b=Integer.parseInt(paid);
                    due=a-b;

            %>
            <tr>
                <td><%=total%></td>
                <td><%=paid%></td>
                <td><%=due%></td>
            </tr>
            <%
                }
            %>
            </table>
    
<%
  }
%>


</html>

<%@include file="D2.jsp"%>