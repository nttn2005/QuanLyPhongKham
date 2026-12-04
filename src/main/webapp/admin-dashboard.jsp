<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bảng Điều Khiển Quản Trị Lịch Khám</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<c:if test="${empty sessionScope.account}">
    <c:redirect url="login"/>
</c:if>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark px-3 shadow-sm">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="admin-appointment">
            <i class="bi bi-clipboard2-pulse me-2"></i>QUẢN TRỊ PHÒNG KHÁM
        </a>
        <div class="d-flex flex-wrap align-items-center gap-2 text-white">
            <a href="admin-appointment" class="btn btn-primary btn-sm">
                <i class="bi bi-calendar-week me-1"></i>Lịch hẹn
            </a>
            <c:if test="${sessionScope.account.role == 1}">
                <a href="admin-specialty" class="btn btn-outline-light btn-sm">
                    <i class="bi bi-list-ul me-1"></i>Quản lý Chuyên khoa
                </a>
            </c:if>
            <a href="home" class="btn btn-outline-light btn-sm">
                <i class="bi bi-house me-1"></i>Trang chủ
            </a>
            <span class="ms-2 small">
                Xin chào, <strong><c:out value="${sessionScope.account.fullName}"/></strong>
                <span class="badge bg-info text-dark ms-1">
                    ${sessionScope.account.role == 1 ? 'Admin' : 'Nhân viên'}
                </span>
            </span>
            <a href="logout" class="btn btn-outline-danger btn-sm ms-2">
                <i class="bi bi-box-arrow-right me-1"></i>Đăng xuất
            </a>
        </div>
    </div>
</nav>

