<%@page session="true"%>
<%@page import="vgt.models.DoctorModels"%>
<%
    session = request.getSession(false);
    String topDocEmail = (session != null) ? (String) session.getAttribute("email") : null;
    String topDocName = "Dr. Practitioner";
    String topDocSpec = "Medical Specialist";
    if (topDocEmail != null) {
        DoctorModels dTop = DoctorModels.getDoctorByEmail(topDocEmail);
        if (dTop != null && dTop.getDoctor_name() != null) {
            topDocName = "Dr. " + dTop.getDoctor_name();
            if (dTop.getSpeciality() != null) topDocSpec = dTop.getSpeciality();
        }
    }
%>
<header class="cc-topbar">
    <div class="cc-topbar-title">
        <i class="fa-solid fa-stethoscope" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i>
        <%=topDocName%> (<%=topDocSpec%>) Workspace
    </div>

    <div class="cc-topbar-actions">
        <div class="cc-user-chip">
            <div class="cc-user-avatar">D</div>
            <div class="cc-user-info">
                <span class="cc-user-name"><%=topDocName%></span>
                <span class="cc-user-role"><%=topDocSpec%></span>
            </div>
        </div>

        <a href="<%=request.getContextPath()%>/LogOut.jsp" class="cc-btn cc-btn-secondary cc-btn-sm" title="Sign Out">
            <i class="fa-solid fa-right-from-bracket"></i>
            Logout
        </a>
    </div>
</header>