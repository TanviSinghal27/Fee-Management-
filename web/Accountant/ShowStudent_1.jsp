<%@include file="C1.jsp"%>
<%@page import="java.util.ArrayList"%>
<%@page import="models.Student"%>
<h1>Student Details</h1>
<table>
    <tr>
    <th>Name</th>
    <th>Gender</th>
    <th>Father's name</th>
    <th>Mother's Name</th>
    
    <th>Address</th>
    <th>Contact</th>
    <th>Date of Birth</th>
    <th>Email</th>
    <th>Action</th>
    </tr>
<%
    int count=0;
    ArrayList<Student> data=Student.Showdata();
    for(int i=0;i<data.size();i++)
    {
        count ++;
        Student ad=data.get(i);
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

    <tr>
        <td><%=name%></td>
        <td><%=gender%></td>
        <td><%=f_name%></td>
        <td><%=m_name%></td>
        <td><%=address%></td>
        <td><%=contact%></td>   
        <td><%=dob%></td>
        <td><%=email%></td>
        
       
        
        
        
            <td>
                <form method="post" action="EditStudent.jsp">
                <input type="hidden" name="H1" value="<%=email%>"/>
                <input type="submit" name="B1" value="Update"/>
                </form>
            
                <form method="post" action="DeleteStudent.jsp">
                <input type="hidden" name="H1" value="<%=email%>" />
                <input type="submit" name="B1" value="Delete" />
                </form>
            </td>
        
    </tr>
    

    
    <%
    }
    %>
    
    </table>
    <%@include file="C2.jsp"%>

