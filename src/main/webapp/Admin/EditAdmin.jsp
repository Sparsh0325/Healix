<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.AdminModels"%>

<%@include file="B1.jsp"%>

<%
    String targetEmail = request.getParameter("H1");
    if (targetEmail == null || targetEmail.trim().isEmpty()) {
        targetEmail = e1;
    }

    AdminModels admin = AdminModels.getAdminByEmail(targetEmail);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Admin Profile – Healix Platform</title>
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
                    <h1>Edit Administrator Profile</h1>
                    <p class="cc-page-subtitle">Update contact phone, office address, and display name for this administrator account.</p>
                </div>
                <div>
                    <a href="AdminProfile.jsp" class="cc-btn cc-btn-secondary">
                        <i class="fa-solid fa-arrow-left"></i> Cancel
                    </a>
                </div>
            </div>

            <% if (admin == null) { %>
            <div class="cc-card">
                <div class="cc-empty-state">
                    <div class="cc-empty-icon" style="color: var(--color-danger);"><i class="fa-solid fa-user-xmark"></i></div>
                    <h3>Administrator Record Not Found</h3>
                    <p>No administrator entry was found matching email: "<%=targetEmail%>".</p>
                    <a href="AdminProfile.jsp" class="cc-btn cc-btn-primary">Return to Admin Profile</a>
                </div>
            </div>
            <% } else { %>
            <div class="cc-card" style="max-width: 680px; margin: 0 auto;">
                <form method="post" action="EditAdmin1.jsp">
                    <input type="hidden" name="email" value="<%=admin.getEmail()%>">

                    <div class="cc-form-group">
                        <label>Email Address (Account Identifier)</label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-envelope cc-icon-left"></i>
                            <input type="email" class="cc-input" value="<%=admin.getEmail()%>" disabled style="background-color: var(--color-surface-soft); color: var(--color-muted);">
                        </div>
                    </div>

                    <div class="cc-form-group">
                        <label for="admname">Administrator Full Name <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-user cc-icon-left"></i>
                            <input type="text" id="admname" name="admname" class="cc-input" value="<%=admin.getAdmname() != null ? admin.getAdmname() : ""%>" required>
                        </div>
                    </div>

                    <div class="cc-form-group">
                        <label for="contact">Contact Phone <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-phone cc-icon-left"></i>
                            <input type="text" id="contact" name="contact" class="cc-input" value="<%=admin.getContact() != null ? admin.getContact() : ""%>" required>
                        </div>
                    </div>

                    <div class="cc-form-group">
                        <label for="address">Office Location / Address <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-location-dot cc-icon-left"></i>
                            <input type="text" id="address" name="address" class="cc-input" value="<%=admin.getAddress() != null ? admin.getAddress() : ""%>" required>
                        </div>
                    </div>

                    <div style="margin-top: 1.5rem; display: flex; gap: 1rem; justify-content: flex-end;">
                        <a href="AdminProfile.jsp" class="cc-btn cc-btn-secondary">Cancel</a>
                        <button type="submit" class="cc-btn cc-btn-primary">
                            <i class="fa-solid fa-floppy-disk"></i> Save Profile Changes
                        </button>
                    </div>
                </form>
            </div>
            <% } %>
        </main>
    </div>
</div>

</body>
</html>
