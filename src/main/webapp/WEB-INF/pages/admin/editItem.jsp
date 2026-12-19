<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<t:pageTemplate pageTitle="Edit Item - Campus Self-Order">
    <h1 class="mb-4">Edit Menu Item</h1>

    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger">${errorMessage}</div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/admin/EditItem" class="row g-3">
        <input type="hidden" name="id" value="${item.id}">

        <div class="col-md-6">
            <label for="name" class="form-label">Name</label>
            <input type="text" id="name" name="name" class="form-control" value="${item.name}" required>
        </div>

        <div class="col-md-6">
            <label for="categoryId" class="form-label">Category</label>
            <select id="categoryId" name="categoryId" class="form-select" required>
                <c:forEach var="category" items="${categories}">
                    <option value="${category.id}" ${category.id eq item.categoryId ? 'selected' : ''}>
                            ${category.name}
                    </option>
                </c:forEach>
            </select>
        </div>

        <div class="col-12">
            <label for="description" class="form-label">Description</label>
            <textarea id="description" name="description" rows="2" class="form-control">${item.description}</textarea>
        </div>

        <div class="col-md-4">
            <label for="price" class="form-label">Price (RON)</label>
            <input type="number" step="0.01" min="0" id="price" name="price" class="form-control" value="${item.price}" required>
        </div>

        <div class="col-md-4">
            <label for="stock" class="form-label">Stock</label>
            <input type="number" min="0" id="stock" name="stock" class="form-control" value="${item.stock}" required>
        </div>

        <div class="col-md-4">
            <label for="imageUrl" class="form-label">Image URL (optional)</label>
            <input type="text" id="imageUrl" name="imageUrl" class="form-control" value="${item.imageUrl}">
        </div>

        <div class="col-12">
            <button type="submit" class="btn btn-primary">Update Item</button>
            <a href="${pageContext.request.contextPath}/admin/Items" class="btn btn-outline-secondary">Cancel</a>
        </div>
    </form>
</t:pageTemplate>