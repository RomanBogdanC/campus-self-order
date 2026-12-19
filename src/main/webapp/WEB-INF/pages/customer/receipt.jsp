<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<t:pageTemplate pageTitle="Receipt - Campus Self-Order">
    <div class="row justify-content-center">
        <div class="col-md-7">
            <div class="card">
                <div class="card-body p-4">
                    <div class="text-center mb-4">
                        <h3 class="mb-1">Campus Self-Order</h3>
                        <p class="text-muted mb-0">Order Receipt</p>
                    </div>

                    <div class="d-flex justify-content-between mb-1">
                        <span><strong>Order #:</strong> ${order.id}</span>
                        <span><strong>Status:</strong> <span class="badge bg-primary">${order.status}</span></span>
                    </div>
                    <div class="d-flex justify-content-between mb-3">
                        <span><strong>Order #:</strong> ${formattedOrderDate}</span>
                        <c:if test="${not empty order.badgeCode}">
                            <span><strong>Badge:</strong> ${order.badgeCode}</span>
                        </c:if>
                    </div>

                    <table class="table table-sm mb-3">
                        <thead>
                        <tr>
                            <th>Item</th>
                            <th class="text-center">Qty</th>
                            <th class="text-end">Price</th>
                            <th class="text-end">Total</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="line" items="${order.items}">
                            <tr>
                                <td>${line.itemName}</td>
                                <td class="text-center">${line.quantity}</td>
                                <td class="text-end">
                                    <fmt:formatNumber value="${line.unitPrice}" minFractionDigits="2" maxFractionDigits="2" /> RON
                                </td>
                                <td class="text-end">
                                    <fmt:formatNumber value="${line.lineTotal}" minFractionDigits="2" maxFractionDigits="2" /> RON
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>

                    <div class="d-flex justify-content-between mb-1">
                        <span>Subtotal:</span>
                        <span><fmt:formatNumber value="${order.subtotal}" minFractionDigits="2" maxFractionDigits="2" /> RON</span>
                    </div>
                    <div class="d-flex justify-content-between mb-1 text-success">
                        <span>Discount:</span>
                        <span>-<fmt:formatNumber value="${order.discountAmount}" minFractionDigits="2" maxFractionDigits="2" /> RON</span>
                    </div>
                    <hr>
                    <div class="d-flex justify-content-between fs-5 fw-bold mb-4">
                        <span>Final Total:</span>
                        <span><fmt:formatNumber value="${order.finalTotal}" minFractionDigits="2" maxFractionDigits="2" /> RON</span>
                    </div>

                    <p class="text-center text-muted small mb-4">
                        Thank you for your order. Please pick it up at the counter.
                    </p>

                    <div class="d-flex justify-content-between no-print">
                        <button type="button" class="btn btn-outline-secondary" onclick="window.print()">
                            Print Receipt
                        </button>
                        <a href="${pageContext.request.contextPath}/Menu" class="btn btn-primary">New Order</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</t:pageTemplate>