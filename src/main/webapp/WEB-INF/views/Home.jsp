
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>StudentHub | Admin Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.3.1/css/all.min.css">

<style>

/* ================= GLOBAL ================= */

* {
    box-sizing: border-box;
}

html, body {
    height: 100%;
    margin: 0;
    overflow: hidden;
}

body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #f5f7fb;
    color: #1e293b;
}

/* ================= SIDEBAR ================= */

.sidebar {
    position: fixed;
    top: 0;
    left: 0;
    bottom: 0;
    width: 260px;
    background: #101d35;
    color: #fff;
    padding: 26px 18px;
    overflow-y: auto;
    z-index: 1000;
    border-right: 1px solid rgba(255,255,255,0.06);
}

.brand {
    display: flex;
    align-items: center;
    gap: 12px;
    font-size: 23px;
    font-weight: 750;
    padding: 8px 10px;
    margin-bottom: 42px;
    letter-spacing: -0.5px;
}

.brand-icon {
    width: 42px;
    height: 42px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #2563eb;
    border-radius: 12px;
    font-size: 21px;
}

.menu-label {
    color: #71809a;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 1.2px;
    padding: 0 13px;
    margin-bottom: 13px;
    display: block;
}

.sidebar a {
    display: flex;
    align-items: center;
    gap: 13px;
    padding: 13px 15px;
    color: #a9b6cc;
    text-decoration: none;
    border-radius: 10px;
    margin-bottom: 7px;
    font-size: 14px;
    font-weight: 500;
    transition: all 0.25s ease;
}

.sidebar a i {
    width: 20px;
    text-align: center;
    font-size: 16px;
}

.sidebar a:hover,
.sidebar a.active {
    color: #fff;
    background: #2563eb;
}

.sidebar a:hover {
    transform: translateX(3px);
}

.sidebar-divider {
    border-color: #34435b;
    margin: 28px 0;
    opacity: 0.8;
}

/* ================= MAIN CONTENT ================= */

.main-content {
    margin-left: 260px;
    height: 100vh;
    overflow-y: auto;
    overflow-x: hidden;
}

/* ================= TOPBAR ================= */

.topbar {
    position: sticky;
    top: 0;
    z-index: 900;
    background: #fff;
    min-height: 82px;
    padding: 15px 35px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    border-bottom: 1px solid #e9edf4;
}

.topbar h5 {
    font-weight: 750;
    font-size: 19px;
    margin-bottom: 3px;
    color: #172554;
}

.topbar small {
    color: #94a3b8;
    font-size: 12px;
}

.admin-profile {
    display: flex;
    align-items: center;
    gap: 12px;
}

.admin-avatar {
    height: 42px;
    width: 42px;
    border-radius: 50%;
    background: #e0eaff;
    color: #2563eb;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 17px;
}

.admin-details strong {
    display: block;
    font-size: 13px;
    color: #334155;
}

.admin-details small {
    font-size: 11px;
}

.status-dot {
    display: inline-block;
    height: 8px;
    width: 8px;
    background: #16a34a;
    border-radius: 50%;
    margin-right: 5px;
}

/* ================= CONTENT WRAPPER ================= */

.content-wrapper {
    padding: 32px 35px 25px;
    max-width: 1600px;
    margin: auto;
}

/* ================= PAGE INTRO ================= */

.page-intro {
    margin-bottom: 27px;
}

.page-intro h4 {
    font-weight: 750;
    color: #172554;
    font-size: 24px;
    margin-bottom: 7px;
}

.page-intro p {
    font-size: 14px;
    color: #8491a5;
    margin: 0;
}

/* ================= WELCOME BANNER ================= */

