
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Success | StudentHub</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.3.1/css/all.min.css">

<style>

/* GENERAL */

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    min-height: 100vh;
    background: #f4f6fb;
    font-family: 'Segoe UI', Tahoma, sans-serif;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 25px;
    color: #1e293b;
}

/* MAIN CONTAINER */

.success-wrapper {
    width: 100%;
    max-width: 560px;
}

/* BRAND */

.brand {
    text-align: center;
    margin-bottom: 22px;
    color: #172554;
    font-size: 22px;
    font-weight: 750;
    letter-spacing: .3px;
}

.brand i {
    color: #2563eb;
    margin-right: 8px;
}

/* SUCCESS CARD */

.success-card {
    background: #ffffff;
    border: 1px solid #edf0f5;
    border-radius: 18px;
    overflow: hidden;
    box-shadow: 0 12px 40px rgba(15, 23, 42, .07);
    text-align: center;
}

/* TOP SECTION */

.success-top {
    padding: 42px 30px 30px;
    background: linear-gradient(135deg, #f0fdf4, #ffffff);
    border-bottom: 1px solid #ecfdf5;
}

/* SUCCESS ICON */

.success-icon {
    width: 88px;
    height: 88px;
    background: #dcfce7;
    color: #16a34a;
    border: 7px solid #f0fdf4;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 35px;
    margin: 0 auto 22px;
    box-shadow: 0 5px 18px rgba(22, 163, 74, .12);
}

/* HEADING */

.success-top h2 {
    color: #14532d;
    font-size: 27px;
    font-weight: 750;
    margin-bottom: 10px;
}

.success-subtitle {
    color: #64748b;
    font-size: 14px;
    margin: 0;
    line-height: 1.7;
}

/* MESSAGE SECTION */

.success-body {
    padding: 30px;
}

.message-label {
    color: #94a3b8;
    font-size: 11px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: .8px;
    margin-bottom: 10px;
}

.success-message {
    background: #f8fafc;
    border: 1px solid #e2e8f0;
    border-left: 4px solid #16a34a;
    border-radius: 9px;
    padding: 17px 18px;
    color: #334155;
    font-size: 15px;
    line-height: 1.7;
    margin-bottom: 25px;
    overflow-wrap: anywhere;
}

/* BUTTONS */

.action-buttons {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 12px;
}

.action-buttons .btn {
    padding: 12px 20px;
    border-radius: 9px;
    font-size: 14px;
    font-weight: 600;
    min-width: 175px;
    transition: all .2s ease;
}

.btn-primary {
    background: #2563eb;
    border-color: #2563eb;
}

.btn-primary:hover {
    background: #1d4ed8;
    border-color: #1d4ed8;
    transform: translateY(-2px);
}

.btn-outline-success {
    color: #15803d;
    border-color: #bbf7d0;
    background: #f0fdf4;
}

.btn-outline-success:hover {
    background: #15803d;
    border-color: #15803d;
    color: white;
    transform: translateY(-2px);
}

/* FOOTER */

.success-footer {
    border-top: 1px solid #f1f5f9;
    padding: 17px;
    color: #94a3b8;
    font-size: 12px;
    background: #ffffff;
}

/* RESPONSIVE */

@media(max-width: 575px) {

    body {
        padding: 15px;
    }

    .brand {
        font-size: 19px;
    }

    .success-top {
        padding: 32px 20px 25px;
    }

    .success-icon {
        width: 76px;
        height: 76px;
        font-size: 30px;
    }

    .success-top h2 {
        font-size: 23px;
    }

    .success-body {
        padding: 22px 18px;
    }

    .action-buttons {
        flex-direction: column;
    }

    .action-buttons .btn {
        width: 100%;
    }

}

</style>

</head>

<body>

<div class="success-wrapper">

    <!-- BRAND -->

    <div class="brand">

        <i class="fa-solid fa-graduation-cap"></i>
        StudentHub

    </div>

    <!-- SUCCESS CARD -->

    <div class="success-card">

        <!-- SUCCESS HEADER -->

        <div class="success-top">

            <div class="success-icon">

                <i class="fa-solid fa-check"></i>

            </div>

            <h2>Success!</h2>

            <p class="success-subtitle">
                Your operation has been completed successfully.
                Thank you for using StudentHub.
            </p>

        </div>

        <!-- SUCCESS MESSAGE -->

        <div class="success-body">

            <div class="message-label">
                Operation Status
            </div>

            <div class="success-message">

                <c:choose>

                    <c:when test="${not empty msg}">

                        <i class="fa-solid fa-circle-check text-success me-2"></i>

                        <c:out value="${msg}"/>

                    </c:when>

                    <c:otherwise>

                        <i class="fa-solid fa-circle-check text-success me-2"></i>

                        Your request has been completed successfully.

                    </c:otherwise>

                </c:choose>

            </div>

            <!-- NAVIGATION BUTTONS -->

            <div class="action-buttons">

                <a href="${pageContext.request.contextPath}/"
                   class="btn btn-primary">

                    <i class="fa-solid fa-house me-2"></i>
                    Go to Dashboard

                </a>

                <a href="${pageContext.request.contextPath}/viewStudents"
                   class="btn btn-outline-success">

                    <i class="fa-solid fa-users me-2"></i>
                    View Students

                </a>

            </div>

        </div>

        <!-- FOOTER -->

        <div class="success-footer">

            <i class="fa-solid fa-shield-halved me-1"></i>

            StudentHub | Student Management System

        </div>

    </div>

</div>

</body>
</html>
