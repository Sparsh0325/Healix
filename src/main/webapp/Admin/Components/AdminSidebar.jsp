<%@page session="true"%>
<%
    String adminNavUri = request.getRequestURI();
%>
<aside class="cc-sidebar">
    <div class="cc-sidebar-header">
        <a href="AdminHome.jsp" class="cc-sidebar-logo">
            <svg class="cc-logo-svg" viewBox="0 0 44 44" fill="none" xmlns="http://www.w3.org/2000/svg">
                <rect width="44" height="44" rx="10" fill="#837AB6"/>
                <path d="M22 10V34M10 22H34" stroke="#250E2C" stroke-width="4.5" stroke-linecap="round"/>
            </svg>
            <div>
                <span class="cc-sidebar-brand-name">City<span>Care</span></span>
                <span class="cc-sidebar-role-tag">System Admin</span>
            </div>
        </a>
    </div>

    <nav class="cc-sidebar-nav">
        <a href="AdminHome.jsp" class="cc-sidebar-link <%=adminNavUri.contains("AdminHome.jsp") ? "active" : ""%>">
            <i class="fa-solid fa-chart-line"></i>
            Overview
        </a>

        <a href="AdminShowHospital.jsp" class="cc-sidebar-link <%=adminNavUri.contains("AdminShowHospital.jsp") ? "active" : ""%>">
            <i class="fa-solid fa-hospital"></i>
            Hospitals
        </a>

        <a href="../Hospital/HospitalRegistration.jsp" class="cc-sidebar-link <%=adminNavUri.contains("HospitalRegistration") ? "active" : ""%>">
            <i class="fa-solid fa-plus-circle"></i>
            Register Hospital
        </a>

        <a href="SpecialityStatus.jsp" class="cc-sidebar-link <%=adminNavUri.contains("SpecialityStatus.jsp") ? "active" : ""%>">
            <i class="fa-solid fa-notes-medical"></i>
            Specialities
        </a>

        <a href="AdminProfile.jsp" class="cc-sidebar-link <%=adminNavUri.contains("AdminProfile.jsp") ? "active" : ""%>">
            <i class="fa-solid fa-user-shield"></i>
            Admin Profile
        </a>

        <a href="../ChangePassword.jsp" class="cc-sidebar-link <%=adminNavUri.contains("ChangePassword") ? "active" : ""%>">
            <i class="fa-solid fa-key"></i>
            Change Password
        </a>
    </nav>

    <div class="cc-sidebar-footer">
        <a href="../LogOut.jsp" class="cc-sidebar-link" style="color: var(--color-coral);">
            <i class="fa-solid fa-right-from-bracket" style="color: var(--color-coral);"></i>
            Sign Out
        </a>
    </div>
</aside>