<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.DoctorModels"%>
<jsp:useBean id="doc" class="vgt.models.DoctorModels"/>
<jsp:setProperty name="doc" property="*"/>
<%
    DoctorModels obj = new DoctorModels();
    obj.setDoctor_id(request.getParameter("doctor_id"));
    obj.setDoctor_name(request.getParameter("doctor_name"));
    obj.setSpeciality(request.getParameter("speciality"));
    obj.setQualification(request.getParameter("qualification"));
    obj.setExperience(request.getParameter("experience"));
    obj.setOpen_timing(request.getParameter("open_timing"));
    obj.setClose_timing(request.getParameter("close_timing"));
    obj.setContact(request.getParameter("contact"));
    obj.setEmail(request.getParameter("email"));
    obj.setEmail_of_hospital(request.getParameter("email_of_hospital"));
    obj.setPassword(request.getParameter("password"));

    obj.setMonday(request.getParameter("monday") == null ? 0 : 1);
    obj.setTuesday(request.getParameter("tuesday") == null ? 0 : 1);
    obj.setWednesday(request.getParameter("wednesday") == null ? 0 : 1);
    obj.setThursday(request.getParameter("thursday") == null ? 0 : 1);
    obj.setFriday(request.getParameter("friday") == null ? 0 : 1);
    obj.setSaturday(request.getParameter("saturday") == null ? 0 : 1);
    obj.setSunday(request.getParameter("sunday") == null ? 0 : 1);

    boolean isSuccess = false;
    int a = 0;
    try {
        a = obj.UpdateDoctor();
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
    <title>Doctor Profile Update – Healix</title>
</head>
<body style="background-color: var(--color-canvas); min-height: 100vh; display: flex; flex-direction: column;">

<%@include file="../A1.jsp"%>

<main style="flex: 1; display: flex; align-items: center; justify-content: center; padding: 3rem 1.5rem;">
    <div class="cc-card" style="max-width: 500px; width: 100%; text-align: center; padding: 3rem 2rem;">
        <% if (isSuccess) { %>
        <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-success-bg); color: var(--color-success); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
            <i class="fa-solid fa-circle-check"></i>
        </div>
        <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem;">Doctor Updated Successfully</h2>
        <p style="color: var(--color-muted); margin-bottom: 2rem;">Physician profile details and consultation schedules have been updated.</p>
        <div style="display: flex; gap: 0.75rem; justify-content: center;">
            <a href="DoctorHome.jsp" class="cc-btn cc-btn-primary">Return to Dashboard</a>
            <a href="DoctorProfile.jsp" class="cc-btn cc-btn-secondary">View Profile</a>
        </div>
        <% } else { %>
        <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-danger-bg); color: var(--color-danger); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
            <i class="fa-solid fa-triangle-exclamation"></i>
        </div>
        <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem;">Update Failed</h2>
        <p style="color: var(--color-muted); margin-bottom: 2rem;">An error occurred while updating physician profile information.</p>
        <div style="display: flex; gap: 0.75rem; justify-content: center;">
            <a href="DoctorHome.jsp" class="cc-btn cc-btn-primary">Return to Dashboard</a>
        </div>
        <% } %>
    </div>
</main>

<%@include file="../A2.jsp"%>

</body>
</html>