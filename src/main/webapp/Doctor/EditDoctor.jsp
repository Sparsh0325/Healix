<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.DoctorModels"%>
<%@page import="sparsh.javaee.healix.MyLib"%>
<%@page import="java.sql.*"%>
<%
    String docId = request.getParameter("H1");
    String email = request.getParameter("H2");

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

    DoctorModels doc = null;
    String password = "";
    if (docId != null && !docId.isEmpty()) {
        doc = DoctorModels.getDoctorById(docId);
    } else if (email != null && !email.isEmpty()) {
        doc = DoctorModels.getDoctorByEmail(email);
    }

    if (doc != null) {
        try {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();
            String sql = "SELECT password FROM logindata WHERE email=?";
            PreparedStatement ps = cn.prepareStatement(sql);
            ps.setString(1, doc.getEmail());
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                password = rs.getString("password");
            }
            rs.close();
            ps.close();
            cn.close();
        } catch(Exception e) {}
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Doctor Profile – Healix</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../css/healix.css">
    <link rel="stylesheet" href="Components/DoctorLayout.css">
</head>
<body>

<div class="cc-app-shell">
    <jsp:include page="Components/DoctorSidebar.jsp"/>

    <div class="cc-main-wrapper">
        <jsp:include page="Components/DoctorTopbar.jsp"/>

        <main class="cc-content-body">
            <div class="cc-page-header">
                <div class="cc-page-title-group">
                    <h1>Edit Doctor Profile</h1>
                    <p class="cc-page-subtitle">Update qualifications, speciality, operating hours, and consultation days.</p>
                </div>
                <div>
                    <button type="button" class="cc-btn cc-btn-secondary" onclick="history.back()">
                        <i class="fa-solid fa-arrow-left"></i> Cancel
                    </button>
                </div>
            </div>

            <% if (doc == null) { %>
            <div class="cc-card">
                <div class="cc-empty-state">
                    <div class="cc-empty-icon" style="color: var(--color-danger);"><i class="fa-solid fa-user-xmark"></i></div>
                    <h3>Doctor Profile Not Found</h3>
                    <p>No physician profile matching the specified credentials was found.</p>
                    <a href="DoctorHome.jsp" class="cc-btn cc-btn-primary">Return to Dashboard</a>
                </div>
            </div>
            <% } else { %>
            <div class="cc-card" style="max-width: 820px; margin: 0 auto;">
                <form method="post" action="EditDoctor1.jsp">
                    <input type="hidden" name="doctor_id" value="<%=doc.getDoctor_id()%>">
                    <input type="hidden" name="email" value="<%=doc.getEmail()%>">
                    <input type="hidden" name="email_of_hospital" value="<%=doc.getEmail_of_hospital()%>">

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                        <div class="cc-form-group">
                            <label for="doctor_name">Doctor Full Name <span class="required">*</span></label>
                            <div class="cc-input-wrapper">
                                <i class="fa-solid fa-user-doctor cc-icon-left"></i>
                                <input type="text" id="doctor_name" name="doctor_name" class="cc-input" value="<%=doc.getDoctor_name()%>" required>
                            </div>
                        </div>

                        <div class="cc-form-group">
                            <label for="speciality">Medical Speciality <span class="required">*</span></label>
                            <div class="cc-input-wrapper">
                                <i class="fa-solid fa-stethoscope cc-icon-left"></i>
                                <input type="text" id="speciality" name="speciality" class="cc-input" value="<%=doc.getSpeciality()%>" required>
                            </div>
                        </div>
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                        <div class="cc-form-group">
                            <label for="qualification">Qualifications <span class="required">*</span></label>
                            <div class="cc-input-wrapper">
                                <i class="fa-solid fa-graduation-cap cc-icon-left"></i>
                                <input type="text" id="qualification" name="qualification" class="cc-input" value="<%=doc.getQualification()%>" required>
                            </div>
                        </div>

                        <div class="cc-form-group">
                            <label for="experience">Years of Experience <span class="required">*</span></label>
                            <div class="cc-input-wrapper">
                                <i class="fa-solid fa-award cc-icon-left"></i>
                                <input type="text" id="experience" name="experience" class="cc-input" value="<%=doc.getExperience()%>" required>
                            </div>
                        </div>
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                        <div class="cc-form-group">
                            <label for="contact">Contact Phone <span class="required">*</span></label>
                            <div class="cc-input-wrapper">
                                <i class="fa-solid fa-phone cc-icon-left"></i>
                                <input type="tel" id="contact" name="contact" class="cc-input" value="<%=doc.getContact()%>" required>
                            </div>
                        </div>

                        <div class="cc-form-group">
                            <label>Email Address</label>
                            <div class="cc-input-wrapper">
                                <i class="fa-solid fa-envelope cc-icon-left"></i>
                                <input type="email" class="cc-input" value="<%=doc.getEmail()%>" disabled style="background-color: var(--color-surface-soft);">
                            </div>
                        </div>
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                        <div class="cc-form-group">
                            <label for="open_timing">Opening Time <span class="required">*</span></label>
                            <input type="time" id="open_timing" name="open_timing" class="cc-input" value="<%=doc.getOpen_timing()%>" required>
                        </div>

                        <div class="cc-form-group">
                            <label for="close_timing">Closing Time <span class="required">*</span></label>
                            <input type="time" id="close_timing" name="close_timing" class="cc-input" value="<%=doc.getClose_timing()%>" required>
                        </div>
                    </div>

                    <div class="cc-form-group">
                        <label for="password">Account Password <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-lock cc-icon-left"></i>
                            <input type="password" id="password" name="password" class="cc-input" value="<%=password%>" required>
                        </div>
                    </div>

                    <!-- Consultation Days -->
                    <div class="cc-form-group" style="margin-top: 1rem;">
                        <label>Active Consultation Days</label>
                        <div class="cc-checkbox-group">
                            <label class="cc-checkbox-chip">
                                <input type="checkbox" name="monday" value="1" <%=doc.getMonday() == 1 ? "checked" : ""%>> Monday
                            </label>
                            <label class="cc-checkbox-chip">
                                <input type="checkbox" name="tuesday" value="1" <%=doc.getTuesday() == 1 ? "checked" : ""%>> Tuesday
                            </label>
                            <label class="cc-checkbox-chip">
                                <input type="checkbox" name="wednesday" value="1" <%=doc.getWednesday() == 1 ? "checked" : ""%>> Wednesday
                            </label>
                            <label class="cc-checkbox-chip">
                                <input type="checkbox" name="thursday" value="1" <%=doc.getThursday() == 1 ? "checked" : ""%>> Thursday
                            </label>
                            <label class="cc-checkbox-chip">
                                <input type="checkbox" name="friday" value="1" <%=doc.getFriday() == 1 ? "checked" : ""%>> Friday
                            </label>
                            <label class="cc-checkbox-chip">
                                <input type="checkbox" name="saturday" value="1" <%=doc.getSaturday() == 1 ? "checked" : ""%>> Saturday
                            </label>
                            <label class="cc-checkbox-chip">
                                <input type="checkbox" name="sunday" value="1" <%=doc.getSunday() == 1 ? "checked" : ""%>> Sunday
                            </label>
                        </div>
                    </div>

                    <div style="margin-top: 2rem; display: flex; gap: 1rem; justify-content: flex-end;">
                        <button type="button" class="cc-btn cc-btn-secondary" onclick="history.back()">Cancel</button>
                        <button type="submit" class="cc-btn cc-btn-primary">
                            <i class="fa-solid fa-floppy-disk"></i> Save Doctor Profile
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