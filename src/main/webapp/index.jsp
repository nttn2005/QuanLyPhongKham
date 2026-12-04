<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đặt Lịch Khám Bệnh Trực Tuyến</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="assets/css/style.css?v=2" rel="stylesheet">
</head>
<body class="d-flex flex-column min-vh-100">

<%@ include file="includes/navbar.jsp" %>

<!-- Hero Banner -->
<section class="clinic-hero py-5">
    <div class="container py-lg-3">
        <div class="row align-items-center g-4 g-lg-5">
            <div class="col-lg-7">
                <span class="badge bg-primary-subtle text-primary px-3 py-2 rounded-pill mb-3 fs-6">
                    <i class="bi bi-shield-check me-1"></i>Tiếp nhận nhanh chóng - Không cần chờ đợi
                </span>
                <h1 class="display-5 fw-bold text-dark mb-3">
                    Đặt Lịch Khám Bệnh Trực Tuyến Chủ Động &amp; Tiện Lợi
                </h1>
                <p class="fs-5 text-muted mb-4">
                    Lựa chọn chuyên khoa phù hợp, xem đội ngũ bác sĩ phụ trách và đăng ký khung giờ khám ngay tại nhà.
                </p>
                <div class="d-flex flex-wrap gap-3">
                    <a href="#specialties-section" class="btn btn-primary btn-lg px-4 py-3 fs-6">
                        <i class="bi bi-calendar-check me-2"></i>Chọn chuyên khoa để đặt lịch
                    </a>
                    <a href="lookup" class="btn btn-outline-primary btn-lg px-4 py-3 fs-6 bg-white">
                        <i class="bi bi-search me-2"></i>Tra cứu lịch bằng SĐT
                    </a>
                </div>
            </div>
            <div class="col-lg-5">
                <div class="card border-0 clinic-hero-card text-white">
                    <div class="card-body p-4 p-lg-5">
                        <h4 class="fw-bold mb-3 d-flex align-items-center gap-2">
                            <i class="bi bi-clock-history"></i>
                            <span>Thông tin phòng khám</span>
                        </h4>
                        <ul class="list-unstyled mb-0 d-grid gap-3 fs-6">
                            <li class="d-flex align-items-start gap-2">
                                <i class="bi bi-check-circle-fill mt-1"></i>
                                <span>Buổi sáng: 08:00 - 11:00 (Thứ 2 - Chủ nhật)</span>
                            </li>
                            <li class="d-flex align-items-start gap-2">
                                <i class="bi bi-check-circle-fill mt-1"></i>
                                <span>Buổi chiều: 14:00 - 17:00 (Thứ 2 - Chủ nhật)</span>
                            </li>
                            <li class="d-flex align-items-start gap-2">
                                <i class="bi bi-check-circle-fill mt-1"></i>
                                <span>Xác nhận lịch hẹn nhanh chóng qua số điện thoại</span>
                            </li>
                            <li class="d-flex align-items-start gap-2">
                                <i class="bi bi-check-circle-fill mt-1"></i>
                                <span>Đội ngũ bác sĩ chuyên khoa giàu kinh nghiệm</span>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Specialties Section -->