.welcome-section {
    position: relative;
    overflow: hidden;
    background: linear-gradient(115deg, #173b83, #2563eb);
    color: #fff;
    padding: 35px 38px;
    border-radius: 17px;
    margin-bottom: 35px;
    box-shadow: 0 10px 28px rgba(37,99,235,0.15);
}

.welcome-section::after {
    content: "";
    position: absolute;
    width: 270px;
    height: 270px;
    border: 40px solid rgba(255,255,255,0.07);
    border-radius: 50%;
    right: -65px;
    top: -105px;
}

.welcome-section h2 {
    font-size: 27px;
    font-weight: 750;
    margin-bottom: 12px;
}

.welcome-section p {
    font-size: 14px;
    color: #dbeafe;
    line-height: 1.8;
    max-width: 580px;
}

.welcome-section .btn {
    border-radius: 8px;
    padding: 11px 19px;
    font-size: 13px;
    margin-top: 7px;
}

.welcome-icon {
    font-size: 100px;
    opacity: 0.85;
    position: relative;
    z-index: 1;
}

/* ================= SECTION HEADING ================= */

.section-heading {
    font-size: 17px;
    font-weight: 750;
    color: #172554;
    margin-bottom: 19px;
}

.section-subtitle {
    font-size: 12px;
    color: #94a3b8;
    font-weight: 400;
}

/* ================= STATISTICS ================= */

.stat-card {
    background: #fff;
    border: 1px solid #edf0f5;
    border-radius: 13px;
    padding: 22px;
    height: 100%;
    transition: 0.25s;
}

.stat-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 9px 24px rgba(15,23,42,0.06);
}

.stat-label {
    font-size: 12px;
    color: #94a3b8;
    font-weight: 600;
}

.stat-value {
    font-size: 29px;
    font-weight: 750;
    color: #172554;
    margin-top: 9px;
    margin-bottom: 0;
}

.stat-icon {
    height: 49px;
    width: 49px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 12px;
    font-size: 19px;
}

.stat-note {
    font-size: 11px;
    color: #94a3b8;
    margin-top: 10px;
}

/* ================= ACTION CARDS ================= */

.action-card {
    background: #fff;
    border: 1px solid #edf0f5;
    border-radius: 14px;
    padding: 25px;
    height: 100%;
    transition: all 0.25s ease;
}

.action-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 30px rgba(15,23,42,0.07);
}

.action-icon {
    width: 52px;
    height: 52px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 13px;
    font-size: 21px;
    margin-bottom: 20px;
}

.action-card h5 {
    font-size: 16px;
    font-weight: 750;
    color: #172554;
    margin-bottom: 10px;
}

.action-card p {
    font-size: 13px;
    color: #8491a5;
    line-height: 1.8;
    min-height: 70px;
    margin-bottom: 18px;
}

.action-card .btn {
    padding: 10px 13px;
    border-radius: 8px;
    font-size: 13px;
    font-weight: 600;
}

/* ================= INFORMATION CARDS ================= */

.info-card {
    background: #fff;
    border: 1px solid #edf0f5;
    border-radius: 14px;
    padding: 26px;
    height: 100%;
}

.info-card .section-heading {
    margin-bottom: 23px;
}

.info-list li {
    display: flex;
    align-items: flex-start;
    gap: 12px;
    margin-bottom: 18px;
    color: #64748b;
    font-size: 13px;
    line-height: 1.6;
}

.info-list li:last-child {
    margin-bottom: 0;
}

.info-list i {
    margin-top: 3px;
    font-size: 15px;
}

.quick-info-item {
    display: flex;
    align-items: center;
    gap: 15px;
    padding: 13px 0;
}

.quick-info-icon {
    width: 43px;
    height: 43px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 11px;
    font-size: 17px;
    flex-shrink: 0;
}

.quick-info-item strong {
    font-size: 13px;
    color: #334155;
}

.quick-info-item small {
    display: block;
    font-size: 12px;
    color: #94a3b8;
    margin-top: 4px;
}

.info-divider {
    border-color: #edf0f5;
    margin: 5px 0;
}

/* ================= FOOTER ================= */

footer {
    text-align: center;
    padding: 30px 0 8px;
    color: #a0aabc;
    font-size: 12px;
    line-height: 1.8;
}

/* ================= SCROLLBAR ================= */

.main-content::-webkit-scrollbar,
.sidebar::-webkit-scrollbar {
    width: 5px;
}

.main-content::-webkit-scrollbar-thumb {
    background: #cbd5e1;
    border-radius: 10px;
}

.sidebar::-webkit-scrollbar-thumb {
    background: #34435b;
    border-radius: 10px;
}

/* ================= RESPONSIVE ================= */

