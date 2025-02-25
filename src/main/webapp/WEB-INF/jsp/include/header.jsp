<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
		<header>
			<div class="primary-menu">
			   	<nav class="navbar navbar-expand-lg align-items-center">
					<div class="mobile-toggle-menu"><i class='bx bx-menu'></i>
					</div>
				  	<div class="offcanvas offcanvas-start" style="max-width: 80%" tabindex="-1" id="offcanvasNavbar" aria-labelledby="offcanvasNavbarLabel">
						<div class="offcanvas-body">
					  		<ul class="navbar-nav align-items-center flex-grow-1" id="topMenu">
					  			<!--  
								<li class="nav-item dropdown">
									<a class="nav-link dropdown-toggle dropdown-toggle-nocaret" href="javascript:;" data-bs-toggle="dropdown">
										<div class="parent-icon"><i class='bx bx-home-alt'></i></div>
										<div class="menu-title d-flex align-items-center">Dashboard</div>
										<div class="ms-auto dropy-icon"><i class='bx bx-chevron-down'></i></div>
									</a>
									<ul class="dropdown-menu">
									  	<li><a class="dropdown-item" href="index.html"><i class='bx bx-pie-chart-alt' ></i>Default</a></li>
									  	<li><a class="dropdown-item" href="index2.html"><i class='bx bx-shield-alt-2'></i>Alternate</a></li>
									  	<li><a class="dropdown-item" href="index3.html"><i class='bx bx-line-chart'></i>Graphical</a></li>
									</ul>
						  		</li>
						  		-->
					  		</ul>
						</div>
				  	</div>
					<div class="top-menu ms-auto" style="display: none;">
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
					</div>
					<div class="user-box dropdown px-3">
						<a class="d-flex align-items-center nav-link dropdown-toggle gap-3 dropdown-toggle-nocaret" href="javascript:;" role="button" data-bs-toggle="dropdown" aria-expanded="false">
							<div class="user-info">
								<p class="user-name mb-0">${LoginUserVO.userNm}</p>
							</div>
						</a>
						<ul class="dropdown-menu dropdown-menu-end">
							<li><a class="dropdown-item d-flex align-items-center" href="${contextRoot}/logout.do"><i class="bx bx-log-out-circle"></i><span>Logout</span></a>
							</li>
						</ul>
					</div>
			  	</nav>
			</div>
		</header>

<script>
	$(document).ready(function() {
		selectMenuTop();
	});

	// Tom Menu 가져오기
	function selectMenuTop() {
		var ajaxOption = {
			url : contextRoot + "/menu/selectMenuTop.do",
			data : {
				favorite: gFavorite,
				userId: "${LoginUserVO.userId}",
				userGb: "${LoginUserVO.userGb}",
			},
			showsLoadingImage : false,
			success : selectMenuTopCallback
		};
		ajaxRequest(ajaxOption);
	}
	// Top Menu 가져오기 Callback
	function selectMenuTopCallback(responseData, resultList) {
		var html = "";
		var openBiz = "";
		var flag = true;
		var menuNm1 = "";
		for (var i=0; i < resultList.length; i++) {
			if (resultList[i].menuCd == "") {
				gMenuNm1 = resultList[i].menuNm;
				if ( i == 0) {
					html += `<li class="nav-item dropdown">\r`;
					html += `	<a class="nav-link dropdown-toggle dropdown-toggle-nocaret" href="javascript:;" data-bs-toggle="dropdown">\r`;
					html += `		<div class="parent-icon"><!--<i class='bx bx-home-alt'></i>--></div>\r`;
					html += `		<div class="menu-title d-flex align-items-center">` + resultList[i].menuNm +`</div>\r`;
					html += `		<div class="ms-auto dropy-icon"><i class='bx bx-chevron-down'></i></div>\r`;
					html += `	</a>\r`;
				} else {
					html += `	</ul>\r`;
					html += `</li>\r`;
					html += `<li class="nav-item dropdown">\r`;
					html += `	<a class="nav-link dropdown-toggle dropdown-toggle-nocaret" href="javascript:;" data-bs-toggle="dropdown">\r`;
					html += `		<div class="parent-icon"><!--<i class='bx bx-home-alt'></i>--></div>\r`;
					html += `		<div class="menu-title d-flex align-items-center">` + resultList[i].menuNm +`</div>\r`;
					html += `		<div class="ms-auto dropy-icon"><i class='bx bx-chevron-down'></i></div>\r`;
					html += `	</a>\r`;
				}
			} else {
				if (flag) {
					openBiz = resultList[i].eopmuCd;
					flag = false;
				}
				if (resultList[i-1].menuCd == "") {
					html += `	<ul class="dropdown-menu">\r`;
					html += `		<li><a class="dropdown-item" href="javascript:selectMenuLeft('` + resultList[i].eopmuCd + `', '` + gMenuNm1 + `', '` + resultList[i].menuNm + `');"><!--<i class='bx bx-pie-chart-alt' ></i>-->` + resultList[i].menuNm +`</a></li>\r`;
				} else {
					html += `		<li><a class="dropdown-item" href="javascript:selectMenuLeft('` + resultList[i].eopmuCd + `', '` + gMenuNm1 + `', '` + resultList[i].menuNm + `');"><!--<i class='bx bx-pie-chart-alt' ></i>-->` + resultList[i].menuNm +`</a></li>\r`;
				}
			}
		}
		
		if (resultList[i-1].menuCd == "") {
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