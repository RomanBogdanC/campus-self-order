<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<t:pageTemplate pageTitle="Categories - Campus Self-Order">
    <h1 class="mb-4">Manage Categories</h1>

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

    <div class="card mb-4">
        <div class="card-body">
            <h5 class="card-title">Add Category</h5>
            <form method="post" action="${pageContext.request.contextPath}/admin/Categories" class="row g-2">
                <input type="hidden" name="action" value="add">
                <div class="col-md-6">
                    <input type="text" name="name" class="form-control" placeholder="Category name (e.g. Burgers)" required>
                </div>
                <div class="col-auto">
                    <button type="submit" class="btn btn-primary">Add Category</button>
                </div>
            </form>
        </div>
    </div>

    <div class="table-responsive">
        <table class="table table-bordered align-middle">
            <thead class="table-light">
            <tr>
                <th style="width: 80px;">ID</th>
                <th>Name</th>
                <th style="width: 110px;">Action</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="category" items="${categories}">
                <tr>
                    <td>${category.id}</td>
                    <td>${category.name}</td>
                    <td>
                        <form method="post" action="${pageContext.request.contextPath}/admin/Categories" class="m-0">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="categoryId" value="${category.id}">
                            <button type="submit" class="btn btn-outline-danger btn-sm">Delete</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</t:pageTemplate>