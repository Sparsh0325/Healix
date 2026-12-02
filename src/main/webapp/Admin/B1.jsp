<%@page import="java.sql.*" %>

<%
    session = request.getSession(false);
    
    if(session==null)
    {
        response.sendRedirect("../AuthError.jsp");
    }
    
    String e1="", ut="";
    
    try
    {
        e1=session.getAttribute("email").toString();
        ut=session.getAttribute("usertype").toString();
        
        if(ut.equalsIgnoreCase("admin")==false)
        {
            response.sendRedirect("../AuthError.jsp");
        }
    }
    catch(NullPointerException e)
    {
        response.sendRedirect("../AuthError.jsp");
    }

%>
