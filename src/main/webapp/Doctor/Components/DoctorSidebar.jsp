<%@page session="true"%>
<%@page import="vgt.models.DoctorModels"%>
<%
    session = request.getSession(false);
    DoctorModels docNav = null;
    if (session != null) {
        String docEmail = (String) session.getAttribute("email");
        if (docEmail != null) {
            docNav = DoctorModels.getDoctorByEmail(docEmail);
        }
    }
    String docNavUri = request.getRequestURI();
%>
<aside class="cc-sidebar">
    <div class="cc-sidebar-header">
        <a href="<%=request.getContextPath()%>/Doctor/DoctorHome.jsp" class="cc-sidebar-logo">
            <svg class="cc-logo-svg" viewBox="0 0 44 44" fill="none" xmlns="http://www.w3.org/2000/svg">
                <rect width="44" height="44" rx="10" fill="#250E2C"/>
                <path d="M22 10V34M10 22H34" stroke="#F6A5C0" stroke-width="4.5" stroke-linecap="round"/>
            </svg>
            <div>
                <span class="cc-sidebar-brand-name">City<span>Care</span></span>
                <span class="cc-sidebar-role-tag">Physician Portal</span>
            </div>
        </a>
    </div>

    <nav class="cc-sidebar-nav">
        <a href="<%=request.getContextPath()%>/Doctor/DoctorHome.jsp" class="cc-sidebar-link <%=docNavUri.contains("DoctorHome.jsp") ? "active" : ""%>">
            <i class="fa-solid fa-gauge"></i>
            Dashboard
        </a>

        <a href="<%=request.getContextPath()%>/Doctor/DoctorProfile.jsp" class="cc-sidebar-link <%=docNavUri.contains("DoctorProfile.jsp") ? "active" : ""%>">
            <i class="fa-solid fa-user-doctor"></i>
            My Profile
        </a>

        <% if (docNav != null) { %>
        <a href="<%=request.getContextPath()%>/Doctor/EditDoctor.jsp?H1=<%=docNav.getDoctor_id()%>&H2=<%=docNav.getEmail()%>" class="cc-sidebar-link <%=docNavUri.contains("EditDoctor.jsp") ? "active" : ""%>">
            <i class="fa-solid fa-pen-to-square"></i>
            Edit Profile
        </a>
        <% } %>

        <a href="<%=request.getContextPath()%>/ChangePassword.jsp" class="cc-sidebar-link <%=docNavUri.contains("ChangePassword") ? "active" : ""%>">
            <i class="fa-solid fa-key"></i>
            Change Password
        </a>

        <% if (docNav != null) { %>
        <a href="<%=request.getContextPath()%>/Doctor/DeleteDoctor.jsp?H1=<%=docNav.getDoctor_id()%>&H2=<%=docNav.getEmail()%>" class="cc-sidebar-link <%=docNavUri.contains("DeleteDoctor") ? "active" : ""%>" style="color: #FECACA;">
            <i class="fa-solid fa-user-xmark" style="color: #FECACA;"></i>
            Delete Profile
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