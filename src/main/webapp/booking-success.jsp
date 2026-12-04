<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đặt Lịch Thành Công</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="assets/css/style.css" rel="stylesheet">
</head>
<body class="d-flex flex-column min-vh-100">

<%@ include file="includes/navbar.jsp" %>

<div class="container py-5 flex-grow-1">
    <div class="row justify-content-center">
        <div class="col-md-9 col-lg-8">
            <div class="card clinic-card">
                <div class="card-body p-4 p-md-5 text-center">
                    <div class="text-success mb-3">
                        <i class="bi bi-check-circle-fill" style="font-size: 4rem;"></i>
                    </div>
                    <h2 class="h3 fw-bold text-success mb-2">Đặt Lịch Khám Thành Công!</h2>
                    <p class="text-muted fs-6 mb-4">
                        Phiếu đăng ký của bạn đã được ghi nhận ở trạng thái
                        <span class="badge bg-warning text-dark fs-6 ms-1">Chờ duyệt</span>
                    </p>

                    <div class="card bg-light border rounded-4 text-start mb-4">
                        <div class="card-body p-4">
                            <h5 class="fw-bold text-primary border-bottom pb-3 mb-3">
                                <i class="bi bi-file-earmark-medical me-2"></i>Thông tin phiếu hẹn #<c:out value="${appointmentId}"/>
                            </h5>
                            <dl class="row mb-0 fs-6 g-2">
                                <dt class="col-sm-4 text-muted">Bệnh nhân:</dt>
                                <dd class="col-sm-8 fw-semibold">
                                    <c:out value="${patientName}"/>
                                    (<c:out value="${gender}"/><c:if test="${not empty birthYear}">, sinh năm <c:out value="${birthYear}"/></c:if>)
                                </dd>

                                <dt class="col-sm-4 text-muted">Số điện thoại:</dt>
                                <dd class="col-sm-8"><c:out value="${phone}"/></dd>

                                <dt class="col-sm-4 text-muted">Chuyên khoa:</dt>
                                <dd class="col-sm-8 fw-bold text-primary">
                                    <c:out value="${specialty.name}"/>
                                </dd>

                                <dt class="col-sm-4 text-muted">Phòng khám:</dt>
                                <dd class="col-sm-8"><c:out value="${specialty.roomNumber}"/></dd>

                                <dt class="col-sm-4 text-muted">Bác sĩ:</dt>
                                <dd class="col-sm-8">
                                    <c:choose>
                                        <c:when test="${not empty doctor}">
                                            <c:out value="${doctor.degree}"/> <c:out value="${doctor.fullName}"/>
                                        </c:when>
                                        <c:otherwise>Phòng khám sắp xếp bác sĩ phù hợp</c:otherwise>
                                    </c:choose>
                                </dd>

                                <dt class="col-sm-4 text-muted">Thời gian hẹn:</dt>
                                <dd class="col-sm-8 fw-bold text-dark">
                                    <c:out value="${bookingDate}"/> | <c:out value="${bookingTime}"/>
                                </dd>

                                <c:if test="${not empty symptoms}">
                                    <dt class="col-sm-4 text-muted">Triệu chứng:</dt>
                                    <dd class="col-sm-8 mb-0"><c:out value="${symptoms}"/></dd>
                                </c:if>
                            </dl>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap justify-content-center gap-3">
                        <a href="lookup?phone=${phone}" class="btn btn-primary btn-lg px-4">
                            <i class="bi bi-search me-2"></i>Theo dõi trạng thái lịch hẹn
                        </a>
                        <a href="home" class="btn btn-outline-secondary btn-lg px-4">
                            <i class="bi bi-house me-2"></i>Về trang chủ
                        </a>
                    </div>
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
