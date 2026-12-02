<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    session = request.getSession(false);
    if (session == null) {
        response.sendRedirect("AuthError.jsp");
        return;
    }

    String email = "", usertype = "";
    try {
        email = session.getAttribute("email").toString();
        usertype = session.getAttribute("usertype").toString();
    } catch (Exception e) {
        response.sendRedirect("AuthError.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Change Password – Healix</title>
</head>
<body style="background-color: var(--color-canvas); min-height: 100vh; display: flex; flex-direction: column;">

<%@include file="A1.jsp"%>

<main style="flex: 1; display: flex; align-items: center; justify-content: center; padding: 3rem 1.5rem;">
    <div class="cc-card" style="max-width: 520px; width: 100%; padding: 2.5rem 2rem;">
        <div style="text-align: center; margin-bottom: 2rem;">
            <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-lavender-light); color: var(--color-plum-primary); display: inline-flex; align-items: center; justify-content: center; font-size: 1.65rem; margin-bottom: 1rem;">
                <i class="fa-solid fa-key"></i>
            </div>
            <span class="cc-badge cc-badge-plum" style="margin-bottom: 0.4rem;">Account Security</span>
            <h2 style="color: var(--color-dark-ink); font-size: 1.6rem;">Change Account Password</h2>
            <p style="font-size: 0.9rem;">Update your credentials for email: <strong><%=email%></strong></p>
        </div>

        <form method="post" action="ChangePassword1.jsp" id="changePwdForm">
            <input type="hidden" name="email" value="<%=email%>">
            <input type="hidden" name="usertype" value="<%=usertype%>">

            <!-- Current Password -->
            <div class="cc-form-group">
                <label for="field1">Current Password <span class="required">*</span></label>
                <div class="cc-input-wrapper">
                    <i class="fa-solid fa-lock cc-icon-left"></i>
                    <input type="password" name="T1" id="field1" class="cc-input" placeholder="Enter current password" required style="padding-right: 2.75rem;">
                    <button type="button" class="cc-toggle-btn" onclick="togglePwdField('field1', 'eye1')">
                        <i class="fa-regular fa-eye" id="eye1"></i>
                    </button>
                </div>
            </div>

            <!-- New Password -->
            <div class="cc-form-group">
                <label for="field2">New Password <span class="required">*</span></label>
                <div class="cc-input-wrapper">
                    <i class="fa-solid fa-lock cc-icon-left"></i>
                    <input type="password" name="T2" id="field2" class="cc-input" placeholder="Enter new password" required style="padding-right: 2.75rem;">
                    <button type="button" class="cc-toggle-btn" onclick="togglePwdField('field2', 'eye2')">
                        <i class="fa-regular fa-eye" id="eye2"></i>
                    </button>
                </div>
            </div>

            <!-- Confirm New Password -->
            <div class="cc-form-group">
                <label for="field3">Confirm New Password <span class="required">*</span></label>
                <div class="cc-input-wrapper">
                    <i class="fa-solid fa-lock cc-icon-left"></i>
                    <input type="password" name="T3" id="field3" class="cc-input" placeholder="Re-enter new password" required style="padding-right: 2.75rem;">
                    <button type="button" class="cc-toggle-btn" onclick="togglePwdField('field3', 'eye3')">
                        <i class="fa-regular fa-eye" id="eye3"></i>
                    </button>
                </div>
            </div>

            <!-- Rules Box -->
            <div style="background-color: var(--color-surface-soft); border: 1px solid var(--color-border); border-radius: var(--radius-md); padding: 0.85rem 1rem; margin-bottom: 1.5rem; font-size: 0.82rem; color: var(--color-muted);">
                <strong style="color: var(--color-dark-ink); display: block; margin-bottom: 0.35rem;">Password Guidelines:</strong>
                <ul style="list-style: none; display: grid; grid-template-columns: 1fr 1fr; gap: 0.35rem;">
                    <li><i class="fa-solid fa-check" style="color: var(--color-success); margin-right: 0.3rem;"></i> Min 6 characters</li>
                    <li><i class="fa-solid fa-check" style="color: var(--color-success); margin-right: 0.3rem;"></i> Case sensitive</li>
                    <li><i class="fa-solid fa-check" style="color: var(--color-success); margin-right: 0.3rem;"></i> Match confirm input</li>
                    <li><i class="fa-solid fa-check" style="color: var(--color-success); margin-right: 0.3rem;"></i> Encrypted storage</li>
                </ul>
            </div>

            <div style="display: flex; flex-direction: column; gap: 0.75rem;">
                <button type="submit" class="cc-btn cc-btn-primary cc-btn-lg cc-btn-block">
                    <i class="fa-solid fa-floppy-disk"></i> Update Password
                </button>

                <%
                    String backUrl = "index.jsp";
                    if ("admin".equalsIgnoreCase(usertype)) backUrl = "Admin/AdminHome.jsp";
                    else if ("hospital".equalsIgnoreCase(usertype)) backUrl = "Hospital/HospitalHome.jsp";
                    else if ("doctor".equalsIgnoreCase(usertype)) backUrl = "Doctor/DoctorHome.jsp";
                %>
                <a href="<%=backUrl%>" class="cc-btn cc-btn-secondary cc-btn-block">
                    <i class="fa-solid fa-arrow-left"></i> Return to Dashboard
                </a>
            </div>
        </form>
    </div>
</main>

<%@include file="A2.jsp"%>

<script>
function togglePwdField(fieldId, iconId) {
    const field = document.getElementById(fieldId);
    const icon = document.getElementById(iconId);
    if (field.type === 'password') {
        field.type = 'text';
        icon.classList.remove('fa-eye');
        icon.classList.add('fa-eye-slash');
    } else {
        field.type = 'password';
        icon.classList.remove('fa-eye-slash');
        icon.classList.add('fa-eye');
    }
}
</script>

</body>
</html>
