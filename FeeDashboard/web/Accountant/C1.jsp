<%
        String e1="",ut="";
        //check existing session
        session=request.getSession(false);
        if(session==null)
        {
            response.sendRedirect("../AuthError.jsp");
        }
        else
        {
            try
            {
                e1=session.getAttribute("email").toString();
                ut=session.getAttribute("usertype").toString();
                if(ut.equalsIgnoreCase("Accountant")==false)
                {
                    response.sendRedirect("../AuthError.jsp");
                    
                }
            }
            catch(NullPointerException e)
                {
                    response.sendRedirect("../AuthError.jsp"); 
                }
        }
        
       
        
%>