<div class="container-fluid py-4">
    <!-- 4 Stat Cards -->
    <div class="row g-3 mb-4">
        <div class="col-6 col-lg-3">
            <div class="card border-0 shadow-sm border-start border-4 border-dark">
                <div class="card-body">
                    <div class="text-muted small fw-semibold">Tổng lịch hẹn</div>
                    <div class="h3 fw-bold mb-0">${stats.total}</div>
                </div>
            </div>
        </div>
        <div class="col-6 col-lg-3">
            <div class="card border-0 shadow-sm border-start border-4 border-warning">
                <div class="card-body">
                    <div class="text-muted small fw-semibold">Chờ duyệt (Pending)</div>
                    <div class="h3 fw-bold text-warning mb-0">${stats.Pending}</div>
                </div>
            </div>
        </div>
        <div class="col-6 col-lg-3">
            <div class="card border-0 shadow-sm border-start border-4 border-primary">
                <div class="card-body">
                    <div class="text-muted small fw-semibold">Đã xác nhận (Confirmed)</div>
                    <div class="h3 fw-bold text-primary mb-0">${stats.Confirmed}</div>
                </div>
            </div>
        </div>
        <div class="col-6 col-lg-3">
            <div class="card border-0 shadow-sm border-start border-4 border-success">
                <div class="card-body">
                    <div class="text-muted small fw-semibold">Đã khám (Completed)</div>
                    <div class="h3 fw-bold text-success mb-0">${stats.Completed}</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Filter Form -->
    <div class="card border-0 shadow-sm mb-4">
        <div class="card-body">
            <form action="admin-appointment" method="get" class="row g-2 align-items-end">
                <div class="col-md-3">
                    <label class="form-label small fw-semibold mb-1">Chuyên khoa</label>
                    <select name="specialtyId" class="form-select form-select-sm">
                        <option value="">-- Tất cả chuyên khoa --</option>
                        <c:forEach items="${specialties}" var="s">
                            <option value="${s.id}" ${selectedSpecialtyId == s.id ? 'selected' : ''}>
                                <c:out value="${s.name}"/>
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-2">
                    <label class="form-label small fw-semibold mb-1">Trạng thái</label>
                    <select name="status" class="form-select form-select-sm">
                        <option value="">-- Tất cả --</option>
                        <option value="Pending" ${selectedStatus == 'Pending' ? 'selected' : ''}>Chờ duyệt</option>
                        <option value="Confirmed" ${selectedStatus == 'Confirmed' ? 'selected' : ''}>Đã xác nhận</option>
                        <option value="Completed" ${selectedStatus == 'Completed' ? 'selected' : ''}>Đã khám</option>
                        <option value="Cancelled" ${selectedStatus == 'Cancelled' ? 'selected' : ''}>Đã hủy</option>
                    </select>
                </div>
                <div class="col-md-2">
                    <label class="form-label small fw-semibold mb-1">Ngày hẹn</label>
                    <input type="date" name="date" class="form-control form-control-sm" value="<c:out value='${selectedDate}'/>">
                </div>
                <div class="col-md-3">
                    <label class="form-label small fw-semibold mb-1">Tìm bệnh nhân / SĐT</label>
                    <input type="text" name="keyword" class="form-control form-control-sm"
                           placeholder="Nhập tên hoặc số điện thoại..." value="<c:out value='${keyword}'/>">
                </div>
                <div class="col-md-2 d-flex gap-2">
                    <button type="submit" class="btn btn-primary btn-sm flex-grow-1">
                        <i class="bi bi-funnel me-1"></i>Lọc
                    </button>
                    <a href="admin-appointment" class="btn btn-outline-secondary btn-sm">Xóa lọc</a>
                </div>
            </form>
        </div>
    </div>

    <!-- Appointments Table -->
    <div class="card border-0 shadow-sm">
        <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
            <h5 class="mb-0 fw-bold text-primary">Danh Sách Bệnh Nhân Đặt Hẹn</h5>
            <span class="text-muted small">Hiển thị ${appointments.size()} phiếu hẹn</span>
        </div>
        <div class="table-responsive">
            <table class="table table-hover table-striped align-middle mb-0 small">
                <thead class="table-primary">
                    <tr>
                        <th>Mã</th>
                        <th>Bệnh nhân</th>
                        <th>Chuyên khoa &amp; Phòng</th>
                        <th>Bác sĩ phụ trách</th>
                        <th>Ngày &amp; Giờ hẹn</th>
                        <th>Triệu chứng &amp; Ghi chú</th>
                        <th>Trạng thái</th>
                        <th class="text-end">Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:if test="${empty appointments}">
                        <tr>
                            <td colspan="8" class="text-center py-4 text-muted">
                                Không có lịch hẹn nào phù hợp với điều kiện tìm kiếm.
                            </td>
                        </tr>
                    </c:if>
                    <c:forEach items="${appointments}" var="a">
                        <tr>
                            <td class="fw-semibold">#${a.id}</td>
                            <td>
                                <div class="fw-bold"><c:out value="${a.patientName}"/></div>
                                <div class="text-muted">
                                    <i class="bi bi-telephone me-1"></i><c:out value="${a.phone}"/>
                                    | <c:out value="${a.gender}"/><c:if test="${not empty a.birthYear}"> (${a.birthYear})</c:if>
                                </div>
                            </td>
                            <td>
                                <div class="fw-semibold text-primary"><c:out value="${a.specialtyName}"/></div>
                                <div class="text-muted">
                                    <c:out value="${a.roomNumber}"/> -
                                    <fmt:formatNumber value="${a.fee}" type="number" maxFractionDigits="0"/> VNĐ
                                </div>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty a.doctorName}">
                                        <span class="fw-semibold"><c:out value="${a.doctorDegree}"/> <c:out value="${a.doctorName}"/></span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-muted fst-italic">Chưa chỉ định</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <div class="fw-bold"><c:out value="${a.appointmentDate}"/></div>
                                <div><c:out value="${a.appointmentTime}"/></div>
                            </td>
                            <td style="max-width: 240px;">
                                <c:if test="${not empty a.symptoms}">
                                    <div><strong>Triệu chứng:</strong> <c:out value="${a.symptoms}"/></div>
                                </c:if>
                                <c:if test="${not empty a.doctorNotes}">
                                    <div class="text-info-emphasis mt-1">
                                        <strong>Ghi chú BS:</strong> <c:out value="${a.doctorNotes}"/>
                                    </div>
                                </c:if>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${a.status == 'Pending'}">
                                        <span class="badge bg-warning text-dark">Chờ duyệt</span>
                                    </c:when>
                                    <c:when test="${a.status == 'Confirmed'}">
                                        <span class="badge bg-primary">Đã xác nhận</span>
                                    </c:when>
                                    <c:when test="${a.status == 'Completed'}">
                                        <span class="badge bg-success">Đã khám</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-danger">Đã hủy</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="text-end text-nowrap">
                                <a href="admin-appointment?action=confirm&id=${a.id}" class="btn btn-sm btn-outline-primary">Duyệt</a>
                                <a href="admin-appointment?action=complete&id=${a.id}" class="btn btn-sm btn-outline-success">Xong</a>
                                <a href="admin-appointment?action=cancel&id=${a.id}" class="btn btn-sm btn-outline-warning text-dark"
                                   onclick="return confirm('Xác nhận hủy lịch hẹn #${a.id}?')">Hủy</a>
                                <button type="button" class="btn btn-sm btn-outline-info text-dark"
                                        data-bs-toggle="modal" data-bs-target="#noteModal"
                                        data-id="${a.id}"
                                        data-patient="<c:out value='${a.patientName}'/>"
                                        data-status="${a.status}"
                                        data-doctor="${a.doctorId}"
                                        data-notes="<c:out value='${a.doctorNotes}'/>">
                                    Ghi chú
                                </button>
                                <c:if test="${sessionScope.account.role == 1}">
                                    <a href="admin-appointment?action=delete&id=${a.id}" class="btn btn-sm btn-outline-danger"
                                       onclick="return confirm('Xóa vĩnh viễn phiếu hẹn #${a.id}?')">Xóa</a>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Modal cập nhật bác sĩ, trạng thái và ghi chú -->
