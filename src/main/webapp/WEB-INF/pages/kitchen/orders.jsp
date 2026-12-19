<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<t:pageTemplate pageTitle="Kitchen Orders - Campus Self-Order">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h1 class="mb-0">Active Kitchen Orders</h1>
        <a href="${pageContext.request.contextPath}/kitchen/Orders" class="btn btn-outline-secondary btn-sm">
            Refresh
        </a>
    </div>

    <c:if test="${not empty kitchenMessage}">
        <div class="alert alert-success alert-dismissible fade show">
                ${kitchenMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:if test="${not empty kitchenError}">
        <div class="alert alert-danger alert-dismissible fade show">
                ${kitchenError}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:choose>
        <c:when test="${empty orders}">
            <div class="alert alert-info">No active orders right now.</div>
        </c:when>
        <c:otherwise>
            <div class="table-responsive">
                <table class="table table-bordered align-middle">
                    <thead class="table-light">
                    <tr>
                        <th>Order #</th>
                        <th>Time</th>
                        <th>Items</th>
                        <th>Status</th>
                        <th style="width: 170px;">Action</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="order" items="${orders}">
                        <tr>
                            <td><strong>#${order.id}</strong></td>
                            <td>${formattedDates[order.id]}</td>
                            <td>
                                <ul class="list-unstyled mb-0">
                                    <c:forEach var="line" items="${order.items}">
                                        <li>${line.quantity}x ${line.itemName}</li>
                                    </c:forEach>
                                </ul>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${order.status eq 'NEW'}">
                                        <span class="badge bg-primary">NEW</span>
                                    </c:when>
                                    <c:when test="${order.status eq 'PREPARING'}">
                                        <span class="badge bg-warning text-dark">PREPARING</span>
                                    </c:when>
                                    <c:when test="${order.status eq 'READY'}">
                                        <span class="badge bg-success">READY</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-secondary">${order.status}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <form method="post" action="${pageContext.request.contextPath}/kitchen/Orders" class="m-0">
                                    <input type="hidden" name="orderId" value="${order.id}">
                                    <c:choose>
                                        <c:when test="${order.status eq 'NEW'}">
                                            <input type="hidden" name="newStatus" value="PREPARING">
                                            <button type="submit" class="btn btn-warning btn-sm w-100">Start Preparing</button>
                                        </c:when>
                                        <c:when test="${order.status eq 'PREPARING'}">
                                            <input type="hidden" name="newStatus" value="READY">
                                            <button type="submit" class="btn btn-success btn-sm w-100">Mark Ready</button>
                                        </c:when>
                                        <c:when test="${order.status eq 'READY'}">
                                            <input type="hidden" name="newStatus" value="PICKED_UP">
                                            <button type="submit" class="btn btn-dark btn-sm w-100">Mark Picked Up</button>
                                        </c:when>
                                    </c:choose>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</t:pageTemplate>