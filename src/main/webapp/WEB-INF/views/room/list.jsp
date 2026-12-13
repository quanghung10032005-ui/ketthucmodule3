<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách phòng trọ</title>
    <!-- Bootstrap 5.3 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet"
          integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
          crossorigin="anonymous">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">
    <style>
        body {
            background-color: #f4f6f9;
        }
        .table th,
        .table td {
            vertical-align: middle;
        }
        .required-star {
            color: #dc3545;
        }
        .note-cell {
            max-width: 240px;
            word-break: break-word;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-dark bg-primary shadow-sm mb-4">
    <div class="container">
        <a class="navbar-brand fw-semibold" href="${pageContext.request.contextPath}/rooms">
            <i class="bi bi-houses-fill me-2"></i>Hệ thống Quản lý Thuê Phòng Trọ
        </a>
    </div>
</nav>

<main class="container pb-5">
    <div class="card shadow-sm border-0">
        <div class="card-header bg-white py-3">
            <h4 class="mb-0 fw-bold text-dark">
                <i class="bi bi-list-ul me-2 text-primary"></i>Danh sách phòng trọ
            </h4>
        </div>

        <div class="card-body">
            <!-- Thông báo trạng thái thao tác -->
            <c:if test="${param.success == 'create'}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="bi bi-check-circle-fill me-2"></i>Thêm mới thông tin thuê trọ thành công!
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
            </c:if>
            <c:if test="${param.success == 'delete'}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="bi bi-check-circle-fill me-2"></i>Đã xóa thông tin thuê trọ được chọn!
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
            </c:if>
            <c:if test="${param.error == 'delete'}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="bi bi-exclamation-octagon-fill me-2"></i>Xóa thất bại, vui lòng thử lại!
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
            </c:if>

            <!-- Thanh công cụ: Tìm kiếm bên trái, Tạo mới bên phải -->
            <div class="row g-2 align-items-center justify-content-between mb-3">
                <div class="col-md-7 col-lg-6">
                    <form action="${pageContext.request.contextPath}/rooms" method="get" class="d-flex gap-2">
                        <div class="input-group">
                            <span class="input-group-text bg-white">
                                <i class="bi bi-search text-muted"></i>
                            </span>
                            <input type="text"
                                   class="form-control"
                                   name="keyword"
                                   value="<c:out value='${param.keyword}'/>"
                                   placeholder="Tìm mã phòng, tên người thuê, SĐT...">
                        </div>
                        <button type="submit" class="btn btn-outline-primary text-nowrap">
                            <i class="bi bi-search me-1"></i>Tìm kiếm
                        </button>
                        <c:if test="${not empty param.keyword}">
                            <a href="${pageContext.request.contextPath}/rooms"
                               class="btn btn-outline-secondary text-nowrap">
                                <i class="bi bi-x-circle me-1"></i>Xóa lọc
                            </a>
                        </c:if>
                    </form>
                </div>

                <div class="col-md-auto text-md-end">
                    <button type="button"
                            class="btn btn-primary"
                            data-bs-toggle="modal"
                            data-bs-target="#createRoomModal">
                        <i class="bi bi-plus-circle me-1"></i>Tạo mới
                    </button>
                </div>
            </div>

            <!-- Bảng danh sách phòng trọ (8 cột đúng thứ tự wireframe) -->
            <div class="table-responsive">
                <table class="table table-bordered table-hover align-middle mb-3">
                    <thead class="table-light text-center">
                    <tr>
                        <th style="width: 60px;">STT</th>
                        <th style="width: 130px;">Mã phòng trọ</th>
                        <th>Tên người thuê trọ</th>
                        <th style="width: 140px;">Số điện thoại</th>
                        <th style="width: 155px;">Ngày bắt đầu thuê</th>
                        <th style="width: 165px;">Hình thức thanh toán</th>
                        <th>Ghi chú</th>
                        <th style="width: 65px;">
                            <input type="checkbox"
                                   class="form-check-input"
                                   id="selectAllCheckbox"
                                   title="Chọn tất cả">
                        </th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${empty rooms}">
                            <tr>
                                <td colspan="8" class="text-center text-muted py-4">
                                    <i class="bi bi-inbox me-1"></i>Không tìm thấy thông tin thuê phòng trọ nào.
                                </td>
                            </tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="room" items="${rooms}" varStatus="loop">
                                <tr>
                                    <td class="text-center">${loop.index + 1}</td>
                                    <td class="text-center fw-semibold text-primary">
                                        <c:out value="${room.roomCode}"/>
                                    </td>
                                    <td><c:out value="${room.tenantName}"/></td>
                                    <td class="text-center"><c:out value="${room.phoneNumber}"/></td>
                                    <td class="text-center"><c:out value="${room.formattedStartDate}"/></td>
                                    <td class="text-center">
                                        <span class="badge text-bg-info bg-opacity-25 text-dark border">
                                            <c:out value="${room.paymentTypeName}"/>
                                        </span>
                                    </td>
                                    <td class="note-cell">
                                        <c:choose>
                                            <c:when test="${not empty room.note}">
                                                <c:out value="${room.note}"/>
                                            </c:when>
                                            <c:otherwise>....</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-center">
                                        <input type="checkbox"
                                               class="form-check-input room-checkbox"
                                               value="${room.id}"
                                               data-code="<c:out value='${room.roomCode}'/>">
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>

            <!-- Nút Xóa ở góc dưới phải bảng -->
            <div class="d-flex justify-content-end">
                <button type="button" id="btnOpenDeleteModal" class="btn btn-danger">
                    <i class="bi bi-trash3 me-1"></i>Xóa
                </button>
            </div>
        </div>
    </div>
</main>

<!-- ========================================================================== -->
<!-- MODAL 1: TẠO THÔNG TIN THUÊ TRỌ                                            -->
<!-- ========================================================================== -->
<div class="modal fade" id="createRoomModal" tabindex="-1" aria-labelledby="createRoomModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form id="createRoomForm"
                  action="${pageContext.request.contextPath}/rooms"
                  method="post"
                  novalidate>
                <input type="hidden" name="action" value="create">

                <div class="modal-header bg-primary text-white">
                    <h5 class="modal-title" id="createRoomModalLabel">
                        <i class="bi bi-plus-square me-2"></i>Tạo thông tin thuê trọ
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Đóng"></button>
                </div>

                <div class="modal-body">
                    <!-- 1. Mã phòng trọ -->
                    <div class="mb-3">
                        <label for="roomCode" class="form-label fw-semibold">Mã phòng trọ</label>
                        <input type="text"
                               class="form-control bg-light"
                               id="roomCode"
                               value="<c:out value='${nextRoomCode}'/>"
                               disabled
                               readonly>
                    </div>

                    <!-- 2. Tên người thuê -->
                    <div class="mb-3">
                        <label for="tenantName" class="form-label fw-semibold">
                            Tên người thuê <span class="required-star">*</span>
                        </label>
                        <input type="text"
                               class="form-control ${not empty errors.tenantName ? 'is-invalid' : ''}"
                               id="tenantName"
                               name="tenantName"
                               value="<c:out value='${oldRoom.tenantName}'/>"
                               minlength="5"
                               maxlength="50"
                               placeholder="Nhập tên người thuê (5 - 50 ký tự)"
                               required>
                        <div class="invalid-feedback" id="tenantNameError">
                            <c:out value="${errors.tenantName}"/>
                        </div>
                    </div>

                    <!-- 3. Số điện thoại -->
                    <div class="mb-3">
                        <label for="phoneNumber" class="form-label fw-semibold">
                            Số điện thoại <span class="required-star">*</span>
                        </label>
                        <input type="text"
                               class="form-control ${not empty errors.phoneNumber ? 'is-invalid' : ''}"
                               id="phoneNumber"
                               name="phoneNumber"
                               value="<c:out value='${oldRoom.phoneNumber}'/>"
                               maxlength="10"
                               inputmode="numeric"
                               placeholder="Nhập đúng 10 chữ số (VD: 0912345678)"
                               required>
                        <div class="invalid-feedback" id="phoneNumberError">
                            <c:out value="${errors.phoneNumber}"/>
                        </div>
                    </div>

                    <!-- 4. Ngày bắt đầu thuê -->
                    <div class="mb-3">
                        <label for="startDate" class="form-label fw-semibold">
                            Ngày bắt đầu thuê <span class="required-star">*</span>
                        </label>
                        <input type="date"
                               class="form-control ${not empty errors.startDate ? 'is-invalid' : ''}"
                               id="startDate"
                               name="startDate"
                               min="${today}"
                               value="<c:out value='${not empty oldStartDate ? oldStartDate : today}'/>"
                               required>
                        <div class="form-text">Định dạng hiển thị: dd-mm-yyyy (không được chọn ngày quá khứ).</div>
                        <div class="invalid-feedback" id="startDateError">
                            <c:out value="${errors.startDate}"/>
                        </div>
                    </div>

                    <!-- 5. Hình thức thanh toán -->
                    <div class="mb-3">
                        <label for="paymentTypeId" class="form-label fw-semibold">
                            Hình thức thanh toán <span class="required-star">*</span>
                        </label>
                        <select class="form-select ${not empty errors.paymentTypeId ? 'is-invalid' : ''}"
                                id="paymentTypeId"
                                name="paymentTypeId"
                                required>
                            <option value="">-- Chọn hình thức thanh toán --</option>
                            <c:forEach var="pt" items="${paymentTypes}">
                                <option value="${pt.id}" ${oldRoom.paymentTypeId == pt.id ? 'selected' : ''}>
                                    <c:out value="${pt.name}"/>
                                </option>
                            </c:forEach>
                        </select>
                        <div class="invalid-feedback" id="paymentTypeIdError">
                            <c:out value="${errors.paymentTypeId}"/>
                        </div>
                    </div>

                    <!-- 6. Ghi chú -->
                    <div class="mb-2">
                        <label for="note" class="form-label fw-semibold">Ghi chú</label>
                        <textarea class="form-control ${not empty errors.note ? 'is-invalid' : ''}"
                                  id="note"
                                  name="note"
                                  rows="3"
                                  maxlength="200"
                                  placeholder="Nhập ghi chú (tối đa 200 ký tự, không bắt buộc)"><c:out value="${oldRoom.note}"/></textarea>
                        <div class="invalid-feedback" id="noteError">
                            <c:out value="${errors.note}"/>
                        </div>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-check-lg me-1"></i>Tạo mới
                    </button>
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                        Hủy
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- ========================================================================== -->
<!-- MODAL 2: POPUP XÁC NHẬN XÓA                                                -->
<!-- ========================================================================== -->
<div class="modal fade" id="deleteConfirmModal" tabindex="-1" aria-labelledby="deleteConfirmModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form id="deleteRoomsForm" action="${pageContext.request.contextPath}/rooms" method="post">
                <input type="hidden" name="action" value="delete">
                <div id="deleteRoomIdsContainer"></div>

                <div class="modal-header bg-danger text-white" id="deleteModalHeader">
                    <h5 class="modal-title" id="deleteConfirmModalLabel">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i>Xác nhận xóa
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Đóng"></button>
                </div>

                <div class="modal-body">
                    <p class="mb-0 fs-6" id="deleteConfirmMessage"></p>
                </div>

                <div class="modal-footer">
                    <button type="submit" id="btnConfirmDeleteYes" class="btn btn-danger">Có</button>
                    <button type="button" id="btnConfirmDeleteNo" class="btn btn-secondary" data-bs-dismiss="modal">Không</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Bootstrap 5.3 JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"></script>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        // 1. Chọn tất cả / bỏ chọn tất cả checkbox
        const selectAllCheckbox = document.getElementById('selectAllCheckbox');
        const roomCheckboxes = document.querySelectorAll('.room-checkbox');

        if (selectAllCheckbox) {
            selectAllCheckbox.addEventListener('change', function () {
                roomCheckboxes.forEach(function (cb) {
                    cb.checked = selectAllCheckbox.checked;
                });
            });
        }

        roomCheckboxes.forEach(function (cb) {
            cb.addEventListener('change', function () {
                selectAllCheckbox.checked = roomCheckboxes.length > 0 &&
                    Array.from(roomCheckboxes).every(function (item) { return item.checked; });
            });
        });

        // 2. Xử lý nút Xóa -> mở #deleteConfirmModal (không dùng alert/confirm mặc định)
        const btnOpenDeleteModal = document.getElementById('btnOpenDeleteModal');
        const deleteConfirmModal = new bootstrap.Modal(document.getElementById('deleteConfirmModal'));
        const deleteConfirmMessage = document.getElementById('deleteConfirmMessage');
        const deleteRoomIdsContainer = document.getElementById('deleteRoomIdsContainer');
        const btnConfirmDeleteYes = document.getElementById('btnConfirmDeleteYes');

        btnOpenDeleteModal.addEventListener('click', function () {
            const checkedBoxes = Array.from(document.querySelectorAll('.room-checkbox:checked'));
            deleteRoomIdsContainer.innerHTML = '';

            if (checkedBoxes.length === 0) {
                deleteConfirmMessage.textContent = 'Vui lòng chọn ít nhất một phòng trọ cần xóa!';
                btnConfirmDeleteYes.classList.add('d-none');
                deleteConfirmModal.show();
                return;
            }

            const selectedCodes = checkedBoxes.map(function (cb) {
                return cb.getAttribute('data-code');
            });

            deleteConfirmMessage.textContent =
                'Bạn có muốn xóa thông tin thuê trọ ' + selectedCodes.join(', ') + ' hay không?';
            btnConfirmDeleteYes.classList.remove('d-none');

            checkedBoxes.forEach(function (cb) {
                const hiddenInput = document.createElement('input');
                hiddenInput.type = 'hidden';
                hiddenInput.name = 'roomIds';
                hiddenInput.value = cb.value;
                deleteRoomIdsContainer.appendChild(hiddenInput);
            });

            deleteConfirmModal.show();
        });

        // 3. Validate Client-side cho Modal Tạo mới (#createRoomForm)
        const createRoomForm = document.getElementById('createRoomForm');
        const tenantNameInput = document.getElementById('tenantName');
        const phoneNumberInput = document.getElementById('phoneNumber');
        const startDateInput = document.getElementById('startDate');
        const paymentTypeInput = document.getElementById('paymentTypeId');
        const noteInput = document.getElementById('note');

        const tenantNameRegex = /^[\p{L}\s]{5,50}$/u;
        const phoneNumberRegex = /^[0-9]{10}$/;
        const todayStr = '<c:out value="${today}"/>';

        function setFieldError(inputEl, errorElId, message) {
            const errorEl = document.getElementById(errorElId);
            if (message) {
                inputEl.classList.add('is-invalid');
                errorEl.textContent = message;
                return false;
            }
            inputEl.classList.remove('is-invalid');
            errorEl.textContent = '';
            return true;
        }

        function getTodayIso() {
            if (todayStr) {
                return todayStr;
            }
            const now = new Date();
            const yyyy = now.getFullYear();
            const mm = String(now.getMonth() + 1).padStart(2, '0');
            const dd = String(now.getDate()).padStart(2, '0');
            return yyyy + '-' + mm + '-' + dd;
        }

        createRoomForm.addEventListener('submit', function (event) {
            let valid = true;

            const tenantName = tenantNameInput.value.trim();
            if (!tenantName) {
                valid = setFieldError(tenantNameInput, 'tenantNameError',
                    'Tên người thuê không được để trống.') && valid;
            } else if (!tenantNameRegex.test(tenantName)) {
                valid = setFieldError(tenantNameInput, 'tenantNameError',
                    'Tên người thuê phải từ 5 đến 50 ký tự, chỉ chứa chữ cái và khoảng trắng, không chứa số hay ký tự đặc biệt.') && valid;
            } else {
                setFieldError(tenantNameInput, 'tenantNameError', '');
            }

            const phoneNumber = phoneNumberInput.value.trim();
            if (!phoneNumber) {
                valid = setFieldError(phoneNumberInput, 'phoneNumberError',
                    'Số điện thoại không được để trống.') && valid;
            } else if (!phoneNumberRegex.test(phoneNumber)) {
                valid = setFieldError(phoneNumberInput, 'phoneNumberError',
                    'Số điện thoại chỉ gồm ký tự số và đúng 10 chữ số.') && valid;
            } else {
                setFieldError(phoneNumberInput, 'phoneNumberError', '');
            }

            const startDate = startDateInput.value.trim();
            const minDate = getTodayIso();
            if (!startDate) {
                valid = setFieldError(startDateInput, 'startDateError',
                    'Ngày bắt đầu thuê không được để trống.') && valid;
            } else if (startDate < minDate) {
                valid = setFieldError(startDateInput, 'startDateError',
                    'Ngày bắt đầu thuê không được nhỏ hơn ngày hiện tại.') && valid;
            } else {
                setFieldError(startDateInput, 'startDateError', '');
            }

            const paymentTypeId = paymentTypeInput.value;
            if (!paymentTypeId) {
                valid = setFieldError(paymentTypeInput, 'paymentTypeIdError',
                    'Vui lòng chọn hình thức thanh toán.') && valid;
            } else {
                setFieldError(paymentTypeInput, 'paymentTypeIdError', '');
            }

            const note = noteInput.value.trim();
            if (note.length > 200) {
                valid = setFieldError(noteInput, 'noteError',
                    'Ghi chú không được vượt quá 200 ký tự.') && valid;
            } else {
                setFieldError(noteInput, 'noteError', '');
            }

            if (!valid) {
                event.preventDefault();
                event.stopPropagation();
            }
        });
    });
</script>

<!-- Tự động mở lại Modal Tạo mới nếu có lỗi Validation từ Server -->
<c:if test="${openCreateModal == true}">
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const createRoomModal = new bootstrap.Modal(document.getElementById('createRoomModal'));
            createRoomModal.show();
        });
    </script>
</c:if>

</body>
</html>
