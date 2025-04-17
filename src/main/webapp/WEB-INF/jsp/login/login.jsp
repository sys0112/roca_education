<%@ page contentType="text/html; charset=utf-8" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
		<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui" %>
			<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
				<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
					<% request.setAttribute("contextRoot", request.getContextPath() !=null ? request.getContextPath() : "" ); %>

						<!doctype html>
						<html lang="ko">

						<head>
							<!-- Required meta tags -->
							<meta charset="utf-8">
							<!-- Inter 폰트 -->
							<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap"
								rel="stylesheet">
							<meta name="viewport" content="width=device-width, initial-scale=1">
							<!--favicon-->
							<link rel="icon" href="${contextRoot}/assets/images/favicon-32x32.png" type="image/png" />
							<!--plugins-->
							<link href="${contextRoot}/assets/plugins/simplebar/css/simplebar.css" rel="stylesheet" />
							<link href="${contextRoot}/assets/plugins/perfect-scrollbar/css/perfect-scrollbar.css" rel="stylesheet" />
							<link href="${contextRoot}/assets/plugins/metismenu/css/metisMenu.min.css" rel="stylesheet" />
							<!-- loader-->
							<link href="${contextRoot}/assets/css/pace.min.css" rel="stylesheet" />
							<script src="${contextRoot}/assets/js/pace.min.js"></script>
							<!-- Bootstrap CSS -->
							<link href="${contextRoot}/assets/css/bootstrap.min.css" rel="stylesheet">
							<link href="${contextRoot}/assets/css/bootstrap-extended.css" rel="stylesheet">
							<link href="${contextRoot}/assets/css/fonts.google.Roboto.css" rel="stylesheet">
							<link href="${contextRoot}/assets/css/app.css" rel="stylesheet">
							<link href="${contextRoot}/assets/css/icons.css" rel="stylesheet">
							<link rel="stylesheet" href="${contextRoot}/resources/ncoa/css/login.css" type="text/css" />
							<title>육군부사관학교 교육정보종합시스템</title>

							<style>
								/* 체크 표시 추가 */
								.custom-checkbox input[type="checkbox"]:checked+label::after {
									content: "";
									position: absolute;
									left: 4px;
									top: 5px;
									width: 16px;
									/* 이미지 크기에 맞게 조절 */
									height: 16px;
									background-image: url("/resources/ncoa/images/checkIcon.svg");
									/* 이미지 경로 */
									background-size: contain;
									background-repeat: no-repeat;
								}
							</style>
						</head>

						<script>
							var contextRoot = "${contextRoot}";
						</script>

						<body class="">
							<!--wrapper-->
							<%-- <div class="wrapper">
								<!--
		<header class="login-header shadow">
			<nav class="navbar navbar-expand-lg navbar-light rounded-0 bg-white fixed-top rounded-0 shadow-none border-bottom">
				<div class="container-fluid">
					<a class="navbar-brand" href="#">
						<img src="/assets/images/logo-img.png" width="140" alt="" />
					</a>
					<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent1" aria-controls="navbarSupportedContent1" aria-expanded="false" aria-label="Toggle navigation"> <span class="navbar-toggler-icon"></span>
					</button>
					<div class="collapse navbar-collapse" id="navbarSupportedContent1">
						<ul class="navbar-nav ms-auto mb-2 mb-lg-0">
							<li class="nav-item"> <a class="nav-link active" aria-current="page" href="#"><i class='bx bx-home-alt me-1'></i>Home</a>
							</li>
							<li class="nav-item"> <a class="nav-link" href="#"><i class='bx bx-user me-1'></i>About</a>
							</li>
							<li class="nav-item"> <a class="nav-link" href="#"><i class='bx bx-category-alt me-1'></i>Features</a>
							</li>
							<li class="nav-item"> <a class="nav-link" href="#"><i class='bx bx-microphone me-1'></i>Contact</a>
							</li>
						</ul>
					</div>
				</div>
			</nav>
		</header>
		-->
								<div
									class="section-authentication-signin d-flex align-items-center justify-content-center my-5 my-lg-4">
									<div class="container">
										<div class="row row-cols-1 row-cols-lg-2 row-cols-xl-3">
											<div class="col mx-auto">
												<div class="card my-5 my-lg-0 shadow-none border">
													<div class="card-body">
														<div class="p-4">
															<div class="text-center mb-4">
																<h5 class="">교육정보종합시스템</h5>
																<p class="mb-0">Please log in to your account</p>
															</div>
															<div class="form-body">
																<form class="row g-3 needs-validation" name="loginForm" id="loginForm"
																	action="<c:url value='${contextRoot}/login/selectMemberloginInfo.do'/>" method="post"
																	novalidate>
																	<input type="hidden" name="message" id="message" value="<c:out value='${message}'/>">
																	<input type="hidden" name="userSe" id="userSe" value="USR" />
																	<div class="alert alert-danger border-0 bg-danger alert-dismissible fade show d-none"
																		id="loginError">
																		<div class="text-white" id="errorMessage">
																			<c:out value='${loginMessage}' />
																		</div>
																		<!--  0
												<button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
												-->
																	</div>
																	<div class="col-12">
																		<label for="inputEmailAddress" class="form-label">ID</label>
																		<input type="text" class="form-control" name="id" id="id" placeholder="아이디"
																			required>
																		<div class="invalid-feedback">
																			아이디를 입력하세요.
																		</div>
																	</div>
																	<div class="col-12">
																		<label for="inputChoosePassword" class="form-label">Password</label>
																		<input type="password" class="form-control border-end" name="password" id="password"
																			placeholder="비밀번호" required>
																		<div class="invalid-feedback">
																			비밀번호를 입력하세요.
																		</div>
																	</div>
																	<!--  
											<div class="col-md-6">
												<div class="form-check form-switch">
													<input class="form-check-input" type="checkbox" id="flexSwitchCheckChecked">
													<label class="form-check-label" for="flexSwitchCheckChecked">Remember Me</label>
												</div>
											</div>
											<div class="col-md-6 text-end">	<a href="authentication-forgot-password.html">Forgot Password ?</a>
											</div>
											-->
																	<div class="col-12">
																		<div class="d-grid">
																			<button type="submit" class="btn btn-primary">로그인</button>
																		</div>
																	</div>
																	<!--  
											<div class="col-12">
												<div class="text-center">
													<p class="mb-0">Don't have an account yet? <a href="authentication-signup.html">Sign up here</a>
													</p>
												</div>
											</div>
											-->
																</form>
															</div>
															<!--  
									<div class="login-separater text-center mb-5"> <span class="">OR SIGN IN WITH</span>
										<hr/>
									</div>
									<div class="list-inline contacts-social text-center">
										<a href="javascript:;" class="list-inline-item bg-facebook text-white border-0 rounded-3"><i class="bx bxl-facebook"></i></a>
										<a href="javascript:;" class="list-inline-item bg-twitter text-white border-0 rounded-3"><i class="bx bxl-twitter"></i></a>
										<a href="javascript:;" class="list-inline-item bg-google text-white border-0 rounded-3"><i class="bx bxl-google"></i></a>
										<a href="javascript:;" class="list-inline-item bg-linkedin text-white border-0 rounded-3"><i class="bx bxl-linkedin"></i></a>
									</div>
									-->

														</div>
													</div>
												</div>
											</div>
										</div>
										<!--end row-->
									</div>
								</div>
								<footer class="bg-white shadow-none border-top p-2 text-center fixed-bottom">
									<p class="mb-0">Copyright © 2024. All right reserved.</p>
								</footer>
								</div> --%>
								<div class="loginWrap">
									<div class="centerLogoImg">
										<img src="${contextRoot}/resources/ncoa/images/loginLogo2.svg" alt="">
									</div>
									<div class="topInfoText infoTextCommon">
										<p>본 사이트는 크롬, Explorer 11에 최적화 되어 있으며 Explorer 9이하 버전에는 정상 작동이 되지않습니다.</p>
									</div>
									<div class="loginCenterWrap">
										<form class="g-3 needs-validation" name="loginForm" id="loginForm"
											action="<c:url value='${contextRoot}/login/selectMemberloginInfo.do'/>" method="post" novalidate>
											<div class="loginFormWrap">
												<div class="loginMainLogo"><img src="${contextRoot}/resources/ncoa/images/loginLogo.svg" alt="">
												</div>
												<h2>Member Login</h2>
												<h4>최정예 전투 부사관, 육군의 당당한 자존심!</h4>

												<input type="hidden" name="message" id="message" value="<c:out value='${message}'/>">
												<input type="hidden" name="userSe" id="userSe" value="USR" />
												<div class="alert alert-danger border-0 bg-danger alert-dismissible fade show d-none"
													id="loginError">
													<div class="text-white" id="errorMessage">
														<c:out value='${loginMessage}' />
													</div>
													<!--  0
															<button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
															-->
												</div>
												<div class="col-12 loginInputCommon loginInputId">
													<label for="inputEmailAddress" class="">아이디</label>
													<input type="text" class="" name="id" id="id" placeholder="아이디" required>
													<div class="invalid-feedback">
														아이디를 입력해주세요.
													</div>
												</div>
												<div class="col-12 loginInputCommon">
													<label for="inputChoosePassword" class="">비밀번호</label>
													<input type="password" class=" border-end" name="password" id="password"
														placeholder="비밀번호" required>
													<div class="invalid-feedback">
														비밀번호 입력해주세요.
													</div>
												</div>
												<!--
														<div class="col-md-6">
															<div class="form-check form-switch">
																<input class="form-check-input" type="checkbox" id="flexSwitchCheckChecked">
																<label class="form-check-label" for="flexSwitchCheckChecked">Remember Me</label>
															</div>
														</div>
														<div class="col-md-6 text-end">	<a href="authentication-forgot-password.html">Forgot Password ?</a>
														</div>
														-->
												<div class="custom-checkbox">
													<input type="checkbox" id="rememberId">
													<label for="rememberId">아이디 저장</label>
												</div>
												<div class="loginBtn">
													<button type="submit" class="">로그인</button>
												</div>
												<!--
														<div class="col-12">
															<div class="text-center">
																<p class="mb-0">Don't have an account yet? <a href="authentication-signup.html">Sign up here</a>
																</p>
															</div>
														</div>
														-->
											</div>
										</form>
										<div class="loginMainImg">
											<img src="${contextRoot}/resources/ncoa/images/loginmianimg2.png" alt="">
										</div>
									</div>
									<div class="bottomInfoText infoTextCommon">
										<div>
											<p>최적화해상도 : 1920 x 1080</p>
											<p>시스템 이용문의 : 교무과</p>
										</div>
									</div>
								</div>
								<!--end wrapper-->
								<!-- Bootstrap JS -->
								<script src="${contextRoot}/assets/js/bootstrap.bundle.min.js"></script>
								<!--plugins-->
								<script src="${contextRoot}/assets/js/jquery.min.js"></script>
								<script src="${contextRoot}/assets/plugins/simplebar/js/simplebar.min.js"></script>
								<script src="${contextRoot}/assets/plugins/metismenu/js/metisMenu.min.js"></script>
								<script src="${contextRoot}/assets/plugins/perfect-scrollbar/js/perfect-scrollbar.js"></script>
								<script src="${contextRoot}/assets/plugins/validation/jquery.validate.min.js"></script>
								<script src="${contextRoot}/assets/plugins/validation/validation-script.js"></script>

								<!--Bootstrap Validation -->
								<script>
									(function () {
										'use strict'

										// Fetch all the forms we want to apply custom Bootstrap validation styles to
										var forms = document.querySelectorAll('.needs-validation')

										// Loop over them and prevent submission
										Array.prototype.slice.call(forms)
											.forEach(function (form) {
												form.addEventListener('submit', function (event) {
													if (!form.checkValidity()) {
														event.preventDefault()
														event.stopPropagation()
													}

													form.classList.add('was-validated')
												}, false)
											})
									})()
								</script>
								<!--app JS-->
								<script src="./assets/js/app.js"></script>
						</body>

						<script type="text/javaScript">
	(function () {
	const loginAlert = document.querySelector('#loginError');
	<c:if test="${not empty fn:trim(loginMessage) &&  loginMessage ne ''}">
		loginAlert.classList.remove('d-none');
	</c:if>
	setTimeout(() => {
		loginAlert.classList.add('d-none');
	}, 3000);
})()
</script>

						</html>