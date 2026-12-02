<%@page session="true"%>
<%@page import="vgt.models.HospitalModels"%>
<%
    session = request.getSession(false);
    String topHospEmail = (session != null) ? (String) session.getAttribute("email") : null;
    String topHospName = "Hospital Manager";
    if (topHospEmail != null) {
        HospitalModels hTop = HospitalModels.getHospitalByEmail(topHospEmail);
        if (hTop != null && hTop.getHosp_name() != null) {
            topHospName = hTop.getHosp_name();
        }
    }
%>
<header class="cc-topbar">
    <div class="cc-topbar-title">
        <i class="fa-solid fa-hospital" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i>
        <%=topHospName%> Management Workspace
    </div>

    <div class="cc-topbar-actions">
        <div class="cc-user-chip">
            <div class="cc-user-avatar">H</div>
            <div class="cc-user-info">
                <span class="cc-user-name"><%=topHospName%></span>
                <span class="cc-user-role">Hospital Account</span>
            </div>
        </div>

        <a href="<%=request.getContextPath()%>/LogOut.jsp" class="cc-btn cc-btn-secondary cc-btn-sm" title="Sign Out">
            <i class="fa-solid fa-right-from-bracket"></i>
            Logout
        </a>
    </div>
</header>