
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Students | StudentHub</title>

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
            width: 100%;
        }

        /* SIDEBAR */
        .sidebar {
            width: 255px;
            min-width: 255px;
            height: 100vh;
            background: #172554;
            color: #fff;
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
            letter-spacing: .3px;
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
            font-weight: 500;
            transition: .2s;
        }

        .sidebar-menu a:hover {
            background: #263b70;
            color: white;
        }

        .sidebar-menu a.active {
            background: #2563eb;
            color: white;
            box-shadow: 0 5px 15px rgba(37, 99, 235, .25);
        }

        .sidebar-menu a i {
            width: 20px;
            font-size: 16px;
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
            background: #fff;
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
            font-weight: 700;
        }

        .profile-text {
            font-size: 13px;
            font-weight: 600;
            color: #334155;
        }

        .profile-role {
            font-size: 11px;
            color: #94a3b8;
        }

        /* SCROLLABLE CONTENT */
        .content-area {
            flex: 1;
            overflow-y: auto;
            padding: 30px 32px;
        }

        /* PAGE BANNER */
        .page-banner {
            background: linear-gradient(120deg, #1e40af, #2563eb);
            color: white;
            border-radius: 15px;
            padding: 25px 28px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            margin-bottom: 25px;
            box-shadow: 0 8px 22px rgba(37, 99, 235, .13);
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

        .btn-add {
            background: white;
            color: #1d4ed8;
            border: none;
            border-radius: 8px;
            padding: 11px 17px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 700;
            white-space: nowrap;
            transition: .2s;
        }

        .btn-add:hover {
            background: #eff6ff;
            color: #1e40af;
            transform: translateY(-2px);
        }

        /* STATISTICS */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 18px;
            margin-bottom: 25px;
        }

        .stat-card {
            background: #fff;
            border: 1px solid #e8edf5;
            border-radius: 12px;
            padding: 20px;
            display: flex;
            align-items: center;
            gap: 15px;
            box-shadow: 0 3px 12px rgba(15, 23, 42, .025);
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            min-width: 48px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 11px;
            font-size: 19px;
        }

        .stat-blue {
            background: #dbeafe;
            color: #2563eb;
        }

        .stat-green {
            background: #dcfce7;
            color: #16a34a;
        }

        .stat-purple {
            background: #f3e8ff;
            color: #9333ea;
        }

        .stat-label {
            font-size: 12px;
            color: #64748b;
            margin-bottom: 5px;
        }

        .stat-value {
            font-size: 23px;
            font-weight: 700;
            color: #172554;
        }

        /* TABLE CARD */
        .table-card {
            background: #fff;
            border: 1px solid #e8edf5;
            border-radius: 13px;
            overflow: hidden;
            box-shadow: 0 3px 12px rgba(15, 23, 42, .025);
        }

        .table-card-header {
            padding: 20px 22px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            border-bottom: 1px solid #edf0f5;
        }

        .table-card-header h5 {
            font-size: 16px;
            font-weight: 700;
            color: #172554;
            margin: 0;
        }

        .table-card-header p {
            color: #94a3b8;
            font-size: 12px;
            margin: 5px 0 0;
        }

        .search-box {
            position: relative;
            width: 270px;
            max-width: 100%;
        }

        .search-box i {
            position: absolute;
            left: 13px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 13px;
        }

        .search-box input {
            width: 100%;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            padding: 10px 12px 10px 36px;
            font-size: 12px;
            outline: none;
            transition: .2s;
        }

        .search-box input:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, .08);
        }

        .table-responsive {
            width: 100%;
            overflow-x: auto;
        }

        .student-table {
            width: 100%;
            min-width: 1100px;
            border-collapse: collapse;
            margin: 0;
        }

        .student-table thead th {
            background: #f8fafc;
            color: #64748b;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .5px;
            padding: 15px 16px;
            border-bottom: 1px solid #e8edf5;
            white-space: nowrap;
        }

        .student-table tbody td {
            padding: 15px 16px;
            font-size: 12px;
            color: #475569;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
        }

        .student-table tbody tr:last-child td {
            border-bottom: none;
        }

        .student-table tbody tr:hover {
            background: #f8fbff;
        }

        .student-id {
            color: #2563eb;
            background: #eff6ff;
            padding: 6px 9px;
            border-radius: 6px;
            font-weight: 700;
            font-size: 11px;
            white-space: nowrap;
        }

        .student-avatar {
            width: 34px;
            height: 34px;
            min-width: 34px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background: #dbeafe;
            color: #1d4ed8;
            border-radius: 50%;
            font-size: 13px;
            font-weight: 700;
            margin-right: 10px;
        }

        .student-name {
            color: #1e293b;
            font-weight: 600;
            white-space: nowrap;
        }

        .email-text {
            color: #2563eb !important;
        }

        .phone-text,
        .date-text {
            white-space: nowrap;
        }

        .address-text {
            max-width: 160px;
            min-width: 120px;
            white-space: normal;
        }

        .joining-date {
            color: #16a34a !important;
        }

        /* ACTION BUTTONS */
        .action-buttons {
            display: flex;
            align-items: center;
            gap: 7px;
        }

        .action-btn {
            width: 31px;
            height: 31px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 7px;
            text-decoration: none;
            font-size: 12px;
            transition: .2s;
        }

        .action-view {
            color: #2563eb;
            background: #eff6ff;
        }

        .action-view:hover {
            background: #2563eb;
            color: white;
        }

        .action-edit {
            color: #d97706;
            background: #fffbeb;
        }

        .action-edit:hover {
            background: #d97706;
            color: white;
        }

        .action-delete {
            color: #dc2626;
            background: #fef2f2;
        }

        .action-delete:hover {
            background: #dc2626;
            color: white;
        }

        /* EMPTY STATE */
        .empty-state {
            text-align: center;
            padding: 45px 20px;
        }

        .empty-icon {
            width: 65px;
            height: 65px;
            background: #eff6ff;
            color: #2563eb;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 25px;
            margin: 0 auto 17px;
        }

        .empty-state h5 {
            font-size: 17px;
            color: #172554;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .empty-state p {
            color: #94a3b8;
            font-size: 13px;
            margin-bottom: 18px;
        }

        .no-results-row td {
            text-align: center;
            padding: 25px !important;
            color: #94a3b8 !important;
        }

        /* FOOTER */
        .page-footer {
            text-align: center;
            padding: 22px 10px 5px;
            color: #94a3b8;
            font-size: 11px;
        }

        /* RESPONSIVE */
        @media (max-width: 1000px) {
            .sidebar {
                width: 220px;
                min-width: 220px;
            }

            .content-area {
                padding: 22px;
            }

            .topbar {
                padding: 0 22px;
            }
        }

        @media (max-width: 768px) {
            body {
                overflow: auto;
            }

            .app-wrapper {
                height: auto;
                min-height: 100vh;
            }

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

            .sidebar-menu a i {
                font-size: 18px;
            }

            .main-area {
                height: 100vh;
            }

            .topbar {
                padding: 0 15px;
                height: 65px;
                min-height: 65px;
            }

            .content-area {
                padding: 18px 14px;
            }

            .stats-grid {
                grid-template-columns: 1fr;
                gap: 12px;
            }

            .page-banner {
                align-items: flex-start;
                flex-direction: column;
                padding: 22px;
            }

            .table-card-header {
                align-items: flex-start;
                flex-direction: column;
            }

            .search-box {
                width: 100%;
            }
        }

        @media (max-width: 480px) {
            .topbar-title {
                font-size: 16px;
            }

            .topbar-subtitle {
                font-size: 10px;
            }

            .profile-text,
            .profile-role {
                display: none;
            }

            .page-banner h2 {
                font-size: 19px;
            }

            .stat-card {
                padding: 16px;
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
                <a href="${pageContext.request.contextPath}/viewStudents" class="active">
                    <i class="fa-solid fa-users"></i>
                    <span>All Students</span>
                </a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/searchStudent">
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
                <h1 class="topbar-title">All Students</h1>
                <div class="topbar-subtitle">Manage your student records</div>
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

        <!-- SCROLLABLE CONTENT -->
        <section class="content-area">

            <!-- PAGE BANNER -->
            <div class="page-banner">

                <div>
                    <h2>
                        <i class="fa-solid fa-users me-2"></i>
                        Student Directory
                    </h2>

                    <p>
                        View, manage and maintain all registered student information.
                    </p>
                </div>

                <a href="${pageContext.request.contextPath}/addStudent" class="btn-add">
                    <i class="fa-solid fa-plus me-2"></i>
                    Add New Student
                </a>

            </div>

            <!-- STATISTICS -->
            <div class="stats-grid">

                <div class="stat-card">
                    <div class="stat-icon stat-blue">
                        <i class="fa-solid fa-users"></i>
                    </div>

                    <div>
                        <div class="stat-label">Total Registered Students</div>
                        <div class="stat-value">
                            ${not empty students ? fn:length(students) : 0}
                        </div>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon stat-green">
                        <i class="fa-solid fa-database"></i>
                    </div>

                    <div>
                        <div class="stat-label">Records Available</div>
                        <div class="stat-value">
                            ${not empty students ? fn:length(students) : 0}
                        </div>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon stat-purple">
                        <i class="fa-solid fa-circle-check"></i>
                    </div>

                    <div>
                        <div class="stat-label">Management Status</div>
                        <div class="stat-value">Active</div>
                    </div>
                </div>

            </div>

            <!-- STUDENT TABLE CARD -->
            <div class="table-card">

                <div class="table-card-header">

                    <div>
                        <h5>
                            <i class="fa-solid fa-table-list me-2 text-primary"></i>
                            Student Records
                        </h5>

                        <p>All available student details are listed below.</p>
                    </div>

                    <div class="search-box">
                        <i class="fa-solid fa-magnifying-glass"></i>

                        <input type="text"
                               id="studentSearch"
                               placeholder="Search by name, email, phone..."
                               autocomplete="off">
                    </div>

                </div>

                <div class="table-responsive">

                    <table class="student-table" id="studentTable">

                        <thead>
                            <tr>
                                <th>Student ID</th>
                                <th>Student Name</th>
                                <th>Email Address</th>
                                <th>Phone Number</th>
                                <th>Date of Birth</th>
                                <th>Joining Date</th>
                                <th>Address</th>
                                <th class="text-center">Actions</th>
                            </tr>
                        </thead>

                        <tbody id="studentTableBody">

                            <c:choose>

                                <c:when test="${not empty students}">

                                    <c:forEach var="student" items="${students}">

                                        <tr class="student-row">

                                            <td>
                                                <span class="student-id">
                                                    #<c:out value="${student.id}"/>
                                                </span>
                                            </td>

                                            <td>
                                                <div class="d-flex align-items-center">

                                                    <span class="student-avatar">
                                                        <c:out value="${not empty student.name ? student.name.substring(0,1).toUpperCase() : '?'}"/>
                                                    </span>

                                                    <span class="student-name">
                                                        <c:out value="${student.name}"/>
                                                    </span>

                                                </div>
                                            </td>

                                            <td class="email-text">
                                                <c:out value="${student.email}"/>
                                            </td>

                                            <td class="phone-text">
                                                <i class="fa-solid fa-phone me-1"></i>
                                                <c:out value="${student.number}"/>
                                            </td>

                                            <td class="date-text">
                                                <c:out value="${student.dob}"/>
                                            </td>

                                            <td class="date-text joining-date">
                                                <i class="fa-solid fa-calendar-check me-1"></i>
                                                <c:out value="${student.date}"/>
                                            </td>

                                            <td class="address-text">
                                                <c:out value="${student.address}"/>
                                            </td>

                                            <td>
                                                <div class="action-buttons justify-content-center">

                                                    <a href="${pageContext.request.contextPath}/searchStudent?id=${student.id}"
                                                       class="action-btn action-view"
                                                       title="View Student Details">

                                                        <i class="fa-solid fa-eye"></i>
                                                    </a>

                                                    <a href="${pageContext.request.contextPath}/editStudent?id=${student.id}"
                                                       class="action-btn action-edit"
                                                       title="Edit Student Details">

                                                        <i class="fa-solid fa-pen-to-square"></i>
                                                    </a>

                                                    <a href="${pageContext.request.contextPath}/deleteStudent?id=${student.id}"
                                                       class="action-btn action-delete"
                                                       title="Delete Student"
                                                       onclick="return confirm('Are you sure you want to delete this student?');">

                                                        <i class="fa-solid fa-trash"></i>
                                                    </a>

                                                </div>
                                            </td>

                                        </tr>

                                    </c:forEach>

                                </c:when>

                                <c:otherwise>

                                    <tr class="empty-state-row">
                                        <td colspan="8">

                                            <div class="empty-state">

                                                <div class="empty-icon">
                                                    <i class="fa-solid fa-folder-open"></i>
                                                </div>

                                                <h5>No Students Found</h5>

                                                <p>
                                                    There are currently no registered student records.
                                                    Start by adding your first student.
                                                </p>

                                                <a href="${pageContext.request.contextPath}/addStudent"
                                                   class="btn btn-primary px-4 py-2">

                                                    <i class="fa-solid fa-user-plus me-2"></i>
                                                    Register Student

                                                </a>

                                            </div>

                                        </td>
                                    </tr>

                                </c:otherwise>

                            </c:choose>

                            <!-- SEARCH RESULT MESSAGE: OUTSIDE c:choose -->
                            <tr id="noSearchResults" class="no-results-row" style="display:none;">
                                <td colspan="8">
                                    <i class="fa-solid fa-magnifying-glass me-2"></i>
                                    No matching student records found.
                                </td>
                            </tr>

                        </tbody>

                    </table>

                </div>

            </div>

            <!-- FOOTER -->
            <div class="page-footer">
                © 2026 StudentHub. All rights reserved.
            </div>

        </section>

    </main>

</div>

<!-- JAVASCRIPT -->
<script>

    document.addEventListener("DOMContentLoaded", function () {

        const searchInput = document.getElementById("studentSearch");
        const tableBody = document.getElementById("studentTableBody");
        const noResults = document.getElementById("noSearchResults");

        if (!searchInput || !tableBody || !noResults) {
            return;
        }

        searchInput.addEventListener("input", function () {

            const searchValue = this.value.toLowerCase().trim();

            const rows = tableBody.querySelectorAll(".student-row");
            const emptyState = tableBody.querySelector(".empty-state-row");

            let visibleCount = 0;

            rows.forEach(function (row) {

                const rowText = row.innerText.toLowerCase();

                if (rowText.includes(searchValue)) {

                    row.style.display = "";

                    visibleCount++;

                } else {

                    row.style.display = "none";

                }

            });

            if (emptyState) {
                noResults.style.display = "none";
            } else if (visibleCount === 0) {
                noResults.style.display = "";
            } else {
                noResults.style.display = "none";
            }

        });

    });

</script>

</body>
</html>
