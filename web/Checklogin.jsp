<%@include file="A1.jsp"%>
<%@page import="models.MyLib"%>
<%@page import="java.sql.*"%>

<%
    String email,password;
    email=request.getParameter("email");
    password=request.getParameter("pass");

    if(email==null || password==null)
    {
        response.sendRedirect("LoginForm.jsp");
    }
    
      
    MyLib obj=new MyLib();
    Connection cn=obj.create_connection();
    String sql="select * from logindata where email=? and pass=?";
    PreparedStatement p1=cn.prepareStatement(sql);
    
    p1.setString(1, email);
    p1.setString(2, password);
   
    ResultSet r1=p1.executeQuery();
    System.out.println(""+sql);
    System.out.println(""+r1);
    if(r1.next())
    {
        String e1=r1.getString("email");
        System.out.println("Email"+e1);
        //fetch usertype 
        String ut=r1.getString("usertype");
        System.out.println("usertype"+ut);
        //create session
        session=request.getSession(true);  //true->create new session if does not exist
        session.setAttribute("email",e1);
        session.setAttribute("usertype",ut);
        //send to page
        
        if(ut.equalsIgnoreCase("Admin"))
        {
            response.sendRedirect("Admin/AdminHome.jsp");
        }
        else if(ut.equalsIgnoreCase("Student"))
        {
            response.sendRedirect("Student/StudentHome.jsp");
        }
        else if(ut.equalsIgnoreCase("Accountant"))
        {
            response.sendRedirect("Accountant/AccountantHome.jsp");
        }
    }
    else
    {
        
        response.sendRedirect("LoginError.jsp");
    }
%>
<%@include file="A2.jsp"%>