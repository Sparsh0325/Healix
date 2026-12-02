<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="vgt.models.HospitalModels"%>
<%@page import="vgt.models.DoctorModels"%>
<%
    String hospId = request.getParameter("H1");
    String hospEmail = request.getParameter("H2");
    String search = request.getParameter("T1");
    if (search == null) search = "";

    HospitalModels targetHosp = null;
    if (hospId != null && hospEmail != null) {
        targetHosp = HospitalModels.getHospitalById(hospId, hospEmail);
    } else if (hospEmail != null) {
        targetHosp = HospitalModels.getHospitalByEmail(hospEmail);
    }

    ArrayList<HospitalModels> list = new ArrayList<>();
    if (targetHosp == null) {
        list = HospitalModels.searchHospitals(search);
    }

    ArrayList<DoctorModels> associatedDocs = new ArrayList<>();
    if (targetHosp != null) {
        try {
            associatedDocs = DoctorModels.getDoctorsByHospital(targetHosp.getEmail());
        } catch(Exception e) {}
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%=targetHosp != null ? targetHosp.getHosp_name() : "Hospital Details"%> – Healix Platform</title>
</head>
<body style="background-color: var(--color-canvas); min-height: 100vh; display: flex; flex-direction: column;">

<%@include file="../A1.jsp"%>

<main style="flex: 1; padding: 3rem 1.5rem; max-width: 1100px; margin: 0 auto; width: 100%;">
    <div style="margin-bottom: 1.5rem;">
        <a href="Find_Hospital.jsp" class="cc-btn cc-btn-ghost cc-btn-sm" style="padding-left: 0;">
            <i class="fa-solid fa-arrow-left"></i> Back to Hospital Directory
        </a>
    </div>

    <% if (targetHosp != null) { %>
    <!-- DETAILED VIEW OF SPECIFIC HOSPITAL -->
    <div class="cc-card" style="margin-bottom: 2rem;">
        <div style="display: flex; justify-content: space-between; align-items: flex-start; flex-wrap: wrap; gap: 1rem; padding-bottom: 1.5rem; border-bottom: 1px solid var(--color-border);">
            <div>
                <span class="cc-badge cc-badge-plum" style="margin-bottom: 0.5rem;"><%=targetHosp.getType()%></span>
                <h1 style="color: var(--color-dark-ink); font-size: 2rem;"><%=targetHosp.getHosp_name()%></h1>
                <p style="font-size: 0.95rem; color: var(--color-muted);"><i class="fa-solid fa-location-dot" style="color: var(--color-violet); margin-right: 0.4rem;"></i> <%=targetHosp.getAddress()%></p>
            </div>
            <div style="text-align: right;">
                <span class="cc-badge cc-badge-info" style="font-size: 0.9rem; padding: 0.5rem 1rem;">
                    <i class="fa-regular fa-clock"></i> Hours: <%=targetHosp.getOpen_timing()%> - <%=targetHosp.getClose_timing()%>
                </span>
            </div>
        </div>

        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 1.5rem; margin-top: 1.5rem;">
            <div>
                <span style="font-size: 0.8rem; color: var(--color-muted); text-transform: uppercase; font-weight: 700;">Contact Phone</span>
                <div style="font-size: 1rem; font-weight: 600; color: var(--color-dark-ink);"><i class="fa-solid fa-phone" style="color: var(--color-violet); width: 18px;"></i> <%=targetHosp.getContact()%></div>
            </div>

            <div>
                <span style="font-size: 0.8rem; color: var(--color-muted); text-transform: uppercase; font-weight: 700;">Official Email</span>
                <div style="font-size: 1rem; font-weight: 600; color: var(--color-dark-ink);"><i class="fa-solid fa-envelope" style="color: var(--color-violet); width: 18px;"></i> <%=targetHosp.getEmail()%></div>
            </div>

            <div>
                <span style="font-size: 0.8rem; color: var(--color-muted); text-transform: uppercase; font-weight: 700;">Year of Trust</span>
                <div style="font-size: 1rem; font-weight: 600; color: var(--color-dark-ink);"><i class="fa-solid fa-shield-halved" style="color: var(--color-coral); width: 18px;"></i> <%=targetHosp.getYear_of_trust() != null ? targetHosp.getYear_of_trust() : "N/A"%></div>
            </div>
        </div>
    </div>

    <!-- ASSOCIATED DOCTORS SECTION -->
    <div class="cc-card">
        <div class="cc-card-header">
            <h3 class="cc-card-title"><i class="fa-solid fa-user-doctor" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i> Physicians Associated with <%=targetHosp.getHosp_name()%></h3>
            <span class="cc-badge cc-badge-plum"><%=associatedDocs.size()%> Doctors</span>
        </div>

        <% if (associatedDocs.isEmpty()) { %>
        <div class="cc-empty-state">
            <div class="cc-empty-icon"><i class="fa-solid fa-user-nurse"></i></div>
            <h3>No Doctors Currently Listed</h3>
            <p>No physician profiles are linked to <%=targetHosp.getHosp_name()%> at present.</p>
        </div>
        <% } else { %>
        <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 1.5rem;">
            <% for (DoctorModels d : associatedDocs) { %>
            <div style="background-color: var(--color-surface-soft); border: 1px solid var(--color-border); border-radius: var(--radius-md); padding: 1.25rem;">
                <h4 style="color: var(--color-dark-ink); font-size: 1.1rem; margin-bottom: 0.3rem;">Dr. <%=d.getDoctor_name()%></h4>
                <span class="cc-badge cc-badge-plum" style="margin-bottom: 0.75rem;"><%=d.getSpeciality()%></span>
                <div style="font-size: 0.88rem; color: var(--color-text); margin-bottom: 0.5rem;">
                    <strong>Qualification:</strong> <%=d.getQualification()%> (<%=d.getExperience()%> yrs exp)
                </div>
                <div style="font-size: 0.88rem; color: var(--color-text); margin-bottom: 0.85rem;">
                    <i class="fa-regular fa-clock" style="color: var(--color-muted);"></i> Hours: <%=d.getOpen_timing()%> - <%=d.getClose_timing()%>
                </div>
                <a href="../Doctor/ShowDoctor.jsp?H1=<%=d.getDoctor_id()%>&H2=<%=d.getEmail()%>" class="cc-btn cc-btn-outline cc-btn-sm cc-btn-block">
                    View Doctor Profile
                </a>
            </div>
            <% } %>
        </div>
        <% } %>
    </div>

    <% } else { %>
    <!-- LIST SEARCH VIEW -->
    <div class="cc-card">
        <div class="cc-card-header">
            <h3 class="cc-card-title">Hospital Directory Search</h3>
        </div>

        <form method="get" action="ShowHospital.jsp" style="display: flex; gap: 1rem; margin-bottom: 1.5rem;">
            <div class="cc-input-wrapper" style="flex: 1;">
                <i class="fa-solid fa-magnifying-glass cc-icon-left"></i>
                <input type="text" name="T1" value="<%=search%>" class="cc-input" placeholder="Search hospital name...">
            </div>
            <button type="submit" class="cc-btn cc-btn-primary">Search</button>
        </form>

        <% if (list == null || list.isEmpty()) { %>
        <div class="cc-empty-state">
            <div class="cc-empty-icon"><i class="fa-solid fa-hospital"></i></div>
            <h3>No Hospitals Found</h3>
        </div>
        <% } else { %>
        <div class="cc-table-container">
            <table class="cc-table">
                <thead>
                    <tr>
                        <th>Hospital Name</th>
                        <th>Type</th>
                        <th>Address</th>
                        <th>Contact</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (HospitalModels h : list) { %>
                    <tr>
                        <td><strong><%=h.getHosp_name()%></strong></td>
                        <td><span class="cc-badge cc-badge-plum"><%=h.getType()%></span></td>
                        <td><%=h.getAddress()%></td>
                        <td><%=h.getContact()%></td>
                        <td>
                            <a href="ShowHospital.jsp?H1=<%=h.getHospital_id()%>&H2=<%=h.getEmail()%>" class="cc-btn cc-btn-secondary cc-btn-sm">View Details</a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        <% } %>
    </div>
    <% } %>
</main>

<%@include file="../A2.jsp"%>

</body>
</html>
