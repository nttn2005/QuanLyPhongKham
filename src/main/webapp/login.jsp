<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng Nhập Quản Trị Phòng Khám</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="assets/css/style.css" rel="stylesheet">
</head>
<body class="d-flex flex-column min-vh-100">

<%@ include file="includes/navbar.jsp" %>

<div class="container py-5 flex-grow-1 d-flex align-items-center justify-content-center">
    <div class="col-md-7 col-lg-5">
        <div class="card clinic-card overflow-hidden">
            <div class="card-header booking-modal-header text-center py-4 px-4">
                <i class="bi bi-shield-lock fs-1"></i>
                <h3 class="fw-bold mb-1 mt-2">ĐĂNG NHẬP HỆ THỐNG</h3>
                <p class="mb-0 opacity-75">Dành cho Bác sĩ &amp; Lễ tân phòng khám</p>
            </div>
            <div class="card-body p-4 p-md-5">
                <c:if test="${not empty error}">
                    <div class="alert alert-danger py-3 mb-4" role="alert">
                        <i class="bi bi-exclamation-circle me-2"></i>
                        <c:out value="${error}"/>
                    </div>
                </c:if>

                <form action="login" method="post">
                    <div class="mb-3">
                        <label class="form-label">Tên đăng nhập</label>
                        <div class="input-group input-group-lg">
                            <span class="input-group-text"><i class="bi bi-person"></i></span>
                            <input type="text" name="username" class="form-control" placeholder="admin" required autofocus>
                        </div>
                    </div>
                    <div class="mb-4">
                        <label class="form-label">Mật khẩu</label>
                        <div class="input-group input-group-lg">
                            <span class="input-group-text"><i class="bi bi-key"></i></span>
                            <input type="password" name="password" class="form-control" placeholder="••••••" required>
                        </div>
                    </div>
                    <div class="d-grid mb-4">
                        <button type="submit" class="btn btn-primary btn-lg py-3 fw-bold">
                            <i class="bi bi-box-arrow-in-right me-2"></i>Đăng nhập
                        </button>
                    </div>
                </form>

                <div class="border-top pt-3 text-center">
                    <a href="home" class="text-decoration-none fw-semibold">
                        <i class="bi bi-arrow-left me-1"></i>Quay lại trang đặt lịch
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<footer class="clinic-footer text-center py-4 mt-auto">
    <div class="container">
        <div class="small text-white-50">
            &copy; 2026 Hệ thống Đặt lịch Khám bệnh Trực tuyến - Java Web MVC (Servlet / JSP / JDBC)
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
