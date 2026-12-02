<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.AdminModels"%>

<%@include file="B1.jsp"%>

<%
    String email = request.getParameter("email");
    String admname = request.getParameter("admname");
    String address = request.getParameter("address");
    String contact = request.getParameter("contact");

    boolean isSuccess = false;
    String msg = "Profile Update Failed";

    if (email != null && admname != null && address != null && contact != null) {
        AdminModels admin = new AdminModels();
        admin.setEmail(email);
        admin.setAdmname(admname);
        admin.setAddress(address);
        admin.setContact(contact);

        int result = admin.updateAdmin();
        if (result == 1) {
            isSuccess = true;
            msg = "Admin Profile Updated Successfully";
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile Update Status – Healix Admin</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../css/healix.css">
    <link rel="stylesheet" href="Components/AdminLayout.css">
</head>
<body>

<div class="cc-app-shell">
    <jsp:include page="Components/AdminSidebar.jsp"/>

    <div class="cc-main-wrapper">
        <jsp:include page="Components/AdminTopbar.jsp"/>

        <main class="cc-content-body" style="display: flex; align-items: center; justify-content: center;">
            <div class="cc-card" style="max-width: 500px; width: 100%; text-align: center; padding: 3rem 2rem;">
                <% if (isSuccess) { %>
                <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-success-bg); color: var(--color-success); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
                    <i class="fa-solid fa-circle-check"></i>
                </div>
                <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem;"><%=msg%></h2>
                <p style="color: var(--color-muted); margin-bottom: 2rem;">Your administrator record has been updated in the database.</p>
                <div style="display: flex; gap: 0.75rem; justify-content: center;">
                    <a href="AdminProfile.jsp" class="cc-btn cc-btn-primary">View Updated Profile</a>
                    <a href="AdminHome.jsp" class="cc-btn cc-btn-secondary">Back to Dashboard</a>
                </div>
                <% } else { %>
                <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-danger-bg); color: var(--color-danger); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
                    <i class="fa-solid fa-triangle-exclamation"></i>
                </div>
                <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem;"><%=msg%></h2>
                <p style="color: var(--color-muted); margin-bottom: 2rem;">An error occurred while attempting to save your profile changes.</p>
                <div style="display: flex; gap: 0.75rem; justify-content: center;">
                    <a href="EditAdmin.jsp?H1=<%=email%>" class="cc-btn cc-btn-primary">Try Again</a>
                    <a href="AdminHome.jsp" class="cc-btn cc-btn-secondary">Back to Dashboard</a>
                </div>
                <% } %>
            </div>
        </main>
    </div>
</div>

</body>
</html>
