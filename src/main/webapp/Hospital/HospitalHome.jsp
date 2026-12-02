<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.HospitalModels"%>
<%@page import="vgt.models.DoctorModels"%>
<%@page import="java.util.ArrayList"%>

<%@include file="D1.jsp"%>

<%
    HospitalModels hospital = HospitalModels.getHospitalByEmail(e1);
    if (hospital == null) {
        response.sendRedirect("../AuthError.jsp");
        return;
    }

    String hospitalName = hospital.getHosp_name();
    request.setAttribute("hospitalName", hospitalName);

    ArrayList<DoctorModels> hospitalDoctors = new ArrayList<>();
    try {
        hospitalDoctors = DoctorModels.getDoctorsByHospital(hospital.getEmail());
    } catch (Exception e) {}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hospital Dashboard – Healix Workspace</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../css/healix.css">
    <link rel="stylesheet" href="Components/HospitalLayout.css">
</head>
<body>

<div class="cc-app-shell">
    <jsp:include page="Components/HospitalSidebar.jsp"/>

    <div class="cc-main-wrapper">
        <jsp:include page="Components/HospitalTopbar.jsp"/>

        <main class="cc-content-body">
            <div class="cc-page-header">
                <div class="cc-page-title-group">
                    <h1><%=hospitalName%> Management</h1>
                    <p class="cc-page-subtitle">Hospital profile, operational hours, and affiliated physician roster.</p>
                </div>
                <div style="display: flex; gap: 0.75rem;">
                    <a href="EditHospital.jsp?H1=<%=hospital.getHospital_id()%>&H2=<%=hospital.getEmail()%>" class="cc-btn cc-btn-secondary">
                        <i class="fa-solid fa-pen-to-square"></i> Edit Profile
                    </a>
                    <a href="../Doctor/DoctorRegistration.jsp" class="cc-btn cc-btn-primary">
                        <i class="fa-solid fa-user-plus"></i> Add Doctor
                    </a>
                </div>
            </div>

            <!-- HOSPITAL METRIC & OVERVIEW -->
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 1.5rem; margin-bottom: 2rem;">
                <div class="cc-stat-card">
                    <div class="cc-stat-icon">
                        <i class="fa-solid fa-user-doctor"></i>
                    </div>
                    <div>
                        <div class="cc-stat-number"><%=hospitalDoctors != null ? hospitalDoctors.size() : 0%></div>
                        <div class="cc-stat-label">Affiliated Doctors</div>
                    </div>
                </div>

                <div class="cc-stat-card">
                    <div class="cc-stat-icon" style="background-color: var(--color-info-bg); color: var(--color-info);">
                        <i class="fa-solid fa-clock"></i>
                    </div>
                    <div>
                        <div style="font-size: 1.15rem; font-weight: 700; color: var(--color-dark-ink);"><%=hospital.getOpen_timing()%> - <%=hospital.getClose_timing()%></div>
                        <div class="cc-stat-label">Operating Schedule</div>
                    </div>
                </div>

                <div class="cc-stat-card">
                    <div class="cc-stat-icon" style="background-color: var(--color-success-bg); color: var(--color-success);">
                        <i class="fa-solid fa-award"></i>
                    </div>
                    <div>
                        <div style="font-size: 1.15rem; font-weight: 700; color: var(--color-dark-ink);"><%=hospital.getYear_of_trust() != null ? hospital.getYear_of_trust() : "Established"%></div>
                        <div class="cc-stat-label">Year of Trust</div>
                    </div>
                </div>
            </div>

            <!-- HOSPITAL DETAILS AND DOCTORS ROSTER -->
            <div style="display: grid; grid-template-columns: 1fr 2fr; gap: 1.75rem;">
                <!-- Hospital Summary Card -->
                <div class="cc-card">
                    <div class="cc-card-header">
                        <h3 class="cc-card-title"><i class="fa-solid fa-hospital" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i> Hospital Details</h3>
                    </div>

                    <div style="display: flex; flex-direction: column; gap: 1rem; font-size: 0.9rem;">
                        <div>
                            <span style="color: var(--color-muted); font-size: 0.8rem; text-transform: uppercase; font-weight: 700; letter-spacing: 0.5px;">Institution Name</span>
                            <div style="font-weight: 700; font-size: 1.05rem; color: var(--color-dark-ink);"><%=hospital.getHosp_name()%></div>
                        </div>

                        <div>
                            <span style="color: var(--color-muted); font-size: 0.8rem; text-transform: uppercase; font-weight: 700; letter-spacing: 0.5px;">Category / Type</span>
                            <div><span class="cc-badge cc-badge-plum"><%=hospital.getType()%></span></div>
                        </div>

                        <div>
                            <span style="color: var(--color-muted); font-size: 0.8rem; text-transform: uppercase; font-weight: 700; letter-spacing: 0.5px;">Contact Phone</span>
                            <div><i class="fa-solid fa-phone" style="color: var(--color-muted); width: 16px;"></i> <%=hospital.getContact()%></div>
                        </div>

                        <div>
                            <span style="color: var(--color-muted); font-size: 0.8rem; text-transform: uppercase; font-weight: 700; letter-spacing: 0.5px;">Official Email</span>
                            <div><i class="fa-solid fa-envelope" style="color: var(--color-muted); width: 16px;"></i> <%=hospital.getEmail()%></div>
                        </div>

                        <div>
                            <span style="color: var(--color-muted); font-size: 0.8rem; text-transform: uppercase; font-weight: 700; letter-spacing: 0.5px;">Physical Address</span>
                            <div><i class="fa-solid fa-location-dot" style="color: var(--color-muted); width: 16px;"></i> <%=hospital.getAddress()%></div>
                        </div>
                    </div>
                </div>

                <!-- Doctors List Card -->
                <div class="cc-card">
                    <div class="cc-card-header">
                        <h3 class="cc-card-title"><i class="fa-solid fa-user-doctor" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i> Affiliated Doctors Roster</h3>
                        <a href="../Doctor/DoctorRegistration.jsp" class="cc-btn cc-btn-primary cc-btn-sm"><i class="fa-solid fa-plus"></i> Add Doctor</a>
                    </div>

                    <% if (hospitalDoctors == null || hospitalDoctors.isEmpty()) { %>
                    <div class="cc-empty-state">
                        <div class="cc-empty-icon"><i class="fa-solid fa-user-nurse"></i></div>
                        <h3>No Affiliated Doctors Registered</h3>
                        <p>Register physicians under this hospital to display their operational schedules.</p>
                        <a href="../Doctor/DoctorRegistration.jsp" class="cc-btn cc-btn-secondary cc-btn-sm"><i class="fa-solid fa-plus"></i> Register First Doctor</a>
                    </div>
                    <% } else { %>
                    <div class="cc-table-container">
                        <table class="cc-table">
                            <thead>
                                <tr>
                                    <th>Doctor Name</th>
                                    <th>Speciality</th>
                                    <th>Qualification</th>
                                    <th>Schedule Days</th>
                                    <th style="text-align: right;">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (DoctorModels doc : hospitalDoctors) { %>
                                <tr>
                                    <td>
                                        <strong>Dr. <%=doc.getDoctor_name()%></strong><br>
                                        <span style="font-size: 0.78rem; color: var(--color-muted);"><%=doc.getEmail()%></span>
                                    </td>
                                    <td><span class="cc-badge cc-badge-plum"><%=doc.getSpeciality()%></span></td>
                                    <td><%=doc.getQualification()%> (<%=doc.getExperience()%> yrs)</td>
                                    <td>
                                        <div style="display: flex; gap: 2px;">
                                            <span class="cc-day-badge <%=doc.getMonday() == 1 ? "active" : ""%>">M</span>
                                            <span class="cc-day-badge <%=doc.getTuesday() == 1 ? "active" : ""%>">T</span>
                                            <span class="cc-day-badge <%=doc.getWednesday() == 1 ? "active" : ""%>">W</span>
                                            <span class="cc-day-badge <%=doc.getThursday() == 1 ? "active" : ""%>">T</span>
                                            <span class="cc-day-badge <%=doc.getFriday() == 1 ? "active" : ""%>">F</span>
                                            <span class="cc-day-badge <%=doc.getSaturday() == 1 ? "active" : ""%>">S</span>
                                            <span class="cc-day-badge <%=doc.getSunday() == 1 ? "active" : ""%>">S</span>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="cc-table-actions" style="justify-content: flex-end;">
                                            <a href="../Doctor/ShowDoctor.jsp?H1=<%=doc.getDoctor_id()%>&H2=<%=doc.getEmail()%>" class="cc-btn cc-btn-secondary cc-btn-sm">Profile</a>
                                            <a href="../Doctor/EditDoctor.jsp?H1=<%=doc.getDoctor_id()%>&H2=<%=doc.getEmail()%>" class="cc-btn cc-btn-outline cc-btn-sm">Edit</a>
                                        </div>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                    <% } %>
                </div>
            </div>
        </main>
    </div>
</div>

</body>
</html>