<%@page session="true"%>
<%
    String adminEmail = (String) session.getAttribute("email");
    if (adminEmail == null) adminEmail = "admin@healix.org";
%>
<header class="cc-topbar">
    <div class="cc-topbar-title">
        <i class="fa-solid fa-shield-halved" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i>
        Administrator Operations Console
    </div>

    <div class="cc-topbar-actions">
        <div class="cc-user-chip">
            <div class="cc-user-avatar">A</div>
            <div class="cc-user-info">
                <span class="cc-user-name"><%=adminEmail%></span>
                <span class="cc-user-role">Administrator</span>
            </div>
        </div>

        <a href="../LogOut.jsp" class="cc-btn cc-btn-secondary cc-btn-sm" title="Sign Out">
            <i class="fa-solid fa-right-from-bracket"></i>
            Logout
        </a>
    </div>
</header>