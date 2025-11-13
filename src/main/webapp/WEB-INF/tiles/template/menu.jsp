<%@ page contentType="text/html; charset=utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom shadow-sm">
  <div class="container">
    <!-- 왼쪽 Market -->
    <a class="navbar-brand font-weight-normal" href="<c:url value='/home'/>">Market</a>

    <!-- 오른쪽 메뉴 -->
    <div class="collapse navbar-collapse justify-content-end">
      <ul class="navbar-nav">
        <li class="nav-item"><a class="nav-link text-dark" href="<c:url value='/home'/>">Home</a></li>
        <li class="nav-item"><a class="nav-link text-dark" href="<c:url value='/products'/>">Products</a></li>
        <li class="nav-item"><a class="nav-link text-dark" href="<c:url value='/products/add'/>">Add Product</a></li>
        <li class="nav-item"><a class="nav-link text-dark" href="<c:url value='/cart'/>">Cart</a></li>
        <!-- 
        <li class="nav-item">
          <a class="btn btn-outline-primary ml-2" href="<c:url value='/login'/>">Sign up</a>
        </li>
         -->
        <li class="nav-item">
                <sec:authorize access="isAuthenticated()">
                    <form:form action="${pageContext.request.contextPath}/logout" method="POST">
                    <input type="submit" class="btn btn-success" value="Logout"/>
                    </form:form>
                </sec:authorize>
        </li>
        <li class="nav-item">
                <sec:authorize access="!isAuthenticated()">
                    <a class="nav-link btn btn-outline-primary ml-2" href="<c:url value="/login"/>">Login</a>
                </sec:authorize>
        </li>
      </ul>
    </div>
  </div>
</nav>