@media(max-width: 991px) {

    .sidebar {
        width: 220px;
    }

    .main-content {
        margin-left: 220px;
    }

    .content-wrapper {
        padding: 25px 22px;
    }

    .topbar {
        padding: 15px 22px;
    }
}

@media(max-width: 767px) {

    .sidebar {
        width: 180px;
        padding: 20px 10px;
    }

    .main-content {
        margin-left: 180px;
    }

    .brand {
        font-size: 18px;
        margin-bottom: 30px;
    }

    .brand-icon {
        width: 35px;
        height: 35px;
    }

    .sidebar a {
        padding: 12px 9px;
        font-size: 12px;
        gap: 9px;
    }

    .content-wrapper {
        padding: 22px 16px;
    }

    .welcome-section {
        padding: 25px;
    }

    .welcome-section h2 {
        font-size: 21px;
    }

    .topbar {
        padding: 13px 16px;
    }
}

@media(max-width: 575px) {

    .sidebar {
        width: 68px;
        padding: 20px 9px;
    }

    .main-content {
        margin-left: 68px;
    }

    .brand {
        justify-content: center;
        padding: 0;
        margin-bottom: 35px;
    }

    .brand-name,
    .menu-label,
    .sidebar a span {
        display: none;
    }

    .sidebar a {
        justify-content: center;
        padding: 14px 5px;
    }

    .sidebar a i {
        width: auto;
        font-size: 17px;
    }

    .sidebar-divider {
        margin: 20px 0;
    }

    .topbar {
        min-height: 70px;
        padding: 12px;
    }

    .topbar h5 {
        font-size: 15px;
    }

    .topbar small {
        font-size: 10px;
    }

    .admin-details {
        display: none;
    }

    .admin-avatar {
        width: 35px;
        height: 35px;
    }

    .content-wrapper {
        padding: 20px 12px;
    }

    .page-intro h4 {
        font-size: 20px;
    }

    .welcome-section {
        padding: 23px 18px;
    }

    .welcome-section h2 {
        font-size: 19px;
    }

    .welcome-section p {
        font-size: 12px;
    }

    .stat-card {
        padding: 16px;
    }

    .stat-value {
        font-size: 24px;
    }

    .action-card,
    .info-card {
        padding: 19px;
    }

    .action-card p {
        min-height: auto;
    }
}

</style>
</head>

<body>

<!-- ================= SIDEBAR ================= -->

<div class="sidebar">

    <div class="brand">
        <div class="brand-icon">
            <i class="fa-solid fa-graduation-cap"></i>
        </div>
        <span class="brand-name">StudentHub</span>
    </div>

    <small class="menu-label">MAIN MENU</small>

    <a href="${pageContext.request.contextPath}/" class="active">
        <i class="fa-solid fa-house"></i>
        <span>Dashboard</span>
    </a>

    <a href="${pageContext.request.contextPath}/addStudent">
        <i class="fa-solid fa-user-plus"></i>
        <span>Add Student</span>
    </a>

    <a href="${pageContext.request.contextPath}/viewStudents">
        <i class="fa-solid fa-users"></i>
        <span>All Students</span>
    </a>

    <a href="${pageContext.request.contextPath}/searchStudent">
        <i class="fa-solid fa-magnifying-glass"></i>
        <span>Search Student</span>
    </a>

    <hr class="sidebar-divider">

    <small class="menu-label">INFORMATION</small>

    <a href="${pageContext.request.contextPath}/about">
        <i class="fa-solid fa-circle-info"></i>
        <span>About System</span>
    </a>

    <a href="${pageContext.request.contextPath}/help">
        <i class="fa-solid fa-circle-question"></i>
        <span>Help & Support</span>
    </a>

</div>


<!-- ================= MAIN CONTENT ================= -->

