<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tra Cứu Lịch Hẹn Khám Bệnh</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="assets/css/style.css" rel="stylesheet">
</head>
<body class="d-flex flex-column min-vh-100">

<%@ include file="includes/navbar.jsp" %>

<div class="container py-5 flex-grow-1">
    <div class="row justify-content-center mb-4">
        <div class="col-lg-8">
            <div class="card clinic-card">
                <div class="card-body p-4 p-md-5 text-center">
                    <h2 class="section-heading text-primary mb-2">Tra Cứu Trạng Thái Lịch Hẹn</h2>
                    <p class="text-muted fs-6 mb-4">Nhập số điện thoại đã đăng ký để xem xác nhận và lời dặn từ bác sĩ</p>
                    <form action="lookup" method="get" class="row g-3 justify-content-center">
                        <div class="col-sm-8">
                            <input type="tel" name="phone" class="form-control form-control-lg"
                                   value="<c:out value='${searchedPhone}'/>"
                                   placeholder="Ví dụ: 0912345678" required>
                        </div>
                        <div class="col-sm-auto d-grid">
                            <button type="submit" class="btn btn-primary btn-lg px-4">
                                <i class="bi bi-search me-2"></i>Tra cứu
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <c:if test="${not empty searchedPhone && empty appointments}">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="alert alert-warning text-center shadow-sm border-0 rounded-4 py-4 fs-6">
                    <i class="bi bi-info-circle me-2"></i>
                    Không tìm thấy lịch hẹn nào cho số điện thoại
                    <strong><c:out value="${searchedPhone}"/></strong>.
                </div>
            </div>
        </div>
    </c:if>

    <c:if test="${not empty appointments}">
        <div class="row g-4 justify-content-center">
            <div class="col-lg-10">
                <h4 class="fw-bold mb-3">
                    Kết quả cho SĐT <span class="text-primary"><c:out value="${searchedPhone}"/></span>
                    (${appointments.size()} lịch hẹn)
                </h4>
                <div class="d-grid gap-4">
                    <c:forEach items="${appointments}" var="a">
                        <div class="card clinic-card">
                            <div class="card-body p-4 p-md-5">
                                <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 border-bottom pb-3 mb-4">
                                    <div>
                                        <span class="badge bg-secondary me-2 fs-6">#${a.id}</span>
                                        <strong class="fs-4"><c:out value="${a.patientName}"/></strong>
                                        <span class="text-muted fs-6 ms-2">
                                            (<c:out value="${a.gender}"/><c:if test="${not empty a.birthYear}"> - ${a.birthYear}</c:if>)
                                        </span>
                                    </div>
                                    <div>
                                        <c:choose>
                                            <c:when test="${a.status == 'Pending'}">
                                                <span class="badge bg-warning text-dark fs-6 px-3 py-2">Chờ duyệt</span>
                                            </c:when>
                                            <c:when test="${a.status == 'Confirmed'}">
                                                <span class="badge bg-primary fs-6 px-3 py-2">Đã xác nhận</span>
                                            </c:when>
                                            <c:when test="${a.status == 'Completed'}">
                                                <span class="badge bg-success fs-6 px-3 py-2">Đã khám</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-danger fs-6 px-3 py-2">Đã hủy</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                                <div class="row g-4 fs-6">
                                    <div class="col-md-4">
                                        <div class="text-muted small mb-1">Chuyên khoa &amp; Phòng khám</div>
                                        <div class="fw-bold text-primary"><c:out value="${a.specialtyName}"/></div>
                                        <div class="text-muted"><c:out value="${a.roomNumber}"/></div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="text-muted small mb-1">Bác sĩ phụ trách</div>
                                        <div class="fw-semibold">
                                            <c:choose>
                                                <c:when test="${not empty a.doctorName}">
                                                    <c:out value="${a.doctorDegree}"/> <c:out value="${a.doctorName}"/>
                                                </c:when>
                                                <c:otherwise>Đang sắp xếp</c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="text-muted small mb-1">Thời gian hẹn</div>
                                        <div class="fw-bold"><c:out value="${a.appointmentDate}"/></div>
                                        <div class="fw-semibold text-dark"><c:out value="${a.appointmentTime}"/></div>
                                    </div>
                                </div>
                                <c:if test="${not empty a.symptoms}">
                                    <div class="mt-4 pt-3 border-top fs-6">
                                        <span class="text-muted fw-semibold">Triệu chứng:</span>
                                        <c:out value="${a.symptoms}"/>
                                    </div>
                                </c:if>
                                <c:if test="${not empty a.doctorNotes}">
                                    <div class="alert alert-info mt-3 mb-0 py-3 px-4 rounded-3 fs-6">
                                        <strong><i class="bi bi-chat-left-text me-2"></i>Ghi chú / Lời dặn bác sĩ:</strong>
                                        <c:out value="${a.doctorNotes}"/>
                                    </div>
                                </c:if>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </div>
    </c:if>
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
