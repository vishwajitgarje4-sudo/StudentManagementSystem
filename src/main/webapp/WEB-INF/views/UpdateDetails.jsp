
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Update Student | StudentHub</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.3.1/css/all.min.css">

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background: #f5f7fc;
    font-family: Arial, sans-serif;
    color: #1e293b;
}

/* Sidebar */

.sidebar {
    width: 250px;
    height: 100vh;
    position: fixed;
    top: 0;
    left: 0;
    background: #172554;
    color: white;
    padding: 25px 15px;
    z-index: 1000;
}

.brand {
    font-size: 23px;
    font-weight: 700;
    padding: 0 12px;
    margin-bottom: 35px;
}

.sidebar a {
    display: block;
    color: #cbd5e1;
    text-decoration: none;
    padding: 13px 15px;
    border-radius: 9px;
    margin-bottom: 7px;
    transition: .2s;
}

.sidebar a:hover,
.sidebar a.active {
    background: #2563eb;
    color: white;
}

.sidebar a i {
    width: 25px;
}

/* Main section */

.main-wrapper {
    margin-left: 250px;
    height: 100vh;
    display: flex;
    flex-direction: column;
}

.topbar {
    height: 70px;
    min-height: 70px;
    background: white;
    border-bottom: 1px solid #e5e7eb;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 30px;
    position: sticky;
    top: 0;
    z-index: 900;
}

.content {
    padding: 30px;
    overflow-y: auto;
    flex: 1;
}

/* Page heading */

.page-heading {
    margin-bottom: 25px;
}

.page-heading h3 {
    font-weight: 700;
    margin-bottom: 7px;
}

.page-heading p {
    color: #64748b;
    margin: 0;
}

/* Form card */

.form-card {
    background: white;
    border: 1px solid #e8edf5;
    border-radius: 15px;
    box-shadow: 0 4px 18px rgba(15, 23, 42, .04);
    overflow: hidden;
}

.form-card-header {
    padding: 22px 25px;
    border-bottom: 1px solid #edf0f5;
}

.form-card-header h5 {
    font-weight: 700;
    margin: 0 0 5px;
}

.form-card-header p {
    color: #64748b;
    font-size: 14px;
    margin: 0;
}

.form-card-body {
    padding: 28px;
}

.form-label {
    font-weight: 600;
    font-size: 14px;
    margin-bottom: 8px;
}

.form-control {
    padding: 11px 13px;
    border-radius: 8px;
    border-color: #dce2eb;
}

.form-control:focus {
    border-color: #2563eb;
    box-shadow: 0 0 0 3px rgba(37, 99, 235, .10);
}

textarea.form-control {
    resize: vertical;
}

.student-id,
.readonly-field {
    background: #f1f5f9 !important;
    color: #64748b !important;
    cursor: not-allowed;
}

.form-actions {
    border-top: 1px solid #edf0f5;
    padding-top: 22px;
    margin-top: 25px;
    display: flex;
    justify-content: flex-end;
    gap: 12px;
}

.btn-primary {
    background: #2563eb;
    border-color: #2563eb;
    padding: 10px 22px;
    border-radius: 8px;
}

.btn-primary:hover {
    background: #1d4ed8;
}

.btn-light {
    border: 1px solid #dce2eb;
    padding: 10px 22px;
    border-radius: 8px;
}

.required {
    color: #dc2626;
}

@media(max-width: 768px) {

    .sidebar {
        width: 70px;
        padding: 20px 8px;
    }

    .brand {
        font-size: 0;
        text-align: center;
        padding: 0;
    }

    .brand i {
        font-size: 23px;
    }

    .sidebar a {
        text-align: center;
        padding: 13px 5px;
        font-size: 0;
    }

    .sidebar a i {
        font-size: 17px;
        width: auto;
    }

    .main-wrapper {
        margin-left: 70px;
    }

    .content {
        padding: 18px 12px;
    }

    .topbar {
        padding: 0 15px;
    }

    .form-card-body {
        padding: 20px 15px;
    }

}

</style>
</head>

<body>

<!-- Sidebar -->

<aside class="sidebar">

    <div class="brand">
        <i class="fa-solid fa-graduation-cap"></i> StudentHub
    </div>

    <a href="${pageContext.request.contextPath}/">
        <i class="fa-solid fa-house"></i> Dashboard
    </a>

    <a href="${pageContext.request.contextPath}/addStudent">
        <i class="fa-solid fa-user-plus"></i> Add Student
    </a>

    <a href="${pageContext.request.contextPath}/viewStudents">
        <i class="fa-solid fa-users"></i> All Students
    </a>

    <a href="${pageContext.request.contextPath}/searchStudent">
        <i class="fa-solid fa-magnifying-glass"></i> Search Student
    </a>

    <a href="${pageContext.request.contextPath}/about">
        <i class="fa-solid fa-circle-info"></i> About
    </a>

    <a href="${pageContext.request.contextPath}/help">
        <i class="fa-solid fa-circle-question"></i> Help
    </a>

