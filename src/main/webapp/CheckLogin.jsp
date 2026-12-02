<%@page import="java.sql.*"%>
<%@page import="sparsh.javaee.healix.MyLib"%>

<%
String email = request.getParameter("email");
String password = request.getParameter("password");

if(email == null || password == null)
{
    response.sendRedirect("Login.jsp");
    return;
}

Connection cn = null;
PreparedStatement p1 = null;
ResultSet r1 = null;

try
{
    MyLib obj = new MyLib();
    cn = obj.db_connect();

    String sql = "SELECT * FROM logindata WHERE email=? AND password=?";

    p1 = cn.prepareStatement(sql);
    p1.setString(1, email);
    p1.setString(2, password);

    r1 = p1.executeQuery();

    if(r1.next())
    {
        String ut = r1.getString("usertype");

        session = request.getSession();
        session.setAttribute("email", email);
        session.setAttribute("usertype", ut);

        if(ut.equalsIgnoreCase("admin"))
        {
            r1.close();
            p1.close();
            cn.close();

            response.sendRedirect("Admin/AdminHome.jsp");
            return;
        }
        else if(ut.equalsIgnoreCase("doctor"))
        {
            String sql2 = "SELECT doctor_id FROM doctordata WHERE email=?";

            PreparedStatement ps = cn.prepareStatement(sql2);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if(rs.next())
            {
                session.setAttribute("doctor_id", rs.getString("doctor_id"));
            }

            rs.close();
            ps.close();
            r1.close();
            p1.close();
            cn.close();

            response.sendRedirect("Doctor/DoctorHome.jsp");
            return;
        }
        else if(ut.equalsIgnoreCase("hospital"))
        {
            String sql3 = "SELECT hospital_id FROM hospitaldata WHERE email=?";

            PreparedStatement ps = cn.prepareStatement(sql3);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if(rs.next())
            {
                session.setAttribute("hospital_id", rs.getString("hospital_id"));
            }

            rs.close();
            ps.close();
            r1.close();
            p1.close();
            cn.close();

            response.sendRedirect("Hospital/HospitalHome.jsp");
            return;
        }
        else
        {
            r1.close();
            p1.close();
            cn.close();

            response.sendRedirect("LoginError.jsp");
            return;
        }
    }
    else
    {
        r1.close();
        p1.close();
        cn.close();

        response.sendRedirect("LoginError.jsp");
        return;
    }
}
catch(Exception e)
{
    out.println("<h3>Error : " + e.getMessage() + "</h3>");
}
finally
{
    try
    {
        if(r1 != null)
            r1.close();
    }
    catch(Exception e){}

    try
    {
        if(p1 != null)
            p1.close();
    }
    catch(Exception e){}

    try
    {
        if(cn != null)
            cn.close();
    }
    catch(Exception e){}
}
%>