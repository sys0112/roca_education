<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="ko">
<head>
	<jsp:include page="../include/head.jsp" flush="false" />
	<link rel="stylesheet" href="${contextRoot}/resources/ncoa/css/leftMenu.css" type="text/css"/>
	<link rel="stylesheet" href="${contextRoot}/resources/ncoa/css/topMenu.css" type="text/css"/>
	<link rel="stylesheet" href="${contextRoot}/resources/ncoa/css/contents.css" type="text/css"/>
</head>

<body>
	<!--wrapper-->
	<div class="wrapper">
		<!--start header -->
		<jsp:include page="../include/header.jsp" flush="false" />
		<!--end header -->
		<!--sidebar wrapper -->
		<div class="mainWrap">
			<jsp:include page="../include/sidebar.jsp" flush="false" />
			<!--end sidebar wrapper -->
			<!--start page wrapper -->
			<div class="content-main-page" style="margin-bottom: 0px;">
				<div class="page-content" style="padding: 0px;">
					<div class="card" id="contentsArea" style="margin-bottom: 0px; margin-left: 8px; padding:2px; padding-top: 0px; box-shadow: none;">
						<div class="card-body" style="padding: 6px;">
							<ul class="nav nav-tabs nav-primary" role="tablist" id="tabHeader">
								<li class="nav-item" role="presentation" style="height: 30px;" id="tabHeaderIdx0">
									<a class="nav-link active" data-bs-toggle="tab" href="#tabContentsIdx0" role="tab" aria-selected="true" style="height: 30px;  padding: 1px 0px 1px 10px;" id="tabHeaderLinkIdx0">
										<div class="d-flex align-items-center" onClick="window.dispatchEvent(new Event('resize'));">
											<div class="tab-icon"><i class='bx bx-calendar font-18 me-1'></i></div>
											<div class="tab-title" onclick="currentTab($(this).parent().parent().parent());">일정&nbsp;&nbsp;</div>
										</div>
									</a>
								</li>
							</ul>
							<div class="tab-content" id="tabContents" style="">
								<div class="tab-pane fade show active" role="tabpanel" id="tabContentsIdx0" style="height: 100%;">
									<div class="card mb-1" style="margin-bottom: 0px !important;">
										<div class="card-body" style="padding: 5px;" id="calendarArea">
											<div class="row align-items-center mt-2 mb-2">
												<div class="col-sm-4">
														<button class="button is-rounded today noprint">Today</button>
														<button class="button is-rounded prev noprint">
																<img alt="prev" src="${contextRoot}/resources/ncoa/images/tui-calendar/ic-arrow-line-left.png" srcset="
																		${contextRoot}/resources/ncoa/images/tui-calendar/ic-arrow-line-left@2x.png 2x,
																		${contextRoot}/resources/ncoa/images/tui-calendar/ic-arrow-line-left@3x.png 3x">
														</button>
														<button class="button is-rounded next noprint">
																<img alt="prev" src="${contextRoot}/resources/ncoa/images/tui-calendar/ic-arrow-line-right.png" srcset="
																		${contextRoot}/resources/ncoa/images/tui-calendar/ic-arrow-line-right@2x.png 2x,
																		${contextRoot}/resources/ncoa/images/tui-calendar/ic-arrow-line-right@3x.png 3x
																">
														</button>
													</div>
												<div class="col-sm-4 text-center">
														<div class="font-20 navbar--range"></div>
												</div>
												<div class="col-sm-4 text-end">
													<button type="button" class="font-14 btn btn-sm btn-outline-primary noprint" id="btnPrintCalendar" onClick="printDiv('calendarArea');"><i class="bx bx-printer"></i>출력</button>
												</div>
											</div>
											<div class="row align-items-center">
												<div class="col-sm-12">
													<div id="calendar" style="height: calc(72vh);"></div>
												</div>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
		<!--end page wrapper -->
		<!--start footer-->
		<!--  <%
		//<jsp:include page="../include/footer.jsp" flush="false" />
		%>-->
		<!--end footer -->
	</div>
	<!--end wrapper-->
	
	<!--start modal-->
	<jsp:include page="../include/modal.jsp" flush="false" />
	<!--end modal-->
	<!--app JS-->
	<script src="${contextRoot}/assets/js/app.js" type="text/javascript"></script>
</body>