<div class="main-content">

    <!-- TOPBAR -->

    <div class="topbar">

        <div>
            <h5>Dashboard</h5>
            <small>Student Management Portal</small>
        </div>

        <div class="admin-profile">

            <div class="admin-details">
                <strong>Administrator</strong>
                <small>
                    <span class="status-dot"></span>
                    System Online
                </small>
            </div>

            <div class="admin-avatar">
                <i class="fa-solid fa-user-shield"></i>
            </div>

        </div>

    </div>


    <!-- CONTENT -->

    <div class="content-wrapper">

        <!-- PAGE INTRO -->

        <div class="page-intro">
            <h4>Dashboard Overview</h4>
            <p>Welcome back! Here's what's happening with your student management system.</p>
        </div>


        <!-- WELCOME BANNER -->

        <div class="welcome-section">

            <div class="row align-items-center">

                <div class="col-md-8">

                    <h2>Welcome to StudentHub! 👋</h2>

                    <p>
                        Manage student information, registration records
                        and academic details from one centralized platform.
                        Keep everything organized and accessible.
                    </p>

                    <a href="${pageContext.request.contextPath}/addStudent"
                       class="btn btn-light fw-semibold">

                        <i class="fa-solid fa-plus me-2"></i>
                        Register New Student

                    </a>

                </div>

                <div class="col-md-4 text-center d-none d-md-block">

                    <i class="fa-solid fa-user-graduate welcome-icon"></i>

                </div>

            </div>

        </div>


        <!-- STATISTICS -->

        <div class="d-flex justify-content-between align-items-center mb-3">

            <h5 class="section-heading mb-0">System Overview</h5>

            <span class="section-subtitle">Live dashboard statistics</span>

        </div>


        <div class="row g-3 mb-5">

            <!-- TOTAL STUDENTS -->

            <div class="col-sm-6 col-xl-3">

                <div class="stat-card">

                    <div class="d-flex justify-content-between align-items-center">

                        <div>

                            <div class="stat-label">Total Students</div>

                            <h3 class="stat-value">
                                ${totalStudents != null ? totalStudents : 0}
                            </h3>

                        </div>

                        <div class="stat-icon bg-primary-subtle text-primary">
                            <i class="fa-solid fa-users"></i>
                        </div>

                    </div>

                    <div class="stat-note">
                        <i class="fa-solid fa-database me-1"></i>
                        Registered student records
                    </div>

                </div>

            </div>


            <!-- TODAY REGISTRATIONS -->

            <div class="col-sm-6 col-xl-3">

                <div class="stat-card">

                    <div class="d-flex justify-content-between align-items-center">

                        <div>

                            <div class="stat-label">Today's Registrations</div>

                            <h3 class="stat-value">
                                ${todayRegistrations != null ? todayRegistrations : 0}
                            </h3>

                        </div>

                        <div class="stat-icon bg-success-subtle text-success">
                            <i class="fa-solid fa-user-check"></i>
                        </div>

                    </div>

                    <div class="stat-note">
                        <i class="fa-solid fa-calendar-day me-1"></i>
                        Registrations today
                    </div>

                </div>

            </div>


            <!-- COURSES -->

            <div class="col-sm-6 col-xl-3">

                <div class="stat-card">

                    <div class="d-flex justify-content-between align-items-center">

                        <div>

                            <div class="stat-label">Total Courses</div>

                            <h3 class="stat-value">
                                ${totalCourses != null ? totalCourses : 0}
                            </h3>

                        </div>

                        <div class="stat-icon bg-warning-subtle text-warning">
                            <i class="fa-solid fa-book-open"></i>
                        </div>

                    </div>

                    <div class="stat-note">
                        <i class="fa-solid fa-graduation-cap me-1"></i>
                        Available courses
                    </div>

                </div>

            </div>


            <!-- SYSTEM STATUS -->

            <div class="col-sm-6 col-xl-3">

                <div class="stat-card">

                    <div class="d-flex justify-content-between align-items-center">

                        <div>

                            <div class="stat-label">System Status</div>

                            <h5 class="fw-bold mt-3 mb-0 text-success">
                                Active
                            </h5>

                        </div>

                        <div class="stat-icon bg-info-subtle text-info">
                            <i class="fa-solid fa-server"></i>
                        </div>

                    </div>

                    <div class="stat-note">
                        <i class="fa-solid fa-circle-check me-1"></i>
                        Application running
                    </div>

                </div>

            </div>

        </div>


        <!-- STUDENT MANAGEMENT -->

        <h5 class="section-heading">Student Management</h5>

        <div class="row g-4 mb-5">


            <!-- ADD STUDENT -->

            <div class="col-md-6 col-xl-4">

                <div class="action-card">

                    <div class="action-icon bg-primary-subtle text-primary">
                        <i class="fa-solid fa-user-plus"></i>
                    </div>

                    <h5>Register New Student</h5>

                    <p>
                        Add a new student by entering personal,
                        academic and contact information.
                    </p>

                    <a href="${pageContext.request.contextPath}/addStudent"
                       class="btn btn-primary w-100">

                        Add Student
                        <i class="fa-solid fa-arrow-right ms-2"></i>

                    </a>

                </div>

            </div>


            <!-- VIEW STUDENTS -->

            <div class="col-md-6 col-xl-4">

                <div class="action-card">

                    <div class="action-icon bg-success-subtle text-success">
                        <i class="fa-solid fa-address-book"></i>
                    </div>

                    <h5>View All Students</h5>

                    <p>
                        Access the complete student directory.
                        View, update or delete existing student records.
                    </p>

                    <a href="${pageContext.request.contextPath}/viewStudents"
                       class="btn btn-success w-100">

                        View Records
                        <i class="fa-solid fa-arrow-right ms-2"></i>

                    </a>

                </div>

            </div>


            <!-- SEARCH STUDENTS -->

            <div class="col-md-6 col-xl-4">

                <div class="action-card">

                    <div class="action-icon bg-warning-subtle text-warning">
                        <i class="fa-solid fa-magnifying-glass"></i>
                    </div>

                    <h5>Search Student</h5>

                    <p>
                        Quickly locate a student using their ID,
                        name, email address or contact number.
                    </p>

                    <a href="${pageContext.request.contextPath}/searchStudent"
                       class="btn btn-warning w-100">

                        Search Now
                        <i class="fa-solid fa-arrow-right ms-2"></i>

                    </a>

                </div>

            </div>

        </div>


        <!-- ADDITIONAL INFORMATION -->

        <div class="row g-4">

            <!-- GUIDELINES -->

            <div class="col-lg-7">

                <div class="info-card">

                    <h5 class="section-heading">

                        <i class="fa-solid fa-clipboard-list text-primary me-2"></i>
                        Student Management Guidelines

                    </h5>

                    <ul class="info-list list-unstyled">

                        <li>
                            <i class="fa-solid fa-circle-check text-success"></i>
                            Enter accurate student personal information.
                        </li>

                        <li>
                            <i class="fa-solid fa-circle-check text-success"></i>
                            Ensure email addresses and contact numbers are valid.
                        </li>

                        <li>
                            <i class="fa-solid fa-circle-check text-success"></i>
                            Verify academic details before registration.
                        </li>

                        <li>
                            <i class="fa-solid fa-circle-check text-success"></i>
                            Use the search facility to locate existing records.
                        </li>

                        <li>
                            <i class="fa-solid fa-circle-check text-success"></i>
                            Keep student records updated and accurate.
                        </li>

                    </ul>

                </div>

            </div>


            <!-- QUICK INFORMATION -->

            <div class="col-lg-5">

                <div class="info-card">

                    <h5 class="section-heading">

                        <i class="fa-solid fa-bolt text-warning me-2"></i>
                        Quick Information

                    </h5>


                    <div class="quick-info-item">

                        <div class="quick-info-icon bg-primary-subtle text-primary">
                            <i class="fa-solid fa-database"></i>
                        </div>

                        <div>
                            <strong>Database Management</strong>
                            <small>Centralized student records</small>
                        </div>

                    </div>


                    <hr class="info-divider">


                    <div class="quick-info-item">

                        <div class="quick-info-icon bg-success-subtle text-success">
                            <i class="fa-solid fa-shield-halved"></i>
                        </div>

                        <div>
                            <strong>Data Management</strong>
                            <small>Organized student information</small>
                        </div>

                    </div>


                    <hr class="info-divider">


                    <div class="quick-info-item">

                        <div class="quick-info-icon bg-warning-subtle text-warning">
                            <i class="fa-solid fa-clock"></i>
                        </div>

                        <div>
                            <strong>Easy Access</strong>
                            <small>Manage records from one dashboard</small>
                        </div>

                    </div>

                </div>

            </div>

        </div>


        <!-- FOOTER -->

        <footer>

            © 2026 StudentHub | Student Management System

            <br>

            Designed for efficient student record management.

        </footer>

    </div>

</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>
