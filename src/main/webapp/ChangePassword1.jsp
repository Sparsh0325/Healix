<%@page import="vgt.models.LoginModels"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    session = request.getSession(false);
    if (session == null) {
        response.sendRedirect("AuthError.jsp");
        return;
    }

    String e1 = "", ut = "";
    try {
        e1 = session.getAttribute("email").toString();
        ut = session.getAttribute("usertype").toString();
        if (!(ut.equalsIgnoreCase("admin") || ut.equalsIgnoreCase("doctor") || ut.equalsIgnoreCase("hospital"))) {
            response.sendRedirect("AuthError.jsp");
            return;
        }
    } catch (Exception e) {
        response.sendRedirect("AuthError.jsp");
        return;
    }

    String opass = request.getParameter("T1");
    String newpass = request.getParameter("T2");
    String cpass = request.getParameter("T3");

    if (opass == null || opass.trim().isEmpty() ||
        newpass == null || newpass.trim().isEmpty() ||
        cpass == null || cpass.trim().isEmpty()) {
        response.sendRedirect("ChangePassword.jsp");
        return;
    }

    String state = "";
    if (!newpass.equals(cpass)) {
        state = "mismatch";
    } else {
        LoginModels obj = new LoginModels();
        obj.setEmail(e1);
        boolean ok = obj.changePassword(opass, newpass);
        state = ok ? "success" : "wrongold";
    }

    String backUrl = "index.jsp";
    if ("admin".equalsIgnoreCase(ut)) backUrl = "Admin/AdminHome.jsp";
    else if ("hospital".equalsIgnoreCase(ut)) backUrl = "Hospital/HospitalHome.jsp";
    else if ("doctor".equalsIgnoreCase(ut)) backUrl = "Doctor/DoctorHome.jsp";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Password Change Status – Healix</title>
</head>
<body style="background-color: var(--color-canvas); min-height: 100vh; display: flex; flex-direction: column;">

<%@include file="A1.jsp"%>

<main style="flex: 1; display: flex; align-items: center; justify-content: center; padding: 3rem 1.5rem;">
    <div class="cc-card" style="max-width: 500px; width: 100%; text-align: center; padding: 3rem 2rem;">
        <% if (state.equals("success")) { %>
        <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-success-bg); color: var(--color-success); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
            <i class="fa-solid fa-circle-check"></i>
        </div>
        <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem;">Password Updated Successfully!</h2>
        <p style="color: var(--color-muted); margin-bottom: 2rem; font-size: 0.9375rem;">Your account password has been updated in the system.</p>
        <div style="display: flex; gap: 0.75rem; justify-content: center;">
            <a href="<%=backUrl%>" class="cc-btn cc-btn-primary">Return to Dashboard</a>
            <a href="Login.jsp" class="cc-btn cc-btn-secondary">Log In Again</a>
        </div>

        <% } else if (state.equals("mismatch")) { %>
        <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-danger-bg); color: var(--color-danger); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
            <i class="fa-solid fa-triangle-exclamation"></i>
        </div>
        <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem;">Passwords Do Not Match</h2>
        <p style="color: var(--color-muted); margin-bottom: 2rem; font-size: 0.9375rem;">The new password and confirm password inputs were not identical.</p>
        <div style="display: flex; gap: 0.75rem; justify-content: center;">
            <a href="ChangePassword.jsp" class="cc-btn cc-btn-primary">Try Again</a>
            <a href="<%=backUrl%>" class="cc-btn cc-btn-secondary">Cancel</a>
        </div>

        <% } else { %>
        <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-danger-bg); color: var(--color-danger); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
            <i class="fa-solid fa-lock"></i>
        </div>
        <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem;">Incorrect Current Password</h2>
        <p style="color: var(--color-muted); margin-bottom: 2rem; font-size: 0.9375rem;">The current password you entered does not match your stored account password.</p>
        <div style="display: flex; gap: 0.75rem; justify-content: center;">
            <a href="ChangePassword.jsp" class="cc-btn cc-btn-primary">Try Again</a>
            <a href="<%=backUrl%>" class="cc-btn cc-btn-secondary">Cancel</a>
        </div>
        <% } %>
    </div>
</main>

<%@include file="A2.jsp"%>

</body>
</html>
