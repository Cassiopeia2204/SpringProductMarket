<%@ page contentType="text/html; charset=utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<html>
<head>
<link href="<c:url value="/resources/css/bootstrap.min.css"/>"
      rel="stylesheet">
<script src="<c:url value="/resources/js/controllers.js"/>"></script>      
<title>Order</title>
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
	      <h1 class="display-3">주문정보</h1>
	    </div>
  	</div>
  	 -->
  	<div class="container" >

    <form:form modelAttribute="order" class="form-horizontal">
    <div class="well col-md-9 col-md-offset-2" style="background:#fafafe; padding: 20px">
       <div class="text-center">
          <h1>영수증</h1>
       </div>
       <div class="row">
          <div class="col-md-6">
             <address>
             <strong>배송 주소</strong> <br>
             성명 : ${order.shipping.name}<br>
             우편번호 : ${order.shipping.address.zipCode}<br>
             주소 : ${order.shipping.address.addressName}  ${order.shipping.address.detailName} (${order.shipping.address.country}) <br>
             </address>
          </div>
          <div class="col-md-6 text-right">
             <p> <em>배송일: <fmt:formatDate type="date" value="${order.shipping.date}" /></em></p>
          </div>
       </div>
       <div class="row">
          <div class="col-md-9">
             <address> 
              <strong>청구주소</strong> <br>
               성명 : ${order.customer.name}<br>
               우편번호 :${order.customer.address.zipCode}<br>
               주소 : ${order.customer.address.addressName} ${order.customer.address.detailName} (${order.customer.address.country})<br>
                  HP : ${order.customer.phone}<br>
             </address>
          </div>
       </div>
       <div class="row">
          <table class="table table-hover">
          <thead>
           <tr><th>도서</th>
              <th>#</th>
              <th class="text-center">가격</th>
               <th class="text-center">소계</th>
            </tr>
            </thead>
            <tbody>
             <c:forEach var="cartItem" items="${order.cart.cartItems}">
             <tr>
               <td > <em>${cartItem.value.product.pname}</em></td>
               <td  style="text-align: center">${cartItem.value.quantity}</td>
               <td class="text-center">${cartItem.value.product.unitPrice}원</td>
               <td class="text-center">${cartItem.value.totalPrice}원</td>
             </tr>
             </c:forEach>
             <tr>
               <td> </td>
             <td> </td>
             <td class="text-right"><h5> <strong>총액: </strong></h5></td>
             <td class="text-center text-danger"><h4><strong>${order.cart.grandTotal}</strong></h4></td>
            </tr>
            </tbody>
           </table>
      <input type="hidden" name="_flowExecutionKey" value="${flowExecutionKey}" />
      <button class="btn btn-default" name="_eventId_backToShippingInfo">이전</button>
      <button type="submit" class="btn btn-success"  name="_eventId_orderConfirmed"> 주문완료 </button>
      <button class="btn btn-default" name="_eventId_cancel">취소</button>
       </div>
    </div>
    </form:form>
   </div>

</body>
</html>