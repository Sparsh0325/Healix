<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.HospitalModels"%>
<jsp:useBean id="hos" class="vgt.models.HospitalModels"/>
<jsp:setProperty name="hos" property="*"/>
<%
    boolean isSuccess = false;
    int a = 0;
    try {
        a = hos.UpdateHospital();
    } catch(Exception e) {}

    if (a == 1) {
        isSuccess = true;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hospital Update Status – Healix</title>
</head>
<body style="background-color: var(--color-canvas); min-height: 100vh; display: flex; flex-direction: column;">

<%@include file="../A1.jsp"%>

<main style="flex: 1; display: flex; align-items: center; justify-content: center; padding: 3rem 1.5rem;">
    <div class="cc-card" style="max-width: 500px; width: 100%; text-align: center; padding: 3rem 2rem;">
        <% if (isSuccess) { %>
        <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-success-bg); color: var(--color-success); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
            <i class="fa-solid fa-circle-check"></i>
        </div>
        <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem;">Hospital Updated Successfully</h2>
        <p style="color: var(--color-muted); margin-bottom: 2rem;">Hospital information and logindata credentials have been saved.</p>
        <div style="display: flex; gap: 0.75rem; justify-content: center;">
            <a href="HospitalHome.jsp" class="cc-btn cc-btn-primary">Return to Workspace</a>
            <a href="../Admin/AdminShowHospital.jsp" class="cc-btn cc-btn-secondary">Admin Hospitals List</a>
        </div>
        <% } else { %>
        <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-danger-bg); color: var(--color-danger); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
            <i class="fa-solid fa-triangle-exclamation"></i>
        </div>
        <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem;">Hospital Update Failed</h2>
        <p style="color: var(--color-muted); margin-bottom: 2rem;">An error occurred while updating the hospital record.</p>
        <div style="display: flex; gap: 0.75rem; justify-content: center;">
            <a href="HospitalHome.jsp" class="cc-btn cc-btn-primary">Return to Workspace</a>
        </div>
        <% } %>
    </div>
</main>

<%@include file="../A2.jsp"%>

</body>
</html>