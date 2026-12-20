<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar navbar-expand-md navbar-dark bg-dark fixed-top no-print">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/Menu">Campus Self-Order</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="mainNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link ${activePage eq 'Menu' ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/Menu">Menu</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${activePage eq 'Cart' ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/Cart">
                        Cart
                        <c:if test="${sessionScope.cartCount > 0}">
                            <span class="badge bg-warning text-dark">${sessionScope.cartCount}</span>
                        </c:if>
                    </a>
                </li>

                <c:if test="${sessionScope.loggedUser.role eq 'MANAGER'}">
                    <li class="nav-item">
                        <a class="nav-link ${activePage eq 'AdminCategories' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/Categories">Categories</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${activePage eq 'AdminItems' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/Items">Items</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${activePage eq 'AdminOrders' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/Orders">Orders</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${activePage eq 'AdminStats' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/Stats">Stats</a>
                    </li>
                </c:if>

                <c:if test="${sessionScope.loggedUser.role eq 'KITCHEN' or sessionScope.loggedUser.role eq 'MANAGER'}">
                    <li class="nav-item">
                        <a class="nav-link ${activePage eq 'Kitchen' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/kitchen/Orders">Kitchen</a>
                    </li>
                </c:if>
            </ul>

            <ul class="navbar-nav align-items-center">
                <c:choose>
                    <c:when test="${not empty sessionScope.loggedUser}">
                        <li class="nav-item">
                            <span class="navbar-text me-3 text-light">${sessionScope.loggedUser.username}</span>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/Logout">Logout</a>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item">
                            <a class="nav-link ${activePage eq 'Login' ? 'active' : ''}"
                               href="${pageContext.request.contextPath}/Login">Login</a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>