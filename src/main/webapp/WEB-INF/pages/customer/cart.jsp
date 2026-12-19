<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<t:pageTemplate pageTitle="Cart - Campus Self-Order">
    <h1 class="mb-4">Shopping Cart</h1>

    <c:if test="${not empty cartMessage}">
        <div class="alert alert-success alert-dismissible fade show">
                ${cartMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:if test="${not empty cartWarning}">
        <div class="alert alert-warning alert-dismissible fade show">
                ${cartWarning}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:choose>
        <c:when test="${empty cartItems}">
            <div class="alert alert-info">Your cart is empty.</div>
            <a href="${pageContext.request.contextPath}/Menu" class="btn btn-primary">Browse Menu</a>
        </c:when>
        <c:otherwise>
            <div class="table-responsive mb-4">
                <table class="table table-bordered align-middle">
                    <thead class="table-light">
                    <tr>
                        <th>Item</th>
                        <th class="text-end">Unit Price</th>
                        <th style="width: 210px;">Quantity</th>
                        <th class="text-end">Line Total</th>
                        <th class="text-center" style="width: 100px;">Action</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="cartItem" items="${cartItems}">
                        <tr>
                            <td>${cartItem.name}</td>
                            <td class="text-end">
                                <fmt:formatNumber value="${cartItem.unitPrice}" minFractionDigits="2" maxFractionDigits="2" /> RON
                            </td>
                            <td>
                                <form method="post" action="${pageContext.request.contextPath}/Cart" class="d-flex gap-2 m-0">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="itemId" value="${cartItem.menuItemId}">
                                    <input type="number" name="quantity" value="${cartItem.quantity}" min="1"
                                           class="form-control form-control-sm" style="width: 75px;">
                                    <button type="submit" class="btn btn-outline-primary btn-sm">Update</button>
                                </form>
                            </td>
                            <td class="text-end">
                                <fmt:formatNumber value="${cartItem.lineTotal}" minFractionDigits="2" maxFractionDigits="2" /> RON
                            </td>
                            <td class="text-center">
                                <form method="post" action="${pageContext.request.contextPath}/Cart" class="m-0">
                                    <input type="hidden" name="action" value="remove">
                                    <input type="hidden" name="itemId" value="${cartItem.menuItemId}">
                                    <button type="submit" class="btn btn-outline-danger btn-sm">Remove</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="row g-4">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-body">
                            <h5 class="card-title">Academic Discount</h5>
                            <p class="text-muted small">Student (10%) or Professor (15%) Badge ID.</p>
                            <form method="post" action="${pageContext.request.contextPath}/Cart" class="d-flex gap-2">
                                <input type="hidden" name="action" value="applyBadge">
                                <input type="text" name="badgeCode" class="form-control"
                                       placeholder="Badge ID" value="${appliedBadgeCode}">
                                <button type="submit" class="btn btn-secondary">Apply</button>
                            </form>
                            <c:if test="${not empty academicMember}">
                                <div class="mt-2 text-success small">
                                    Applied: <strong>${academicMember.badgeCode}</strong> (${academicMember.fullName})
                                </div>
                            </c:if>
                        </div>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="card">
                        <div class="card-body">
                            <h5 class="card-title">Order Summary</h5>
                            <div class="d-flex justify-content-between mb-2">
                                <span>Subtotal:</span>
                                <span><fmt:formatNumber value="${subtotal}" minFractionDigits="2" maxFractionDigits="2" /> RON</span>
                            </div>
                            <div class="d-flex justify-content-between mb-2 text-success">
                                <span>Discount:</span>
                                <span>-<fmt:formatNumber value="${discountAmount}" minFractionDigits="2" maxFractionDigits="2" /> RON</span>
                            </div>
                            <hr>
                            <div class="d-flex justify-content-between fs-5 fw-bold mb-3">
                                <span>Total:</span>
                                <span><fmt:formatNumber value="${finalTotal}" minFractionDigits="2" maxFractionDigits="2" /> RON</span>
                            </div>
                            <div class="d-flex justify-content-between gap-2">
                                <a href="${pageContext.request.contextPath}/Menu" class="btn btn-outline-secondary">Continue Shopping</a>
                                <a href="${pageContext.request.contextPath}/Checkout" class="btn btn-success">Proceed to Payment</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</t:pageTemplate>