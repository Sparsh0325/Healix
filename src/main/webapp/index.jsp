<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="vgt.models.HospitalModels"%>
<%@page import="vgt.models.DoctorModels"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.HashSet"%>
<%
    int totalHospitals = 0;
    int totalDoctors = 0;
    int totalSpecialities = 0;
    
    try {
        ArrayList<HospitalModels> hList = HospitalModels.getHospitals();
        if (hList != null) {
            totalHospitals = hList.size();
        }
        
        ArrayList<DoctorModels> dList = DoctorModels.getDoctors();
        if (dList != null) {
            totalDoctors = dList.size();
            HashSet<String> specSet = new HashSet<>();
            for (DoctorModels d : dList) {
                if (d.getSpeciality() != null && !d.getSpeciality().trim().isEmpty()) {
                    specSet.add(d.getSpeciality().trim().toLowerCase());
                }
            }
            totalSpecialities = specSet.size();
        }
    } catch (Exception e) {
        // Fallback safely without exposing error
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Healix – Healthcare Operations &amp; Discovery Platform</title>
</head>
<body>

<%@include file="A1.jsp"%>

<!-- HERO SECTION -->
<section style="background: linear-gradient(135deg, var(--color-plum-primary) 0%, var(--color-dark-ink) 100%); color: #FFFFFF; padding: 4.5rem 2rem 5rem 2rem; position: relative; overflow: hidden;">
    <div style="max-width: 1200px; margin: 0 auto; display: grid; grid-template-columns: 1.2fr 0.8fr; gap: 3rem; align-items: center;">
        <div>
            <div class="cc-badge cc-badge-plum" style="background: rgba(131, 122, 182, 0.25); color: var(--color-coral); border: 1px solid rgba(246, 165, 192, 0.3); margin-bottom: 1.25rem;">
                <i class="fa-solid fa-shield-halved"></i> Enterprise Healthcare Platform
            </div>
            
            <h1 style="font-size: 2.75rem; color: #FFFFFF; line-height: 1.15; margin-bottom: 1.25rem;">
                Connected Healthcare Operations &amp; Discovery
            </h1>
            
            <p style="font-size: 1.1rem; color: #D1C9D7; line-height: 1.6; margin-bottom: 2rem; max-width: 580px;">
                Healix unifies hospital administration, clinical staff schedules, and public medical directory services into one calm, reliable SaaS operating framework.
            </p>
            
            <div style="display: flex; gap: 1rem; flex-wrap: wrap;">
                <a href="Hospital/Find_Hospital.jsp" class="cc-btn cc-btn-primary cc-btn-lg" style="background-color: var(--color-coral); color: var(--color-dark-ink) !important;">
                    <i class="fa-solid fa-hospital"></i>
                    Find Hospitals
                </a>
                <a href="Doctor/Find_Doctor.jsp" class="cc-btn cc-btn-outline cc-btn-lg" style="color: #FFFFFF !important; border-color: rgba(255, 255, 255, 0.4);">
                    <i class="fa-solid fa-user-doctor"></i>
                    Find Doctors
                </a>
                <a href="Login.jsp" class="cc-btn cc-btn-secondary cc-btn-lg">
                    <i class="fa-solid fa-right-to-bracket"></i>
                    Portal Login
                </a>
            </div>
        </div>

        <div style="position: relative; display: flex; justify-content: center;">
            <div style="background: rgba(255, 255, 255, 0.05); border: 1px solid rgba(255, 255, 255, 0.12); border-radius: var(--radius-xl); padding: 2rem; backdrop-filter: blur(12px); width: 100%; max-width: 420px; box-shadow: var(--shadow-xl);">
                <div style="display: flex; align-items: center; gap: 1rem; margin-bottom: 1.5rem; padding-bottom: 1rem; border-bottom: 1px solid rgba(255, 255, 255, 0.1);">
                    <div style="width: 48px; height: 48px; border-radius: 50%; background: var(--color-mauve); display: flex; align-items: center; justify-content: center; color: var(--color-dark-ink); font-size: 1.25rem;">
                        <i class="fa-solid fa-notes-medical"></i>
                    </div>
                    <div>
                        <h4 style="color: #FFFFFF; font-size: 1.05rem;">Healix Live Network</h4>
                        <p style="color: #A49AA9; font-size: 0.8rem;">Real-time database metrics</p>
                    </div>
                </div>

                <div style="display: flex; flex-direction: column; gap: 1rem;">
                    <div style="display: flex; justify-content: space-between; align-items: center; padding: 0.85rem 1rem; background: rgba(0, 0, 0, 0.2); border-radius: var(--radius-md);">
                        <span style="font-size: 0.9rem; color: #D1C9D7;"><i class="fa-solid fa-hospital-user" style="color: var(--color-coral); margin-right: 0.5rem;"></i> Registered Hospitals</span>
                        <strong style="font-size: 1.25rem; color: #FFFFFF;"><%=totalHospitals%></strong>
                    </div>

                    <div style="display: flex; justify-content: space-between; align-items: center; padding: 0.85rem 1rem; background: rgba(0, 0, 0, 0.2); border-radius: var(--radius-md);">
                        <span style="font-size: 0.9rem; color: #D1C9D7;"><i class="fa-solid fa-user-nurse" style="color: var(--color-violet); margin-right: 0.5rem;"></i> Associated Doctors</span>
                        <strong style="font-size: 1.25rem; color: #FFFFFF;"><%=totalDoctors%></strong>
                    </div>

                    <div style="display: flex; justify-content: space-between; align-items: center; padding: 0.85rem 1rem; background: rgba(0, 0, 0, 0.2); border-radius: var(--radius-md);">
                        <span style="font-size: 0.9rem; color: #D1C9D7;"><i class="fa-solid fa-stethoscope" style="color: var(--color-mauve); margin-right: 0.5rem;"></i> Active Specialities</span>
                        <strong style="font-size: 1.25rem; color: #FFFFFF;"><%=totalSpecialities%></strong>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- QUICK SEARCH SHORTCUT BAR -->
<section style="margin-top: -2.5rem; position: relative; z-index: 10; padding: 0 1.5rem;">
    <div style="max-width: 1000px; margin: 0 auto; background-color: var(--color-surface); border: 1px solid var(--color-border); border-radius: var(--radius-xl); padding: 1.5rem 2rem; box-shadow: var(--shadow-lg);">
        <form action="Hospital/Find_Hospital.jsp" method="get" style="display: grid; grid-template-columns: 1fr 1fr auto; gap: 1rem; align-items: center;">
            <div class="cc-input-wrapper">
                <i class="fa-solid fa-magnifying-glass cc-icon-left"></i>
                <input type="text" name="search" class="cc-input" placeholder="Search hospitals by name, type, or address...">
            </div>
            <div class="cc-input-wrapper">
                <i class="fa-solid fa-location-dot cc-icon-left"></i>
                <input type="text" name="location" class="cc-input" placeholder="City or region filter...">
            </div>
            <button type="submit" class="cc-btn cc-btn-primary cc-btn-lg">
                <i class="fa-solid fa-magnifying-glass"></i> Search Directory
            </button>
        </form>
    </div>
</section>

<!-- PLATFORM CAPABILITIES -->
<section style="padding: 5rem 2rem; max-width: 1200px; margin: 0 auto;">
    <div style="text-align: center; max-width: 650px; margin: 0 auto 3.5rem auto;">
        <span class="cc-badge cc-badge-plum" style="margin-bottom: 0.5rem;">System Capabilities</span>
        <h2>Built for Every Stakeholder in Healthcare</h2>
        <p style="margin-top: 0.5rem;">Healix provides clean, dedicated operating workflows tailored for hospital managers, clinical specialists, system administrators, and public visitors.</p>
    </div>

    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 1.75rem;">
        <!-- Card 1 -->
        <div class="cc-card cc-card-hover">
            <div class="cc-stat-icon" style="margin-bottom: 1.25rem; background-color: var(--color-lavender-light); color: var(--color-plum-primary);">
                <i class="fa-solid fa-hospital-user"></i>
            </div>
            <h3>Hospital Management</h3>
            <p style="margin-top: 0.5rem; font-size: 0.9rem;">
                Maintain hospital profile details, manage operational opening &amp; closing schedules, register affiliated clinical staff, and audit institutional trust credentials.
            </p>
            <div style="margin-top: 1.25rem;">
                <a href="Hospital/HospitalRegistration.jsp" class="cc-btn cc-btn-ghost cc-btn-sm" style="padding-left: 0;">
                    Register Hospital <i class="fa-solid fa-arrow-right"></i>
                </a>
            </div>
        </div>

        <!-- Card 2 -->
        <div class="cc-card cc-card-hover">
            <div class="cc-stat-icon" style="margin-bottom: 1.25rem; background-color: var(--color-info-bg); color: var(--color-info);">
                <i class="fa-solid fa-user-doctor"></i>
            </div>
            <h3>Doctor Directory &amp; Schedules</h3>
            <p style="margin-top: 0.5rem; font-size: 0.9rem;">
                Enable physicians to list qualifications, clinical experience, specialities, hospital links, and weekly working days (Monday through Sunday).
            </p>
            <div style="margin-top: 1.25rem;">
                <a href="Doctor/Find_Doctor.jsp" class="cc-btn cc-btn-ghost cc-btn-sm" style="padding-left: 0;">
                    Explore Specialists <i class="fa-solid fa-arrow-right"></i>
                </a>
            </div>
        </div>

        <!-- Card 3 -->
        <div class="cc-card cc-card-hover">
            <div class="cc-stat-icon" style="margin-bottom: 1.25rem; background-color: var(--color-success-bg); color: var(--color-success);">
                <i class="fa-solid fa-shield-halved"></i>
            </div>
            <h3>Central Operations Console</h3>
            <p style="margin-top: 0.5rem; font-size: 0.9rem;">
                System administrators oversee hospital onboarding, review doctor records, audit system specialities, and control platform access rights.
            </p>
            <div style="margin-top: 1.25rem;">
                <a href="Login.jsp" class="cc-btn cc-btn-ghost cc-btn-sm" style="padding-left: 0;">
                    Admin Login <i class="fa-solid fa-arrow-right"></i>
                </a>
            </div>
        </div>
    </div>
</section>

<!-- DIRECTORY PREVIEWS -->
<section style="background-color: var(--color-surface-soft); padding: 4.5rem 2rem; border-top: 1px solid var(--color-border); border-bottom: 1px solid var(--color-border);">
    <div style="max-width: 1200px; margin: 0 auto;">
        <div style="display: flex; justify-content: space-between; align-items: flex-end; margin-bottom: 2.5rem; flex-wrap: wrap; gap: 1rem;">
            <div>
                <span class="cc-badge cc-badge-plum" style="margin-bottom: 0.4rem;">Public Directories</span>
                <h2>Hospital &amp; Specialist Directory</h2>
            </div>
            <div style="display: flex; gap: 0.75rem;">
                <a href="Hospital/Find_Hospital.jsp" class="cc-btn cc-btn-outline">Browse Hospitals</a>
                <a href="Doctor/Find_Doctor.jsp" class="cc-btn cc-btn-primary">Browse Doctors</a>
            </div>
        </div>

        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 2rem;">
            <!-- Hospitals Summary -->
            <div class="cc-card">
                <div class="cc-card-header">
                    <h3 class="cc-card-title"><i class="fa-solid fa-hospital" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i> Featured Hospitals</h3>
                    <span class="cc-badge cc-badge-plum"><%=totalHospitals%> Listed</span>
                </div>
                <p style="font-size: 0.9rem; margin-bottom: 1.25rem;">Discover verified healthcare institutions, emergency hours, and affiliated physician teams in your region.</p>
                <a href="Hospital/Find_Hospital.jsp" class="cc-btn cc-btn-secondary cc-btn-block">
                    View Full Hospital Directory
                </a>
            </div>

            <!-- Doctors Summary -->
            <div class="cc-card">
                <div class="cc-card-header">
                    <h3 class="cc-card-title"><i class="fa-solid fa-user-doctor" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i> Clinical Doctors</h3>
                    <span class="cc-badge cc-badge-info"><%=totalDoctors%> Specialists</span>
                </div>
                <p style="font-size: 0.9rem; margin-bottom: 1.25rem;">Find medical specialists by discipline, hospital affiliation, and weekly consultation availability schedules.</p>
                <a href="Doctor/Find_Doctor.jsp" class="cc-btn cc-btn-secondary cc-btn-block">
                    View Full Doctor Directory
                </a>
            </div>
        </div>
    </div>
</section>

<%@include file="A2.jsp"%>

</body>
</html>