<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="B1.jsp"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register Administrator – Healix Platform</title>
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
                    <h1>Administrator Onboarding</h1>
                    <p class="cc-page-subtitle">Register a new system administrator for Healix operations.</p>
                </div>
                <div>
                    <a href="AdminHome.jsp" class="cc-btn cc-btn-secondary">
                        <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
                    </a>
                </div>
            </div>

            <div class="cc-card" style="max-width: 720px; margin: 0 auto;">
                <form method="post" action="AdminRegistration1.jsp" onsubmit="return validateAdminForm();">
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                        <div class="cc-form-group">
                            <label for="admname">Admin Full Name <span class="required">*</span></label>
                            <div class="cc-input-wrapper">
                                <i class="fa-solid fa-user cc-icon-left"></i>
                                <input type="text" id="admname" name="admname" class="cc-input" placeholder="e.g. Sarah Jenkins" required>
                            </div>
                        </div>

                        <div class="cc-form-group">
                            <label for="contact">Contact Phone (10 Digits) <span class="required">*</span></label>
                            <div class="cc-input-wrapper">
                                <i class="fa-solid fa-phone cc-icon-left"></i>
                                <input type="text" id="contact" name="contact" class="cc-input" placeholder="9876543210" required>
                            </div>
                        </div>
                    </div>

                    <div class="cc-form-group">
                        <label for="email">Email Address (Login Credential) <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-envelope cc-icon-left"></i>
                            <input type="email" id="email" name="email" class="cc-input" placeholder="admin.name@healix.org" required>
                        </div>
                    </div>

                    <div class="cc-form-group">
                        <label for="address">Office Location / Address <span class="required">*</span></label>
                        <div class="cc-input-wrapper">
                            <i class="fa-solid fa-location-dot cc-icon-left"></i>
                            <input type="text" id="address" name="address" class="cc-input" placeholder="Central Operations Suite 400" required>
                        </div>
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem;">
                        <div class="cc-form-group">
                            <label for="password">Password <span class="required">*</span></label>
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

                    <div style="margin-top: 1.5rem; display: flex; gap: 1rem; justify-content: flex-end;">
                        <a href="AdminHome.jsp" class="cc-btn cc-btn-secondary">Cancel</a>
                        <button type="submit" class="cc-btn cc-btn-primary">
                            <i class="fa-solid fa-user-plus"></i> Register Administrator
                        </button>
                    </div>
                </form>
            </div>
        </main>
    </div>
</div>

<script>
function validateAdminForm() {
    var admname = document.getElementById("admname").value.trim();
    var address = document.getElementById("address").value.trim();
    var contact = document.getElementById("contact").value.trim();
    var email = document.getElementById("email").value.trim();
    var password = document.getElementById("password").value;
    var conf_password = document.getElementById("conf_password").value;
    
    if (admname === "") {
        alert("Admin name cannot be blank.");
        return false;
    }
    if (admname.charAt(0) !== admname.charAt(0).toUpperCase()) {
        alert("Admin Name must start with a capital letter.");
        return false;
    }
    if (address === "") {
        alert("Address cannot be blank.");
        return false;
    }
    if (contact === "" || !/^[0-9]+$/.test(contact) || contact.length !== 10) {
        alert("Contact must be exactly 10 digits.");
        return false;
    }
    if (email === "") {
        alert("Email cannot be blank.");
        return false;
    }
    if (password === "" || password.length < 6) {
        alert("Password must contain at least 6 characters.");
        return false;
    }
    if (password !== conf_password) {
        alert("Password and confirm password do not match.");
        return false;
    }
    return true;
}
</script>

</body>
</html>
