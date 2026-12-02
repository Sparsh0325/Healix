<%@page import="java.sql.*" %>

<%
    session= request.getSession(false);
    
    if(session==null)
    {
        response.sendRedirect("../AuthError.jsp");
    }
    
    String e1="", ut="", id="";
    
    try
    {
        e1=session.getAttribute("email").toString();
        ut=session.getAttribute("usertype").toString();
        id= session.getAttribute("hospital_id").toString();
        
        if(ut.equalsIgnoreCase("hospital")==false)
        {
            response.sendRedirect("../AuthError.jsp");
        }
    }
    catch(NullPointerException e)
    {
        response.sendRedirect("../AuthError.jsp");
    }
%>