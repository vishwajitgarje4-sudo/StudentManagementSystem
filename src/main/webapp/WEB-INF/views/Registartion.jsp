
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Student Registration | StudentHub</title>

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
    background: #f5f7fb;
    font-family: 'Segoe UI', Arial, sans-serif;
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

/* ================= CONTENT ================= */

.content-wrapper {
    padding: 32px 35px 25px;
    max-width: 1500px;
    margin: auto;
}

/* ================= PAGE INTRO ================= */

.page-intro {
    margin-bottom: 25px;
}

.breadcrumb-text {
    font-size: 12px;
    color: #94a3b8;
    margin-bottom: 10px;
}

.breadcrumb-text a {
    text-decoration: none;
    color: #2563eb;
}

.page-intro h4 {
    font-size: 24px;
    font-weight: 750;
    color: #172554;
    margin-bottom: 7px;
}

.page-intro p {
    font-size: 14px;
    color: #8491a5;
    margin: 0;
}

/* ================= PAGE BANNER ================= */

.page-heading {
    position: relative;
    overflow: hidden;
    background: linear-gradient(115deg, #173b83, #2563eb);
    color: #fff;
    padding: 28px 32px;
    border-radius: 16px;
    margin-bottom: 27px;
    box-shadow: 0 10px 28px rgba(37,99,235,0.13);
}

.page-heading::after {
    content: "";
    position: absolute;
    height: 210px;
    width: 210px;
    border: 32px solid rgba(255,255,255,0.07);
    border-radius: 50%;
    right: -35px;
    top: -85px;
}

.page-heading h3 {
    font-size: 24px;
    font-weight: 750;
    margin-bottom: 9px;
}

.page-heading p {
    font-size: 13px;
    color: #dbeafe;
    margin-bottom: 0;
    line-height: 1.7;
}

.banner-icon {
    font-size: 75px;
    opacity: 0.85;
    position: relative;
    z-index: 1;
}

/* ================= FORM CARD ================= */

.form-card {
    background: #fff;
    border: 1px solid #edf0f5;
    border-radius: 15px;
    padding: 30px;
    margin-bottom: 25px;
    box-shadow: 0 4px 18px rgba(15,23,42,0.035);
}

.form-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding-bottom: 23px;
    border-bottom: 1px solid #edf0f5;
    margin-bottom: 27px;
}

.form-header h5 {
    font-size: 18px;
    font-weight: 750;
    color: #172554;
    margin-bottom: 6px;
}

.form-header p {
    font-size: 12px;
    color: #94a3b8;
    margin: 0;
}

.form-header-icon {
    width: 49px;
    height: 49px;
    border-radius: 12px;
    background: #eaf1ff;
    color: #2563eb;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 21px;
}

/* ================= FORM SECTIONS ================= */

.form-section {
    margin-bottom: 28px;
}

.form-section-title {
    display: flex;
    align-items: center;
    gap: 10px;
    font-size: 15px;
    font-weight: 750;
    color: #172554;
    margin-bottom: 22px;
}

.section-icon {
    height: 34px;
    width: 34px;
    background: #eaf1ff;
    color: #2563eb;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 9px;
    font-size: 14px;
}

/* ================= INPUT FIELDS ================= */

.form-label {
    display: block;
    font-size: 13px;
    font-weight: 650;
    color: #334155;
    margin-bottom: 9px;
}

.required {
    color: #dc2626;
    margin-left: 2px;
}

.form-control {
    min-height: 47px;
    padding: 11px 14px;
    border: 1px solid #dfe5ee;
    border-radius: 9px;
    color: #334155;
    font-size: 13px;
    background-color: #fff;
    transition: all 0.2s ease;
}

.form-control::placeholder {
    color: #aab4c2;
    font-size: 12px;
}

.form-control:focus {
    border-color: #2563eb;
    box-shadow: 0 0 0 3px rgba(37,99,235,0.11);
}

.input-group-text {
    min-width: 47px;
    justify-content: center;
    background: #f8fafc;
    border: 1px solid #dfe5ee;
    color: #64748b;
    border-radius: 9px 0 0 9px;
}

.input-group .form-control {
    border-radius: 0 9px 9px 0;
}

textarea.form-control {
    min-height: 115px;
    resize: vertical;
    line-height: 1.7;
}

/* ================= FORM HELP TEXT ================= */

.field-help {
    display: block;
    font-size: 11px;
    color: #94a3b8;
    margin-top: 7px;
}

