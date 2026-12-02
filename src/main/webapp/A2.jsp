<%
    String footerCtx = request.getContextPath();
%>
<footer class="cc-public-footer">
    <div class="cc-disclaimer-box">
        <i class="fa-solid fa-shield-halved" style="color: var(--color-coral); margin-right: 0.5rem;"></i>
        <strong>Medical Disclaimer:</strong> Healix is a healthcare management and discovery platform. It provides information regarding hospitals, doctors, and healthcare operating hours. Healix does not provide medical diagnosis, direct clinical advice, or emergency triage services. In the event of a medical emergency, please contact your local emergency services immediately.
    </div>

    <div class="cc-footer-grid">
        <div class="cc-footer-brand">
            <div class="cc-logo" style="margin-bottom: 0.5rem;">
                <svg class="cc-logo-svg" viewBox="0 0 44 44" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <rect width="44" height="44" rx="10" fill="#837AB6"/>
                    <path d="M22 10V34M10 22H34" stroke="#250E2C" stroke-width="4.5" stroke-linecap="round"/>
                </svg>
                <div class="cc-logo-text">
                    <h2 style="color: #FFFFFF;">City<span style="color: var(--color-coral);">Care</span></h2>
                    <p style="color: #A49AA9;">Platform</p>
                </div>
            </div>
            <p>Unified hospital and doctor management SaaS ecosystem designed for modern healthcare organizations, clinical staff, and public health accessibility.</p>
        </div>

        <div class="cc-footer-col">
            <h4>Healthcare Directory</h4>
            <ul>
                <li><a href="<%=footerCtx%>/Hospital/Find_Hospital.jsp">Find Hospitals</a></li>
                <li><a href="<%=footerCtx%>/Doctor/Find_Doctor.jsp">Find Specialists</a></li>
                <li><a href="<%=footerCtx%>/index.jsp">Platform Overview</a></li>
            </ul>
        </div>

        <div class="cc-footer-col">
            <h4>Portals &amp; Access</h4>
            <ul>
                <li><a href="<%=footerCtx%>/Login.jsp">Central Login</a></li>
                <li><a href="<%=footerCtx%>/Hospital/HospitalRegistration.jsp">Register Hospital</a></li>
                <li><a href="<%=footerCtx%>/Doctor/DoctorRegistration.jsp">Register Doctor</a></li>
            </ul>
        </div>

        <div class="cc-footer-col">
            <h4>Operations</h4>
            <ul>
                <li><span style="color: #A49AA9; font-size: 0.88rem;"><i class="fa-solid fa-server" style="margin-right: 0.4rem; color: var(--color-violet);"></i> Jakarta EE Engine</span></li>
                <li><span style="color: #A49AA9; font-size: 0.88rem;"><i class="fa-solid fa-database" style="margin-right: 0.4rem; color: var(--color-violet);"></i> MySQL Enterprise DB</span></li>
                <li><span style="color: #A49AA9; font-size: 0.88rem;"><i class="fa-solid fa-lock" style="margin-right: 0.4rem; color: var(--color-violet);"></i> Role Session Security</span></li>
            </ul>
        </div>
    </div>

    <div class="cc-footer-bottom">
        <div>&copy; 2026 Healix Healthcare Systems Inc. All rights reserved.</div>
        <div>Trust &amp; Clinical Operations Standard</div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>