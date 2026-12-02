<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.DoctorModels"%>
<%@page import="java.util.ArrayList"%>
<%
    String docId = request.getParameter("H1");
    String docEmail = request.getParameter("H2");
    String hospEmail = request.getParameter("email_of_hospital");
    String search = request.getParameter("T1");
    if (search == null) search = "";

    DoctorModels doctor = null;
    if (docId != null && !docId.isEmpty()) {
        doctor = DoctorModels.getDoctorById(docId);
    } else if (docEmail != null && !docEmail.isEmpty()) {
        doctor = DoctorModels.getDoctorByEmail(docEmail);
    }

    ArrayList<DoctorModels> hospDocList = new ArrayList<>();
    if (doctor == null && hospEmail != null && !hospEmail.isEmpty()) {
        hospDocList = DoctorModels.searchDoctors(hospEmail, search);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%=doctor != null ? "Dr. " + doctor.getDoctor_name() : "Doctor Directory"%> – Healix Platform</title>
</head>
<body style="background-color: var(--color-canvas); min-height: 100vh; display: flex; flex-direction: column;">

<%@include file="../A1.jsp"%>

<main style="flex: 1; padding: 3rem 1.5rem; max-width: 1000px; margin: 0 auto; width: 100%;">
    <div style="margin-bottom: 1.5rem;">
        <a href="Find_Doctor.jsp" class="cc-btn cc-btn-ghost cc-btn-sm" style="padding-left: 0;">
            <i class="fa-solid fa-arrow-left"></i> Back to Specialist Directory
        </a>
    </div>

    <% if (doctor != null) { %>
    <!-- DETAILED VIEW OF SPECIFIC DOCTOR -->
    <div class="cc-card">
        <div style="display: flex; align-items: center; gap: 1.5rem; padding-bottom: 1.5rem; border-bottom: 1px solid var(--color-border); margin-bottom: 1.5rem;">
            <div style="width: 72px; height: 72px; border-radius: 50%; background-color: var(--color-plum-primary); color: #FFFFFF; display: flex; align-items: center; justify-content: center; font-size: 1.75rem; font-weight: 700;">
                D
            </div>
            <div>
                <h1 style="color: var(--color-dark-ink); font-size: 2rem;">Dr. <%=doctor.getDoctor_name()%></h1>
                <div style="display: flex; gap: 0.5rem; margin-top: 0.25rem;">
                    <span class="cc-badge cc-badge-plum"><%=doctor.getSpeciality()%></span>
                    <span class="cc-badge cc-badge-info"><%=doctor.getQualification()%></span>
                </div>
            </div>
        </div>

        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 1.5rem; margin-bottom: 2rem;">
            <div>
                <span style="font-size: 0.8rem; color: var(--color-muted); text-transform: uppercase; font-weight: 700;">Clinical Experience</span>
                <div style="font-size: 1rem; font-weight: 600; color: var(--color-dark-ink);"><%=doctor.getExperience()%> Years Practice</div>
            </div>

            <div>
                <span style="font-size: 0.8rem; color: var(--color-muted); text-transform: uppercase; font-weight: 700;">Operating Hours</span>
                <div style="font-size: 1rem; font-weight: 600; color: var(--color-dark-ink);"><i class="fa-regular fa-clock"></i> <%=doctor.getOpen_timing()%> - <%=doctor.getClose_timing()%></div>
            </div>

            <div>
                <span style="font-size: 0.8rem; color: var(--color-muted); text-transform: uppercase; font-weight: 700;">Contact Phone</span>
                <div style="font-size: 1rem; font-weight: 600; color: var(--color-dark-ink);"><i class="fa-solid fa-phone" style="color: var(--color-violet);"></i> <%=doctor.getContact()%></div>
            </div>

            <div>
                <span style="font-size: 0.8rem; color: var(--color-muted); text-transform: uppercase; font-weight: 700;">Hospital Affiliation Email</span>
                <div style="font-size: 1rem; font-weight: 600; color: var(--color-plum-primary);"><%=doctor.getEmail_of_hospital() != null ? doctor.getEmail_of_hospital() : "Direct Practice"%></div>
            </div>
        </div>

        <div style="background-color: var(--color-surface-soft); border-radius: var(--radius-md); padding: 1.25rem;">
            <h4 style="color: var(--color-dark-ink); font-size: 0.95rem; margin-bottom: 0.75rem;"><i class="fa-solid fa-calendar-days" style="color: var(--color-plum-primary); margin-right: 0.4rem;"></i> Active Consultation Schedule Days</h4>
            <div style="display: flex; gap: 0.5rem;">
                <span class="cc-day-badge <%=doctor.getMonday() == 1 ? "active" : ""%>">M</span>
                <span class="cc-day-badge <%=doctor.getTuesday() == 1 ? "active" : ""%>">T</span>
                <span class="cc-day-badge <%=doctor.getWednesday() == 1 ? "active" : ""%>">W</span>
                <span class="cc-day-badge <%=doctor.getThursday() == 1 ? "active" : ""%>">T</span>
                <span class="cc-day-badge <%=doctor.getFriday() == 1 ? "active" : ""%>">F</span>
                <span class="cc-day-badge <%=doctor.getSaturday() == 1 ? "active" : ""%>">S</span>
                <span class="cc-day-badge <%=doctor.getSunday() == 1 ? "active" : ""%>">S</span>
            </div>
        </div>
    </div>

    <% } else if (hospDocList != null && !hospDocList.isEmpty()) { %>
    <!-- HOSPITAL DOCTORS SEARCH LIST -->
    <div class="cc-card">
        <div class="cc-card-header">
            <h3 class="cc-card-title">Hospital Physician Directory (<%=hospDocList.size()%>)</h3>
        </div>

        <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 1.5rem;">
            <% for (DoctorModels d : hospDocList) { %>
            <div style="background-color: var(--color-surface-soft); border: 1px solid var(--color-border); border-radius: var(--radius-md); padding: 1.25rem;">
                <h4 style="color: var(--color-dark-ink); font-size: 1.1rem; margin-bottom: 0.3rem;">Dr. <%=d.getDoctor_name()%></h4>
                <span class="cc-badge cc-badge-plum" style="margin-bottom: 0.75rem;"><%=d.getSpeciality()%></span>
                <div style="font-size: 0.88rem; color: var(--color-text); margin-bottom: 0.85rem;">
                    Qualification: <%=d.getQualification()%> (<%=d.getExperience()%> yrs exp)
                </div>
                <a href="ShowDoctor.jsp?H1=<%=d.getDoctor_id()%>&H2=<%=d.getEmail()%>" class="cc-btn cc-btn-secondary cc-btn-sm cc-btn-block">
                    View Doctor Details
                </a>
            </div>
            <% } %>
        </div>
    </div>

    <% } else { %>
    <div class="cc-empty-state">
        <div class="cc-empty-icon"><i class="fa-solid fa-user-doctor"></i></div>
        <h3>Doctor Profile Not Found</h3>
        <p>No physician profile matching the specified criteria was found.</p>
        <a href="Find_Doctor.jsp" class="cc-btn cc-btn-primary">Return to Doctor Directory</a>
    </div>
    <% } %>
</main>

<%@include file="../A2.jsp"%>

</body>
</html>