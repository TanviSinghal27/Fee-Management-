<h1>Logout</h1>
<h1>You are logged out</h1>
<%
    //check session
    session=request.getSession(false);//false->open only existing session
    
    if(session==null)
    {
        response.sendRedirect("index.jsp"); 
    } 
    else
    {
        try
        {
            //remove attributes from session
            session.removeAttribute("email");
            session.removeAttribute("usertype");
            //remove session 
            session.invalidate();
            response.sendRedirect("index.jsp");
        }
        catch(NullPointerException e)
        {
           response.sendRedirect("index.jsp"); 
                    
        }      
    }
       
%>
