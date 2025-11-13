<%@ page contentType="text/html; charset=utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<html>
<head>
<link href="<c:url value="/resources/css/bootstrap.min.css"/>"
      rel="stylesheet">
<script src="<c:url value="/resources/js/controllers.js"/>"></script>      
<title>Cart</title>
<style>
    body {
      font-family: 'Noto Sans KR', sans-serif;
    }
    .card {
      text-align: center;              /* 카드 안 내용 중앙정렬 */
      border-radius: 0.5rem;          /* 모서리 둥글게 */
    }
    .card h4 {
      font-weight: 500;               /* 살짝 굵게 (bold보다는 가볍게) */
    }
    .card-title {
      font-weight: 400;               /* 가격은 일반체 */
      font-size: 1.9rem;              /* 가격 크기 약간 키움 */
    }
    .list-unstyled li {
      font-weight: 450;               /* 설명은 얇게 */
      color: #555;
    }
    footer {
      margin-top: 50px;
      padding-top: 20px;
      border-top: 1px solid #e5e5e5;
      color: #777;
      text-align: left;
    }
    .jumbotron {
      background-color: #fff;         /* 흰 배경 */
      padding: 2rem 1rem;
      margin-bottom: 2rem;
    }
  </style>
</head>
<body>
<!-- 
    <div class="d-flex flex-column flex-md-row align-items-center p-3 px-md-4 mb-3 bg-white border-bottom shadow-sm">
  		<h5 class="my-0 mr-md-auto font-weight-normal">Market</h5>
		  <nav class="my-2 my-md-0 mr-md-3">
		    <a class="p-2 text-dark" href="#">Home</a>
		  </nav>
  		<a class="btn btn-outline-primary" href="#">Sign up</a>
	</div>
    <div class="jumbotron text-center bg-white">
	    <div class="container">
	      <h1 class="display-4">장바구니</h1>
	    </div>
  	</div>
  	 -->
  	<div class="container">
    <div>
    	<form:form name="clearForm" method="delete">
            <a href="javascript:clearCart()" class="btn btn-danger pull-left">삭제하기</a>
      	</form:form>
        <a href="<c:url value="/order?cartId=${cartId}"/>" class="btn btn-success float-right">주문하기</a>
    </div>
    <div style="padding-top: 50px">
        <table class="table table-hover">
        <tr>
            <th>상품</th>
            <th>가격</th>
            <th>수량</th>
            <th>소계</th>
            <th>비고</th>
        </tr>
        <form:form name="removeForm" method="put">
	        <c:forEach items="${cart.cartItems}" var="item">
	        <tr>
	            <td>${item.value.product.productId}-${item.value.product.pname}</td>
	            <td>${item.value.product.unitPrice}</td>
	            <td>${item.value.quantity}</td>
	            <td>${item.value.totalPrice}</td>
	            <td><a href="javascript:removeFromCart('../cart/remove/${item.value.product.productId}')" class="badge badge-danger">삭제</a></td>
	        </tr>
	        </c:forEach>
        </form:form>
        <tr>
            <th></th>
            <th></th>
            <th>총액</th>
            <th>${cart.grandTotal}</th>
            <th></th>
        </tr>
        </table>
        <a href="<c:url value="/products"/>" class="btn btn-secondary">&laquo; 쇼핑 계속하기</a>
    </div>
    <!-- 
    <footer>
        <p>&copy; WebMarket</p>
    </footer>
     -->
</div>
</body>
</html>