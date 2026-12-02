<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.DoctorModels"%>
<%@page import="vgt.models.HospitalModels"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.util.Map"%>

<%@include file="B1.jsp"%>

<%
    Map<String, Integer> specialityCounts = new HashMap<>();
    int totalDoctorCount = 0;

    try {
        ArrayList<DoctorModels> docs = DoctorModels.getDoctors();
        if (docs != null) {
            totalDoctorCount = docs.size();
            for (DoctorModels d : docs) {
                String spec = d.getSpeciality();
                if (spec == null || spec.trim().isEmpty()) {
                    spec = "General Medicine";
                } else {
                    spec = spec.trim();
                }
                specialityCounts.put(spec, specialityCounts.getOrDefault(spec, 0) + 1);
            }
        }
    } catch (Exception e) {}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Speciality Status – Healix Admin</title>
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
                    <h1>Medical Specialities Overview</h1>
                    <p class="cc-page-subtitle">Breakdown of active clinical disciplines and physician distribution across the network.</p>
                </div>
                <div>
                    <a href="../Doctor/Find_Doctor.jsp" class="cc-btn cc-btn-primary">
                        <i class="fa-solid fa-user-doctor"></i> View Doctor Directory
                    </a>
                </div>
            </div>

            <!-- SPECIALITY SUMMARY CARDS -->
            <div class="cc-card" style="margin-bottom: 1.75rem;">
                <div class="cc-card-header">
                    <h3 class="cc-card-title"><i class="fa-solid fa-notes-medical" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i> Network Speciality Distribution</h3>
                    <span class="cc-badge cc-badge-plum"><%=specialityCounts.size()%> Disciplines</span>
                </div>

                <% if (specialityCounts.isEmpty()) { %>
                <div class="cc-empty-state">
                    <div class="cc-empty-icon"><i class="fa-solid fa-stethoscope"></i></div>
                    <h3>No Specialities Registered</h3>
                    <p>No physician records with medical specialities are currently listed in the system.</p>
                </div>
                <% } else { %>
                <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(220px, 1fr)); gap: 1.25rem;">
                    <% for (Map.Entry<String, Integer> entry : specialityCounts.entrySet()) { %>
                    <div style="background-color: var(--color-surface-soft); border: 1px solid var(--color-border); border-radius: var(--radius-md); padding: 1.25rem; display: flex; align-items: center; justify-content: space-between;">
                        <div>
                            <strong style="font-size: 1rem; color: var(--color-dark-ink); display: block;"><%=entry.getKey()%></strong>
                            <span style="font-size: 0.8rem; color: var(--color-muted);">Physicians</span>
                        </div>
                        <div style="font-size: 1.5rem; font-weight: 800; color: var(--color-plum-primary); background: #FFFFFF; width: 42px; height: 42px; border-radius: 50%; display: flex; align-items: center; justify-content: center; box-shadow: var(--shadow-sm);">
                            <%=entry.getValue()%>
                        </div>
                    </div>
                    <% } %>
                </div>
                <% } %>
            </div>
        </main>
    </div>
</div>

</body>
</html>