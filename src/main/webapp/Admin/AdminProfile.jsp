<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.AdminModels"%>

<%@include file="B1.jsp"%>

<%
    AdminModels admin = AdminModels.getAdminByEmail(e1);
    String adminName = (admin != null && admin.getAdmname() != null) ? admin.getAdmname() : "Administrator";
    String address = (admin != null && admin.getAddress() != null) ? admin.getAddress() : "Not specified";
    String contact = (admin != null && admin.getContact() != null) ? admin.getContact() : "Not specified";
    request.setAttribute("adminName", adminName);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Profile – Healix Platform</title>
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
                    <h1>Administrator Profile</h1>
                    <p class="cc-page-subtitle">Logged in credentials and account security management.</p>
                </div>
                <div>
                    <a href="EditAdmin.jsp?H1=<%=e1%>" class="cc-btn cc-btn-primary">
                        <i class="fa-solid fa-pen-to-square"></i> Edit Profile Details
                    </a>
                </div>
            </div>

            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 2rem;">
                <!-- Identity Card -->
                <div class="cc-card">
                    <div class="cc-card-header">
                        <h3 class="cc-card-title"><i class="fa-solid fa-user-shield" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i> System Administrator Information</h3>
                        <span class="cc-badge cc-badge-plum">Root Admin</span>
                    </div>

                    <div style="display: flex; flex-direction: column; gap: 1.25rem;">
                        <div style="display: flex; align-items: center; gap: 1.25rem; padding-bottom: 1.25rem; border-bottom: 1px solid var(--color-surface-soft);">
                            <div style="width: 60px; height: 60px; border-radius: 50%; background-color: var(--color-plum-primary); color: #FFFFFF; display: flex; align-items: center; justify-content: center; font-size: 1.5rem; font-weight: 700;">
                                <%=adminName.substring(0, 1).toUpperCase()%>
                            </div>
                            <div>
                                <h3 style="font-size: 1.2rem; color: var(--color-dark-ink);"><%=adminName%></h3>
                                <p style="font-size: 0.85rem; color: var(--color-muted);"><%=e1%></p>
                            </div>
                        </div>

                        <div style="display: flex; flex-direction: column; gap: 0.85rem; font-size: 0.92rem;">
                            <div style="display: flex; justify-content: space-between;">
                                <span style="color: var(--color-muted);"><i class="fa-solid fa-envelope" style="width: 20px;"></i> Email Address:</span>
                                <strong><%=e1%></strong>
                            </div>

                            <div style="display: flex; justify-content: space-between;">
                                <span style="color: var(--color-muted);"><i class="fa-solid fa-phone" style="width: 20px;"></i> Contact Phone:</span>
                                <strong><%=contact%></strong>
                            </div>

                            <div style="display: flex; justify-content: space-between;">
                                <span style="color: var(--color-muted);"><i class="fa-solid fa-location-dot" style="width: 20px;"></i> Office Address:</span>
                                <strong><%=address%></strong>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Account Actions Card -->
                <div class="cc-card">
                    <div class="cc-card-header">
                        <h3 class="cc-card-title"><i class="fa-solid fa-sliders" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i> Account &amp; Management Shortcuts</h3>
                    </div>

                    <div style="display: flex; flex-direction: column; gap: 1rem;">
                        <a href="EditAdmin.jsp?H1=<%=e1%>" class="cc-btn cc-btn-secondary cc-btn-block">
                            <i class="fa-solid fa-pen-to-square"></i> Edit Profile Information
                        </a>

                        <a href="AdminRegistration.jsp" class="cc-btn cc-btn-outline cc-btn-block">
                            <i class="fa-solid fa-user-plus"></i> Register New Administrator
                        </a>

                        <a href="../ChangePassword.jsp" class="cc-btn cc-btn-secondary cc-btn-block">
                            <i class="fa-solid fa-key"></i> Change Password
                        </a>

                        <a href="../LogOut.jsp" class="cc-btn cc-btn-danger cc-btn-block" style="margin-top: 1rem;">
                            <i class="fa-solid fa-right-from-bracket"></i> Sign Out of Healix
                        </a>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

</body>
</html>