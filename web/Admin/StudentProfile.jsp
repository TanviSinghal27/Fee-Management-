<h1>Profile</h1>
<%@page import="models.Student"%>
<%@page import="java.util.ArrayList"%>
<%@page import="models.Course"%>
<%@include file="B1.jsp"%>

<%
   String email=request.getParameter("H1");
   Student ad=Student.fetchOne(email);
   if(ad!=null)
   {
       String name,contact,address,gender,f_name,m_name,dob,id;
        name=ad.getName();
        gender=ad.getGender();
        f_name=ad.getF_name();
        m_name=ad.getM_name();
        contact=ad.getContact();
        address=ad.getAddress();
        dob=ad.getDob();
        id=ad.getId();
    
%>
<form method="post" action="StudentProfile1.jsp">
        <p>Name:<input name="name" type="text" value="<%=name%>"/></p>
        <p>Gender :<input name="gender" placeholder="Enter your gender" type="text" value="<%=gender%>"></p>
        <p>Father's Name :<input name="f_name" placeholder="Enter your father's name" type="text" value="<%=f_name%>"></p>
        <p>Mother's Name :<input name="m_name" placeholder="Enter your mother's name" type="text" value="<%=m_name%>" ></p>
        <p>Address:<input name="address" type="text" value="<%=address%>"/></p>
        <p>Contact:<input name="contact" type="text" value="<%=contact%>"/></p>
        <p>Date of Birth:<input name="dob" readonly type="text" value="<%=dob%>"/></p>
        <p>Email:<input name="email" readonly type="text" value="<%=email%>"/></p>
        <p>
            <button type="submit" name="B1">Update</button>
        </p>
        
    </form>
        
    <form method="post" action="AddCourse.jsp">
        <input type="hidden" name="H1" value="<%=id%>" />
        <input type="submit" name="B1" value="Add Course" />
    </form>
        
        <h1>Show due and paid</h1>
        <table>
                <tr>
                <th>Total fee</th>
                <th>Paid Amount</th>
                <th>Residual Amount</th>
                </tr>
        <%
            int count2=0;
            ArrayList<Course> data5=Course.Due(id);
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
        
        
        <h1>Course Details</h1>
        <table>
                <tr>
                <th>id</th>
                <th>Name</th>
                <th>Fee</th>
                <th>Join Date</th>
                <th>Student id</th>
                <th>Action</th>
                </tr>
        <%
    int count=0;
    ArrayList<Course> data=Course.Showdata();
    for(int i=0;i<data.size();i++)
    {
        count ++;
        Course b=data.get(i);
        String c_id,c_name,fee,join_date,st_id;
        c_id=b.getC_id();
        c_name=b.getC_name();
        fee=b.getFee();
        join_date=b.getJoin_date();
        st_id=b.getSt_id();
        
%>

    <tr>
        <td><%=c_id%></td>
        <td><%=c_name%></td>
        <td><%=fee%></td>
        <td><%=join_date%></td>
        <td><%=st_id%></td>   
        <td>
            <form method="post" action="DeleteCourse.jsp">
                <input type="hidden" name="H1" value="<%=c_id%>" />
                <input type="submit" name="B1" value="Delete Course" />
            </form>
            <form method="post" action="PaymentCourse.jsp">
                <input type="hidden" name="H1" value="<%=c_id%>" />
                <input type="hidden" name="H2" value="<%=st_id%>" />
                <input type="submit" name="B1" value="Payment" />
            </form>
        </td>
    </tr>
   

    
    <%
    }
    %>
        </table>
        <h1>Transaction Details</h1>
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
    int count1=0;
    ArrayList<Course> data1=Course.TransactionData();
    for(int i=0;i<data1.size();i++)
    {
        count1 ++;
        Course a=data1.get(i);
        String t_id,c_id,s_id,amount,dep_date,payment_method;
        t_id=a.getT_id();
        c_id=a.getC_id();
        s_id=a.getSt_id();
        amount=a.getAmount();
        dep_date=a.getDep_date();
        payment_method=a.getPayment_date();
        
%>

    <tr>
        <td><%=t_id%></td>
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
    <%
    
    }
    else
    {
        %>
        <h3>No data found</h3>
        <%
    }
    %>
                 
    
    <p><a href="StudentHome.jsp">B A C K</a></p>
 <%@include file="B2.jsp"%>