<%@ page contentType="text/html; charset=utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<html>
<head>
<link href="<c:url value="/resources/css/bootstrap.min.css"/>"
      rel="stylesheet">
<title>도서 상세 정보</title>
</head>
<body>
<div class="container">
    <div class="row">
        <div class="col-md-4">
            <img src="<c:url value="c:/upload/${product.fileName}"></c:url>" alt="image"  style="width:100%"/>
        </div>
        <div class="col-md-7">
        <form:form modelAttribute="updateProduct" action="./update?${_csrf.parameterName}=${_csrf.token}" class="form-horizontal"  enctype="multipart/form-data">
                <fieldset>
                    <div class="form-group row">
                        <label class="col-sm-2 control-label">상품 ID</label>
                        <div class="col-sm-6" style="padding-top: 10px">
                            <form:input id="productId" path="productId" type="hidden" class="form-control" value="${product.productId}"/>
                            <span class="badge badge-info">${product.productId}</span>
                        </div>
                    </div>
                    <div class="form-group row">
                        <label class="col-sm-2 control-label">상품명</label>
                        <div class="col-sm-6">
                            <form:input path="pname" class="form-control" value="${product.pname}"/>
                        </div>
                    </div>
                    <div class="form-group row">
                        <label class="col-sm-2 control-label">가격</label>
                        <div class="col-sm-6">
                            <form:input path="unitPrice" class="form-control" value="${product.unitPrice}"/>
                        </div>
                    </div>
                    <div class="form-group row">
                        <label class="col-sm-2 control-label">상세정보</label>
                        <div class="col-sm-10">
                            <textarea name="description" cols="50" rows="2" class="form-control">${product.description}
                            </textarea>
                        </div>
                    </div>
                    <div class="form-group row">
                    <label class="col-sm-2 control-label">제조사</label>
                    <div class="col-sm-6">
                        <form:input path="manufacturer" class="form-control" value="${product.manufacturer}"/>
                    </div>
                </div>
                <div class="form-group row">
                    <label class="col-sm-2 control-label">분류</label>
                    <div class="col-sm-6">
                        <form:input path="category" class="form-control" value="${product.category}"/>
                    </div>
                </div>
                <div class="form-group row">
                    <label class="col-sm-2 control-label">재고수</label>
                    <div class="col-sm-6">
                        <form:input path="unitsInStock" class="form-control" value="${product.unitsInStock}"/>
                    </div>
                </div>
                <div class="form-group row">
                <label class="col-sm-2 control-label">상태</label>
                    <div class="col-sm-6">
                        <form:radiobutton path="condition" value="New"/>New 
                        <form:radiobutton path="condition" value="Old"/>Old 
                        <form:radiobutton path="condition" value="Refurbished"/>Refurbished
                    </div>
                </div>
                <div class="form-group row">
                    <label class="col-sm-2 control-label">이미지</label>
                    <div class="col-sm-10">
                        <form:input path="productImage" type="file" class="form-control"/>
                    </div>
                </div>
                <div class="form-group row">
                    <div class="col-sm-offset-2 col-sm-10">
                        <input type="submit" class="btn btn-primary" value="수정"/>
                        <a href="<c:url value="/products"/>" class="btn btn-primary">취소</a>
                    </div>
                </div>
            </fieldset>
        </form:form>
    </div>
</div>
</div>
</body>
</html>