/* ================= FORM DIVIDER ================= */

.form-divider {
    border-color: #edf0f5;
    margin: 28px 0;
}

/* ================= BUTTONS ================= */

.btn {
    padding: 11px 19px;
    border-radius: 9px;
    font-size: 13px;
    font-weight: 650;
    transition: all 0.2s ease;
}

.btn-primary {
    background: #2563eb;
    border-color: #2563eb;
}

.btn-primary:hover {
    background: #1d4ed8;
    border-color: #1d4ed8;
    transform: translateY(-2px);
    box-shadow: 0 5px 12px rgba(37,99,235,0.18);
}

.btn-outline-secondary,
.btn-outline-danger {
    border-width: 1px;
}

.btn-outline-secondary:hover,
.btn-outline-danger:hover {
    transform: translateY(-2px);
}

.form-actions {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 14px;
}

.action-buttons {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
}

/* ================= INFORMATION ALERT ================= */

.information-box {
    display: flex;
    align-items: flex-start;
    gap: 13px;
    padding: 18px 20px;
    background: #eff6ff;
    border: 1px solid #dbeafe;
    border-radius: 11px;
    color: #475569;
    font-size: 13px;
    line-height: 1.7;
}

.information-box i {
    color: #2563eb;
    font-size: 18px;
    margin-top: 2px;
}

/* ================= FOOTER ================= */

