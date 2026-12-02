<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Authentication Failed – Healix</title>
</head>
<body style="background-color: var(--color-canvas); min-height: 100vh; display: flex; flex-direction: column;">

<%@include file="A1.jsp"%>

<main style="flex: 1; display: flex; align-items: center; justify-content: center; padding: 3rem 1.5rem;">
    <div class="cc-card" style="max-width: 480px; width: 100%; text-align: center; padding: 2.5rem 2rem;">
        <div style="width: 64px; height: 64px; border-radius: 50%; background-color: var(--color-danger-bg); color: var(--color-danger); display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1.25rem;">
            <i class="fa-solid fa-triangle-exclamation"></i>
        </div>

        <h2 style="margin-bottom: 0.5rem; color: var(--color-dark-ink);">Invalid Credentials</h2>
        <p style="margin-bottom: 1.75rem; font-size: 0.9375rem; color: var(--color-muted); line-height: 1.5;">
            The email address or password you provided did not match any active Healix account.
        </p>

        <div style="display: flex; gap: 0.75rem; justify-content: center;">
            <a href="Login.jsp" class="cc-btn cc-btn-primary cc-btn-block">
                <i class="fa-solid fa-arrow-left"></i> Return to Portal Login
            </a>
        </div>
    </div>
</main>

<%@include file="A2.jsp"%>

</body>
</html>