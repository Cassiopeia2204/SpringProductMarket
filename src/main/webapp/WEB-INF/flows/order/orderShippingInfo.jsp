<%@ page contentType="text/html; charset=utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<html>
<head>
<link href="<c:url value="/resources/css/bootstrap.min.css"/>"
      rel="stylesheet">
<script src="<c:url value="/resources/js/controllers.js"/>"></script>      
<title>Shipping</title>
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
	      <h1 class="display-4">배송정보</h1>
	    </div>
  	</div>
  	 -->
  	<div class="container">
 
   <form:form modelAttribute="order.shipping" class="form-horizontal">
   <fieldset>
   <legend>배송 세부 사항</legend>
   <div class="form-group row">
      <label class="col-sm-2 control-label" >성명</label>
      <div class="col-sm-3">
         <form:input path="name" class="form-control" />
      </div>
   </div>
   <div class="form-group row">
      <label class="col-sm-2 control-label">배송일</label>
      <div class="col-sm-3">
         <form:input path="date" class="form-control" /> (yyyy/mm/dd)
      </div>
      <div class="col-sm-6">
         <form:errors path="date" cssClass="text-danger"/>
      </div>
   </div>
   <div class="form-group row">
      <label class="col-sm-2 control-label">국가명</label>
      <div class="col-sm-3">
         <form:input path="address.country"  class="form-control" />
      </div>
   </div>
   <div class="form-group row">
      <label class="col-sm-2 control-label">우편번호</label>
      <div class="col-sm-3">
         <form:input path="address.zipCode" class="form-control" />
      </div>
   </div>
   <div class="form-group row">
      <label class="col-sm-2 control-label" >주소</label>
      <div class="col-sm-5">
         <form:input path="address.addressName" class="form-control" />
      </div>
   </div>
   <div class="form-group row">
      <label class="col-sm-2 control-label" >세부주소</label>
      <div class="col-sm-3">
        <form:input path="address.detailName"  class="form-control" />
      </div>
   </div>   
   <input type="hidden" name="_flowExecutionKey" value="${flowExecutionKey}"/>
   <div class="form-group row">
      <div class="col-sm-offset-2 col-sm-10 " >
         <button class="btn btn-default" name="_eventId_backToCustomerInfo">이전</button>
         <input type="submit" class="btn btn-primary" value="등록"  name="_eventId_shippingInfo"/>
         <button class="btn btn-default" name="_eventId_cancel">취소</button>
      </div>
   </div>
   </fieldset>
   </form:form>
   </div>

</body>
</html>