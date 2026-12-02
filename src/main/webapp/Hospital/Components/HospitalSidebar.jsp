<%@page session="true"%>
<%@page import="vgt.models.HospitalModels"%>
<%
    session = request.getSession(false);
    HospitalModels hospNav = null;
    if (session != null) {
        String hospEmail = (String) session.getAttribute("email");
        if (hospEmail != null) {
            hospNav = HospitalModels.getHospitalByEmail(hospEmail);
        }
    }
    String hospNavUri = request.getRequestURI();
%>
<aside class="cc-sidebar">
    <div class="cc-sidebar-header">
        <a href="<%=request.getContextPath()%>/Hospital/HospitalHome.jsp" class="cc-sidebar-logo">
            <svg class="cc-logo-svg" viewBox="0 0 44 44" fill="none" xmlns="http://www.w3.org/2000/svg">
                <rect width="44" height="44" rx="10" fill="#250E2C"/>
                <path d="M22 10V34M10 22H34" stroke="#F6A5C0" stroke-width="4.5" stroke-linecap="round"/>
            </svg>
            <div>
                <span class="cc-sidebar-brand-name">City<span>Care</span></span>
                <span class="cc-sidebar-role-tag">Hospital Portal</span>
            </div>
        </a>
    </div>

    <nav class="cc-sidebar-nav">
        <a href="<%=request.getContextPath()%>/Hospital/HospitalHome.jsp" class="cc-sidebar-link <%=hospNavUri.contains("HospitalHome.jsp") ? "active" : ""%>">
            <i class="fa-solid fa-gauge"></i>
            Dashboard
        </a>

        <% if (hospNav != null) { %>
        <a href="<%=request.getContextPath()%>/Hospital/EditHospital.jsp?H1=<%=hospNav.getHospital_id()%>&H2=<%=hospNav.getEmail()%>" class="cc-sidebar-link <%=hospNavUri.contains("EditHospital.jsp") ? "active" : ""%>">
            <i class="fa-solid fa-pen-to-square"></i>
            Edit Profile
        </a>
        <% } %>

        <a href="<%=request.getContextPath()%>/Doctor/DoctorRegistration.jsp" class="cc-sidebar-link <%=hospNavUri.contains("DoctorRegistration") ? "active" : ""%>">
            <i class="fa-solid fa-user-plus"></i>
            Register Doctor
        </a>

        <a href="<%=request.getContextPath()%>/ChangePassword.jsp" class="cc-sidebar-link <%=hospNavUri.contains("ChangePassword") ? "active" : ""%>">
            <i class="fa-solid fa-key"></i>
            Change Password
        </a>

        <% if (hospNav != null) { %>
        <a href="<%=request.getContextPath()%>/Hospital/DeleteHospital.jsp?H1=<%=hospNav.getHospital_id()%>&H2=<%=hospNav.getEmail()%>" class="cc-sidebar-link <%=hospNavUri.contains("DeleteHospital") ? "active" : ""%>" style="color: #FECACA;">
            <i class="fa-solid fa-trash" style="color: #FECACA;"></i>
            Delete Hospital
        </a>
        <% } %>
    </nav>

    <div class="cc-sidebar-footer">
        <a href="<%=request.getContextPath()%>/LogOut.jsp" class="cc-sidebar-link" style="color: var(--color-coral);">
            <i class="fa-solid fa-right-from-bracket" style="color: var(--color-coral);"></i>
            Sign Out
        </a>
    </div>
</aside>