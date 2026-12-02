<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.DoctorModels"%>

<%@include file="C1.jsp"%>

<%
    DoctorModels doctor = DoctorModels.getDoctorByEmail(e1);
    if (doctor == null) {
        response.sendRedirect("../AuthError.jsp");
        return;
    }

    String doctorName = (doctor.getDoctor_name() != null) ? doctor.getDoctor_name() : "Practitioner";
    request.setAttribute("doctorName", doctorName);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dr. <%=doctorName%> Profile – Healix Platform</title>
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

        <main class="cc-content-body">
            <div class="cc-page-header">
                <div class="cc-page-title-group">
                    <h1>Physician Profile</h1>
                    <p class="cc-page-subtitle">Full clinical details, credentials, and practice information.</p>
                </div>
                <div style="display: flex; gap: 0.75rem;">
                    <a href="DoctorHome.jsp" class="cc-btn cc-btn-secondary">
                        <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
                    </a>
                    <a href="EditDoctor.jsp?H1=<%=doctor.getDoctor_id()%>&H2=<%=doctor.getEmail()%>" class="cc-btn cc-btn-primary">
                        <i class="fa-solid fa-pen-to-square"></i> Edit Profile
                    </a>
                </div>
            </div>

            <div class="cc-card" style="max-width: 800px; margin: 0 auto;">
                <div style="display: flex; align-items: center; gap: 1.5rem; padding-bottom: 1.75rem; border-bottom: 1px solid var(--color-border); margin-bottom: 1.75rem;">
                    <div style="width: 72px; height: 72px; border-radius: 50%; background-color: var(--color-plum-primary); color: #FFFFFF; display: flex; align-items: center; justify-content: center; font-size: 1.75rem; font-weight: 700;">
                        <%=doctorName.substring(0, 1).toUpperCase()%>
                    </div>
                    <div>
                        <h2 style="color: var(--color-dark-ink); font-size: 1.6rem;">Dr. <%=doctorName%></h2>
                        <div style="display: flex; gap: 0.5rem; margin-top: 0.25rem;">
                            <span class="cc-badge cc-badge-plum"><%=doctor.getSpeciality()%></span>
                            <span class="cc-badge cc-badge-info"><%=doctor.getQualification()%></span>
                        </div>
                    </div>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; margin-bottom: 2rem;">
                    <div>
                        <span style="font-size: 0.8rem; color: var(--color-muted); text-transform: uppercase; font-weight: 700;">Doctor ID Number</span>
                        <div style="font-size: 1rem; font-weight: 600; color: var(--color-dark-ink);"><%=doctor.getDoctor_id()%></div>
                    </div>

                    <div>
                        <span style="font-size: 0.8rem; color: var(--color-muted); text-transform: uppercase; font-weight: 700;">Clinical Experience</span>
                        <div style="font-size: 1rem; font-weight: 600; color: var(--color-dark-ink);"><%=doctor.getExperience()%> Years Practice</div>
                    </div>

                    <div>
                        <span style="font-size: 0.8rem; color: var(--color-muted); text-transform: uppercase; font-weight: 700;">Direct Phone Contact</span>
                        <div style="font-size: 1rem; font-weight: 600; color: var(--color-dark-ink);"><%=doctor.getContact()%></div>
                    </div>

                    <div>
                        <span style="font-size: 0.8rem; color: var(--color-muted); text-transform: uppercase; font-weight: 700;">Email Credential</span>
                        <div style="font-size: 1rem; font-weight: 600; color: var(--color-dark-ink);"><%=doctor.getEmail()%></div>
                    </div>

                    <div>
                        <span style="font-size: 0.8rem; color: var(--color-muted); text-transform: uppercase; font-weight: 700;">Affiliated Hospital Email</span>
                        <div style="font-size: 1rem; font-weight: 600; color: var(--color-plum-primary);"><%=doctor.getEmail_of_hospital()%></div>
                    </div>

                    <div>
                        <span style="font-size: 0.8rem; color: var(--color-muted); text-transform: uppercase; font-weight: 700;">Daily Operating Hours</span>
                        <div style="font-size: 1rem; font-weight: 600; color: var(--color-dark-ink);"><i class="fa-regular fa-clock"></i> <%=doctor.getOpen_timing()%> - <%=doctor.getClose_timing()%></div>
                    </div>
                </div>

                <div style="background-color: var(--color-surface-soft); border-radius: var(--radius-md); padding: 1.25rem; margin-bottom: 2rem;">
                    <h4 style="color: var(--color-dark-ink); font-size: 0.95rem; margin-bottom: 0.75rem;"><i class="fa-solid fa-calendar-days" style="color: var(--color-plum-primary); margin-right: 0.4rem;"></i> Weekly Consultation Days</h4>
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

                <div style="display: flex; gap: 1rem; justify-content: flex-end;">
                    <a href="EditDoctor.jsp?H1=<%=doctor.getDoctor_id()%>&H2=<%=doctor.getEmail()%>" class="cc-btn cc-btn-primary">
                        <i class="fa-solid fa-pen-to-square"></i> Edit Profile Information
                    </a>
                </div>
            </div>
        </main>
    </div>
</div>

</body>
</html>