<section id="specialties-section" class="py-5">
    <div class="container py-lg-2">
        <div class="mb-4">
            <h2 class="section-heading mb-2">Danh Sách Chuyên Khoa</h2>
            <p class="text-muted fs-6 mb-0">Chọn chuyên khoa bạn muốn khám để mở phiếu đăng ký hẹn khám</p>
        </div>
        <div class="row g-4">
            <c:forEach items="${specialties}" var="s">
                <div class="col-md-6 col-lg-4">
                    <div class="card specialty-card h-100">
                        <div class="specialty-thumb-wrap" style="height: 190px; overflow: hidden;">
                            <img src="assets/images/specialties/spec-${s.id}.jpg"
                                 alt="<c:out value='${s.name}'/>"
                                 class="specialty-thumb-img"
                                 style="width: 100%; height: 100%; object-fit: cover; display: block;"
                                 onerror="this.onerror=null;this.src='assets/images/specialties/spec-1.jpg';">
                            <span class="room-badge specialty-room-overlay">
                                <i class="bi bi-geo-alt me-1"></i><c:out value="${s.roomNumber}"/>
                            </span>
                        </div>
                        <div class="card-body p-4 d-flex flex-column">
                            <h3 class="fs-4 fw-bold text-primary mb-2">
                                <c:out value="${s.name}"/>
                            </h3>
                            <p class="text-muted fs-6 flex-grow-1 mb-4">
                                <c:out value="${s.description}"/>
                            </p>
                            <button type="button"
                                    class="btn btn-primary btn-lg w-100 py-2 open-booking-btn"
                                    data-specialty-id="${s.id}">
                                <i class="bi bi-calendar-plus me-2"></i>Chọn khoa &amp; Đặt lịch
                            </button>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</section>

<!-- Doctors Team -->
<section id="doctors-section" class="py-5 bg-white border-top">
    <div class="container py-lg-2">
        <div class="mb-4">
            <h2 class="section-heading mb-2">Đội Ngũ Bác Sĩ Phụ Trách</h2>
            <p class="text-muted fs-6 mb-0">Chọn trực tiếp bác sĩ bạn mong muốn để đặt lịch hẹn nhanh</p>
        </div>
        <div class="row g-4">
            <c:forEach items="${doctors}" var="d">
                <div class="col-md-6 col-lg-4">
                    <div class="doctor-card p-4 h-100 d-flex flex-column justify-content-between">
                        <div class="d-flex align-items-center gap-3 mb-3">
                            <img src="assets/images/doctors/doc-${d.id}.jpg"
                                 alt="<c:out value='${d.degree} ${d.fullName}'/>"
                                 class="doctor-avatar-img"
                                 style="width: 80px; height: 80px; object-fit: cover; object-position: top center; border-radius: 50%;"
                                 onerror="this.onerror=null;this.src='assets/images/doctors/doc-1.jpg';">
                            <div>
                                <div class="fs-5 fw-bold text-dark">
                                    <c:out value="${d.degree}"/> <c:out value="${d.fullName}"/>
                                </div>
                                <span class="badge bg-primary-subtle text-primary fs-6 mt-1">
                                    <c:out value="${d.specialtyName}"/>
                                </span>
                                <div class="text-muted mt-2">
                                    <i class="bi bi-telephone me-1"></i><c:out value="${d.phone}"/>
                                </div>
                            </div>
                        </div>
                        <button type="button"
                                class="btn btn-outline-primary w-100 py-2 open-booking-btn"
                                data-specialty-id="${d.specialtyId}"
                                data-doctor-id="${d.id}">
                            <i class="bi bi-calendar2-check me-2"></i>Đặt lịch với bác sĩ này
                        </button>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</section>

