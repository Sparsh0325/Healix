<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.DoctorModels"%>
<%
    String doctor_id = request.getParameter("H1");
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

    DoctorModels doc = null;
    if (doctor_id != null && !doctor_id.isEmpty()) {
        doc = DoctorModels.getDoctorById(doctor_id);
    } else if (sessionEmail != null) {
        doc = DoctorModels.getDoctorByEmail(sessionEmail);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Doctor Account – Healix</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../css/healix.css">
    <link rel="stylesheet" href="Components/DoctorLayout.css">
</head>
<body>

<div class="cc-app-shell">
    <jsp:include page="Components/DoctorSidebar.jsp"/>

    <div class="cc-main-wrapper">
        <jsp:include page="Components/DoctorTopbar.jsp"/>

        <main class="cc-content-body" style="display: flex; align-items: center; justify-content: center;">
            <% if (doc == null) { %>
            <div class="cc-card" style="max-width: 500px; width: 100%; text-align: center; padding: 3rem 2rem;">
                <div class="cc-empty-icon" style="color: var(--color-danger);"><i class="fa-solid fa-user-xmark"></i></div>
                <h3>Doctor Profile Not Found</h3>
                <p style="margin-bottom: 1.5rem;">No physician profile was found matching the specified parameters.</p>
                <a href="DoctorHome.jsp" class="cc-btn cc-btn-primary">Return to Workspace</a>
            </div>
            <% } else { %>
            <div class="cc-card" style="max-width: 540px; width: 100%; padding: 2.5rem; text-align: center;">
                <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-danger-bg); color: var(--color-danger); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
                    <i class="fa-solid fa-triangle-exclamation"></i>
                </div>

                <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem;">Confirm Doctor Profile Deletion</h2>
                <p style="color: var(--color-muted); font-size: 0.95rem; line-height: 1.5; margin-bottom: 1.5rem;">
                    Are you sure you want to permanently delete the physician profile for <strong>Dr. <%=doc.getDoctor_name()%></strong> (<%=doc.getEmail()%>, ID: <%=doc.getDoctor_id()%>) from the Healix platform?
                </p>

                <div class="cc-alert cc-alert-danger" style="text-align: left; margin-bottom: 2rem;">
                    <i class="fa-solid fa-circle-exclamation" style="font-size: 1.1rem; margin-top: 2px;"></i>
                    <div style="font-size: 0.85rem;">
                        <strong>Warning:</strong> Deleting this physician account will remove doctor records from <code>doctordata</code> and login credentials from <code>logindata</code>.
                    </div>
                </div>

                <form method="post" action="DeleteDoctor1.jsp" style="display: flex; gap: 1rem; justify-content: center;">
                    <input type="hidden" name="doctor_id" value="<%=doc.getDoctor_id()%>">
                    <input type="hidden" name="email" value="<%=doc.getEmail()%>">

                    <a href="DoctorHome.jsp" class="cc-btn cc-btn-secondary">Cancel &amp; Keep Profile</a>
                    <button type="submit" class="cc-btn cc-btn-danger">
                        <i class="fa-solid fa-user-xmark"></i> Permanently Delete Profile
                    </button>
                </form>
            </div>
            <% } %>
        </main>
    </div>
</div>

</body>
</html>