</aside>

<!-- Main Wrapper -->

<div class="main-wrapper">

    <!-- Topbar -->

    <header class="topbar">

        <div>
            <h5 class="mb-0 fw-bold">Update Student</h5>
            <small class="text-muted">Student Management</small>
        </div>

        <div class="text-primary">
            <i class="fa-solid fa-user-gear fa-lg"></i>
        </div>

    </header>

    <!-- Scrollable Content -->

    <main class="content">

        <div class="page-heading">

            <h3>Update Student Details</h3>

            <p>Modify the student's information and save your changes.</p>

        </div>

        <c:choose>

            <c:when test="${not empty studentDetails}">

                <div class="form-card">

                    <div class="form-card-header">

                        <h5>
                            <i class="fa-solid fa-user-pen text-primary me-2"></i>
                            Student Information
                        </h5>

                        <p>Update the required details below.</p>

                    </div>

                    <div class="form-card-body">

                        <form action="${pageContext.request.contextPath}/updateStudent"
                              method="post">

                            <!-- Student ID -->

                            <div class="mb-4">

                                <label class="form-label">Student ID</label>

                                <input type="text"
                                       class="form-control student-id"
                                       value="${studentDetails.id}"
                                       disabled>

                                <input type="hidden"
                                       name="id"
                                       value="${studentDetails.id}">

                            </div>

                            <div class="row g-4">

                                <!-- Name -->

                                <div class="col-md-6">

                                    <label class="form-label">
                                        Full Name <span class="required">*</span>
                                    </label>

                                    <input type="text"
                                           class="form-control"
                                           name="name"
                                           value="<c:out value='${studentDetails.name}'/>"
                                           placeholder="Enter student name"
                                           required>

                                </div>

                                <!-- Email -->

                                <div class="col-md-6">

                                    <label class="form-label">
                                        Email Address <span class="required">*</span>
                                    </label>

                                    <input type="email"
                                           class="form-control"
                                           name="email"
                                           value="<c:out value='${studentDetails.email}'/>"
                                           placeholder="Enter email address"
                                           required>

                                </div>

                                <!-- Number -->

                                <div class="col-md-6">

                                    <label class="form-label">
                                        Mobile Number <span class="required">*</span>
                                    </label>

                                    <input type="tel"
                                           class="form-control"
                                           name="number"
                                           value="<c:out value='${studentDetails.number}'/>"
                                           placeholder="Enter mobile number"
                                           required>

                                </div>

                                <!-- DOB -->

                                <div class="col-md-6">

                                    <label class="form-label">
                                        Date of Birth <span class="required">*</span>
                                    </label>

                                    <input type="date"
                                           class="form-control"
                                           name="dob"
                                           value="${studentDetails.dob}"
                                           required>

                                </div>

        

                                <!-- Address -->

                                <div class="col-12">

                                    <label class="form-label">
                                        Address <span class="required">*</span>
                                    </label>

                                    <textarea class="form-control"
                                              name="address"
                                              rows="3"
                                              placeholder="Enter complete address"
                                              required><c:out value="${studentDetails.address}"/></textarea>

                                </div>

                            </div>

						
							<!-- Joining Date (Disabled) -->

                                <div class="col-md-6">

                                    <label class="form-label">
                                        <i class="fa-solid fa-calendar-check text-primary me-1"></i>
                                        Joining Date
                                    </label>

                                    <input type="date"
                                           class="form-control readonly-field"
                                           value="${studentDetails.date}"
                                           disabled>

                                    <small class="text-muted">
                                        <i class="fa-solid fa-lock me-1"></i>
                                        Joining date cannot be modified.
                                    </small>

                                </div>
                                
                            <!-- Buttons -->

                            <div class="form-actions">

                                <a href="${pageContext.request.contextPath}/viewStudents"
                                   class="btn btn-light">

                                    <i class="fa-solid fa-arrow-left me-1"></i>
                                    Cancel

                                </a>

                                <button type="submit" class="btn btn-primary">

                                    <i class="fa-solid fa-floppy-disk me-2"></i>
                                    Update Student

                                </button>

                            </div>

                        </form>

                    </div>

                </div>

            </c:when>

            <c:otherwise>

                <div class="form-card text-center p-5">

                    <i class="fa-solid fa-user-slash fa-3x text-secondary mb-3"></i>

                    <h5 class="fw-bold">Student Details Not Found</h5>

                    <p class="text-muted">
                        Unable to load the student information for updating.
                    </p>

                    <a href="${pageContext.request.contextPath}/viewStudents"
                       class="btn btn-primary">

                        View All Students

                    </a>

                </div>

            </c:otherwise>

        </c:choose>

    </main>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
