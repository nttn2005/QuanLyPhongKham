<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Chuyên Khoa Khám</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<c:if test="${empty sessionScope.account}">
    <c:redirect url="login"/>
</c:if>
<c:if test="${sessionScope.account.role != 1}">
    <c:redirect url="admin-appointment"/>
</c:if>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark px-3 shadow-sm">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="admin-appointment">
            <i class="bi bi-clipboard2-pulse me-2"></i>QUẢN TRỊ PHÒNG KHÁM
        </a>
        <div class="d-flex flex-wrap align-items-center gap-2 text-white">
            <a href="admin-appointment" class="btn btn-outline-light btn-sm">
                <i class="bi bi-calendar-week me-1"></i>Lịch hẹn
            </a>
            <a href="admin-specialty" class="btn btn-primary btn-sm">
                <i class="bi bi-list-ul me-1"></i>Quản lý Chuyên khoa
            </a>
            <a href="home" class="btn btn-outline-light btn-sm">
                <i class="bi bi-house me-1"></i>Trang chủ
            </a>
            <span class="ms-2 small">
                Xin chào, <strong><c:out value="${sessionScope.account.fullName}"/></strong>
            </span>
            <a href="logout" class="btn btn-outline-danger btn-sm ms-2">
                <i class="bi bi-box-arrow-right me-1"></i>Đăng xuất
            </a>
        </div>
    </div>
</nav>

<div class="container-fluid py-4">
    <div class="row g-4">
        <!-- Add / Edit Form -->
        <div class="col-lg-4">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white py-3">
                    <h5 class="mb-0 fw-bold text-primary">
                        <c:choose>
                            <c:when test="${not empty editSpecialty}">Cập Nhật Chuyên Khoa #${editSpecialty.id}</c:when>
                            <c:otherwise>Thêm Chuyên Khoa Mới</c:otherwise>
                        </c:choose>
                    </h5>
                </div>
                <div class="card-body">
                    <form action="admin-specialty" method="post">
                        <c:choose>
                            <c:when test="${not empty editSpecialty}">
                                <input type="hidden" name="action" value="update">
                                <input type="hidden" name="id" value="${editSpecialty.id}">
                            </c:when>
                            <c:otherwise>
                                <input type="hidden" name="action" value="add">
                            </c:otherwise>
                        </c:choose>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Tên chuyên khoa <span class="text-danger">*</span></label>
                            <input type="text" name="name" class="form-control"
                                   value="<c:out value='${editSpecialty.name}'/>" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Phí khám (VNĐ) <span class="text-danger">*</span></label>
                            <input type="number" name="fee" class="form-control" step="1000" min="0"
                                   value="${not empty editSpecialty ? editSpecialty.fee : ''}" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Phòng khám <span class="text-danger">*</span></label>
                            <input type="text" name="roomNumber" class="form-control"
                                   placeholder="Phòng 101 - Tầng 1"
                                   value="<c:out value='${editSpecialty.roomNumber}'/>" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Mô tả chi tiết</label>
                            <textarea name="description" rows="3" class="form-control"><c:out value="${editSpecialty.description}"/></textarea>
                        </div>
                        <div class="d-flex gap-2">
                            <button type="submit" class="btn btn-primary fw-semibold flex-grow-1">
                                <c:choose>
                                    <c:when test="${not empty editSpecialty}">Lưu thay đổi</c:when>
                                    <c:otherwise>Thêm chuyên khoa</c:otherwise>
                                </c:choose>
                            </button>
                            <c:if test="${not empty editSpecialty}">
                                <a href="admin-specialty" class="btn btn-outline-secondary">Hủy</a>
                            </c:if>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <!-- Specialties Table -->
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                    <h5 class="mb-0 fw-bold text-primary">Danh Sách Chuyên Khoa</h5>
                    <span class="text-muted small">Tổng: ${specialties.size()} chuyên khoa</span>
                </div>
                <div class="table-responsive">
                    <table class="table table-hover table-striped align-middle mb-0 small">
                        <thead class="table-primary">
                            <tr>
                                <th>ID</th>
                                <th>Tên chuyên khoa</th>
                                <th>Phòng khám</th>
                                <th>Phí khám</th>
                                <th>Mô tả</th>
                                <th class="text-end">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${specialties}" var="s">
                                <tr>
                                    <td class="fw-semibold">#${s.id}</td>
                                    <td class="fw-bold text-primary"><c:out value="${s.name}"/></td>
                                    <td><c:out value="${s.roomNumber}"/></td>
                                    <td class="fw-semibold text-success text-nowrap">
                                        <fmt:formatNumber value="${s.fee}" type="number" maxFractionDigits="0"/> VNĐ
                                    </td>
                                    <td><c:out value="${s.description}"/></td>
                                    <td class="text-end text-nowrap">
                                        <a href="admin-specialty?action=edit&id=${s.id}" class="btn btn-sm btn-outline-primary">Sửa</a>
                                        <a href="admin-specialty?action=delete&id=${s.id}" class="btn btn-sm btn-outline-danger"
                                           onclick="return confirm('Xóa chuyên khoa #${s.id}? Tất cả bác sĩ và lịch hẹn thuộc khoa này cũng sẽ bị ảnh hưởng.')">Xóa</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
