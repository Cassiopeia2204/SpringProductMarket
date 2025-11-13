<%@ page contentType="text/html; charset=utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
<link href="<c:url value="/resources/css/bootstrap.min.css"/>"
      rel="stylesheet">
<title>상품 목록</title>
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
    .img-box {
      height: 200px;                /* 이미지 영역 높이 통일 */
      display: flex;
      justify-content: center;      /* 가로 중앙 */
      align-items: center;          /* 세로 중앙 */
      overflow: hidden;             /* 영역 넘어가는 부분 숨김 */
      margin: 10px 0;               /* 위아래 여백 */
    }
    .img-box img {
      max-width: 100%;              /* 카드 너비 초과 방지 */
      max-height: 100%;             /* 고정 높이에 맞춤 */
      object-fit: contain;          /* 비율 유지하면서 잘림 없이 맞춤 */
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
	      <h1 class="display-4">상품 목록</h1>
	    </div>
  	</div>
  	 -->
    <div class="container">
    <div class="row justify-content-center">

      <c:forEach items="${productList}" var="product">
        <div class="col-md-3 mb-4"> <!-- 옆으로 길죽: col-12 / col-md-4 mb-4 /col-md-3 mb-4(신듀 등록 한 열로 네 칸)-->
          <div class="card shadow-sm h-100">
            <div class="card-header bg-white">
              <h4 class="my-0">${product.pname}</h4>
            </div>
            <div class="card-body">
              <h1 class="card-title">
                ${product.unitPrice}
                <small class="text-muted"> / 원</small>
              </h1>
              <div class="img-box">
              	<c:choose>
                  <c:when test="${product.getProductImage() == null}">
                      <img src="<c:url value="C:\\upload\\${product.fileName}"/>" style="width: 60%"/>
                  </c:when>
                  <c:otherwise>
                      <img src="<c:url value="C:\\upload\\${product.fileName}"/>" style="width: 60%"/>
                  </c:otherwise>
              </c:choose>
                <!-- <img src="<c:url value='/resources/images/${product.productId}.png'/>" alt="${product.pname}"> -->
              </div>
              <!-- <img src="<c:url value="/resources/images/${product.productId}.png"/>" style="width: 60%"/> 이미지 크기 제각각 때매 수정 -->
              <ul class="list-unstyled mt-3 mb-4">
                <li>${product.description}</li>
              </ul>
              <p><a href="<c:url value="/products/product?id=${product.productId}"/>" class="btn btn-lg btn-block btn-outline-primary" role="button">상세정보 &raquo;</a>
              <!-- <button type="button" class="btn btn-lg btn-block btn-outline-primary">Sign up for free</button> -->
            </div>
          </div>
        </div>
      </c:forEach>

    </div>
    <!-- 
    <footer>
      <p>&copy; WebMarket</p>
    </footer>
     -->
  </div>
</body>
</html>        