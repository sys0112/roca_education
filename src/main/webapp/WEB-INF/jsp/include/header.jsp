<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<header>
		<!-- <div class=""> -->
		<nav class="">

			<img src="${contextRoot}/resources/ncoa/images/logo.svg" alt="">
			<!-- <div class="mobile-toggle-menu"><i class='bx bx-menu'></i>
				</div> -->
			<!-- <div class="offcanvas offcanvas-start" style="max-width: 80%" tabindex="-1" id="offcanvasNavbar"
					aria-labelledby="offcanvasNavbarLabel">

				


				</div> -->
			<!-- <div class="top-menu ms-auto" style="display: none;">
					
					<ul class="navbar-nav align-items-center gap-1">
						<li class="nav-item dark-mode d-none d-sm-flex">
						</li>
						<li class="nav-item dropdown dropdown-app">
							<div class="dropdown-menu dropdown-menu-end p-0">
								<div class="app-container p-2 my-2">
									<div class="row gx-0 gy-2 row-cols-3 justify-content-center p-2">
									</div>
								</div>
							</div>
						</li>
						<li class="nav-item dropdown dropdown-large">
							<div class="dropdown-menu dropdown-menu-end">
								<div class="header-notifications-list">
								</div>
							</div>
						</li>
						<li class="nav-item dropdown dropdown-large">
							<div class="dropdown-menu dropdown-menu-end">
								<div class="header-message-list">
								</div>
							</div>
						</li>
					</ul>
				</div> -->
			<div class="offcanvas-body-top-menu">
				<ul class="topMenuWrap" id="topMenu">
					<!-- <li class="">
						<a class="" href="javascript:;" data-bs-toggle="dropdown">
							<div class=""></div>
							<p class="menuText">메뉴 이름</p>
							<div class="">
								<i class=''></i>
							</div>
						</a>
						<ul class="topInnerMenuWrap" data-bs-popper="static">
							<li>
								<a class="" href="javascript:selectMenuLeft('301', '학군단', '학군단');">학군단</a>
							</li>
							<li>
								<a class="" href="javascript:selectMenuLeft('302', '학군단', '선발관리');">선발관리</a>
							</li>
						</ul>
					</li> -->
				</ul>
			</div>
			<div class=" logInfoWrap">
				<div class="">
					<img src="${contextRoot}/resources/ncoa/images/user.svg" alt="">
					<p class="">${LoginUserVO.userNm}님</p>
				</div>
				<a class="" href="${contextRoot}/logout.do">
					<img src="${contextRoot}/resources/ncoa/images/logout.svg" alt="">
				</a>
			</div>
		</nav>
		<!-- </div> -->
	</header>

	<script>
		$(document).ready(function () {
			selectMenuTop();
		});

		// Tom Menu 가져오기
		function selectMenuTop() {
			var ajaxOption = {
				url: contextRoot + "/menu/selectMenuTop.do",
				data: {
					favorite: gFavorite,
					userId: "${LoginUserVO.userId}",
					userGb: "${LoginUserVO.userGb}",
				},
				showsLoadingImage: false,
				success: selectMenuTopCallback
			};
			ajaxRequest(ajaxOption);
		}
		// Top Menu 가져오기 Callback
		function selectMenuTopCallback(responseData, resultList) {
			var html = "";
			var openBiz = "";
			var flag = true;
			var menuNm1 = "";
			for (var i = 0; i < resultList.length; i++) {
				if (resultList[i].menuCd == "") {
					gMenuNm1 = resultList[i].menuNm;
					if (i == 0) {
						html += `<li>\r`;
						html += `	<a href="javascript:;" data-bs-toggle="dropdown">\r`;
						html += `		<p class="menuText">` + resultList[i].menuNm + `</p>\r`;
						html += `	</a>\r`;
						html += `
						`
					} else {
						html += `	</ul>\r`;
						html += `</li>\r`;
						html += `<li >\r`;
						html += `	<a href="javascript:;" data-bs-toggle="dropdown">\r`;
						html += `		<p  class="menuText">` + resultList[i].menuNm + `</p>\r`;
						html += `	</a>\r`;
					}
				} else {
					if (flag) {
						openBiz = resultList[i].eopmuCd;
						flag = false;
					}
					if (resultList[i - 1].menuCd == "") {
						html += `	<ul class="topInnerMenuWrap">\r`;
						html += `		<li><a href="javascript:selectMenuLeft('` + resultList[i].eopmuCd + `', '` + gMenuNm1 + `', '` + resultList[i].menuNm + `');"><!--<i class='bx bx-pie-chart-alt' ></i>-->` + resultList[i].menuNm + `</a></li>\r`;
					} else {
						html += `		<li><a href="javascript:selectMenuLeft('` + resultList[i].eopmuCd + `', '` + gMenuNm1 + `', '` + resultList[i].menuNm + `');">` + resultList[i].menuNm + `</a></li>\r`;
					}
					console.log(resultList[i].menuNm)
				}
			}

			if (resultList[i - 1].menuCd == "") {
				html += `</li>\r`;
			} else {
				html += `	</ul>\r`;
				html += `</li>\r`;
			}

			$('#topMenu').html(html);

			// 첫번째 업무영역 Left Menu 구성
			selectMenuLeft(openBiz, "공통", "공통");
		}
	</script>