<script>
	//=========================================
	// 달력
	//=========================================
	var navbarRange = $('.navbar--range');
	var prevButton = $('.prev');
	var nextButton = $('.next');
	var todayButton = $('.today');
	var Calendar = window.tui.Calendar;
	var MONTHLY_CUSTOM_THEME = {
		// month header 'dayname'
		'month.dayname.height': '42px',
		'month.dayname.borderLeft': 'none',
		'month.dayname.paddingLeft': '8px',
		'month.dayname.paddingRight': '0',
		'month.dayname.fontSize': '16px',
		'month.dayname.backgroundColor': 'inherit',
		'month.dayname.fontWeight': 'normal',
		'month.dayname.textAlign': 'left',
		'month.dayname.borderBottom': '1px solid #e5e5e5',
		
		// month day grid cell 'day'
		'month.holidayExceptThisMonth.color': '#f3acac',
		'month.dayExceptThisMonth.color': '#bbb',
		'month.weekend.backgroundColor': '#ffba6b2b',
		'month.day.fontSize': '16px',
		
		// month schedule style
		'month.schedule.borderRadius': '5px',
		'month.schedule.height': '18px',
		'month.schedule.marginTop': '2px',
		'month.schedule.marginLeft': '10px',
		'month.schedule.marginRight': '10px',
		
		// month more view
		'month.moreView.boxShadow': 'none',
		'month.moreView.paddingBottom': '0',
		'month.moreView.border': '1px solid #9a935a',
		'month.moreView.backgroundColor': '#f9f3c6',
		'month.moreViewTitle.height': '28px',
		'month.moreViewTitle.marginBottom': '0',
		'month.moreViewTitle.backgroundColor': '#f4f4f4',
		'month.moreViewTitle.borderBottom': '1px solid #ddd',
		'month.moreViewTitle.padding': '0 10px',
		'month.moreViewList.padding': '10px'
	};
	
    prevButton.on('click', function () {
        cal.prev();
        update();
    });
    nextButton.on('click', function () {
        cal.next();
        update();
    });
    todayButton.on('click', function () {
        cal.today();
        update();
    });

    function getNavbarRange(tzStart, tzEnd, viewType) {
    	  var start = tzStart.toDate();
    	  var end = tzEnd.toDate();
    	  var middle;
    	  if (viewType === 'month') {
    	    middle = new Date(start.getTime() + (end.getTime() - start.getTime()) / 2);

    	    return moment(middle).format('YYYY-MM');
    	  }
    	  if (viewType === 'day') {
    	    return moment(start).format('YYYY-MM-DD');
    	  }
    	  if (viewType === 'week') {
    	    return moment(start).format('YYYY-MM-DD') + ' ~ ' + moment(end).format('YYYY-MM-DD');
    	  }
    	  throw new Error('no view type');
    	}

    function update() {
        var rangeStart = cal.getDateRangeStart();
        var rangeEnd = cal.getDateRangeEnd();

        navbarRange.text(getNavbarRange(rangeStart, rangeEnd, cal.getViewName()));
    }
	
	var cal = new Calendar('#calendar', {
		usageStatistics: false,
	  	isReadOnly: true,
	  	defaultView: 'month',
	  	month: {
	  		dayNames: ['일요일','월요일','화요일','수요일','목요일','금요일','토요일'],
	  	},
	  	calendars: [],
	  	//theme: MONTHLY_CUSTOM_THEME,
	  	useFormPopup: false,
	  	useDetailPopup: false,
	  	template: {
	    	popupIsAllday: function () {
	      		return 'All day?';
	    	},
	    	popupStateFree: function () {
	      		return '🏝️ Free';
	    	},
	    	popupStateBusy: function () {
	      		return '🔥 Busy';
	    	},
	    	titlePlaceholder: function () {
	      		return 'Enter title';
	    	},
	    	locationPlaceholder: function () {
	      		return 'Enter location';
	    	},
	    	startDatePlaceholder: function () {
	      		return 'Start date';
	    	},
	    	endDatePlaceholder: function () {
	      		return 'End date';
	    	},
	    	popupSave: function () {
	      		return 'Add Event';
	    	},
	    	popupUpdate: function () {
	      		return 'Update Event';
	    	},
	    	popupEdit: function () {
	      		return 'Modify';
	    	},
	    	popupDelete: function () {
	      		return 'Remove';
	    	},
	    	popupDetailTitle: function (data) {
	      		return 'Detail of ' + data.title;
	    	},
		},
	});
	update();
		
	//=========================================
	// 전역변수
	//=========================================
	var enterKey = jQuery.Event( "keypress", { keyCode: 13 } );
	var tabKey = jQuery.Event( "keypress", { keyCode: 9 } );
	var tabIdx = 0, currentIdx = 0;
	var pageList = [{idx: 0, title: "일정", menuCd: ""}];

	//=========================================
	// 프로그램 페이지 호출
	//=========================================
	function callPage(item) {
		// 페이지 리스트에 활성화 되어 있는지 확인
		for (var i=0; i < pageList.length; i++) {
			if (item.menuCd == pageList[i].menuCd && pageList[i].idx != -1) {
				$("#tabHeaderLinkIdx" + i).get(0).click();
				currentIdx = i;
				return;
			}
		}
		
		// .do 아닌 값은 미구현 페이지임
		if (item.menuPath.indexOf(".do") < 0) {
			alert("준비중 입니다.");
			return;
		}
		
		tabIdx++;
		pageList.push({idx: tabIdx, title: item.title, menuCd: item.menuCd});
		
		currentIdx = tabIdx;
		
		// Tab Header 추가
		var headerHTML = "";
		headerHTML += `<li class="nav-item" role="presentation" style="height: 30px;" id="tabHeaderIdx` + tabIdx + `">`;
		headerHTML += `    <a class="nav-link" data-bs-toggle="tab" href="#tabContentsIdx` + tabIdx + `" role="tab" aria-selected="true" style="height: 30px;  padding: 1px 0px 1px 10px;" id="tabHeaderLinkIdx` + tabIdx + `">`;
		headerHTML += `        <div class="d-flex align-items-center">`;
		headerHTML += `            <div class="tab-title" onclick="currentTab($(this).parent().parent().parent());">` + item.title + `</div>`;
		headerHTML += `            <div class="tab-icon" onclick="removeTab($(this).parent().parent().parent());"><i class='bx bx-x font-18 me-1'></i></div>`;
		headerHTML += `        </div>`;
		headerHTML += `    </a>`;
		headerHTML += `</li>`;
		
		$("#tabHeader").append(headerHTML);
		
		// Tab Contents div 추가
		var contentsHTML = "";
		var parent = grid.data.items[parentIdx(grid.data.items, "menuCd", item.highCd)];
		contentsHTML += `<div class="tab-pane fade show active" role="tabpanel" id="tabContentsIdx` + tabIdx + `" style="" data-page="` + item.menuPath + `?eopmuCd=` + item.eopmuCd + `&menuNm1=` + item.menuNm1 + `&menuNm2=` + item.menuNm2 + `&menuNm3=` + parent.title + `&menuCd=` + item.menuCd + `&menuNm=` + item.title + `&menuPath=` + item.menuPath + `&privacyYn=` + item.privacyYn + `"></div>`;
		
		$("#tabContents").append(contentsHTML);
		
		var el = $("#tabContentsIdx" + tabIdx);
		var xhttp = new XMLHttpRequest();
		xhttp.open('GET', el[0].dataset.page, true);
		xhttp.send();
		xhttp.onreadystatechange = function () {
			if (this.readyState == 4 && this.status == 200) {
				el.html(this.responseText);
			}
			// 추가한 탭 클릭이벤트 발생
			$("#tabHeaderLinkIdx" + tabIdx).get(0).click();

			//=========================================
			// 탭 클릭시 대응코드
			//=========================================
			$("#tabHeaderLinkIdx" + tabIdx).on("click", function() {
				// Window reize event 강제 발생
				window.dispatchEvent(new Event("resize"));
			});
		};
	}	
	
	//=========================================
	// 프로그램 페이지 호출(헤더 퀵메뉴용)
	//=========================================
	function callPageForQuickMenu(item) {
		// 페이지 리스트에 활성화 되어 있는지 확인
		for (var i=0; i < pageList.length; i++) {
			if (item.menuCd == pageList[i].menuCd && pageList[i].idx != -1) {
				$("#tabHeaderLinkIdx" + i).get(0).click();
				currentIdx = i;
				return;
			}
		}
		
		// .do 아닌 값은 미구현 페이지임
		if (item.menuPath.indexOf(".do") < 0) {
			alert("준비중 입니다.");
			return;
		}
		
		tabIdx++;
		pageList.push({idx: tabIdx, title: item.title, menuCd: item.menuCd});
		
		currentIdx = tabIdx;
		
		// Tab Header 추가
		var headerHTML = "";
		headerHTML += `<li class="nav-item" role="presentation" style="height: 30px;" id="tabHeaderIdx` + tabIdx + `">`;
		headerHTML += `    <a class="nav-link" data-bs-toggle="tab" href="#tabContentsIdx` + tabIdx + `" role="tab" aria-selected="true" style="height: 30px;  padding: 1px 0px 1px 10px;" id="tabHeaderLinkIdx` + tabIdx + `">`;
		headerHTML += `        <div class="d-flex align-items-center">`;
		headerHTML += `            <div class="tab-title" onclick="currentTab($(this).parent().parent().parent());">` + item.title + `</div>`;
		headerHTML += `            <div class="tab-icon" onclick="removeTab($(this).parent().parent().parent());"><i class='bx bx-x font-18 me-1'></i></div>`;
		headerHTML += `        </div>`;
		headerHTML += `    </a>`;
		headerHTML += `</li>`;
		
		$("#tabHeader").append(headerHTML);
		
		// Tab Contents div 추가
		var contentsHTML = "";
		contentsHTML += `<div class="tab-pane fade show active" role="tabpanel" id="tabContentsIdx` + tabIdx + `" style="" data-page="` + item.menuPath + `?eopmuCd=` + item.eopmuCd + `&menuNm1=` + item.menuNm1 + `&menuNm2=` + item.menuNm2 + `&menuNm3=` + item.menuNm3 + `&menuCd=` + item.menuCd + `&menuNm=` + item.title + `&menuPath=` + item.menuPath + `&privacyYn=` + item.privacyYn + `"></div>`;
		
		$("#tabContents").append(contentsHTML);
		
		var el = $("#tabContentsIdx" + tabIdx);
		var xhttp = new XMLHttpRequest();
		xhttp.open('GET', el[0].dataset.page, true);
		xhttp.send();
		xhttp.onreadystatechange = function () {
			if (this.readyState == 4 && this.status == 200) {
				el.html(this.responseText);
			}
			// 추가한 탭 클릭이벤트 발생
			$("#tabHeaderLinkIdx" + tabIdx).get(0).click();

			//=========================================
			// 탭 클릭시 대응코드
			//=========================================
			$("#tabHeaderLinkIdx" + tabIdx).on("click", function() {
				// Window reize event 강제 발생
				window.dispatchEvent(new Event("resize"));
			});
		};
	}	
	
	//=========================================
	// 현재 탭 인덱스 설정
	//=========================================
	function currentTab(tab) {
		currentIdx = tab[0].id.replace("tabHeaderIdx", "");
	}

	//=========================================
	// 탭 제거
	//=========================================
	function removeTab(tab) {
		// Window reize event 강제 발생
		window.dispatchEvent(new Event("resize"));

		var idx = tab[0].id.replace("tabHeaderIdx", "");
		$("#tabHeaderIdx" + idx).remove();
		$("#tabContentsIdx" + idx).remove();
		
		// 페이지 리스트에서 삭제한 인덱스의 idx 값 -1 로 변경
		pageList[idx].idx = -1;
		
		// 현재 탭과 삭제하려는 탭 인덱스 다른 경우 현재 탭 활성화
		if (currentIdx != idx) {
			$("#tabHeaderLinkIdx" + currentIdx).get(0).click();
		} else {
			// 현재 탭과 삭제하려는 탭 인덱스 같으면 페이지 리스트에서 현재탭보다 작은 인덱스 중 삭제되지 않은 탭 활성화
			for (var i=idx-1; i > -1; i--) {
				if (pageList[i].idx != -1) {
					$("#tabHeaderLinkIdx" + i).get(0).click();
					currentIdx = i;
					break;
				}
			}
		}
	}
	
	//=========================================
	// 출력 함수
	//=========================================
	function printDiv(div) {
		$("#" + div).printThis({
			debug: false,               // show the iframe for debugging
			importCSS: true,            // import page CSS
			importStyle: false,         // import style tags
			printContainer: true,       // grab outer container as well as the contents of the selector
			loadCSS: "",  				// path to additional css file - us an array [] for multiple
			pageTitle: "",              // add title to print page
			removeInline: false,        // remove all inline styles from print elements
			printDelay: 333,            // variable print delay
			header: null,               // prefix to html
			footer: null,               // postfix to html
			base: false,                // preserve the BASE tag, or accept a string for the URL
			formValues: true,           // preserve input/form values
			canvas: false,              // copy canvas elements (experimental)
			doctypeString: '',          // enter a different doctype for older markup
			removeScripts: false        // remove script tags from print content
		});
	}
</script>

</html>