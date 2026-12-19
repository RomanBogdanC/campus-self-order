<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<t:pageTemplate pageTitle="Statistics - Campus Self-Order">
    <h1 class="mb-4">Daily Sales Statistics</h1>

    <div class="card mb-4">
        <div class="card-body">
            <form method="get" action="${pageContext.request.contextPath}/admin/Stats" class="row g-2 align-items-end">
                <div class="col-md-4">
                    <label for="date" class="form-label">Select Date</label>
                    <input type="date" id="date" name="date" class="form-control" value="${selectedDate}">
                </div>
                <div class="col-auto">
                    <button type="submit" class="btn btn-primary">Show Stats</button>
                    <a href="${pageContext.request.contextPath}/admin/Stats" class="btn btn-outline-secondary">Today</a>
                </div>
            </form>
        </div>
    </div>

    <div class="card mb-4">
        <div class="card-body d-flex justify-content-between align-items-center">
            <div>
                <h5 class="card-title mb-1">Total Sales</h5>
                <small class="text-muted">Date: ${formattedSelectedDate}</small>
            </div>
            <span class="fs-3 fw-bold text-primary">
                <fmt:formatNumber value="${totalSales}" minFractionDigits="2" maxFractionDigits="2" /> RON
            </span>
        </div>
    </div>

    <div class="card mb-4">
        <div class="card-header">Sales by Menu Item (${formattedSelectedDate})</div>
        <div class="card-body">
            <c:choose>
                <c:when test="${empty itemStats}">
                    <p class="text-muted mb-0">No items sold on this date.</p>
                </c:when>
                <c:otherwise>
                    <table class="table table-sm mb-0">
                        <thead>
                        <tr>
                            <th>Item</th>
                            <th class="text-end">Quantity</th>
                            <th class="text-end">Revenue</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="row" items="${itemStats}">
                            <tr>
                                <td>${row.itemName}</td>
                                <td class="text-end">${row.totalQuantity}</td>
                                <td class="text-end">
                                    <fmt:formatNumber value="${row.totalRevenue}" minFractionDigits="2" maxFractionDigits="2" /> RON
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <div class="card">
        <div class="card-header">Sales by Badge ID (${formattedSelectedDate})</div>
        <div class="card-body">
            <c:choose>
                <c:when test="${empty badgeStats}">
                    <p class="text-muted mb-0">No badge orders on this date.</p>
                </c:when>
                <c:otherwise>
                    <table class="table table-sm mb-0">
                        <thead>
                        <tr>
                            <th>Badge ID</th>
                            <th class="text-end">Orders</th>
                            <th class="text-end">Total Spent</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="row" items="${badgeStats}">
                            <tr>
                                <td>${row.badgeCode}</td>
                                <td class="text-end">${row.orderCount}</td>
                                <td class="text-end">
                                    <fmt:formatNumber value="${row.totalSpent}" minFractionDigits="2" maxFractionDigits="2" /> RON
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</t:pageTemplate>