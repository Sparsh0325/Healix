<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.HospitalModels"%>
<%
    String hospEmailParam = request.getParameter("email_of_hospital");
    session = request.getSession(false);
    if (session != null && (hospEmailParam == null || hospEmailParam.isEmpty())) {
        String sEmail = (String) session.getAttribute("email");
        String sRole = (String) session.getAttribute("usertype");
        if ("hospital".equalsIgnoreCase(sRole)) {
            hospEmailParam = sEmail;
        }
    }
    if (hospEmailParam == null) hospEmailParam = "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doctor Registration – Healix Platform</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../css/healix.css">
</head>
<body style="background-color: var(--color-canvas); min-height: 100vh; display: flex; flex-direction: column;">

<%@include file="../A1.jsp"%>

<main style="flex: 1; padding: 3rem 1.5rem;">
    <div style="max-width: 820px; margin: 0 auto;">
        <div style="margin-bottom: 2rem; text-align: center;">
            <span class="cc-badge cc-badge-plum" style="margin-bottom: 0.5rem;">Physician Registration</span>
            <h2>Register Doctor Profile</h2>
            <p>Add a new medical specialist account and define clinical consultation schedules.</p>
        </div>

        <div class="cc-card">
            <form method="post" action="DoctorRegistration1.jsp">
                <input type="hidden" name="email_of_hospital" value="<%=hospEmailParam%>">

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                    <div class="cc-form-group">
                        <label for="doctor_name">Doctor Full Name <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-user-doctor cc-icon-left"></i>
                            <input type="text" id="doctor_name" name="doctor_name" class="cc-input" placeholder="e.g. Robert Chen" required>
                        </div>
                    </div>

                    <div class="cc-form-group">
                        <label for="speciality">Medical Speciality <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-stethoscope cc-icon-left"></i>
                            <input type="text" id="speciality" name="speciality" class="cc-input" placeholder="e.g. Cardiology, Neurology" required>
                        </div>
                    </div>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                    <div class="cc-form-group">
                        <label for="qualification">Qualification Credentials <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-graduation-cap cc-icon-left"></i>
                            <input type="text" id="qualification" name="qualification" class="cc-input" placeholder="e.g. MD, MBBS, FACC" required>
                        </div>
                    </div>

                    <div class="cc-form-group">
                        <label for="experience">Years of Experience <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-award cc-icon-left"></i>
                            <input type="number" id="experience" name="experience" class="cc-input" min="0" max="60" placeholder="e.g. 12" required>
                        </div>
                    </div>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                    <div class="cc-form-group">
                        <label for="contact">Direct Phone Contact <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-phone cc-icon-left"></i>
                            <input type="tel" id="contact" name="contact" class="cc-input" placeholder="e.g. +1 555-019-3344" required>
                        </div>
                    </div>

                    <div class="cc-form-group">
                        <label for="email">Doctor Email (Login Credential) <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-envelope cc-icon-left"></i>
                            <input type="email" id="email" name="email" class="cc-input" placeholder="dr.name@healix.org" required>
                        </div>
                    </div>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                    <div class="cc-form-group">
                        <label for="open_timing">Consultation Start Time <span class="required">*</span></label>
                        <input type="time" id="open_timing" name="open_timing" class="cc-input" required>
                    </div>

                    <div class="cc-form-group">
                        <label for="close_timing">Consultation End Time <span class="required">*</span></label>
                        <input type="time" id="close_timing" name="close_timing" class="cc-input" required>
                    </div>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                    <div class="cc-form-group">
                        <label for="password">Account Password <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-lock cc-icon-left"></i>
                            <input type="password" id="password" name="password" class="cc-input" placeholder="At least 6 characters" required>
                        </div>
                    </div>

                    <div class="cc-form-group">
                        <label for="conf_password">Confirm Password <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-lock cc-icon-left"></i>
                            <input type="password" id="conf_password" name="conf_password" class="cc-input" placeholder="Re-enter password" required>
                        </div>
                    </div>
                </div>

                <!-- Working Days Selection -->
                <div class="cc-form-group" style="margin-top: 1rem;">
                    <label>Active Consultation Working Days</label>
                    <p style="font-size: 0.82rem; color: var(--color-muted); margin-bottom: 0.75rem;">Select the days of the week when the physician is actively consulting patients:</p>
                    
                    <div class="cc-checkbox-group">
                        <label class="cc-checkbox-chip">
                            <input type="checkbox" name="monday" value="1" checked> Monday
                        </label>
                        <label class="cc-checkbox-chip">
                            <input type="checkbox" name="tuesday" value="1" checked> Tuesday
                        </label>
                        <label class="cc-checkbox-chip">
                            <input type="checkbox" name="wednesday" value="1" checked> Wednesday
                        </label>
                        <label class="cc-checkbox-chip">
                            <input type="checkbox" name="thursday" value="1" checked> Thursday
                        </label>
                        <label class="cc-checkbox-chip">
                            <input type="checkbox" name="friday" value="1" checked> Friday
                        </label>
                        <label class="cc-checkbox-chip">
                            <input type="checkbox" name="saturday" value="1"> Saturday
                        </label>
                        <label class="cc-checkbox-chip">
                            <input type="checkbox" name="sunday" value="1"> Sunday
                        </label>
                    </div>
                </div>

                <div style="margin-top: 2rem; display: flex; gap: 1rem; justify-content: flex-end;">
                    <a href="../Login.jsp" class="cc-btn cc-btn-secondary">Cancel</a>
                    <button type="submit" class="cc-btn cc-btn-primary cc-btn-lg">
                        <i class="fa-solid fa-user-doctor"></i> Complete Doctor Registration
                    </button>
                </div>
            </form>
        </div>
    </div>
</main>

<%@include file="../A2.jsp"%>

</body>
</html>