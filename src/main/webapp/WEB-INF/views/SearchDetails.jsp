
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Search Student | StudentHub</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.3.1/css/all.min.css" rel="stylesheet">

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f5f7fc;
            color: #1e293b;
            overflow: hidden;
        }

        .app-wrapper {
            display: flex;
            height: 100vh;
        }

        /* SIDEBAR */

        .sidebar {
            width: 255px;
            min-width: 255px;
            height: 100vh;
            background: #172554;
            color: white;
            display: flex;
            flex-direction: column;
            padding: 24px 16px;
            overflow-y: auto;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 0 10px 30px;
            color: white;
            text-decoration: none;
        }

        .brand-icon {
            width: 42px;
            height: 42px;
            background: #2563eb;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .brand-name {
            font-size: 21px;
            font-weight: 700;
        }

        .menu-label {
            color: #94a3b8;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.2px;
            padding: 10px 12px;
            margin-bottom: 8px;
        }

        .sidebar-menu {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .sidebar-menu li {
            margin-bottom: 7px;
        }

        .sidebar-menu a {
            display: flex;
            align-items: center;
            gap: 13px;
            padding: 12px 14px;
            color: #cbd5e1;
            text-decoration: none;
            border-radius: 9px;
            font-size: 14px;
            transition: .2s;
        }

        .sidebar-menu a:hover {
            background: #263b70;
            color: white;
        }

        .sidebar-menu a.active {
            background: #2563eb;
            color: white;
        }

        .sidebar-menu a i {
            width: 20px;
            text-align: center;
        }

        .sidebar-bottom {
            margin-top: auto;
            padding: 20px 10px 0;
            border-top: 1px solid rgba(255,255,255,.12);
        }

        .sidebar-bottom p {
            color: #94a3b8;
            font-size: 12px;
            margin: 0;
        }

        /* MAIN AREA */

        .main-area {
            flex: 1;
            min-width: 0;
            height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* TOPBAR */

        .topbar {
            height: 75px;
            min-height: 75px;
            background: white;
            border-bottom: 1px solid #e8edf5;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 32px;
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .topbar-title {
            font-size: 20px;
            font-weight: 700;
            color: #172554;
            margin: 0;
        }

        .topbar-subtitle {
            font-size: 12px;
            color: #94a3b8;
            margin-top: 3px;
        }

        .profile-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .profile-avatar {
            width: 39px;
            height: 39px;
            background: #dbeafe;
            color: #2563eb;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
        }

        .profile-text {
            font-size: 13px;
            font-weight: 600;
        }

        .profile-role {
            font-size: 11px;
            color: #94a3b8;
        }

        /* CONTENT */

        .content-area {
            flex: 1;
            overflow-y: auto;
            padding: 30px 32px;
        }

        .page-banner {
            background: linear-gradient(120deg, #1e40af, #2563eb);
            color: white;
            border-radius: 15px;
            padding: 25px 28px;
            margin-bottom: 25px;
            box-shadow: 0 8px 22px rgba(37,99,235,.13);
        }

        .page-banner h2 {
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 7px;
        }

        .page-banner p {
            font-size: 13px;
            color: #dbeafe;
            margin: 0;
        }

        /* SEARCH CARD */

        .search-card {
            background: white;
            border: 1px solid #e8edf5;
            border-radius: 13px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: 0 3px 12px rgba(15,23,42,.025);
        }

        .section-heading {
            font-size: 16px;
            font-weight: 700;
            color: #172554;
            margin-bottom: 7px;
        }

        .section-description {
            font-size: 12px;
            color: #94a3b8;
            margin-bottom: 22px;
        }

        .form-label {
            font-size: 13px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 8px;
        }

        .form-control {
            min-height: 46px;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            font-size: 13px;
            padding: 11px 13px;
        }

        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37,99,235,.08);
        }

        .btn-search {
            min-height: 46px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 10px 22px;
            font-size: 13px;
            font-weight: 600;
            transition: .2s;
        }

        .btn-search:hover {
            background: #1d4ed8;
            color: white;
            transform: translateY(-1px);
        }

        .btn-reset {
            min-height: 46px;
            border: 1px solid #e2e8f0;
            background: white;
            color: #475569;
            border-radius: 8px;
            padding: 10px 18px;
            font-size: 13px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .btn-reset:hover {
            background: #f8fafc;
            color: #1e293b;
        }

        /* STUDENT DETAILS */

        .details-card {
            background: white;
            border: 1px solid #e8edf5;
            border-radius: 13px;
            overflow: hidden;
            box-shadow: 0 3px 12px rgba(15,23,42,.025);
            margin-bottom: 25px;
        }

        .details-header {
            padding: 20px 24px;
            background: #fff;
            border-bottom: 1px solid #edf0f5;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
        }

        .details-header h5 {
            font-size: 16px;
            font-weight: 700;
            color: #172554;
            margin: 0;
        }

        .status-badge {
            background: #dcfce7;
            color: #15803d;
            padding: 7px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
        }

        .student-profile {
            display: flex;
            align-items: center;
            gap: 18px;
            padding: 25px;
            background: #f8fbff;
            border-bottom: 1px solid #edf0f5;
        }

        .student-avatar {
            width: 65px;
            height: 65px;
            min-width: 65px;
            border-radius: 50%;
            background: #dbeafe;
            color: #1d4ed8;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 25px;
            font-weight: 700;
        }

        .student-profile h4 {
            font-size: 19px;
            font-weight: 700;
            color: #172554;
            margin-bottom: 5px;
        }

        .student-profile p {
            font-size: 12px;
            color: #64748b;
            margin: 0;
        }

        .details-body {
            padding: 25px;
        }

        .detail-item {
            padding: 14px 15px;
            border: 1px solid #edf0f5;
            border-radius: 9px;
            height: 100%;
            background: #fff;
        }

        .detail-label {
            display: block;
            font-size: 11px;
            font-weight: 700;
            color: #94a3b8;
            text-transform: uppercase;
            letter-spacing: .5px;
            margin-bottom: 8px;
        }

        .detail-value {
            font-size: 13px;
            font-weight: 600;
            color: #334155;
            overflow-wrap: anywhere;
        }

        .details-actions {
            padding: 18px 25px;
            border-top: 1px solid #edf0f5;
            display: flex;
            justify-content: flex-end;
            gap: 10px;
        }

        .btn-edit {
            background: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            padding: 10px 17px;
            font-size: 12px;
            font-weight: 600;
        }

        .btn-edit:hover {
            background: #1d4ed8;
            color: white;
        }

        /* EMPTY STATE */

        .empty-card {
            background: white;
            border: 1px solid #e8edf5;
            border-radius: 13px;
            text-align: center;
            padding: 40px 20px;
            margin-bottom: 25px;
        }

        .empty-icon {
            width: 65px;
            height: 65px;
            background: #eff6ff;
            color: #2563eb;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            font-size: 25px;
            margin: 0 auto 16px;
        }

        .empty-card h5 {
            font-size: 16px;
            font-weight: 700;
            color: #172554;
            margin-bottom: 7px;
        }

        .empty-card p {
            font-size: 12px;
            color: #94a3b8;
            margin: 0;
        }

        .page-footer {
            text-align: center;
            padding: 22px 10px 5px;
            color: #94a3b8;
            font-size: 11px;
        }

        @media(max-width: 1000px) {
            .sidebar {
                width: 220px;
                min-width: 220px;
            }

            .content-area {
                padding: 22px;
            }
        }

        @media(max-width: 768px) {
            .sidebar {
                width: 70px;
                min-width: 70px;
                padding: 20px 8px;
            }

            .brand {
                justify-content: center;
                padding: 0 0 25px;
            }

            .brand-name,
            .menu-label,
            .sidebar-menu a span,
            .sidebar-bottom {
                display: none;
            }

            .sidebar-menu a {
                justify-content: center;
                padding: 13px 5px;
            }

            .main-area {
                height: 100vh;
            }

            .topbar {
                padding: 0 15px;
            }

            .content-area {
                padding: 18px 14px;
            }

            .search-card {
                padding: 19px;
            }

            .student-profile {
                padding: 18px;
            }

            .details-body {
                padding: 18px;
            }
        }

        @media(max-width: 480px) {
            .profile-text,
            .profile-role {
                display: none;
            }

            .topbar-title {
                font-size: 16px;
            }

            .details-header {
                align-items: flex-start;
                flex-direction: column;
            }
        }

    </style>

</head>

<body>

<div class="app-wrapper">

    <!-- SIDEBAR -->

    <aside class="sidebar">

        <a href="${pageContext.request.contextPath}/" class="brand">

            <div class="brand-icon">
                <i class="fa-solid fa-graduation-cap"></i>
            </div>

            <span class="brand-name">StudentHub</span>

        </a>

        <div class="menu-label">MAIN MENU</div>

        <ul class="sidebar-menu">

            <li>
                <a href="${pageContext.request.contextPath}/">
                    <i class="fa-solid fa-house"></i>
                    <span>Dashboard</span>
                </a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/addStudent">
                    <i class="fa-solid fa-user-plus"></i>
                    <span>Add Student</span>
                </a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/viewStudents">
                    <i class="fa-solid fa-users"></i>
                    <span>All Students</span>
                </a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/searchStudent" class="active">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    <span>Search Student</span>
                </a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/about">
                    <i class="fa-solid fa-circle-info"></i>
                    <span>About</span>
                </a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/help">
                    <i class="fa-solid fa-circle-question"></i>
                    <span>Help</span>
                </a>
            </li>

        </ul>

        <div class="sidebar-bottom">
            <p>StudentHub Management System</p>
            <p class="mt-1">Version 1.0.0</p>
        </div>

    </aside>


    <!-- MAIN AREA -->

    <main class="main-area">

        <!-- TOPBAR -->

        <header class="topbar">

            <div>
                <h1 class="topbar-title">Search Student</h1>
                <div class="topbar-subtitle">Find and view student information</div>
            </div>

            <div class="profile-info">

                <div class="profile-avatar">
                    <i class="fa-solid fa-user"></i>
                </div>

                <div>
                    <div class="profile-text">Administrator</div>
                    <div class="profile-role">Management Panel</div>
                </div>

            </div>

        </header>


        <!-- CONTENT -->

        <section class="content-area">

            <!-- BANNER -->

            <div class="page-banner">

                <h2>
                    <i class="fa-solid fa-magnifying-glass me-2"></i>
                    Find Student Details
                </h2>

                <p>
                    Search for a registered student using their unique student ID.
                </p>

            </div>


            <!-- SEARCH FORM -->

            <div class="search-card">

                <h5 class="section-heading">
                    <i class="fa-solid fa-filter text-primary me-2"></i>
                    Student Search
                </h5>

                <p class="section-description">
                    Enter the student ID to retrieve the complete student record.
                </p>

                <form action="${pageContext.request.contextPath}/searchStudent"
                      method="get">

                    <div class="row align-items-end g-3">

                        <div class="col-lg-6 col-md-8">

                            <label for="studentId" class="form-label">
                                Student ID
                            </label>

                            <input type="number"
                                   class="form-control"
                                   id="studentId"
                                   name="id"
                                   placeholder="Enter student ID"
                                   min="1"
                                   required>

                        </div>

                        <div class="col-lg-6 col-md-4 d-flex gap-2">

                            <button type="submit" class="btn-search">
                                <i class="fa-solid fa-magnifying-glass me-2"></i>
                                Search Student
                            </button>

                            <a href="${pageContext.request.contextPath}/searchStudent"
                               class="btn-reset">
                                <i class="fa-solid fa-rotate-left me-2"></i>
                                Reset
                            </a>

                        </div>

                    </div>

                </form>

            </div>


            <!-- STUDENT DETAILS: DISPLAY WHEN OBJECT EXISTS -->

            <c:if test="${not empty studentDetails}">

                <div class="details-card">

                    <div class="details-header">

                        <h5>
                            <i class="fa-solid fa-address-card text-primary me-2"></i>
                            Student Information
                        </h5>

                        <span class="status-badge">
                            <i class="fa-solid fa-circle-check me-1"></i>
                            Record Found
                        </span>

                    </div>


                    <!-- STUDENT PROFILE -->

                    <div class="student-profile">

                        <div class="student-avatar">

                            <c:out value="${not empty studentDetails.name ? studentDetails.name.substring(0,1).toUpperCase() : '?'}"/>

                        </div>

                        <div>

                            <h4>
                                <c:out value="${studentDetails.name}"/>
                            </h4>

                            <p>
                                Student ID:
                                #<c:out value="${studentDetails.id}"/>
                            </p>

                        </div>

                    </div>


                    <!-- STUDENT INFORMATION -->

                    <div class="details-body">

                        <div class="row g-3">

                            <div class="col-lg-4 col-md-6">

                                <div class="detail-item">

                                    <span class="detail-label">
                                        <i class="fa-solid fa-user me-1"></i>
                                        Full Name
                                    </span>

                                    <div class="detail-value">
                                        <c:out value="${studentDetails.name}"/>
                                    </div>

                                </div>

                            </div>


                            <div class="col-lg-4 col-md-6">

                                <div class="detail-item">

                                    <span class="detail-label">
                                        <i class="fa-solid fa-envelope me-1"></i>
                                        Email Address
                                    </span>

                                    <div class="detail-value">
                                        <c:out value="${studentDetails.email}"/>
                                    </div>

                                </div>

                            </div>


                            <div class="col-lg-4 col-md-6">

                                <div class="detail-item">

                                    <span class="detail-label">
                                        <i class="fa-solid fa-phone me-1"></i>
                                        Phone Number
                                    </span>

                                    <div class="detail-value">
                                        <c:out value="${studentDetails.number}"/>
                                    </div>

                                </div>

                            </div>


                            <div class="col-lg-4 col-md-6">

                                <div class="detail-item">

                                    <span class="detail-label">
                                        <i class="fa-solid fa-calendar-days me-1"></i>
                                        Date of Birth
                                    </span>

                                    <div class="detail-value">
                                        <c:out value="${studentDetails.dob}"/>
                                    </div>

                                </div>

                            </div>


                            <div class="col-lg-4 col-md-6">

                                <div class="detail-item">

                                    <span class="detail-label">
                                        <i class="fa-solid fa-calendar-check me-1"></i>
                                        Joining Date
                                    </span>

                                    <div class="detail-value">
                                        <c:out value="${studentDetails.date}"/>
                                    </div>

                                </div>

                            </div>


                            <div class="col-lg-4 col-md-6">

                                <div class="detail-item">

                                    <span class="detail-label">
                                        <i class="fa-solid fa-hashtag me-1"></i>
                                        Student ID
                                    </span>

                                    <div class="detail-value">
                                        #<c:out value="${studentDetails.id}"/>
                                    </div>

                                </div>

                            </div>


                            <div class="col-12">

                                <div class="detail-item">

                                    <span class="detail-label">
                                        <i class="fa-solid fa-location-dot me-1"></i>
                                        Address
                                    </span>

                                    <div class="detail-value">
                                        <c:out value="${studentDetails.address}"/>
                                    </div>

                                </div>

                            </div>

                        </div>

                    </div>


                    <!-- ACTIONS -->

                    <div class="details-actions">

                        <a href="${pageContext.request.contextPath}/editStudent?id=${studentDetails.id}"
                           class="btn-edit">

                            <i class="fa-solid fa-pen-to-square me-2"></i>
                            Edit Student

                        </a>

                    </div>

                </div>

            </c:if>


            <!-- NO RESULT MESSAGE -->

            <c:if test="${empty studentDetails and not empty searchAttempted}">

                <div class="empty-card">

                    <div class="empty-icon">
                        <i class="fa-solid fa-user-slash"></i>
                    </div>

                    <h5>Student Not Found</h5>

                    <p>
                        No student record was found for the entered ID.
                        Please check the ID and try again.
                    </p>

                </div>

            </c:if>


            <!-- INITIAL STATE -->

            <c:if test="${empty studentDetails and empty searchAttempted}">

                <div class="empty-card">

                    <div class="empty-icon">
                        <i class="fa-solid fa-magnifying-glass"></i>
                    </div>

                    <h5>Search for a Student</h5>

                    <p>
                        Enter a student ID above to view the student's complete information here.
                    </p>

                </div>

            </c:if>


            <!-- FOOTER -->

            <div class="page-footer">
                © 2026 StudentHub. All rights reserved.
            </div>

        </section>

    </main>

</div>

</body>
</html>
