<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.HospitalModels"%>
<%@page import="vgt.models.DoctorModels"%>
<%@page import="java.util.ArrayList"%>
<%
    String hospital = request.getParameter("hospital");
    if (hospital == null) hospital = "";
    HospitalModels hospitalData = HospitalModels.getHospitalByName(hospital);
    ArrayList<DoctorModels> doctors = hospitalData == null
            ? new ArrayList<>() : DoctorModels.getDoctorsByHospital(hospitalData.getEmail());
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
        <% for (DoctorModels doctor : doctors) { count++; %>
        <div class="cc-card cc-card-hover" style="display: flex; flex-direction: column; justify-content: space-between;">
            <div>
                <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 0.75rem;">
                    <h3 style="font-size: 1.2rem; color: var(--color-dark-ink);">Dr. <%=doctor.getDoctor_name()%></h3>
                    <span class="cc-badge cc-badge-plum"><%=doctor.getSpeciality()%></span>
                </div>
                <div style="display: flex; flex-direction: column; gap: 0.5rem; font-size: 0.9rem; margin-bottom: 1.25rem;">
                    <div><strong>Qualification:</strong> <%=doctor.getQualification()%></div>
                    <div><strong>Experience:</strong> <%=doctor.getExperience()%> Years Clinical Practice</div>
                    <% if (doctor.getOpen_timing() != null && doctor.getClose_timing() != null) { %>
                    <div style="color: var(--color-muted);"><i class="fa-regular fa-clock"></i> Hours: <%=doctor.getOpen_timing()%> - <%=doctor.getClose_timing()%></div>
                    <% } %>
                </div>
            </div>
            <div style="border-top: 1px solid var(--color-surface-soft); padding-top: 1rem;">
                <a href="../Doctor/ShowDoctor.jsp?H1=<%=java.net.URLEncoder.encode(doctor.getDoctor_id(), java.nio.charset.StandardCharsets.UTF_8)%>&H2=<%=java.net.URLEncoder.encode(doctor.getEmail(), java.nio.charset.StandardCharsets.UTF_8)%>" class="cc-btn cc-btn-secondary cc-btn-sm cc-btn-block">
                    <i class="fa-solid fa-user-doctor"></i> View Full Doctor Profile
                </a>
            </div>
        </div>
        <% } %>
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
