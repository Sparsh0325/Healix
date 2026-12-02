<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="vgt.models.HospitalModels"%>
<%@page import="vgt.models.AdminModels"%>

<%@include file="B1.jsp"%>

<%
    AdminModels admin = AdminModels.getAdminByEmail(e1);
    String adminName = (admin != null && admin.getAdmname() != null) ? admin.getAdmname() : "Admin";
    request.setAttribute("adminName", adminName);

    String search = request.getParameter("T1");
    if (search == null) search = "";

    ArrayList<HospitalModels> data = HospitalModels.searchHospitals(search);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hospital Management – Healix Admin</title>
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
                    <h1>Hospital Directory Management</h1>
                    <p class="cc-page-subtitle">Search, view details, edit profiles, or manage hospital onboarding.</p>
                </div>
                <div>
                    <a href="../Hospital/HospitalRegistration.jsp" class="cc-btn cc-btn-primary">
                        <i class="fa-solid fa-plus"></i> Onboard New Hospital
                    </a>
                </div>
            </div>

            <!-- SEARCH BAR CARD -->
            <div class="cc-card" style="margin-bottom: 1.75rem;">
                <form method="get" action="AdminShowHospital.jsp" style="display: flex; gap: 1rem; align-items: center;">
                    <div class="cc-input-wrapper" style="flex: 1;">
                        <i class="fa-solid fa-magnifying-glass cc-icon-left"></i>
                        <input type="text" name="T1" class="cc-input" value="<%=search%>" placeholder="Search hospitals by name, type, or location...">
                    </div>
                    <button type="submit" class="cc-btn cc-btn-primary">
                        <i class="fa-solid fa-magnifying-glass"></i> Search
                    </button>
                    <% if (!search.trim().isEmpty()) { %>
                    <a href="AdminShowHospital.jsp" class="cc-btn cc-btn-ghost">Clear</a>
                    <% } %>
                </form>
            </div>

            <!-- HOSPITAL TABLE CARD -->
            <div class="cc-card">
                <div class="cc-card-header">
                    <h3 class="cc-card-title">
                        <i class="fa-solid fa-hospital" style="color: var(--color-plum-primary); margin-right: 0.5rem;"></i>
                        Registered Hospitals (<%=data != null ? data.size() : 0%>)
                    </h3>
                </div>

                <% if (data == null || data.isEmpty()) { %>
                <div class="cc-empty-state">
                    <div class="cc-empty-icon"><i class="fa-solid fa-hospital"></i></div>
                    <h3>No Hospitals Found</h3>
                    <p>No hospital records match your search criteria "<%=search%>".</p>
                    <a href="../Hospital/HospitalRegistration.jsp" class="cc-btn cc-btn-primary cc-btn-sm">
                        <i class="fa-solid fa-plus"></i> Register New Hospital
                    </a>
                </div>
                <% } else { %>
                <div class="cc-table-container">
                    <table class="cc-table">
                        <thead>
                            <tr>
                                <th>Hospital Identity</th>
                                <th>Category / Type</th>
                                <th>Contact &amp; Email</th>
                                <th>Address</th>
                                <th>Operating Hours</th>
                                <th style="text-align: right;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (HospitalModels hos : data) { %>
                            <tr>
                                <td>
                                    <strong><%=hos.getHosp_name()%></strong><br>
                                    <span style="font-size: 0.78rem; color: var(--color-muted);">ID: <%=hos.getHospital_id()%></span>
                                </td>
                                <td>
                                    <span class="cc-badge cc-badge-plum"><%=hos.getType() != null ? hos.getType() : "General"%></span>
                                </td>
                                <td>
                                    <div style="font-size: 0.88rem;"><i class="fa-solid fa-phone" style="color: var(--color-muted); width: 14px;"></i> <%=hos.getContact()%></div>
                                    <div style="font-size: 0.82rem; color: var(--color-muted);"><i class="fa-solid fa-envelope" style="width: 14px;"></i> <%=hos.getEmail()%></div>
                                </td>
                                <td><%=hos.getAddress() != null ? hos.getAddress() : "N/A"%></td>
                                <td>
                                    <span class="cc-badge cc-badge-info">
                                        <i class="fa-regular fa-clock"></i> <%=hos.getOpen_timing()%> - <%=hos.getClose_timing()%>
                                    </span>
                                </td>
                                <td>
                                    <div class="cc-table-actions" style="justify-content: flex-end;">
                                        <a href="../Hospital/ShowHospital.jsp?H1=<%=hos.getHospital_id()%>&H2=<%=hos.getEmail()%>" class="cc-btn cc-btn-secondary cc-btn-sm" title="View Public Profile">
                                            <i class="fa-solid fa-eye"></i> View
                                        </a>

                                        <form method="post" action="../Hospital/EditHospital.jsp" style="display: inline;">
                                            <input type="hidden" name="H1" value="<%=hos.getHospital_id()%>">
                                            <input type="hidden" name="H2" value="<%=hos.getEmail()%>">
                                            <button type="submit" class="cc-btn cc-btn-outline cc-btn-sm" title="Edit Hospital">
                                                <i class="fa-solid fa-pen"></i> Edit
                                            </button>
                                        </form>

                                        <form method="post" action="../Hospital/DeleteHospital.jsp" style="display: inline;" onsubmit="return confirm('Are you sure you want to delete <%=hos.getHosp_name()%>?');">
                                            <input type="hidden" name="H1" value="<%=hos.getHospital_id()%>">
                                            <input type="hidden" name="H2" value="<%=hos.getEmail()%>">
                                            <button type="submit" class="cc-btn cc-btn-danger cc-btn-sm" title="Delete Hospital">
                                                <i class="fa-solid fa-trash"></i> Delete
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
                <% } %>
            </div>
        </main>
    </div>
</div>

</body>
</html>