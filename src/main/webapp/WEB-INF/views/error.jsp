
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Error | StudentHub</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.3.1/css/all.min.css">

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    min-height: 100vh;
    background: #f5f7fc;
    font-family: Arial, sans-serif;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
}

.error-card {
    background: white;
    width: 100%;
    max-width: 480px;
    padding: 45px 35px;
    border-radius: 18px;
    text-align: center;
    border: 1px solid #e8edf5;
    box-shadow: 0 8px 30px rgba(15, 23, 42, .07);
}

.error-icon {
    width: 85px;
    height: 85px;
    background: #fee2e2;
    color: #dc2626;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 38px;
    margin: 0 auto 25px;
}

.error-card h2 {
    font-size: 25px;
    font-weight: 700;
    color: #1e293b;
    margin-bottom: 12px;
}

.error-message {
    color: #64748b;
    font-size: 15px;
    line-height: 1.7;
    margin-bottom: 28px;
    overflow-wrap: anywhere;
}

.btn-primary {
    background: #2563eb;
    border-color: #2563eb;
    padding: 11px 25px;
    border-radius: 9px;
    font-weight: 600;
}

.btn-primary:hover {
    background: #1d4ed8;
}

.brand {
    color: #172554;
    font-size: 19px;
    font-weight: 700;
    margin-bottom: 30px;
}

.brand i {
    color: #2563eb;
    margin-right: 7px;
}

@media(max-width: 480px) {
    .error-card {
        padding: 35px 20px;
    }
}

</style>
</head>

<body>

<div class="error-card">

    <div class="brand">
        <i class="fa-solid fa-graduation-cap"></i>
        StudentHub
    </div>

    <div class="error-icon">
        <i class="fa-solid fa-triangle-exclamation"></i>
    </div>

    <h2>Something Went Wrong!</h2>

    <p class="error-message">
        <c:choose>
            <c:when test="${not empty msg}">
                <c:out value="${msg}"/>
            </c:when>
            <c:otherwise>
                Sorry, we could not complete your request.
                Please try again.
            </c:otherwise>
        </c:choose>
    </p>

    <a href="${pageContext.request.contextPath}/"
       class="btn btn-primary">

        <i class="fa-solid fa-house me-2"></i>
        Back to Dashboard

    </a>

</div>

</body>
</html>
