<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.HospitalModels"%>
<%
    String hospital_id = request.getParameter("H1");
    String email = request.getParameter("H2");

    HospitalModels hos = HospitalModels.getHospitalById(hospital_id, email);

    session = request.getSession(false);
    if (session == null) {
        response.sendRedirect("../AuthError.jsp");
        return;
    }

    String sessionEmail = (String) session.getAttribute("email");
    String usertype = (String) session.getAttribute("usertype");
    if (sessionEmail == null || usertype == null) {
        response.sendRedirect("../AuthError.jsp");
        return;
    }

    boolean isAdmin = usertype.equalsIgnoreCase("admin");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Hospital Confirmation – Healix</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../css/healix.css">
    <% if (isAdmin) { %>
    <link rel="stylesheet" href="../Admin/Components/AdminLayout.css">
    <% } else { %>
    <link rel="stylesheet" href="Components/HospitalLayout.css">
    <% } %>
</head>
<body>

<div class="cc-app-shell">
    <% if (isAdmin) { %>
    <jsp:include page="../Admin/Components/AdminSidebar.jsp"/>
    <% } else { %>
    <jsp:include page="Components/HospitalSidebar.jsp"/>
    <% } %>

    <div class="cc-main-wrapper">
        <% if (isAdmin) { %>
        <jsp:include page="../Admin/Components/AdminTopbar.jsp"/>
        <% } else { %>
        <jsp:include page="Components/HospitalTopbar.jsp"/>
        <% } %>

        <main class="cc-content-body" style="display: flex; align-items: center; justify-content: center;">
            <% if (hos == null) { %>
            <div class="cc-card" style="max-width: 500px; width: 100%; text-align: center; padding: 3rem 2rem;">
                <div class="cc-empty-icon" style="color: var(--color-danger);"><i class="fa-solid fa-hospital-xmark"></i></div>
                <h3>Hospital Record Not Found</h3>
                <p style="margin-bottom: 1.5rem;">No hospital was found matching the provided parameters.</p>
                <a href="../Admin/AdminShowHospital.jsp" class="cc-btn cc-btn-primary">Return to Hospitals Directory</a>
            </div>
            <% } else { %>
            <div class="cc-card" style="max-width: 540px; width: 100%; padding: 2.5rem; text-align: center;">
                <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-danger-bg); color: var(--color-danger); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
                    <i class="fa-solid fa-triangle-exclamation"></i>
                </div>

                <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem;">Confirm Hospital Deletion</h2>
                <p style="color: var(--color-muted); font-size: 0.95rem; line-height: 1.5; margin-bottom: 1.5rem;">
                    Are you sure you want to permanently delete <strong><%=hos.getHosp_name()%></strong> (<%=hos.getEmail()%>) from the Healix database?
                </p>

                <div class="cc-alert cc-alert-warning" style="text-align: left; margin-bottom: 2rem;">
                    <i class="fa-solid fa-circle-exclamation" style="font-size: 1.1rem; margin-top: 2px;"></i>
                    <div style="font-size: 0.85rem;">
                        <strong>Warning:</strong> This action will delete the hospital record and remove login credentials from <code>logindata</code>. Associated doctor profiles will no longer be linked.
                    </div>
                </div>

                <form method="post" action="DeleteHospital1.jsp" style="display: flex; gap: 1rem; justify-content: center;">
                    <input type="hidden" name="hospital_id" value="<%=hospital_id%>">
                    <input type="hidden" name="email" value="<%=hos.getEmail()%>">

                    <button type="button" class="cc-btn cc-btn-secondary" onclick="history.back()">
                        Cancel &amp; Retain Record
                    </button>
                    <button type="submit" class="cc-btn cc-btn-danger">
                        <i class="fa-solid fa-trash"></i> Yes, Permanently Delete
                    </button>
                </form>
            </div>
            <% } %>
        </main>
    </div>
</div>

</body>
</html>