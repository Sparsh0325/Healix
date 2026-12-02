<%@page import="vgt.models.LoginModels"%>
<%@page import="vgt.models.DoctorModels"%>
<%@page import="vgt.models.HospitalModels"%>
<%
String email = request.getParameter("email");
String password = request.getParameter("password");
if (email == null || password == null) {
    response.sendRedirect("Login.jsp");
    return;
}

LoginModels login = new LoginModels(email, password);
if (!login.checkLogin()) {
    response.sendRedirect("LoginError.jsp");
    return;
}

String userType = login.getUsertype();
session = request.getSession();
session.setAttribute("email", email);
session.setAttribute("usertype", userType);

if ("admin".equalsIgnoreCase(userType)) {
    response.sendRedirect("Admin/AdminHome.jsp");
} else if ("doctor".equalsIgnoreCase(userType)) {
    DoctorModels doctor = DoctorModels.getDoctorByEmail(email);
    if (doctor == null) {
        response.sendRedirect("LoginError.jsp");
        return;
    }
    session.setAttribute("doctor_id", doctor.getDoctor_id());
    response.sendRedirect("Doctor/DoctorHome.jsp");
} else if ("hospital".equalsIgnoreCase(userType)) {
    HospitalModels hospital = HospitalModels.getHospitalByEmail(email);
    if (hospital == null) {
        response.sendRedirect("LoginError.jsp");
        return;
    }
    session.setAttribute("hospital_id", hospital.getHospital_id());
    response.sendRedirect("Hospital/HospitalHome.jsp");
} else {
    response.sendRedirect("LoginError.jsp");
}
%>
