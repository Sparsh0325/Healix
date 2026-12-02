<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.HospitalModels"%>
<jsp:useBean id="adm" class="vgt.models.HospitalModels"/>
<jsp:setProperty name="adm" property="*"/>
<%
    String msg = "Hospital Registration Failed";
    boolean isSuccess = false;
    
    int a = 0;
    try {
        a = adm.SaveHospital();
    } catch(Exception e) {}
    
    if (a == 1) {
        msg = "Hospital Registered Successfully!";
        isSuccess = true;
    } else {
        msg = "Registration Failed. Please ensure passwords match and email is unique.";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Status – Healix Platform</title>
</head>
<body style="background-color: var(--color-canvas); min-height: 100vh; display: flex; flex-direction: column;">

<%@include file="../A1.jsp"%>

<main style="flex: 1; display: flex; align-items: center; justify-content: center; padding: 3rem 1.5rem;">
    <div class="cc-card" style="max-width: 520px; width: 100%; text-align: center; padding: 3rem 2rem;">
        <% if (isSuccess) { %>
        <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-success-bg); color: var(--color-success); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
            <i class="fa-solid fa-building-circle-check"></i>
        </div>
        <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem;"><%=msg%></h2>
        <p style="color: var(--color-muted); margin-bottom: 2rem;">Your hospital institution account has been provisioned. You can now sign in to your hospital workspace.</p>
        <div style="display: flex; gap: 0.75rem; justify-content: center;">
            <a href="../Login.jsp" class="cc-btn cc-btn-primary">Sign In to Portal</a>
            <a href="../index.jsp" class="cc-btn cc-btn-secondary">Return to Home</a>
        </div>
        <% } else { %>
        <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-danger-bg); color: var(--color-danger); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
            <i class="fa-solid fa-triangle-exclamation"></i>
        </div>
        <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem;">Registration Failed</h2>
        <p style="color: var(--color-muted); margin-bottom: 2rem;"><%=msg%></p>
        <div style="display: flex; gap: 0.75rem; justify-content: center;">
            <a href="HospitalRegistration.jsp" class="cc-btn cc-btn-primary">Try Again</a>
            <a href="../index.jsp" class="cc-btn cc-btn-secondary">Return to Home</a>
        </div>
        <% } %>
    </div>
</main>

<%@include file="../A2.jsp"%>

</body>
</html>
