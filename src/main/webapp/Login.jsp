<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Central Portal Login – Healix</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/healix.css">
    <style>
        body {
            background-color: var(--color-canvas);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .cc-login-container {
            flex: 1;
            display: grid;
            grid-template-columns: 1.1fr 1fr;
            min-height: calc(100vh - 76px);
        }
        .cc-login-visual {
            background: linear-gradient(135deg, var(--color-plum-primary) 0%, var(--color-dark-ink) 100%);
            color: #FFFFFF;
            padding: 4rem;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            position: relative;
            overflow: hidden;
        }
        .cc-login-form-side {
            background-color: var(--color-surface);
            padding: 4rem 3.5rem;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        .cc-login-box {
            max-width: 420px;
            width: 100%;
            margin: 0 auto;
        }
        @media (max-width: 900px) {
            .cc-login-container {
                grid-template-columns: 1fr;
            }
            .cc-login-visual {
                padding: 2.5rem 1.5rem;
            }
            .cc-login-form-side {
                padding: 2.5rem 1.5rem;
            }
        }
    </style>
</head>
<body>

<%@include file="A1.jsp"%>

<div class="cc-login-container">
    <!-- LEFT SIDE VISUAL -->
    <div class="cc-login-visual">
        <div>
            <div class="cc-badge" style="background: rgba(246, 165, 192, 0.2); color: var(--color-coral); border: 1px solid rgba(246, 165, 192, 0.3); margin-bottom: 2rem;">
                <i class="fa-solid fa-lock"></i> Healix Security Vault
            </div>
            
            <h1 style="color: #FFFFFF; font-size: 2.5rem; line-height: 1.2; margin-bottom: 1rem;">
                Unified Access for Healthcare Operations
            </h1>
            
            <p style="color: #D1C9D7; font-size: 1.05rem; line-height: 1.6; max-width: 480px;">
                Secure central authentication portal for Administrators, Registered Hospitals, and Authorized Physicians.
            </p>
        </div>

        <div style="background: rgba(255, 255, 255, 0.06); border: 1px solid rgba(255, 255, 255, 0.12); border-radius: var(--radius-lg); padding: 1.5rem; backdrop-filter: blur(8px);">
            <div style="display: flex; align-items: center; gap: 0.85rem; margin-bottom: 0.75rem;">
                <div style="width: 38px; height: 38px; border-radius: 50%; background: var(--color-coral); color: var(--color-dark-ink); display: flex; align-items: center; justify-content: center; font-size: 1rem;">
                    <i class="fa-solid fa-shield-cat"></i>
                </div>
                <div>
                    <h4 style="color: #FFFFFF; font-size: 0.95rem;">Automated Role Redirection</h4>
                    <p style="color: #A49AA9; font-size: 0.78rem;">Role verification via encrypted session context</p>
                </div>
            </div>
            <p style="font-size: 0.84rem; color: #D1C9D7; line-height: 1.5;">
                Enter your credentials to access your designated workspace. Admins, Hospital Staff, and Doctors are automatically authenticated and redirected.
            </p>
        </div>

        <div style="font-size: 0.8rem; color: #837989;">
            Healix Operations SaaS System &bull; SSL 256-Bit Standard
        </div>
    </div>

    <!-- RIGHT SIDE LOGIN FORM -->
    <div class="cc-login-form-side">
        <div class="cc-login-box">
            <div style="margin-bottom: 2rem;">
                <span class="cc-badge cc-badge-plum" style="margin-bottom: 0.5rem;">Authentication</span>
                <h2>Sign in to Healix</h2>
                <p>Please enter your registered email address and password.</p>
            </div>

            <%
                String err = request.getParameter("err");
                if ("invalid".equals(err)) {
            %>
            <div class="cc-alert cc-alert-danger">
                <i class="fa-solid fa-circle-exclamation" style="font-size: 1.1rem; margin-top: 2px;"></i>
                <div>
                    <strong>Authentication Failed</strong><br>
                    The email or password you entered is incorrect. Please check your credentials and try again.
                </div>
            </div>
            <% } %>

            <form method="post" action="CheckLogin.jsp" id="loginForm">
                <div class="cc-form-group">
                    <label for="loginEmail">Email Address <span class="required">*</span></label>
                    <div class="cc-input-wrapper">
                        <i class="fa-solid fa-envelope cc-icon-left"></i>
                        <input type="email" id="loginEmail" name="email" class="cc-input" placeholder="admin@healix.org" required autocomplete="email">
                    </div>
                </div>

                <div class="cc-form-group">
                    <label for="loginPassword">Password <span class="required">*</span></label>
                    <div class="cc-input-wrapper">
                        <i class="fa-solid fa-lock cc-icon-left"></i>
                        <input type="password" id="loginPassword" name="password" class="cc-input" placeholder="Enter your password" required autocomplete="current-password" style="padding-right: 2.75rem;">
                        <button type="button" class="cc-toggle-btn" onclick="togglePasswordVisibility('loginPassword', 'pwdEyeIcon')" aria-label="Toggle password visibility">
                            <i class="fa-regular fa-eye" id="pwdEyeIcon"></i>
                        </button>
                    </div>
                </div>

                <div style="margin-top: 1.75rem; margin-bottom: 1.5rem;">
                    <button type="submit" class="cc-btn cc-btn-primary cc-btn-lg cc-btn-block" id="submitBtn">
                        <i class="fa-solid fa-right-to-bracket"></i>
                        Sign In to Portal
                    </button>
                </div>
            </form>

            <div style="border-top: 1px solid var(--color-border); padding-top: 1.5rem; text-align: center;">
                <p style="font-size: 0.88rem; margin-bottom: 0.75rem;">Need to register a healthcare institution or practice?</p>
                <div style="display: flex; gap: 0.75rem; justify-content: center; flex-wrap: wrap;">
                    <a href="Hospital/HospitalRegistration.jsp" class="cc-btn cc-btn-secondary cc-btn-sm">
                        <i class="fa-solid fa-hospital"></i> Register Hospital
                    </a>
                    <a href="Doctor/DoctorRegistration.jsp" class="cc-btn cc-btn-secondary cc-btn-sm">
                        <i class="fa-solid fa-user-doctor"></i> Register Doctor
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
function togglePasswordVisibility(inputId, iconId) {
    const input = document.getElementById(inputId);
    const icon = document.getElementById(iconId);
    if (input.type === 'password') {
        input.type = 'text';
        icon.classList.remove('fa-eye');
        icon.classList.add('fa-eye-slash');
    } else {
        input.type = 'password';
        icon.classList.remove('fa-eye-slash');
        icon.classList.add('fa-eye');
    }
}
</script>

</body>
</html>
