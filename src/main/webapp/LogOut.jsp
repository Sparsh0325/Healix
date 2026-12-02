<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    session = request.getSession(false);
    if (session != null) {
        session.removeAttribute("email");
        session.removeAttribute("usertype");
        session.invalidate();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Logged Out – Healix Platform</title>
</head>
<body style="background-color: var(--color-canvas); min-height: 100vh; display: flex; flex-direction: column;">

<%@include file="A1.jsp"%>

<main style="flex: 1; display: flex; align-items: center; justify-content: center; padding: 3rem 1.5rem;">
    <div class="cc-card" style="max-width: 520px; width: 100%; text-align: center; padding: 3rem 2rem;">
        <div style="width: 72px; height: 72px; border-radius: 50%; background-color: var(--color-lavender-light); color: var(--color-plum-primary); display: inline-flex; align-items: center; justify-content: center; font-size: 1.85rem; margin-bottom: 1.25rem;">
            <i class="fa-solid fa-door-open"></i>
        </div>

        <h2 style="color: var(--color-dark-ink); margin-bottom: 0.5rem; font-size: 1.65rem;">You Have Been Logged Out</h2>
        
        <p style="color: var(--color-muted); font-size: 0.9375rem; line-height: 1.5; margin-bottom: 2rem;">
            Your session has been securely invalidated. Thank you for using the Healix healthcare operations platform.
        </p>

        <div style="display: flex; flex-direction: column; gap: 0.75rem;">
            <a href="index.jsp" class="cc-btn cc-btn-primary cc-btn-lg cc-btn-block">
                <i class="fa-solid fa-house"></i> Return to Homepage
            </a>
            <a href="Login.jsp" class="cc-btn cc-btn-secondary cc-btn-block">
                <i class="fa-solid fa-right-to-bracket"></i> Sign In Again
            </a>
        </div>
    </div>
</main>

<%@include file="A2.jsp"%>

</body>
</html>
