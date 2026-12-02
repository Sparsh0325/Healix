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
    <title>Doctor Dashboard – Healix Workspace</title>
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
                    <h1>Dr. <%=doctorName%> Workspace</h1>
                    <p class="cc-page-subtitle">Personal physician dashboard, practice schedule, and professional profile.</p>
                </div>
                <div>
                    <a href="EditDoctor.jsp?H1=<%=doctor.getDoctor_id()%>&H2=<%=doctor.getEmail()%>" class="cc-btn cc-btn-primary">
                        <i class="fa-solid fa-pen-to-square"></i> Edit Profile
                    </a>
                </div>
            </div>

            <!-- STATS / OVERVIEW -->
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 1.5rem; margin-bottom: 2rem;">
                <div class="cc-stat-card">
                    <div class="cc-stat-icon">
                        <i class="fa-solid fa-stethoscope"></i>
                    </div>
                    <div>
                        <div style="font-size: 1.15rem; font-weight: 700; color: var(--color-dark-ink);"><%=doctor.getSpeciality()%></div>
                        <div class="cc-stat-label">Medical Speciality</div>
                    </div>
                </div>

                <div class="cc-stat-card">
                    <div class="cc-stat-icon" style="background-color: var(--color-info-bg); color: var(--color-info);">
                        <i class="fa-solid fa-clock"></i>
                    </div>
                    <div>
                        <div style="font-size: 1.15rem; font-weight: 700; color: var(--color-dark-ink);"><%=doctor.getOpen_timing()%> - <%=doctor.getClose_timing()%></div>
                        <div class="cc-stat-label">Practice Hours</div>
                    </div>
                </div>

                <div class="cc-stat-card">
                    <div class="cc-stat-icon" style="background-color: var(--color-success-bg); color: var(--color-success);">
                        <i class="fa-solid fa-award"></i>
                    </div>
                    <div>
                        <div style="font-size: 1.15rem; font-weight: 700; color: var(--color-dark-ink);"><%=doctor.getExperience()%> Years</div>
                        <div class="cc-stat-label">Clinical Experience</div>
                    </div>
                </div>
            </div>

            <!-- PROFILE & SCHEDULE CARDS -->
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.75rem;">
                <!-- Profile Card -->
                <div class="cc-card">
                    <div class="cc-card-header">
                        <h3 class="cc-card-title"><i class="fa-solid fa-user-doctor" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i> Physician Identity</h3>
                        <span class="cc-badge cc-badge-plum">Doctor ID: <%=doctor.getDoctor_id()%></span>
                    </div>

                    <div style="display: flex; flex-direction: column; gap: 1rem; font-size: 0.92rem;">
                        <div style="display: flex; justify-content: space-between;">
                            <span style="color: var(--color-muted);">Full Name:</span>
                            <strong>Dr. <%=doctor.getDoctor_name()%></strong>
                        </div>

                        <div style="display: flex; justify-content: space-between;">
                            <span style="color: var(--color-muted);">Qualification:</span>
                            <strong><%=doctor.getQualification()%></strong>
                        </div>

                        <div style="display: flex; justify-content: space-between;">
                            <span style="color: var(--color-muted);">Direct Phone:</span>
                            <strong><%=doctor.getContact()%></strong>
                        </div>

                        <div style="display: flex; justify-content: space-between;">
                            <span style="color: var(--color-muted);">Email Credential:</span>
                            <strong><%=doctor.getEmail()%></strong>
                        </div>

                        <div style="display: flex; justify-content: space-between;">
                            <span style="color: var(--color-muted);">Affiliated Hospital Email:</span>
                            <span style="font-weight: 600; color: var(--color-plum-primary);"><%=doctor.getEmail_of_hospital()%></span>
                        </div>
                    </div>
                </div>

                <!-- Schedule & Quick Actions Card -->
                <div class="cc-card">
                    <div class="cc-card-header">
                        <h3 class="cc-card-title"><i class="fa-solid fa-calendar-days" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i> Weekly Consultation Days</h3>
                    </div>

                    <div style="margin-bottom: 1.5rem;">
                        <p style="font-size: 0.88rem; color: var(--color-muted); margin-bottom: 0.85rem;">Active consultation days highlighted in primary brand purple:</p>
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

                    <div style="display: flex; flex-direction: column; gap: 0.75rem;">
                        <a href="DoctorProfile.jsp" class="cc-btn cc-btn-secondary cc-btn-block">
                            <i class="fa-solid fa-id-card"></i> View Public Profile View
                        </a>
                        <a href="EditDoctor.jsp?H1=<%=doctor.getDoctor_id()%>&H2=<%=doctor.getEmail()%>" class="cc-btn cc-btn-outline cc-btn-block">
                            <i class="fa-solid fa-pen-to-square"></i> Update Working Days &amp; Profile
                        </a>
                        <a href="../ChangePassword.jsp" class="cc-btn cc-btn-ghost cc-btn-block">
                            <i class="fa-solid fa-key"></i> Change Password
                        </a>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

</body>
</html>