<!-- Booking Modal (appears only after selecting a specialty or doctor) -->
<div class="modal fade" id="bookingModal" tabindex="-1" aria-labelledby="bookingModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg booking-modal-dialog modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content booking-modal-content">
            <div class="modal-header booking-modal-header p-4 align-items-start">
                <div>
                    <h3 class="h4 fw-bold mb-1" id="bookingModalLabel">PHIẾU ĐĂNG KÝ HẸN KHÁM BỆNH</h3>
                    <p class="mb-2 opacity-75">Vui lòng điền thông tin chính xác để phòng khám tiếp đón chu đáo</p>
                    <span id="modalSpecialtyBadge" class="badge bg-white text-primary px-3 py-2 fs-6 rounded-pill"></span>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Đóng"></button>
            </div>
            <div class="modal-body p-4 p-md-5">
                <c:if test="${not empty error}">
                    <div class="alert alert-danger d-flex align-items-center mb-4" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-2 fs-5"></i>
                        <div><c:out value="${error}"/></div>
                    </div>
                </c:if>

                <form action="book" method="post">
                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Họ và tên bệnh nhân <span class="text-danger">*</span></label>
                            <input type="text" name="patient_name" class="form-control form-control-lg"
                                   value="<c:out value='${param.patient_name}'/>" placeholder="Nguyễn Văn A" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Số điện thoại liên hệ <span class="text-danger">*</span></label>
                            <input type="tel" name="phone" class="form-control form-control-lg"
                                   value="<c:out value='${param.phone}'/>" placeholder="0912345678" required>
                        </div>
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Giới tính</label>
                            <select name="gender" class="form-select form-select-lg">
                                <option value="Nam" ${param.gender == 'Nam' ? 'selected' : ''}>Nam</option>
                                <option value="Nữ" ${param.gender == 'Nữ' ? 'selected' : ''}>Nữ</option>
                                <option value="Khác" ${param.gender == 'Khác' ? 'selected' : ''}>Khác</option>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Năm sinh</label>
                            <input type="number" name="birth_year" class="form-control form-control-lg"
                                   min="1900" max="2026" value="<c:out value='${param.birth_year}'/>" placeholder="1995">
                        </div>
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Chuyên khoa khám <span class="text-danger">*</span></label>
                            <select id="specialtySelect" name="specialty_id" class="form-select form-select-lg" required>
                                <option value="">-- Chọn chuyên khoa --</option>
                                <c:forEach items="${specialties}" var="s">
                                    <option value="${s.id}"
                                            data-name="<c:out value='${s.name}'/>"
                                            data-room="<c:out value='${s.roomNumber}'/>"
                                            ${param.specialty_id == s.id ? 'selected' : ''}>
                                        <c:out value="${s.name}"/>
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Chọn bác sĩ (tùy chọn)</label>
                            <select id="doctorSelect" name="doctor_id" class="form-select form-select-lg">
                                <option value="">-- Bác sĩ bất kỳ theo chuyên khoa --</option>
                                <c:forEach items="${doctors}" var="d">
                                    <option value="${d.id}"
                                            data-specialty="${d.specialtyId}"
                                            ${param.doctor_id == d.id ? 'selected' : ''}>
                                        <c:out value="${d.degree}"/> <c:out value="${d.fullName}"/>
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Ngày hẹn khám <span class="text-danger">*</span></label>
                            <input type="date" id="appointmentDate" name="appointment_date"
                                   class="form-control form-control-lg"
                                   value="<c:out value='${param.appointment_date}'/>" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Khung giờ hẹn <span class="text-danger">*</span></label>
                            <select name="appointment_time" class="form-select form-select-lg" required>
                                <option value="08:00 - 09:00" ${param.appointment_time == '08:00 - 09:00' ? 'selected' : ''}>08:00 - 09:00 (Sáng)</option>
                                <option value="09:00 - 10:00" ${param.appointment_time == '09:00 - 10:00' ? 'selected' : ''}>09:00 - 10:00 (Sáng)</option>
                                <option value="10:00 - 11:00" ${param.appointment_time == '10:00 - 11:00' ? 'selected' : ''}>10:00 - 11:00 (Sáng)</option>
                                <option value="14:00 - 15:00" ${param.appointment_time == '14:00 - 15:00' ? 'selected' : ''}>14:00 - 15:00 (Chiều)</option>
                                <option value="15:00 - 16:00" ${param.appointment_time == '15:00 - 16:00' ? 'selected' : ''}>15:00 - 16:00 (Chiều)</option>
                                <option value="16:00 - 17:00" ${param.appointment_time == '16:00 - 17:00' ? 'selected' : ''}>16:00 - 17:00 (Chiều)</option>
                            </select>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label">Mô tả triệu chứng / Lý do khám</label>
                        <textarea name="symptoms" rows="3" class="form-control form-control-lg"
                                  placeholder="Ví dụ: Đau họng, sốt nhẹ 2 ngày nay..."><c:out value="${param.symptoms}"/></textarea>
                    </div>

                    <div class="d-flex gap-3">
                        <button type="button" class="btn btn-outline-secondary btn-lg px-4" data-bs-dismiss="modal">
                            Đóng
                        </button>
                        <button type="submit" class="btn btn-primary btn-lg flex-grow-1 py-3 fs-5 fw-bold">
                            <i class="bi bi-send-check me-2"></i>Gửi Phiếu Đặt Lịch
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<footer class="clinic-footer text-center py-4 mt-auto">
    <div class="container">
        <div class="fw-semibold mb-1">PHÒNG KHÁM ĐA KHOA TRỰC TUYẾN</div>
        <div class="small text-white-50">
            &copy; 2026 Hệ thống Đặt lịch Khám bệnh Trực tuyến - Java Web MVC (Servlet / JSP / JDBC)
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    const specialtySelect = document.getElementById('specialtySelect');
    const doctorSelect = document.getElementById('doctorSelect');
    const appointmentDateInput = document.getElementById('appointmentDate');
    const modalSpecialtyBadge = document.getElementById('modalSpecialtyBadge');
    const bookingModalEl = document.getElementById('bookingModal');

    function updateSelectedSpecialtyBadge() {
        const selectedOption = specialtySelect.options[specialtySelect.selectedIndex];
        if (!selectedOption || !selectedOption.value) {
            modalSpecialtyBadge.textContent = 'Chưa chọn chuyên khoa';
            return;
        }
        const specName = selectedOption.getAttribute('data-name') || selectedOption.textContent.trim();
        const specRoom = selectedOption.getAttribute('data-room');
        modalSpecialtyBadge.textContent = specRoom ? (specName + ' - ' + specRoom) : specName;
    }

    function filterDoctorsBySpecialty() {
        const selectedSpecId = specialtySelect.value;
        const options = doctorSelect.querySelectorAll('option');
        let resetSelection = false;

        options.forEach(opt => {
            if (!opt.value) {
                opt.hidden = false;
                return;
            }
            const match = !selectedSpecId || opt.getAttribute('data-specialty') === selectedSpecId;
            opt.hidden = !match;
            if (!match && opt.selected) {
                resetSelection = true;
            }
        });

        if (resetSelection) {
            doctorSelect.value = '';
        }
    }

    function openBookingModal(specialtyId, doctorId) {
        if (specialtyId) {
            specialtySelect.value = String(specialtyId);
        }
        filterDoctorsBySpecialty();
        updateSelectedSpecialtyBadge();
        doctorSelect.value = doctorId ? String(doctorId) : '';
        bootstrap.Modal.getOrCreateInstance(bookingModalEl).show();
    }

    specialtySelect.addEventListener('change', function () {
        filterDoctorsBySpecialty();
        updateSelectedSpecialtyBadge();
    });

    document.querySelectorAll('.open-booking-btn').forEach(btn => {
        btn.addEventListener('click', function () {
            openBookingModal(
                this.getAttribute('data-specialty-id'),
                this.getAttribute('data-doctor-id')
            );
        });
    });

    (function initBookingForm() {
        const now = new Date();
        const yyyy = now.getFullYear();
        const mm = String(now.getMonth() + 1).padStart(2, '0');
        const dd = String(now.getDate()).padStart(2, '0');
        const today = yyyy + '-' + mm + '-' + dd;
        appointmentDateInput.min = today;
        if (!appointmentDateInput.value) {
            appointmentDateInput.value = today;
        }
        filterDoctorsBySpecialty();
        updateSelectedSpecialtyBadge();
    })();
</script>

<c:if test="${not empty error}">
<script>
    bootstrap.Modal.getOrCreateInstance(document.getElementById('bookingModal')).show();
</script>
</c:if>
</body>
</html>
