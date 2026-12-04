<%@page pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar navbar-expand-lg navbar-dark clinic-navbar py-3">
    <div class="container">
        <a class="navbar-brand fw-bold d-flex align-items-center gap-2" href="home">
            <i class="bi bi-hospital fs-3"></i>
            <span>PHÒNG KHÁM ĐA KHOA TRỰC TUYẾN</span>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNavbar"
                aria-controls="mainNavbar" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="mainNavbar">
            <ul class="navbar-nav ms-auto align-items-lg-center gap-2 mt-3 mt-lg-0">
                <li class="nav-item">
                    <a class="nav-link text-white" href="home#doctors-section">
                        <i class="bi bi-calendar2-plus me-1"></i>Đặt lịch khám
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link text-white" href="lookup">
                        <i class="bi bi-search me-1"></i>Tra cứu lịch hẹn
                    </a>
                </li>
                <c:choose>
                    <c:when test="${not empty sessionScope.account}">
                        <li class="nav-item">
                            <a class="btn btn-light px-3 py-2 fw-semibold text-primary" href="admin-appointment">
                                <i class="bi bi-speedometer2 me-1"></i>Quản trị (<c:out value="${sessionScope.account.username}"/>)
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="btn btn-outline-light px-3 py-2" href="logout">
                                <i class="bi bi-box-arrow-right me-1"></i>Đăng xuất
                            </a>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item">
                            <a class="btn btn-outline-light px-3 py-2" href="login">
                                <i class="bi bi-person-badge me-1"></i>Bác sĩ / Đăng nhập
                            </a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>
