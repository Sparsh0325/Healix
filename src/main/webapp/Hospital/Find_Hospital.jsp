<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="vgt.models.HospitalModels"%>
<%
    String search = request.getParameter("search");
    if (search == null) search = request.getParameter("T1");
    if (search == null) search = request.getParameter("q");
    if (search == null) search = "";

    String typeFilter = request.getParameter("type");
    if (typeFilter == null) typeFilter = "";

    ArrayList<HospitalModels> hospitals = new ArrayList<>();
    try {
        hospitals = HospitalModels.searchHospitals(search);
        if (hospitals != null && !typeFilter.trim().isEmpty()) {
            ArrayList<HospitalModels> filtered = new ArrayList<>();
            for (HospitalModels h : hospitals) {
                if (h.getType() != null && h.getType().equalsIgnoreCase(typeFilter.trim())) {
                    filtered.add(h);
                }
            }
            hospitals = filtered;
        }
    } catch (Exception e) {}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Find Hospitals – Healix Healthcare Directory</title>
</head>
<body style="background-color: var(--color-canvas); min-height: 100vh; display: flex; flex-direction: column;">

<%@include file="../A1.jsp"%>

<main style="flex: 1; padding: 3rem 1.5rem; max-width: 1200px; margin: 0 auto; width: 100%;">
    <div style="margin-bottom: 2.5rem; text-align: center; max-width: 700px; margin-left: auto; margin-right: auto;">
        <span class="cc-badge cc-badge-plum" style="margin-bottom: 0.5rem;">Public Healthcare Directory</span>
        <h2>Find Verified Hospitals</h2>
        <p>Discover trusted medical centers, operational hours, and associated specialist doctors in your area.</p>
    </div>

    <!-- SEARCH & FILTER TOOLBAR -->
    <div class="cc-card" style="margin-bottom: 2rem;">
        <form method="get" action="Find_Hospital.jsp" style="display: grid; grid-template-columns: 2fr 1fr auto; gap: 1rem; align-items: center;">
            <div class="cc-input-wrapper">
                <i class="fa-solid fa-magnifying-glass cc-icon-left"></i>
                <input type="text" name="search" class="cc-input" value="<%=search%>" placeholder="Search by hospital name, address, or region...">
            </div>

            <div class="cc-input-wrapper">
                <i class="fa-solid fa-filter cc-icon-left"></i>
                <select name="type" class="cc-select" style="padding-left: 2.75rem;">
                    <option value="">All Hospital Types</option>
                    <option value="Multi-Speciality Hospital" <%="Multi-Speciality Hospital".equals(typeFilter)?"selected":""%>>Multi-Speciality Hospital</option>
                    <option value="Super Speciality Center" <%="Super Speciality Center".equals(typeFilter)?"selected":""%>>Super Speciality Center</option>
                    <option value="Children's Hospital" <%="Children's Hospital".equals(typeFilter)?"selected":""%>>Children's Hospital</option>
                    <option value="Urgent Care & Trauma" <%="Urgent Care & Trauma".equals(typeFilter)?"selected":""%>>Urgent Care &amp; Trauma</option>
                    <option value="General Healthcare Center" <%="General Healthcare Center".equals(typeFilter)?"selected":""%>>General Healthcare Center</option>
                </select>
            </div>

            <button type="submit" class="cc-btn cc-btn-primary">
                <i class="fa-solid fa-magnifying-glass"></i> Filter Directory
            </button>
        </form>
    </div>

    <!-- RESULTS GRID -->
    <% if (hospitals == null || hospitals.isEmpty()) { %>
    <div class="cc-empty-state">
        <div class="cc-empty-icon"><i class="fa-solid fa-hospital-user"></i></div>
        <h3>No Hospitals Found</h3>
        <p>No hospital records matched your search query "<%=search%>". Try broadening your search terms.</p>
        <a href="Find_Hospital.jsp" class="cc-btn cc-btn-secondary">Reset Search Filters</a>
    </div>
    <% } else { %>
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.25rem;">
        <span style="font-size: 0.9rem; color: var(--color-muted); font-weight: 500;">Showing <strong><%=hospitals.size()%></strong> verified hospital records</span>
    </div>

    <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(350px, 1fr)); gap: 1.75rem;">
        <% for (HospitalModels h : hospitals) { %>
        <div class="cc-card cc-card-hover" style="display: flex; flex-direction: column; justify-content: space-between;">
            <div>
                <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 0.85rem; gap: 0.5rem;">
                    <h3 style="font-size: 1.2rem; color: var(--color-dark-ink);"><%=h.getHosp_name()%></h3>
                    <span class="cc-badge cc-badge-plum"><%=h.getType() != null ? h.getType() : "Hospital"%></span>
                </div>

                <div style="display: flex; flex-direction: column; gap: 0.55rem; font-size: 0.88rem; margin-bottom: 1.5rem;">
                    <div style="color: var(--color-text);"><i class="fa-solid fa-location-dot" style="color: var(--color-violet); width: 18px;"></i> <%=h.getAddress()%></div>
                    <div style="color: var(--color-text);"><i class="fa-solid fa-phone" style="color: var(--color-violet); width: 18px;"></i> <%=h.getContact()%></div>
                    <div style="color: var(--color-text);"><i class="fa-solid fa-envelope" style="color: var(--color-violet); width: 18px;"></i> <%=h.getEmail()%></div>
                    <div style="color: var(--color-text);"><i class="fa-regular fa-clock" style="color: var(--color-violet); width: 18px;"></i> Hours: <%=h.getOpen_timing()%> - <%=h.getClose_timing()%></div>
                    <% if (h.getYear_of_trust() != null && !h.getYear_of_trust().isEmpty()) { %>
                    <div style="color: var(--color-muted);"><i class="fa-solid fa-shield-halved" style="color: var(--color-coral); width: 18px;"></i> Est. Year of Trust: <%=h.getYear_of_trust()%></div>
                    <% } %>
                </div>
            </div>

            <div style="display: flex; gap: 0.75rem; border-top: 1px solid var(--color-surface-soft); padding-top: 1rem;">
                <a href="ShowHospitalDoctors.jsp?hospital=<%=java.net.URLEncoder.encode(h.getHosp_name(), "UTF-8")%>" class="cc-btn cc-btn-secondary cc-btn-sm cc-btn-block">
                    <i class="fa-solid fa-user-doctor"></i> View Doctors
                </a>
                <a href="ShowHospital.jsp?H1=<%=h.getHospital_id()%>&H2=<%=h.getEmail()%>" class="cc-btn cc-btn-outline cc-btn-sm cc-btn-block">
                    <i class="fa-solid fa-circle-info"></i> Hospital Details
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