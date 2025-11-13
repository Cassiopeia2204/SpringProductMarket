<%@ page contentType="text/html; charset=utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<html>
<head>
<link href="<c:url value="/resources/css/bootstrap.min.css"/>"
      rel="stylesheet">
<title>도서 등록</title>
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
	      <h1 class="display-4">
	      		<spring:message code="addProduct.form.title.label"/>
   		  </h1>
	    </div>
  	</div>
  	 -->
    <div class="container">
    <!-- 
    	<div class="float-right">
            <form:form action="${pageContext.request.contextPath}/logout" method="POST">
                <input type="submit" class="btn btn-sm btn-success" value="Logout"/>
            </form:form>
        </div>
         -->
        <div class="float-right" style="padding-right:30px">
            <a href="?language=ko">Korean</a>|<a href="?language=en">English</a>
        </div>
        
        <br><br>
            <form:form modelAttribute="NewProduct" action="./add?${_csrf.parameterName}=${_csrf.token}" class="form-horizontal" enctype="multipart/form-data">
        <fieldset>
        <legend><spring:message code="addProduct.form.subtitle.label"/></legend>
        <div class="form-group row">
            <label class="col-sm-2 control-label">
            	<spring:message code="addProduct.form.productId.label"/>
            </label>
            <div class="col-sm-3">
                <form:input path="productId" class="form-control"/>
            </div>
            <div class="col-sm-6">
                <form:errors path="productId" cssClass="text-danger"/>
            </div>
        </div>
        <div class="form-group row">
            <label class="col-sm-2 control-label">
            	<spring:message code="addProduct.form.pname.label"/>
            </label>
            <div class="col-sm-3">
                <form:input path="pname" class="form-control"/>
            </div>
            <div class="col-sm-6">
                <form:errors path="pname" cssClass="text-danger"/>
            </div>
        </div>
        <div class="form-group row">
           <label class="col-sm-2 control-label">
           		<spring:message code="addProduct.form.unitPrice.label"/>
           </label>
           <div class="col-sm-3">
               <form:input path="unitPrice" class="form-control"/>
           </div>
           <div class="col-sm-6">
                <form:errors path="unitPrice" cssClass="text-danger"/>
            </div>
        </div>
        <div class="form-group row">
            <label class="col-sm-2 control-label">
            	<spring:message code="addProduct.form.description.label"/>
            </label>
            <div class="col-sm-5">
                <form:textarea path="description" cols="50" rows="2" 
class="form-control"/>
            </div>
        </div>
        <div class="form-group row">
            <label class="col-sm-2 control-label">
            	<spring:message code="addProduct.form.manufacturer.label"/>
            </label>
            <div class="col-sm-3">    
                <form:input path="manufacturer" class="form-control"/>
            </div>
        </div>
        <div class="form-group row">
            <label class="col-sm-2 control-label">
            	<spring:message code="addProduct.form.category.label"/>
            </label>
            <div class="col-sm-3">     
                <form:input path="category" class="form-control"/>
            </div>
        </div>
        <div class="form-group row">
            <label class="col-sm-2 control-label">
            	<spring:message code="addProduct.form.unitsInStock.label"/>
            </label>
            <div class="col-sm-3">    
                <form:input path="unitsInStock" class="form-control"/>
            </div>
            <div class="col-sm-6">
                <form:errors path="unitsInStock" cssClass="text-danger"/>
            </div>
        </div>
        <div class="form-group row">
            <label class="col-sm-2 control-label">
            	<spring:message code="addProduct.form.condition.label"/>
            </label>
            <div class="col-sm-3">    
                <form:radiobutton path="condition" value="New"/>New
                <form:radiobutton path="condition" value="Old"/>Old
                <form:radiobutton path="condition" value="Refurbished"/>Refurbished
            </div>
        </div>
	    <div class="form-group row">
	        <label class="col-sm-2 control-label" >
	        	<spring:message code="addProduct.form.productImage.label"/>
	        </label>
	        <div class="col-sm-7">
	            <form:input path="productImage" type="file" class="form-control"/>
	        </div>
	    </div>        
        <div class="form-group row">
            <div class="col-sm-offset-2 col-sm-10">
            <input type="submit" class="btn btn-primary" value ="<spring:message code="addProduct.form.button.label"/>"/>
            </div>
        </div>
        </fieldset>
        </form:form>
        <!-- 
    <footer>
        <p>&copy; WebMarket</p>
    </footer>
     -->
    </div>
</body>
</html>        