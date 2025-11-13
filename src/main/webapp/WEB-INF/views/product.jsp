<%@ page contentType="text/html; charset=utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<html>
<head>
<link href="<c:url value="/resources/css/bootstrap.min.css"/>"
      rel="stylesheet">
<script src="${pageContext.request.contextPath}/resources/js/controllers.js"></script>
<title>상품 상세 정보</title>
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
	      <h1 class="display-4">상품 정보</h1>
	    </div>
  	</div>
  	 -->
    <div class="container">
	        <div class="row">
	        	<div class="col-md-4">
	        		<c:choose>
	                  <c:when test="${product.getProductImage() == null}">
	                      <img src="<c:url value="C:\\upload\\${product.fileName}"/>" style="width: 100%"/>
	                  </c:when>
	                  <c:otherwise>
	                      <img src="<c:url value="C:\\upload\\${product.fileName}"/>" style="width: 100%"/>
	                  </c:otherwise>
	              </c:choose>
	            </div>
	            <div class="col-md-8">
            <!-- <div class="col-md-12"> 파일 업로드 전(8장까지)사용됨 -->
                <h3>${product.pname}</h3>
                <p>${product.description}</p>
                <br>
                <p><b>상품코드 : </b><span class="badge badge-info">${product.productId}</span>
                <p><b>제조사</b> : ${product.manufacturer}
                <p><b>분류</b> : ${product.category}
                <p><b>재고수</b> : ${product.unitsInStock}
                <h4>${product.unitPrice}원</h4>
                <br>
                <form:form name="addForm" method="put">  
	                <p><a href="javascript:addToCart('../cart/add/${product.productId}')" class="btn btn-primary">상품주문 &raquo;</a> 
	                <a href="<c:url value="/cart"/>" class="btn btn-warning">장바구니 &raquo;</a>
	                <a href="<c:url value="/products"/>" class="btn btn-secondary">상품목록 &raquo;</a>
	                <sec:authorize access="isAuthenticated()">
                   		<a href="<c:url value="/products/update?id=${product.productId}"/>" class="btn btn-success">수정&raquo;</a>
                   		<a href="<c:url value="javascript:deleteConfirm('${product.productId}')"/>" class="btn btn-danger">삭제 &raquo;</a>
               		</sec:authorize>
	            </form:form>
            </div>
        </div>
        <!-- 
        <footer>
            <p>&copy; WebMarket</p>
        </footer>
        -->
    </div>            
</body>
</html>        