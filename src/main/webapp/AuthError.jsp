<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Access Denied – Healix</title>
</head>
<body style="background-color: var(--color-canvas); min-height: 100vh; display: flex; flex-direction: column;">

<%@include file="A1.jsp"%>

<main style="flex: 1; display: flex; align-items: center; justify-content: center; padding: 3rem 1.5rem;">
    <div class="cc-card" style="max-width: 500px; width: 100%; text-align: center; padding: 2.5rem 2rem;">
        <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-warning-bg); color: var(--color-warning); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
            <i class="fa-solid fa-user-lock"></i>
        </div>

        <h2 style="margin-bottom: 0.5rem; color: var(--color-dark-ink);">Unauthorized Access</h2>
        <p style="margin-bottom: 1.75rem; font-size: 0.9375rem; color: var(--color-muted); line-height: 1.5;">
            Your session is inactive or your current role does not have authorization to view this protected Healix operational portal.
        </p>

        <div style="display: flex; flex-direction: column; gap: 0.75rem;">
            <a href="Login.jsp" class="cc-btn cc-btn-primary cc-btn-block">
                <i class="fa-solid fa-right-to-bracket"></i> Log In with Authorized Account
            </a>
            <a href="index.jsp" class="cc-btn cc-btn-secondary cc-btn-block">
                <i class="fa-solid fa-house"></i> Return to Home Directory
            </a>
        </div>
    </div>
</main>

<%@include file="A2.jsp"%>

</body>
</html>
