<%@page import="models.Student"%>
<%@page import="java.util.ArrayList"%>
<%@page import="models.Course"%>
<%@include file="C1.jsp"%>

<html>
    <h1>Welcome to Student Portal</h1>
    
    <h1>Student Details</h1>
    
        <table>
            <tr>
       
                <th>Name</th>
                <th>Gender</th>
                <th>Father's Name</th>
                <th>Mother's Name</th>
                <th>Address</th>
                <th>Contact</th>
                <th>DOB</th>
    
            </tr>
<%  

            int count1=0;
            ArrayList<Student> data1=Student.Showdata();
            for(int i=0;i<data1.size();i++)
            {
                String name,contact,email,address,gender,f_name,m_name,dob;
                Student a=data1.get(i);
                name=a.getName();
                gender=a.getGender();
                f_name=a.getF_name();
                m_name=a.getM_name();
                contact=a.getContact();
                email=a.getEmail();
                address=a.getAddress();
                dob=a.getDob();
     
        
          
%>
 
    <tr>
        <td><%= name %></td>
        <td><%=gender%></td>
        <td><%=f_name%></td>
        <td><%=m_name%></td>
        <td><%=address%></td>
        <td><%=contact%></td>
        <td><%=dob%></td>
            
    </tr>
  
            
            <%
            }
            %>

    </table>
            
    <h1>Transaction History</h1>
    
        <table>
            <tr>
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
    int count2=0;
    ArrayList<Course> data2=Course.Showdata();
    for(int j=0;j<data1.size();j++)
    {
        count2 ++;
        Course b=data2.get(j);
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
                int count3=0;
                ArrayList<Course> data5=Course.DueAll();
                for(int j=0;j<data5.size();j++)
                {
                    count3 ++;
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
    





</html>
<%@include file="C2.jsp"%>