footer {
    text-align: center;
    padding: 28px 0 8px;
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

    .page-heading {
        padding: 24px;
    }

    .form-card {
        padding: 23px;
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
        height: 35px;
        width: 35px;
    }

    .content-wrapper {
        padding: 20px 12px;
    }

    .page-intro h4 {
        font-size: 20px;
    }

    .page-heading {
        padding: 21px 18px;
    }

    .page-heading h3 {
        font-size: 19px;
    }

    .page-heading p {
        font-size: 12px;
    }

    .form-card {
        padding: 18px;
    }

    .form-header h5 {
        font-size: 16px;
    }

    .form-actions {
        align-items: stretch;
        flex-direction: column;
    }

    .form-actions > a {
        width: 100%;
        text-align: center;
    }

    .action-buttons {
        width: 100%;
    }

    .action-buttons .btn {
        flex: 1;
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

    <a href="${pageContext.request.contextPath}/">
        <i class="fa-solid fa-house"></i>
        <span>Dashboard</span>
    </a>

    <a href="${pageContext.request.contextPath}/addStudent"
       class="active">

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

            <h5>Student Registration</h5>

            <small>Add a new student to StudentHub</small>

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


    <!-- SCROLLABLE CONTENT -->

    <div class="content-wrapper">


        <!-- PAGE INTRO -->

        <div class="page-intro">

            <div class="breadcrumb-text">

                <a href="${pageContext.request.contextPath}/">
                    Dashboard
                </a>

                <i class="fa-solid fa-chevron-right mx-2"></i>

                Student Registration

            </div>

            <h4>Register New Student</h4>

            <p>Create a new student record by providing the required information.</p>

        </div>


        <!-- PAGE BANNER -->

        <div class="page-heading">

            <div class="row align-items-center">

                <div class="col-md-8">

                    <h3>
                        <i class="fa-solid fa-user-plus me-2"></i>
                        Welcome to Student Registration
                    </h3>

                    <p>
                        Add student details securely and maintain an organized
                        student database through the StudentHub management system.
                    </p>

                </div>

                <div class="col-md-4 text-center d-none d-md-block">

                    <i class="fa-solid fa-address-card banner-icon"></i>

                </div>

            </div>

        </div>


        <!-- REGISTRATION FORM -->

        <div class="form-card">


            <!-- FORM HEADER -->

            <div class="form-header">

                <div>

                    <h5>Student Information</h5>

                    <p>
                        Please provide accurate information in all required fields.
                    </p>

                </div>

                <div class="form-header-icon">

                    <i class="fa-solid fa-id-card"></i>

                </div>

            </div>


            <!-- FORM START -->

            <form action="${pageContext.request.contextPath}/saveStudent"
                  method="post">


                <!-- PERSONAL DETAILS -->

                <div class="form-section">

                    <div class="form-section-title">

                        <div class="section-icon">
                            <i class="fa-solid fa-user"></i>
                        </div>

                        Personal Details

                    </div>


                    <div class="row g-4">


                        <!-- NAME -->

                        <div class="col-md-6">

                            <label for="name" class="form-label">

                                Full Name
                                <span class="required">*</span>

                            </label>

                            <div class="input-group">

                                <span class="input-group-text">
                                    <i class="fa-solid fa-user"></i>
                                </span>

                                <input type="text"
                                       class="form-control"
                                       id="name"
                                       name="name"
                                       placeholder="Enter student's full name"
                                       required
                                       maxlength="100">

                            </div>

                            <small class="field-help">
                                Enter the student's full legal name.
                            </small>

                        </div>


                        <!-- EMAIL -->

                        <div class="col-md-6">

                            <label for="email" class="form-label">

                                Email Address
                                <span class="required">*</span>

                            </label>

                            <div class="input-group">

                                <span class="input-group-text">
                                    <i class="fa-solid fa-envelope"></i>
                                </span>

                                <input type="email"
                                       class="form-control"
                                       id="email"
                                       name="email"
                                       placeholder="example@gmail.com"
                                       required
                                       maxlength="150">

                            </div>

                            <small class="field-help">
                                Enter a valid email address.
                            </small>

                        </div>


                        <!-- NUMBER -->

                        <div class="col-md-6">

                            <label for="number" class="form-label">

                                Contact Number
                                <span class="required">*</span>

                            </label>

                            <div class="input-group">

                                <span class="input-group-text">
                                    <i class="fa-solid fa-phone"></i>
                                </span>

                                <input type="tel"
                                       class="form-control"
                                       id="number"
                                       name="number"
                                       placeholder="Enter 10 digit mobile number"
                                       pattern="[0-9]{10}"
                                       maxlength="10"
                                       minlength="10"
                                       required>

                            </div>

                            <small class="field-help">
                                Enter a 10-digit mobile number.
                            </small>

                        </div>


                        <!-- DOB -->

                        <div class="col-md-6">

                            <label for="dob" class="form-label">

                                Date of Birth
                                <span class="required">*</span>

                            </label>

                            <div class="input-group">

                                <span class="input-group-text">
                                    <i class="fa-solid fa-calendar-days"></i>
                                </span>

                                <input type="date"
                                       class="form-control"
                                       id="dob"
                                       name="dob"
                                       required>

                            </div>

                            <small class="field-help">
                                Select the student's date of birth.
                            </small>

                        </div>


                    </div>

                </div>


                <hr class="form-divider">


                <!-- CONTACT DETAILS -->

                <div class="form-section">

                    <div class="form-section-title">

                        <div class="section-icon">
                            <i class="fa-solid fa-location-dot"></i>
                        </div>

                        Contact Information

                    </div>


                    <div class="row g-4">


                        <!-- ADDRESS -->

                        <div class="col-12">

                            <label for="address" class="form-label">

                                Residential Address
                                <span class="required">*</span>

                            </label>

                            <div class="input-group">

                                <span class="input-group-text align-items-start pt-3">

                                    <i class="fa-solid fa-location-dot"></i>

                                </span>

                                <textarea class="form-control"
                                          id="address"
                                          name="address"
                                          rows="4"
                                          placeholder="Enter complete residential address"
                                          maxlength="500"
                                          required></textarea>

                            </div>

                            <small class="field-help">
                                Provide the complete residential address.
                            </small>

                        </div>


                    </div>

                </div>


                <hr class="form-divider">


                <!-- FORM ACTIONS -->

                <div class="form-actions">


                    <!-- BACK -->

                    <a href="${pageContext.request.contextPath}/"
                       class="btn btn-outline-secondary">

                        <i class="fa-solid fa-arrow-left me-2"></i>
                        Back to Dashboard

                    </a>


                    <!-- RESET AND SUBMIT -->

                    <div class="action-buttons">

                        <button type="reset"
                                class="btn btn-outline-danger">

                            <i class="fa-solid fa-rotate-left me-2"></i>
                            Reset

                        </button>


                        <button type="submit"
                                class="btn btn-primary">

                            <i class="fa-solid fa-floppy-disk me-2"></i>
                            Register Student

                        </button>

                    </div>

                </div>


            </form>

        </div>


        <!-- INFORMATION -->

        <div class="information-box">

            <i class="fa-solid fa-circle-info"></i>

            <div>

                <strong>Important Information</strong>

                <div>
                    Please verify all student information before submitting
                    the registration form. Ensure that the email address,
                    contact number and residential address are correct.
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
