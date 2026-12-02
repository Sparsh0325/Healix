<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hospital Registration – Healix Platform</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../css/healix.css">
</head>
<body style="background-color: var(--color-canvas); min-height: 100vh; display: flex; flex-direction: column;">

<%@include file="../A1.jsp"%>

<main style="flex: 1; padding: 3rem 1.5rem;">
    <div style="max-width: 800px; margin: 0 auto;">
        <div style="margin-bottom: 2rem; text-align: center;">
            <span class="cc-badge cc-badge-plum" style="margin-bottom: 0.5rem;">Healthcare Institution Onboarding</span>
            <h2>Register Hospital with Healix</h2>
            <p>Join our connected operational network to manage hospital information and clinical staff schedules.</p>
        </div>

        <div class="cc-card">
            <form method="post" action="HospitalRegistration1.jsp" id="hospRegForm">
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                    <!-- Hospital Name -->
                    <div class="cc-form-group">
                        <label for="hosp_name">Hospital Name <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-hospital cc-icon-left"></i>
                            <input type="text" id="hosp_name" name="hosp_name" class="cc-input" placeholder="e.g. Healix General Hospital" required>
                        </div>
                    </div>

                    <!-- Type -->
                    <div class="cc-form-group">
                        <label for="type">Hospital Type / Category <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-notes-medical cc-icon-left"></i>
                            <select id="type" name="type" class="cc-select" style="padding-left: 2.75rem;" required>
                                <option value="">Select Hospital Type</option>
                                <option value="Multi-Speciality Hospital">Multi-Speciality Hospital</option>
                                <option value="Super Speciality Center">Super Speciality Center</option>
                                <option value="Children's Hospital">Children's Hospital</option>
                                <option value="Urgent Care & Trauma">Urgent Care &amp; Trauma</option>
                                <option value="Research & Academic Institute">Research &amp; Academic Institute</option>
                                <option value="General Healthcare Center">General Healthcare Center</option>
                            </select>
                        </div>
                    </div>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                    <!-- Contact -->
                    <div class="cc-form-group">
                        <label for="contact">Primary Contact Phone <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-phone cc-icon-left"></i>
                            <input type="tel" id="contact" name="contact" class="cc-input" placeholder="e.g. +1 555-019-2831" required>
                        </div>
                    </div>

                    <!-- Email -->
                    <div class="cc-form-group">
                        <label for="email">Official Hospital Email <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-envelope cc-icon-left"></i>
                            <input type="email" id="email" name="email" class="cc-input" placeholder="contact@hospital.org" required>
                        </div>
                    </div>
                </div>

                <!-- Address -->
                <div class="cc-form-group">
                    <label for="address">Full Street Address &amp; Location <span class="required">*</span></label>
                    <div class="cc-input-wrapper">
                        <i class="fa-solid fa-location-dot cc-icon-left"></i>
                        <input type="text" id="address" name="address" class="cc-input" placeholder="100 Medical Center Way, Metro District" required>
                    </div>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 1.25rem;">
                    <!-- Opening Time -->
                    <div class="cc-form-group">
                        <label for="open_timing">Opening Time <span class="required">*</span></label>
                        <input type="time" id="open_timing" name="open_timing" class="cc-input" required>
                    </div>

                    <!-- Closing Time -->
                    <div class="cc-form-group">
                        <label for="close_timing">Closing Time <span class="required">*</span></label>
                        <input type="time" id="close_timing" name="close_timing" class="cc-input" required>
                    </div>

                    <!-- Year of Trust -->
                    <div class="cc-form-group">
                        <label for="year_of_trust">Establishment Year <span class="required">*</span></label>
                        <input type="date" id="year_of_trust" name="year_of_trust" class="cc-input" min="1900-01-01" max="2026-12-31" required>
                    </div>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                    <!-- Password -->
                    <div class="cc-form-group">
                        <label for="password">Account Password <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-lock cc-icon-left"></i>
                            <input type="password" id="password" name="password" class="cc-input" placeholder="Create strong password" required>
                        </div>
                    </div>

                    <!-- Confirm Password -->
                    <div class="cc-form-group">
                        <label for="conf_password">Confirm Password <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-lock cc-icon-left"></i>
                            <input type="password" id="conf_password" name="conf_password" class="cc-input" placeholder="Re-enter password" required>
                        </div>
                    </div>
                </div>

                <div style="margin-top: 2rem; display: flex; gap: 1rem; justify-content: flex-end;">
                    <a href="../Login.jsp" class="cc-btn cc-btn-secondary">Back to Login</a>
                    <button type="submit" class="cc-btn cc-btn-primary cc-btn-lg">
                        <i class="fa-solid fa-hospital"></i> Complete Hospital Registration
                    </button>
                </div>
            </form>
        </div>
    </div>
</main>

<%@include file="../A2.jsp"%>

</body>
</html>