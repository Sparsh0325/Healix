<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.AdminModels"%>
<jsp:useBean id="adm" class="vgt.models.AdminModels"/>
<jsp:setProperty name="adm" property="*"/>

<%@include file="B1.jsp"%>

<%
    String msg = "Admin Registration Failed";
    boolean isSuccess = false;
    
    int a = 0;
    try {
        a = adm.SaveAdmin();
    } catch(Exception e){}
    
    if (a == 1) {
        msg = "New Administrator Registered Successfully!";
        isSuccess = true;
    } else {
        msg = "Registration Failed. Please verify email uniqueness and matching passwords.";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Status – Healix Admin</title>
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
            <div class="cc-card" style="max-width: 520px; width: 100%; text-align: center; padding: 3rem 2rem;">
                <% if (isSuccess) { %>
                <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-success-bg); color: var(--color-success); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
                    <i class="fa-solid fa-circle-check"></i>
                </div>
                <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem;"><%=msg%></h2>
                <p style="color: var(--color-muted); margin-bottom: 2rem;">The new administrator account has been provisioned and added to logindata.</p>
                <div style="display: flex; gap: 0.75rem; justify-content: center;">
                    <a href="AdminHome.jsp" class="cc-btn cc-btn-primary">Return to Overview</a>
                    <a href="AdminRegistration.jsp" class="cc-btn cc-btn-secondary">Add Another Admin</a>
                </div>
                <% } else { %>
                <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-danger-bg); color: var(--color-danger); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
                    <i class="fa-solid fa-triangle-exclamation"></i>
                </div>
                <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem;">Registration Failed</h2>
                <p style="color: var(--color-muted); margin-bottom: 2rem;"><%=msg%></p>
                <div style="display: flex; gap: 0.75rem; justify-content: center;">
                    <a href="AdminRegistration.jsp" class="cc-btn cc-btn-primary">Try Again</a>
                    <a href="AdminHome.jsp" class="cc-btn cc-btn-secondary">Return to Overview</a>
                </div>
                <% } %>
            </div>
        </main>
    </div>
</div>

</body>
</html>
