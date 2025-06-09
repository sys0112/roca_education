<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<header>

		<!-- <div class=""> -->
		<nav class="">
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
			<div class="header-top-btn">
				<button onClick="callPageForQuickMenu({'menuNm1':'시스템', 'menuNm2':'공통', 'menuNm3':'공통', 'title':'공지사항', 'menuCd':'1021005', 'do&privacyYn':'N', 'menuPath':'${contextRoot}/supervisor/common/common/announcement.do'});">공지사항</button>
				<button onClick="callPageForQuickMenu({'menuNm1':'시스템', 'menuNm2':'공통', 'menuNm3':'공통', 'title':'자료실', 'menuCd':'1021055', 'do&privacyYn':'N', 'menuPath':'${contextRoot}/supervisor/common/common/dataroom.do'});">자료실</button>
				<button onClick="callPageForQuickMenu({'menuNm1':'교육지원', 'menuNm2':'교육지원', 'menuNm3':'교범대여', 'title':'교범신청', 'menuCd':'5012020', 'do&privacyYn':'N', 'menuPath':'${contextRoot}/support/support/manual/applyBorrowManual.do'});">교범신청</button>
				<button onClick="callPageForQuickMenu({'menuNm1':'교육지원', 'menuNm2':'교육지원', 'menuNm3':'교육장비/교보재', 'title':'교육장비/교보재 신청', 'menuCd':'5013025', 'do&privacyYn':'N', 'menuPath':'${contextRoot}/support/support/equipment/applyEquipment.do'});">교육장비/교보재신청</button>
				<button onClick="callPageForQuickMenu({'menuNm1':'교육지원', 'menuNm2':'교육지원', 'menuNm3':'훈련장', 'title':'훈련장사용신청', 'menuCd':'5015010', 'do&privacyYn':'N', 'menuPath':'${contextRoot}/support/support/ground/applyGround.do'});">훈련장사용신청</button>
			</div>
			<div class="offcanvas-body-top-menu" style="background-image: url('${contextRoot}/resources/ncoa/images/headerBackImg3.png');
			">
				<div class="header-logo"><img src="${contextRoot}/resources/ncoa/images/logo.svg" alt=""></div>
				<ul class="topMenuWrap" id="topMenu">
					<li class="">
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
					</li>
				</ul>
				<!-- <ul class="topMenuWrap" id="">
					<li>
						<a href="javascript:;" data-bs-toggle="dropdown">
							<p class="menuText">공통</p>
						</a>
						<ul class="topInnerMenuWrap">
							<li><a href="javascript:selectMenuLeft('951', '공통', '공통');">공통</a>
							</li>
							<li><a href="javascript:selectMenuLeft('952', '공통', '신청');">신청</a></li>
						</ul>
					</li>
					<li>
						<a href="javascript:;" data-bs-toggle="dropdown">
							<p class="menuText">관리자</p>
						</a>
						<ul class="topInnerMenuWrap">
							<li><a href="javascript:selectMenuLeft('101', '관리자', '시스템');">시스템</a>
							</li>
							<li><a href="javascript:selectMenuLeft('102', '관리자', '공통');">공통</a></li>
						</ul>
					</li>
					<li>
						<a href="javascript:;" data-bs-toggle="dropdown">
							<p class="menuText">교육훈련</p>
						</a>
						<ul class="topInnerMenuWrap">
							<li><a href="javascript:selectMenuLeft('201', '교육훈련', '교육·훈련');">교육·훈련</a>
							</li>
							<li><a href="javascript:selectMenuLeft('202', '교육훈련', '교육지원');">교육지원</a></li>
							<li><a href="javascript:selectMenuLeft('203', '교육훈련', '선행학습');">선행학습</a></li>
						</ul>
					</li>
					<li>
						<a href="javascript:;" data-bs-toggle="dropdown">
							<p class="menuText">학군단</p>
						</a>
						<ul class="topInnerMenuWrap">
							<li><a href="javascript:selectMenuLeft('301', '학군단', '학군단');">학군단</a>
							</li>
							<li><a href="javascript:selectMenuLeft('302', '학군단', '선발관리');">선발관리</a></li>
						</ul>
					</li>
					<li>
						<a href="javascript:;" data-bs-toggle="dropdown">
							<p class="menuText">평가</p>
						</a>
						<ul class="topInnerMenuWrap">
							<li><a href="javascript:selectMenuLeft('401', '평가', '평가');">평가</a>
							</li>
						</ul>
					</li>
					<li>
						<a href="javascript:;" data-bs-toggle="dropdown">
							<p class="menuText">사관후보생</p>
						</a>
						<ul class="topInnerMenuWrap">
							<li><a href="javascript:selectMenuLeft('503', '사관후보생', '입영훈련');">입영훈련</a>
							</li>
							<li><a href="javascript:selectMenuLeft('501', '사관후보생', '신상관리');">신상관리</a></li>
							<li><a href="javascript:selectMenuLeft('502', '사관후보생', '후보생계좌관리');">후보생계좌관리</a></li>
						</ul>
					</li>
					<li>
						<a href="javascript:;" data-bs-toggle="dropdown">
							<p class="menuText">임관</p>
						</a>
						<ul class="topInnerMenuWrap">
							<li><a href="javascript:selectMenuLeft('601', '임관', '임관관리');">임관관리</a>
							</li>
						</ul>
					</li>
					<li>
						<a href="javascript:;" data-bs-toggle="dropdown">
							<p class="menuText">예비전력</p>
						</a>
						<ul class="topInnerMenuWrap">
							<li><a href="javascript:selectMenuLeft('701', '예비전력', '관리자정보');">관리자정보</a>
							</li>
							<li><a href="javascript:selectMenuLeft('702', '예비전력', '교육생정보');">교육생정보</a></li>
						</ul>
					</li>
					<li>
						<a href="javascript:;" data-bs-toggle="dropdown">
							<p class="menuText">학군단(사용자)</p>
						</a>
						<ul class="topInnerMenuWrap">
							<li><a href="javascript:selectMenuLeft('804', '학군단(사용자)', '선발');">선발</a>
							</li>
							<li><a href="javascript:selectMenuLeft('803', '학군단(사용자)', '학군단');">학군단</a></li>
							<li><a href="javascript:selectMenuLeft('806', '학군단(사용자)', '사관후보생');">사관후보생</a></li>
							<li><a href="javascript:selectMenuLeft('802', '학군단(사용자)', '교육·훈련');">교육·훈련</a></li>
							<li><a href="javascript:selectMenuLeft('805', '학군단(사용자)', '평가');">평가</a></li>
							<li><a href="javascript:selectMenuLeft('807', '학군단(사용자)', '임관');">임관</a></li>
						</ul>
					</li>
					<li>
						<a href="javascript:;" data-bs-toggle="dropdown">
							<p class="menuText">정보서비스</p>
						</a>
						<ul class="topInnerMenuWrap">
							<li><a href="javascript:selectMenuLeft('903', '정보서비스', '사관후보생');">사관후보생</a>
							</li>
						</ul>
					</li>
				</ul> -->
			</div>
		</nav>
		<div class=" logInfoWrap">
			<div class="">
				<img src="${contextRoot}/resources/ncoa/images/user.svg" alt="">
				<p class="">${LoginUserVO.userNm}님</p>
			</div>
			<a class="" href="">
				<img src="${contextRoot}/resources/ncoa/images/mypageIcon.svg" alt="">
			</a>
			<a class="" href="${contextRoot}/logout.do">
				<img src="${contextRoot}/resources/ncoa/images/logout.svg" alt="">
			</a>
		</div>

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
			var openBiz = "", openMenuNm1 = "", openMenuNm2 = "";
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
						openMenuNm1 = resultList[i].menuNm;
						openMenuNm2 = resultList[i].menuNm;
						flag = false;
					}
					if (resultList[i - 1].menuCd == "") {
						html += `	<ul class="topInnerMenuWrap">\r`;
						html += `		<li><a href="javascript:selectMenuLeft('` + resultList[i].eopmuCd + `', '` + gMenuNm1 + `', '` + resultList[i].menuNm + `');">` + resultList[i].menuNm + `</a></li>\r`;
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
			selectMenuLeft(openBiz, openMenuNm1, openMenuNm2);
			// 모든 메뉴 열기
			document.querySelectorAll('.topMenuWrap > li').forEach(li => {
				li.addEventListener('mouseenter', () => {
					document.querySelectorAll('.topInnerMenuWrap').forEach(ul => {
						ul.style.display = 'block';
					});
				});

				li.addEventListener('mouseleave', () => {
					document.querySelectorAll('.topInnerMenuWrap').forEach(ul => {
						ul.style.display = 'none';
					});
				});
			});
		}


	</script>