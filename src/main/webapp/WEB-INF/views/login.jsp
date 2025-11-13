<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<html>
<head>
<link href="<c:url value="/resources/css/bootstrap.min.css"/>"
      rel="stylesheet">
<title>로그인</title>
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
	      <h1 class="display-4">로그인</h1>
	    </div>
  	</div>
  	 -->
    <div class="container col-md-4">
        <div class="text-center">
            <h3 class="form-signin-heading">Please sign in</h3>
        </div>
        <c:if test="${not empty error}"> 
           <div class="alert alert-danger">
                UserName과 Password가 올바르지 않습니다.<br />
            </div>
        </c:if> 
        <form class="form-signin" action="<c:url value="/login"/>" method="post">
            <div class="form-group row">
                <input type="text" name="username" class="form-control" placeholder="User Name" required autofocus>
            </div>
            <div class="form-group row">
                <input type="password" name="password" class="form-control"  placeholder="Password" required>
            </div>
            <div class="form-group row">
                <button class="btn btn-lg btn-success btn-block" type="submit">로그인</button>
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            </div>
        </form>
    </div>    
</body>
</html>        