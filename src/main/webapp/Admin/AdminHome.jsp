<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.AdminModels"%>
<%@page import="vgt.models.HospitalModels"%>
<%@page import="vgt.models.DoctorModels"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.HashSet"%>

<%@include file="B1.jsp"%>

<%
    AdminModels admin = AdminModels.getAdminByEmail(e1);
    String adminName = (admin != null && admin.getAdmname() != null) ? admin.getAdmname() : "Administrator";

    int totalHospitals = 0;
    int totalDoctors = 0;
    int totalSpecialities = 0;

    ArrayList<HospitalModels> hospitalsList = new ArrayList<>();
    try {
        hospitalsList = HospitalModels.getHospitals();
        if (hospitalsList != null) totalHospitals = hospitalsList.size();
        
        ArrayList<DoctorModels> doctorsList = DoctorModels.getDoctors();
        if (doctorsList != null) {
            totalDoctors = doctorsList.size();
            HashSet<String> specSet = new HashSet<>();
            for (DoctorModels d : doctorsList) {
                if (d.getSpeciality() != null && !d.getSpeciality().trim().isEmpty()) {
                    specSet.add(d.getSpeciality().trim().toLowerCase());
                }
            }
            totalSpecialities = specSet.size();
        }
    } catch (Exception e) {}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Overview – Healix Platform</title>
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

        <main class="cc-content-body">
            <div class="cc-page-header">
                <div class="cc-page-title-group">
                    <h1>Welcome back, <%=adminName%></h1>
                    <p class="cc-page-subtitle">Real-time system overview and healthcare network metrics.</p>
                </div>
                <div>
                    <a href="AdminRegistration.jsp" class="cc-btn cc-btn-secondary">
                        <i class="fa-solid fa-user-plus"></i> Register New Admin
                    </a>
                    <a href="../Hospital/HospitalRegistration.jsp" class="cc-btn cc-btn-primary">
                        <i class="fa-solid fa-plus-circle"></i> Onboard Hospital
                    </a>
                </div>
            </div>

            <!-- METRIC CARDS -->
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 1.5rem; margin-bottom: 2rem;">
                <div class="cc-stat-card">
                    <div class="cc-stat-icon">
                        <i class="fa-solid fa-hospital"></i>
                    </div>
                    <div>
                        <div class="cc-stat-number"><%=totalHospitals%></div>
                        <div class="cc-stat-label">Total Registered Hospitals</div>
                    </div>
                </div>

                <div class="cc-stat-card">
                    <div class="cc-stat-icon" style="background-color: var(--color-info-bg); color: var(--color-info);">
                        <i class="fa-solid fa-user-doctor"></i>
                    </div>
                    <div>
                        <div class="cc-stat-number"><%=totalDoctors%></div>
                        <div class="cc-stat-label">Associated Clinical Doctors</div>
                    </div>
                </div>

                <div class="cc-stat-card">
                    <div class="cc-stat-icon" style="background-color: var(--color-success-bg); color: var(--color-success);">
                        <i class="fa-solid fa-stethoscope"></i>
                    </div>
                    <div>
                        <div class="cc-stat-number"><%=totalSpecialities%></div>
                        <div class="cc-stat-label">Active Specialities</div>
                    </div>
                </div>
            </div>

            <!-- MANAGEMENT SHORTCUTS & TABLES -->
            <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 1.75rem;">
                <div class="cc-card">
                    <div class="cc-card-header">
                        <h3 class="cc-card-title"><i class="fa-solid fa-hospital" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i> Hospital Directory Overview</h3>
                        <a href="AdminShowHospital.jsp" class="cc-btn cc-btn-ghost cc-btn-sm">View All (<%=totalHospitals%>)</a>
                    </div>

                    <% if (hospitalsList == null || hospitalsList.isEmpty()) { %>
                    <div class="cc-empty-state">
                        <div class="cc-empty-icon"><i class="fa-solid fa-hospital-user"></i></div>
                        <h3>No Hospitals Registered</h3>
                        <p>No hospital records currently exist in the database.</p>
                        <a href="../Hospital/HospitalRegistration.jsp" class="cc-btn cc-btn-primary cc-btn-sm">
                            <i class="fa-solid fa-plus"></i> Onboard First Hospital
                        </a>
                    </div>
                    <% } else { %>
                    <div class="cc-table-container">
                        <table class="cc-table">
                            <thead>
                                <tr>
                                    <th>Hospital Name</th>
                                    <th>Type</th>
                                    <th>Address</th>
                                    <th>Hours</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    int limit = Math.min(hospitalsList.size(), 5);
                                    for (int i = 0; i < limit; i++) {
                                        HospitalModels h = hospitalsList.get(i);
                                %>
                                <tr>
                                    <td><strong><%=h.getHosp_name()%></strong></td>
                                    <td><span class="cc-badge cc-badge-plum"><%=h.getType() != null ? h.getType() : "General"%></span></td>
                                    <td><%=h.getAddress() != null ? h.getAddress() : "N/A"%></td>
                                    <td><i class="fa-regular fa-clock" style="color: var(--color-muted);"></i> <%=h.getOpen_timing()%> - <%=h.getClose_timing()%></td>
                                    <td>
                                        <a href="../Hospital/ShowHospital.jsp?H1=<%=h.getHospital_id()%>&H2=<%=h.getEmail()%>" class="cc-btn cc-btn-outline cc-btn-sm">
                                            Details
                                        </a>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                    <% } %>
                </div>

                <!-- SYSTEM STATUS -->
                <div class="cc-card">
                    <div class="cc-card-header">
                        <h3 class="cc-card-title"><i class="fa-solid fa-server" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i> System Status</h3>
                        <span class="cc-badge cc-badge-success">Active</span>
                    </div>

                    <div style="display: flex; flex-direction: column; gap: 1rem; font-size: 0.9rem;">
                        <div style="display: flex; justify-content: space-between; padding-bottom: 0.75rem; border-bottom: 1px solid var(--color-surface-soft);">
                            <span style="color: var(--color-muted);"><i class="fa-solid fa-database" style="margin-right: 0.4rem;"></i> Database Engine</span>
                            <strong>MySQL 8+ / Connector-J</strong>
                        </div>

                        <div style="display: flex; justify-content: space-between; padding-bottom: 0.75rem; border-bottom: 1px solid var(--color-surface-soft);">
                            <span style="color: var(--color-muted);"><i class="fa-solid fa-shield" style="margin-right: 0.4rem;"></i> Session Auth</span>
                            <strong>Protected (Admin)</strong>
                        </div>

                        <div style="display: flex; justify-content: space-between; padding-bottom: 0.75rem; border-bottom: 1px solid var(--color-surface-soft);">
                            <span style="color: var(--color-muted);"><i class="fa-solid fa-user-gear" style="margin-right: 0.4rem;"></i> Logged Email</span>
                            <span style="word-break: break-all;"><%=e1%></span>
                        </div>

                        <div style="margin-top: 0.5rem; display: flex; flex-direction: column; gap: 0.5rem;">
                            <a href="AdminProfile.jsp" class="cc-btn cc-btn-secondary cc-btn-block cc-btn-sm">
                                <i class="fa-solid fa-user-gear"></i> Manage Admin Account
                            </a>
                            <a href="SpecialityStatus.jsp" class="cc-btn cc-btn-outline cc-btn-block cc-btn-sm">
                                <i class="fa-solid fa-list-check"></i> View Speciality Status
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

</body>
</html>