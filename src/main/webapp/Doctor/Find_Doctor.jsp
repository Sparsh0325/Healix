<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.HashSet"%>
<%@page import="vgt.models.DoctorModels"%>
<%
    String search = request.getParameter("search");
    if (search == null) search = request.getParameter("T1");
    if (search == null) search = request.getParameter("q");
    if (search == null) search = "";

    String specFilter = request.getParameter("speciality");
    if (specFilter == null) specFilter = "";

    ArrayList<DoctorModels> allDoctors = new ArrayList<>();
    ArrayList<DoctorModels> displayedDoctors = new ArrayList<>();
    HashSet<String> availableSpecs = new HashSet<>();

    try {
        allDoctors = DoctorModels.getDoctors();
        if (allDoctors != null) {
            for (DoctorModels d : allDoctors) {
                if (d.getSpeciality() != null && !d.getSpeciality().trim().isEmpty()) {
                    availableSpecs.add(d.getSpeciality().trim());
                }

                boolean matchesSearch = search.trim().isEmpty() ||
                    (d.getDoctor_name() != null && d.getDoctor_name().toLowerCase().contains(search.toLowerCase())) ||
                    (d.getSpeciality() != null && d.getSpeciality().toLowerCase().contains(search.toLowerCase())) ||
                    (d.getQualification() != null && d.getQualification().toLowerCase().contains(search.toLowerCase()));

                boolean matchesSpec = specFilter.trim().isEmpty() ||
                    (d.getSpeciality() != null && d.getSpeciality().equalsIgnoreCase(specFilter.trim()));

                if (matchesSearch && matchesSpec) {
                    displayedDoctors.add(d);
                }
            }
        }
    } catch (Exception e) {}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Find Specialists – Healix Healthcare Directory</title>
</head>
<body style="background-color: var(--color-canvas); min-height: 100vh; display: flex; flex-direction: column;">

<%@include file="../A1.jsp"%>

<main style="flex: 1; padding: 3rem 1.5rem; max-width: 1200px; margin: 0 auto; width: 100%;">
    <div style="margin-bottom: 2.5rem; text-align: center; max-width: 700px; margin-left: auto; margin-right: auto;">
        <span class="cc-badge cc-badge-plum" style="margin-bottom: 0.5rem;">Specialist Physician Directory</span>
        <h2>Find Medical Specialists</h2>
        <p>Explore qualified doctors, clinical qualifications, hospital affiliations, and active consultation days.</p>
    </div>

    <!-- SEARCH & FILTER TOOLBAR -->
    <div class="cc-card" style="margin-bottom: 2rem;">
        <form method="get" action="Find_Doctor.jsp" style="display: grid; grid-template-columns: 2fr 1fr auto; gap: 1rem; align-items: center;">
            <div class="cc-input-wrapper">
                <i class="fa-solid fa-magnifying-glass cc-icon-left"></i>
                <input type="text" name="search" class="cc-input" value="<%=search%>" placeholder="Search by doctor name, speciality, qualification...">
            </div>

            <div class="cc-input-wrapper">
                <i class="fa-solid fa-stethoscope cc-icon-left"></i>
                <select name="speciality" class="cc-select" style="padding-left: 2.75rem;">
                    <option value="">All Specialities</option>
                    <% for (String spec : availableSpecs) { %>
                    <option value="<%=spec%>" <%=spec.equalsIgnoreCase(specFilter) ? "selected" : ""%>><%=spec%></option>
                    <% } %>
                </select>
            </div>

            <button type="submit" class="cc-btn cc-btn-primary">
                <i class="fa-solid fa-magnifying-glass"></i> Filter Directory
            </button>
        </form>
    </div>

    <!-- RESULTS GRID -->
    <% if (displayedDoctors == null || displayedDoctors.isEmpty()) { %>
    <div class="cc-empty-state">
        <div class="cc-empty-icon"><i class="fa-solid fa-user-doctor"></i></div>
        <h3>No Specialist Doctors Found</h3>
        <p>No physician profiles matched your search criteria "<%=search%>". Try adjusting your search query or speciality filter.</p>
        <a href="Find_Doctor.jsp" class="cc-btn cc-btn-secondary">Reset Directory Filters</a>
    </div>
    <% } else { %>
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.25rem;">
        <span style="font-size: 0.9rem; color: var(--color-muted); font-weight: 500;">Showing <strong><%=displayedDoctors.size()%></strong> clinical specialist entries</span>
    </div>

    <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(340px, 1fr)); gap: 1.75rem;">
        <% for (DoctorModels d : displayedDoctors) { %>
        <div class="cc-card cc-card-hover" style="display: flex; flex-direction: column; justify-content: space-between;">
            <div>
                <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 0.85rem; gap: 0.5rem;">
                    <div>
                        <h3 style="font-size: 1.25rem; color: var(--color-dark-ink);">Dr. <%=d.getDoctor_name()%></h3>
                        <div style="font-size: 0.82rem; color: var(--color-muted); font-weight: 600;"><%=d.getQualification()%></div>
                    </div>
                    <span class="cc-badge cc-badge-plum"><%=d.getSpeciality()%></span>
                </div>

                <div style="display: flex; flex-direction: column; gap: 0.55rem; font-size: 0.88rem; margin-bottom: 1.25rem;">
                    <div style="color: var(--color-text);"><i class="fa-solid fa-award" style="color: var(--color-violet); width: 18px;"></i> <strong><%=d.getExperience()%> Years</strong> Clinical Practice</div>
                    <div style="color: var(--color-text);"><i class="fa-solid fa-hospital" style="color: var(--color-violet); width: 18px;"></i> <%=d.getEmail_of_hospital() != null ? d.getEmail_of_hospital() : "Independent Practice"%></div>
                    <div style="color: var(--color-text);"><i class="fa-regular fa-clock" style="color: var(--color-violet); width: 18px;"></i> Hours: <%=d.getOpen_timing()%> - <%=d.getClose_timing()%></div>
                </div>

                <!-- Schedule Days Badges -->
                <div style="margin-bottom: 1.25rem;">
                    <div style="font-size: 0.78rem; color: var(--color-muted); font-weight: 700; text-transform: uppercase; margin-bottom: 0.4rem;">Consultation Days</div>
                    <div style="display: flex; gap: 0.4rem;">
                        <span class="cc-day-badge <%=d.getMonday() == 1 ? "active" : ""%>">M</span>
                        <span class="cc-day-badge <%=d.getTuesday() == 1 ? "active" : ""%>">T</span>
                        <span class="cc-day-badge <%=d.getWednesday() == 1 ? "active" : ""%>">W</span>
                        <span class="cc-day-badge <%=d.getThursday() == 1 ? "active" : ""%>">T</span>
                        <span class="cc-day-badge <%=d.getFriday() == 1 ? "active" : ""%>">F</span>
                        <span class="cc-day-badge <%=d.getSaturday() == 1 ? "active" : ""%>">S</span>
                        <span class="cc-day-badge <%=d.getSunday() == 1 ? "active" : ""%>">S</span>
                    </div>
                </div>
            </div>

            <div style="border-top: 1px solid var(--color-surface-soft); padding-top: 1rem;">
                <a href="ShowDoctor.jsp?H1=<%=d.getDoctor_id()%>&H2=<%=d.getEmail()%>" class="cc-btn cc-btn-secondary cc-btn-sm cc-btn-block">
                    <i class="fa-solid fa-user-doctor"></i> View Full Doctor Profile
                </a>
            </div>
        </div>
        <% } %>
    </div>
    <% } %>
</main>

<%@include file="../A2.jsp"%>

</body>
</html>