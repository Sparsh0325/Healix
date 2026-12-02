<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<%
    String contextPath = request.getContextPath();
%>
<link rel="stylesheet" href="<%=contextPath%>/css/healix.css">

<header class="cc-public-header">
    <a href="<%=contextPath%>/index.jsp" class="cc-logo">
        <svg class="cc-logo-svg" viewBox="0 0 44 44" fill="none" xmlns="http://www.w3.org/2000/svg">
            <rect width="44" height="44" rx="10" fill="#250E2C"/>
            <path d="M22 10V34M10 22H34" stroke="#F6A5C0" stroke-width="4.5" stroke-linecap="round"/>
            <circle cx="22" cy="22" r="4" fill="#837AB6"/>
        </svg>
        <div class="cc-logo-text">
            <h2>City<span>Care</span></h2>
            <p>Healthcare Operations</p>
        </div>
    </a>

    <nav class="cc-public-nav">
        <a href="<%=contextPath%>/index.jsp">
            <i class="fa-solid fa-house"></i>
            Home
        </a>
        <a href="<%=contextPath%>/Hospital/Find_Hospital.jsp">
            <i class="fa-solid fa-hospital"></i>
            Hospitals
        </a>
        <a href="<%=contextPath%>/Doctor/Find_Doctor.jsp">
            <i class="fa-solid fa-user-doctor"></i>
            Doctors
        </a>
        <a href="<%=contextPath%>/Login.jsp" class="cc-btn cc-btn-primary" style="margin-left: 0.5rem;">
            <i class="fa-solid fa-right-to-bracket"></i>
            Portal Login
        </a>
    </nav>
</header>
