<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="sparsh.javaee.healix.MyLib"%>
<%
    String hospital = request.getParameter("hospital");
    if (hospital == null) hospital = "";

    Connection cn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    int count = 0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doctors of <%=hospital%> – Healix Directory</title>
</head>
<body style="background-color: var(--color-canvas); min-height: 100vh; display: flex; flex-direction: column;">

<%@include file="../A1.jsp"%>

<main style="flex: 1; padding: 3rem 1.5rem; max-width: 1100px; margin: 0 auto; width: 100%;">
    <div style="margin-bottom: 1.5rem;">
        <a href="Find_Hospital.jsp" class="cc-btn cc-btn-ghost cc-btn-sm" style="padding-left: 0;">
            <i class="fa-solid fa-arrow-left"></i> Back to Hospital Directory
        </a>
    </div>

    <div class="cc-card" style="margin-bottom: 2rem;">
        <div style="display: flex; align-items: center; gap: 1.25rem;">
            <div style="width: 54px; height: 54px; border-radius: var(--radius-md); background-color: var(--color-lavender-light); color: var(--color-plum-primary); display: flex; align-items: center; justify-content: center; font-size: 1.5rem;">
                <i class="fa-solid fa-hospital"></i>
            </div>
            <div>
                <span class="cc-badge cc-badge-plum" style="margin-bottom: 0.25rem;">Physician Roster</span>
                <h1 style="color: var(--color-dark-ink); font-size: 1.8rem;">Clinical Doctors at <%=hospital%></h1>
            </div>
        </div>
    </div>

    <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(320px, 1fr)); gap: 1.75rem;">
        <%
            try {
                MyLib obj = new MyLib();
                cn = obj.db_connect();
                String sql = "SELECT d.doctor_id, d.email, d.doctor_name, d.speciality, d.qualification, d.experience, d.open_timing, d.close_timing " +
                             "FROM doctordata d, hospitaldata h " +
                             "WHERE d.email_of_hospital = h.email AND h.hosp_name = ? " +
                             "ORDER BY d.doctor_name";
                ps = cn.prepareStatement(sql);
                ps.setString(1, hospital);
                rs = ps.executeQuery();

                while(rs.next()) {
                    count++;
                    String dId = rs.getString("doctor_id");
                    String dEmail = rs.getString("email");
                    String dName = rs.getString("doctor_name");
                    String dSpec = rs.getString("speciality");
                    String dQual = rs.getString("qualification");
                    String dExp = rs.getString("experience");
                    String dOpen = rs.getString("open_timing");
                    String dClose = rs.getString("close_timing");
        %>
        <div class="cc-card cc-card-hover" style="display: flex; flex-direction: column; justify-content: space-between;">
            <div>
                <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 0.75rem;">
                    <h3 style="font-size: 1.2rem; color: var(--color-dark-ink);">Dr. <%=dName%></h3>
                    <span class="cc-badge cc-badge-plum"><%=dSpec%></span>
                </div>

                <div style="display: flex; flex-direction: column; gap: 0.5rem; font-size: 0.9rem; margin-bottom: 1.25rem;">
                    <div><strong>Qualification:</strong> <%=dQual%></div>
                    <div><strong>Experience:</strong> <%=dExp%> Years Clinical Practice</div>
                    <% if (dOpen != null && dClose != null) { %>
                    <div style="color: var(--color-muted);"><i class="fa-regular fa-clock"></i> Hours: <%=dOpen%> - <%=dClose%></div>
                    <% } %>
                </div>
            </div>

            <div style="border-top: 1px solid var(--color-surface-soft); padding-top: 1rem;">
                <a href="../Doctor/ShowDoctor.jsp?H1=<%=dId%>&H2=<%=dEmail%>" class="cc-btn cc-btn-secondary cc-btn-sm cc-btn-block">
                    <i class="fa-solid fa-user-doctor"></i> View Full Doctor Profile
                </a>
            </div>
        </div>
        <%
                }
            } catch(Exception e) {
            } finally {
                if (rs != null) try { rs.close(); } catch(Exception e) {}
                if (ps != null) try { ps.close(); } catch(Exception e) {}
                if (cn != null) try { cn.close(); } catch(Exception e) {}
            }
        %>
    </div>

    <% if (count == 0) { %>
    <div class="cc-empty-state">
        <div class="cc-empty-icon"><i class="fa-solid fa-user-nurse"></i></div>
        <h3>No Doctors Listed</h3>
        <p>No active doctor records are currently registered for <%=hospital%>.</p>
    </div>
    <% } %>
</main>

<%@include file="../A2.jsp"%>

</body>
</html>