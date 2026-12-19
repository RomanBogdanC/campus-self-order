<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<t:pageTemplate pageTitle="Menu Items - Campus Self-Order">
    <h1 class="mb-4">Manage Menu Items</h1>

    <c:if test="${not empty adminMessage}">
        <div class="alert alert-success alert-dismissible fade show">
                ${adminMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:if test="${not empty adminError}">
        <div class="alert alert-danger alert-dismissible fade show">
                ${adminError}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/admin/Items">
        <div class="mb-3 d-flex gap-2">
            <a href="${pageContext.request.contextPath}/admin/AddItem" class="btn btn-primary">Add Item</a>
            <button type="submit" class="btn btn-danger">Delete Items</button>
        </div>

        <div class="table-responsive">
            <table class="table table-bordered align-middle">
                <thead class="table-light">
                <tr>
                    <th style="width: 45px;"></th>
                    <th>Name</th>
                    <th>Category</th>
                    <th class="text-end">Price</th>
                    <th class="text-center">Stock</th>
                    <th style="width: 90px;">Action</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="item" items="${items}">
                    <tr>
                        <td class="text-center">
                            <input type="checkbox" name="item_ids" value="${item.id}" class="form-check-input">
                        </td>
                        <td>
                            <strong>${item.name}</strong>
                            <c:if test="${not empty item.description}">
                                <div class="text-muted small">${item.description}</div>
                            </c:if>
                        </td>
                        <td>${item.categoryName}</td>
                        <td class="text-end">
                            <fmt:formatNumber value="${item.price}" minFractionDigits="2" maxFractionDigits="2" /> RON
                        </td>
                        <td class="text-center">
                            <span class="badge ${item.stock > 0 ? 'bg-success' : 'bg-danger'}">${item.stock}</span>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/admin/EditItem?id=${item.id}"
                               class="btn btn-outline-secondary btn-sm">Edit</a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </form>
</t:pageTemplate>