<div class="modal fade" id="noteModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <form action="admin-appointment" method="post" class="modal-content">
            <input type="hidden" name="action" value="updateNote">
            <input type="hidden" name="id" id="modalAppointmentId">
            <div class="modal-header">
                <h5 class="modal-title fw-bold">Cập nhật hồ sơ khám <span id="modalTitleCode"></span></h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label small text-muted mb-1">Bệnh nhân</label>
                    <div id="modalPatientName" class="fw-bold"></div>
                </div>
                <div class="mb-3">
                    <label class="form-label fw-semibold">Trạng thái lịch hẹn</label>
                    <select name="status" id="modalStatus" class="form-select" required>
                        <option value="Pending">Pending (Chờ duyệt)</option>
                        <option value="Confirmed">Confirmed (Đã xác nhận)</option>
                        <option value="Completed">Completed (Đã khám)</option>
                        <option value="Cancelled">Cancelled (Đã hủy)</option>
                    </select>
                </div>
                <div class="mb-3">
                    <label class="form-label fw-semibold">Phân công bác sĩ</label>
                    <select name="doctorId" id="modalDoctorId" class="form-select">
                        <option value="">-- Chưa chỉ định --</option>
                        <c:forEach items="${doctors}" var="d">
                            <option value="${d.id}">
                                <c:out value="${d.degree}"/> <c:out value="${d.fullName}"/> (<c:out value="${d.specialtyName}"/>)
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="mb-0">
                    <label class="form-label fw-semibold">Ghi chú / Kết luận của bác sĩ</label>
                    <textarea name="doctorNotes" id="modalDoctorNotes" rows="4" class="form-control"
                              placeholder="Nhập dặn dò trước khám hoặc kết luận sau khám..."></textarea>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                <button type="submit" class="btn btn-primary fw-semibold">Lưu cập nhật</button>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    const noteModal = document.getElementById('noteModal');
    noteModal.addEventListener('show.bs.modal', function (event) {
        const btn = event.relatedTarget;
        const id = btn.getAttribute('data-id');
        document.getElementById('modalAppointmentId').value = id;
        document.getElementById('modalTitleCode').textContent = '#' + id;
        document.getElementById('modalPatientName').textContent = btn.getAttribute('data-patient') || '';
        document.getElementById('modalStatus').value = btn.getAttribute('data-status') || 'Pending';
        document.getElementById('modalDoctorId').value = btn.getAttribute('data-doctor') || '';
        document.getElementById('modalDoctorNotes').value = btn.getAttribute('data-notes') || '';
    });
</script>
</body>
</html>
