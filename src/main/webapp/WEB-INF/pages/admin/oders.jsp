<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<t:pageTemplate pageTitle="Orders History - Campus Self-Order">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h1 class="mb-0">Orders History</h1>
        <span class="text-muted">Total: ${totalOrders} order(s)</span>
    </div>

    <div class="card mb-4">
        <div class="card-body">
            <form method="get" action="${pageContext.request.contextPath}/admin/Orders" class="row g-3 align-items-end">
                <div class="col-md-4">
                    <label for="date" class="form-label">Filter by Day</label>
                    <input type="date" id="date" name="date" class="form-control" value="${selectedDate}">
                </div>
                <div class="col-md-4">
                    <label for="sort" class="form-label">Sort by Date/Time</label>
                    <select id="sort" name="sort" class="form-select">
                        <option value="desc" ${selectedSort ne 'asc' ? 'selected' : ''}>Newest first (DESC)</option>
                        <option value="asc" ${selectedSort eq 'asc' ? 'selected' : ''}>Oldest first (ASC)</option>
                    </select>
                </div>
                <div class="col-md-4 d-flex gap-2">
                    <button type="submit" class="btn btn-primary">Filter</button>
                    <a href="${pageContext.request.contextPath}/admin/Orders" class="btn btn-outline-secondary">Clear</a>
                </div>
            </form>
        </div>
    </div>

    <div class="table-responsive">
        <table class="table table-bordered align-middle">
            <thead class="table-light">
            <tr>
                <th>ID</th>
                <th>Date / Time</th>
                <th>Items</th>
                <th>Badge</th>
                <th class="text-end">Subtotal</th>
                <th class="text-end">Discount</th>
                <th class="text-end">Final Total</th>
                <th>Status</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="order" items="${orders}">
                <tr>
                    <td>#${order.id}</td>
                    <td>${formattedDates[order.id]}</td>
                    <td>
                        <c:forEach var="line" items="${order.items}" varStatus="st">
                            ${line.quantity}x ${line.itemName}<c:if test="${!st.last}">, </c:if>
                        </c:forEach>
                    </td>
                    <td>${not empty order.badgeCode ? order.badgeCode : '-'}</td>
                    <td class="text-end">
                        <fmt:formatNumber value="${order.subtotal}" minFractionDigits="2" maxFractionDigits="2" /> RON
                    </td>
                    <td class="text-end text-success">
                        -<fmt:formatNumber value="${order.discountAmount}" minFractionDigits="2" maxFractionDigits="2" /> RON
                    </td>
                    <td class="text-end fw-bold">
                        <fmt:formatNumber value="${order.finalTotal}" minFractionDigits="2" maxFractionDigits="2" /> RON
                    </td>
                    <td><span class="badge bg-secondary">${order.status}</span></td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>

    <c:if test="${totalPages > 1}">
        <nav class="mt-3">
            <ul class="pagination justify-content-center">
                <li class="page-item ${currentPage <= 1 ? 'disabled' : ''}">
                    <a class="page-link"
                       href="${pageContext.request.contextPath}/admin/Orders?page=${currentPage - 1}&sort=${selectedSort}&date=${selectedDate}">
                        Previous
                    </a>
                </li>
                <c:forEach var="p" begin="1" end="${totalPages}">
                    <li class="page-item ${p eq currentPage ? 'active' : ''}">
                        <a class="page-link"
                           href="${pageContext.request.contextPath}/admin/Orders?page=${p}&sort=${selectedSort}&date=${selectedDate}">
                                ${p}
                        </a>
                    </li>
                </c:forEach>
                <li class="page-item ${currentPage >= totalPages ? 'disabled' : ''}">
                    <a class="page-link"
                       href="${pageContext.request.contextPath}/admin/Orders?page=${currentPage + 1}&sort=${selectedSort}&date=${selectedDate}">
                        Next
                    </a>
                </li>
            </ul>
        </nav>
    </c:if>
</t:pageTemplate>