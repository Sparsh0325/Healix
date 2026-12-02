<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.HospitalModels"%>
<%@page import="vgt.models.AdminModels"%>
<%
    String hospital_id = request.getParameter("H1");
    String email = request.getParameter("H2");

    HospitalModels hos = HospitalModels.getHospitalById(hospital_id, email);

    session = request.getSession(false);
    if (session == null) {
        response.sendRedirect("../AuthError.jsp");
        return;
    }

    String sessionEmail = (String) session.getAttribute("email");
    String usertype = (String) session.getAttribute("usertype");
    if (sessionEmail == null || usertype == null) {
        response.sendRedirect("../AuthError.jsp");
        return;
    }

    boolean isAdmin = usertype.equalsIgnoreCase("admin");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Hospital Profile – Healix Platform</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../css/healix.css">
    <% if (isAdmin) { %>
    <link rel="stylesheet" href="../Admin/Components/AdminLayout.css">
    <% } else { %>
    <link rel="stylesheet" href="Components/HospitalLayout.css">
    <% } %>
</head>
<body>

<div class="cc-app-shell">
    <% if (isAdmin) { %>
    <jsp:include page="../Admin/Components/AdminSidebar.jsp"/>
    <% } else { %>
    <jsp:include page="Components/HospitalSidebar.jsp"/>
    <% } %>

    <div class="cc-main-wrapper">
        <% if (isAdmin) { %>
        <jsp:include page="../Admin/Components/AdminTopbar.jsp"/>
        <% } else { %>
        <jsp:include page="Components/HospitalTopbar.jsp"/>
        <% } %>

        <main class="cc-content-body">
            <div class="cc-page-header">
                <div class="cc-page-title-group">
                    <h1>Edit Hospital Information</h1>
                    <p class="cc-page-subtitle">Update operating schedule, contact phone, location, and account settings.</p>
                </div>
                <div>
                    <button type="button" class="cc-btn cc-btn-secondary" onclick="history.back()">
                        <i class="fa-solid fa-arrow-left"></i> Cancel
                    </button>
                </div>
            </div>

            <% if (hos == null) { %>
            <div class="cc-card">
                <div class="cc-empty-state">
                    <div class="cc-empty-icon" style="color: var(--color-danger);"><i class="fa-solid fa-hospital-xmark"></i></div>
                    <h3>Hospital Record Not Found</h3>
                    <p>No hospital record matching ID "<%=hospital_id%>" was found.</p>
                    <a href="HospitalHome.jsp" class="cc-btn cc-btn-primary">Return to Workspace</a>
                </div>
            </div>
            <% } else { %>
            <div class="cc-card" style="max-width: 800px; margin: 0 auto;">
                <form method="post" action="EditHospital1.jsp">
                    <input type="hidden" name="hospital_id" value="<%=hospital_id%>">

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                        <div class="cc-form-group">
                            <label for="hosp_name">Hospital Name <span class="required">*</span></label>
                            <div class="cc-input-wrapper">
                                <i class="fa-solid fa-hospital cc-icon-left"></i>
                                <input type="text" id="hosp_name" name="hosp_name" class="cc-input" value="<%=hos.getHosp_name()%>" required>
                            </div>
                        </div>

                        <div class="cc-form-group">
                            <label for="type">Hospital Category / Type <span class="required">*</span></label>
                            <div class="cc-input-wrapper">
                                <i class="fa-solid fa-notes-medical cc-icon-left"></i>
                                <input type="text" id="type" name="type" class="cc-input" value="<%=hos.getType()%>" required>
                            </div>
                        </div>
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                        <div class="cc-form-group">
                            <label for="contact">Contact Phone <span class="required">*</span></label>
                            <div class="cc-input-wrapper">
                                <i class="fa-solid fa-phone cc-icon-left"></i>
                                <input type="text" id="contact" name="contact" class="cc-input" value="<%=hos.getContact()%>" required>
                            </div>
                        </div>

                        <div class="cc-form-group">
                            <label for="email">Official Email Address <span class="required">*</span></label>
                            <div class="cc-input-wrapper">
                                <i class="fa-solid fa-envelope cc-icon-left"></i>
                                <input type="email" id="email" name="email" class="cc-input" value="<%=hos.getEmail()%>" required>
                            </div>
                        </div>
                    </div>

                    <div class="cc-form-group">
                        <label for="address">Location Address <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-location-dot cc-icon-left"></i>
                            <input type="text" id="address" name="address" class="cc-input" value="<%=hos.getAddress()%>" required>
                        </div>
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 1.25rem;">
                        <div class="cc-form-group">
                            <label for="open_timing">Opening Time <span class="required">*</span></label>
                            <input type="time" id="open_timing" name="open_timing" class="cc-input" value="<%=hos.getOpen_timing()%>" required>
                        </div>

                        <div class="cc-form-group">
                            <label for="close_timing">Closing Time <span class="required">*</span></label>
                            <input type="time" id="close_timing" name="close_timing" class="cc-input" value="<%=hos.getClose_timing()%>" required>
                        </div>

                        <div class="cc-form-group">
                            <label for="year_of_trust">Year of Trust <span class="required">*</span></label>
                            <input type="text" id="year_of_trust" name="year_of_trust" class="cc-input" value="<%=hos.getYear_of_trust()%>" required>
                        </div>
                    </div>

                    <div class="cc-form-group">
                        <label for="password">Account Password <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-lock cc-icon-left"></i>
                            <input type="password" id="password" name="password" class="cc-input" value="<%=hos.getPassword()%>" required>
                        </div>
                    </div>

                    <div style="margin-top: 1.75rem; display: flex; gap: 1rem; justify-content: flex-end;">
                        <button type="button" class="cc-btn cc-btn-secondary" onclick="history.back()">Cancel</button>
                        <button type="submit" class="cc-btn cc-btn-primary">
                            <i class="fa-solid fa-floppy-disk"></i> Update Hospital Profile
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