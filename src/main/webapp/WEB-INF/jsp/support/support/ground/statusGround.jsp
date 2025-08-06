<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%-- 오늘날짜 yyyy-MM-dd --%>
<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<style>
.checkbox-1  input {accent-color: #00FFFF;}
.checkbox-2  input {accent-color: #DC143C;}
.checkbox-3  input {accent-color: #0000FF;}
.checkbox-4  input {accent-color: #BDB76B;}
.checkbox-5  input {accent-color: #7FFF00;}
.checkbox-6  input {accent-color: #FF7F50;}
.checkbox-7  input {accent-color: #6495ED;}
.checkbox-8  input {accent-color: #FFF8DC;}
.checkbox-9  input {accent-color: #66CDAA;}
.checkbox-10 input {accent-color: #9932CC;}
.checkbox-11 input {accent-color: #E9967A;}
.checkbox-12 input {accent-color: #8FBC8F;}
.checkbox-13 input {accent-color: #00CED1;}
.checkbox-14 input {accent-color: #FF1493;}
.checkbox-15 input {accent-color: #00BFFF;}
.checkbox-16 input {accent-color: #FFFAF0;}
.checkbox-17 input {accent-color: #DCDCDC;}
.checkbox-18 input {accent-color: #FFD700;}
.checkbox-19 input {accent-color: #ADFF2F;}
.checkbox-20 input {accent-color: #F0FFF0;}
.checkbox-21 input {accent-color: #FF69B4;}
.checkbox-22 input {accent-color: #F0E68C;}
.checkbox-23 input {accent-color: #FFF0F5;}
.checkbox-24 input {accent-color: #E6E6FA;}
.checkbox-25 input {accent-color: #7CFC00;}
.checkbox-26 input {accent-color: #FFFACD;}
.checkbox-27 input {accent-color: #90EE90;}
.checkbox-28 input {accent-color: #87CEFA;}
.checkbox-29 input {accent-color: #FF00FF;}
.checkbox-30 input {accent-color: #EE82EE;}
</style>

<!-- 훈련장 사용신청 모달(신청현황 상세보기용) -->
<jsp:include page="./popup/writeApplyGroundPopup2.jsp" />

<div class="page-content" id="supportStatuaGround" style="padding: 0.25rem 3px 3px 3px">
	<!--breadcrumb-->
	<div class="page-breadcrumb d-none d-sm-flex align-items-center mb-1">
		<div class="">
			<nav aria-label="breadcrumb">
				<ol class="breadcrumb mb-0 p-0">
					<li class="breadcrumb-item" style="font-size: 14px;"><i class="bx bx-home-alt"></i></li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm1}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm2}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm3}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm}</li>
				</ol>
			</nav>
		</div>
	</div>
	<!--end breadcrumb-->

	<!-- 달력 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-2">
					<div class="card align-ite" style="padding: 8px;" id="groundList">
						<div class="text-start checkbox-1">
							<input type="checkbox" id="cb-1" value="" checked onClick="return false;">
							<label for="cb-1">각개전투훈련장1</label>
						</div>
					</div>
				</div>
				<div class="col-sm-10">
					<div class="row align-items-center mb-2">
						<div class="col-sm-auto">
							<select class="form-select form-select-sm" name="s_gubun" id="s_gubun">
								<option value="month">월간</option>
								<option value="week">주간</option>
								<!-- <option value="day">Daily</option> -->
							</select>
						</div>
						<div class="col-sm-auto">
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
						<div class="col-sm-auto d-none">
							<select class="form-select form-select-sm" name="s_geonmulCd" id="s_geonmulCd" title="훈련장 선택"></select>
						</div>
						<div class="col-sm-6 text-center">
								<div class="font-20 navbar--range"></div>
						</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12">
							<div id="calendarStatusGround" style="height: calc(72vh);"></div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>		
</div>

<script>
/* jshint esversion : 6 */
//==================================================
// DOMContentLoaded
//==================================================
$(document).ready(function() {
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	supportStatuaGround.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 훈련장 selectBox 설정
    $('#supportStatuaGround').find('#s_geonmulCd').setCommonCodeList({
         url  	     : contextRoot + "/support/support/ground/applyGround/selectGroundCodeList.do"
        ,valueField  : 'geonmulCd'
        ,labelField  : 'geonmulNm'
        ,callbackFunc : function() {
        	// 일정 표출
        	updateStatusGround();
        }
	});

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 월간/주간 구분
	$("#supportStatuaGround").find("#s_gubun").on("change", function(e) {
		updateStatusGround();
	});
	// 훈련장
	$('#supportStatuaGround').find("#s_geonmulCd").on("change", function(e) {
		updateStatusGround();
	});
	// 달력 이벤트 핸들러
	calStatusGround.on("clickEvent", function(e) {
		//---------------------------------------------------
		// 사용신청 상세보기 팝업
		//---------------------------------------------------
		// 파라미터 설정
		var item = {};
		item.stat = "U";
		item.sincheongNo = e.event.id;
		writeApplyGroundModal2.paramItem = item;

		// 훈련장사용신청 모달 열기
		openModalPopup("writeApplyGroundModal2");
	});
});

//=========================================
// 달력
//=========================================
var navbarRangeStatusGround = $('#supportStatuaGround').find('.navbar--range');
var prevButtonStatusGround = $('#supportStatuaGround').find('.prev');
var nextButtonStatusGround = $('#supportStatuaGround').find('.next');
var todayButtonStatusGround = $('#supportStatuaGround').find('.today');
var CalendarStatusGround = window.tui.Calendar;

prevButtonStatusGround.on('click', function () {
    calStatusGround.prev();
    updateStatusGround();
});
nextButtonStatusGround.on('click', function () {
    calStatusGround.next();
    updateStatusGround();
});
todayButtonStatusGround.on('click', function () {
    calStatusGround.today();
    updateStatusGround();
});

function getNavbarRangeStatusGround(tzStart, tzEnd, viewType) {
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

function updateStatusGround() {
	// 월간/주간 설정
	calStatusGround.changeView( $('#supportStatuaGround').find('#s_gubun').val() );
	
    var rangeStart = calStatusGround.getDateRangeStart();
    var rangeEnd = calStatusGround.getDateRangeEnd();
	
    var text = getNavbarRangeStatusGround(rangeStart, rangeEnd, calStatusGround.getViewName());
    navbarRangeStatusGround.text(text);
    
    // 일정 가져와 달력 표출
	$.ajax({
		type: "GET",
		url : contextRoot + "/support/support/ground/statusGround/selectApplyGroundList.do",
		datatype: "json",
		data: {s_geonmulCd : $('#supportStatuaGround').find('#s_geonmulCd').val(),
			   s_yyyymm : text.substr(0, 7),},
		async: false,
		success : function(data) {
			console.log(data.resultList);
			var events = data.resultList.map(function(item) {
				return {
					id : item.sincheongNo,
					calendarId : 'cal1',
					title : item.yongdo,
					start : item.sayongStartDt + "T" + item.sayongStartTime + ":00",
					end : item.sayongEndDt + "T" + item.sayongEndTime + ":00",
					backgroundColor : getColor(item.ord),
				}
			});

			// 좌측 훈련장 리스트 설정
		    var html = ``, temp = ``, compare = ``;
			var list = data.resultList;
			var sortList = 	list.sort((a, b) => a.ord - b.ord);	// 정렬
			console.log(sortList);
			sortList.map(function(item) {
				temp  = `<div class="text-start checkbox-\${item.ord} mt-2 mb-2">`;
				temp += `<input type="checkbox" id="cb-\${item.ord}" value="" checked onClick="return false;">&nbsp;`;
				temp += `<label for="cb-\${item.ord}">\${item.geonmulNm}</label>`;
				temp += `</div>`;
				
				if (temp != compare) {
					compare = temp;
					html += compare;
				}
			});
			
			$("#supportStatuaGround").find("#groundList").html(html);
			
			calStatusGround.clear();
			calStatusGround.createEvents(events);
		}
	});
}

function getColor(p) {
	if (p ==  "1") return "#00FFFF";
	if (p ==  "2") return "#DC143C";
	if (p ==  "3") return "#0000FF";
	if (p ==  "4") return "#BDB76B";
	if (p ==  "5") return "#7FFF00";
	if (p ==  "6") return "#FF7F50";
	if (p ==  "7") return "#6495ED";
	if (p ==  "8") return "#FFF8DC";
	if (p ==  "9") return "#66CDAA";
	if (p == "10") return "#9932CC";
	if (p == "11") return "#E9967A";
	if (p == "12") return "#8FBC8F";
	if (p == "13") return "#00CED1";
	if (p == "14") return "#FF1493";
	if (p == "15") return "#00BFFF";
	if (p == "16") return "#FFFAF0";
	if (p == "17") return "#DCDCDC";
	if (p == "18") return "#FFD700";
	if (p == "19") return "#ADFF2F";
	if (p == "20") return "#F0FFF0";
	if (p == "21") return "#FF69B4";
	if (p == "22") return "#F0E68C";
	if (p == "23") return "#FFF0F5";
	if (p == "24") return "#E6E6FA";
	if (p == "25") return "#7CFC00";
	if (p == "26") return "#FFFACD";
	if (p == "27") return "#90EE90";
	if (p == "28") return "#87CEFA";
	if (p == "29") return "#FF00FF";
	if (p == "30") return "#EE82EE";
}

var calStatusGround = new Calendar('#calendarStatusGround', {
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
  	week: {
  	    taskView: false,
  	},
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

	
//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
/*
var supportStatuaGround = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	pagination01 : null,
	grid01 : null,
	dataView01 : null,
	data01 : {},
	columns01 : [],
	options01 : {
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	
	//---------------------------------------------------
	// Formatter 함수
	//---------------------------------------------------
	TaskNameFormatter01 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

		// 사용용도 링크표시
		if (columnDef.field == "yongdo") {
			return `<a href="#">\${value}</a>`;
		}
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supportStatuaGround.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supportStatuaGround.dataView01) supportStatuaGround.dataView01.destroy();
		if (supportStatuaGround.grid01) supportStatuaGround.grid01.destroy();

		supportStatuaGround.columns01 = [
		  	{id: "no"					,name: "No."		,field: "no"				,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sincheongDt"			,name: "신청일자"		,field: "sincheongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sincheongNm"			,name: "신청자"		,field: "sincheongNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sincheongGyegeupNm"	,name: "계급"			,field: "sincheongGyegeupNm",minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sincheongBuseoNm"		,name: "소속"			,field: "sincheongBuseoNm"	,minWidth: 200	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "geonmulNm"			,name: "훈련장"		,field: "geonmulNm"			,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "sayongStartF"			,name: "사용시작일시"	,field: "sayongStartF"		,minWidth: 130	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sayongEndF"			,name: "사용종료일시"	,field: "sayongEndF"		,minWidth: 130	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yongdo"				,name: "사용용도"		,field: "yongdo"			,minWidth: 400	,cssClass: ""			,resizable: true	,sortable: false	,formatter: supportStatuaGround.TaskNameFormatter01},
		];

		// instantiate SlickGrid and SlickDataView
		supportStatuaGround.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supportStatuaGround.grid01 = new Slick.Grid("#supportStatuaGround-myGrid01", supportStatuaGround.dataView01, supportStatuaGround.columns01, supportStatuaGround.options01);
		supportStatuaGround.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supportStatuaGround.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supportStatuaGround-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 90,  // defaults to 20
	        minHeight: 180,     // defaults to 180
	        minWidth: 300,      // defaults to 300

	        // you can also add some max values (none by default)
	        // maxHeight: 1000
	        // maxWidth: 2000
	    }
	    // the 2nd argument is an object and is optional
	    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
	    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
	    // { height: 300 }
	  	);
		supportStatuaGround.grid01.registerPlugin(supportStatuaGround.resizer01);
	  	
	  	// 페이징 처리
	    supportStatuaGround.pagination01 = new tui.Pagination('#supportStatuaGround-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supportStatuaGround.dataView01.setPagingOptions({ pageSize: 20 });
	    supportStatuaGround.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supportStatuaGround.grid01.getEditController().commitCurrentEdit();
			supportStatuaGround.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#supportStatuaGround').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportStatuaGround.createHeaderRow01) supportStatuaGround.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportStatuaGround.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supportStatuaGround.grid01.updateRowCount();
			supportStatuaGround.grid01.render();
			
			// 총 건수 표시
			$('#supportStatuaGround').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supportStatuaGround.pagination01.reset(args.itemCount);
		});
		
		supportStatuaGround.dataView01.onRowsChanged.subscribe(function (e, args) {
			supportStatuaGround.grid01.invalidateRows(args.rows);
			supportStatuaGround.grid01.render();
		});
		
		supportStatuaGround.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportStatuaGround.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supportStatuaGround.pagination01.movePageTo(1);
		});

		supportStatuaGround.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supportStatuaGround.pagination01.getCurrentPage();
			var activeRow = supportStatuaGround.grid01.activeRow + (supportStatuaGround.pagination01._options.itemsPerPage * (supportStatuaGround.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supportStatuaGround.dataView01.items[activeRow].stat = "U";
		});

		// 클릭 이벤트 처리
		supportStatuaGround.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supportStatuaGround.grid01.getEditController().commitCurrentEdit();

			var item = supportStatuaGround.dataView01.getItem(args.row);
	    	    	
	    	// 사용용도
	    	if (args.cell == 8) {
	    		//---------------------------------------------------
	    		// 사용신청 상세보기 팝업
	    		//---------------------------------------------------
	    		// 파라미터 설정
	    		item.stat = "U";
	    		writeApplyGroundModal.paramItem = item;

	    		// 훈련장사용신청 모달 열기
	    		openModalPopup("writeApplyGroundModal");
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/ground/applyGround/selectApplyGroundList.do",
			data : {
				s_sdate	: $("#supportStatuaGround").find("#s_sdate").val(),
				s_edate	: $("#supportStatuaGround").find("#s_edate").val(),
				s_userId: $("#supportStatuaGround").find("#s_userId").val(),
			},
			success : supportStatuaGround.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supportStatuaGround.initGrid01();
		
		supportStatuaGround.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportStatuaGround.data01.length; i++){
			supportStatuaGround.data01[i].stat 	= "R";
			supportStatuaGround.data01[i].id 	= "id_" + i;
			supportStatuaGround.data01[i].no 	= i + 1;
			supportStatuaGround.data01[i].sort 	= (supportStatuaGround.data01[i].sort) ? supportStatuaGround.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supportStatuaGround.dataView01.beginUpdate();
		supportStatuaGround.dataView01.setItems(supportStatuaGround.data01);
		supportStatuaGround.dataView01.endUpdate();
		
		supportStatuaGround.grid01.setFocus();
		supportStatuaGround.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가 (사용신청)
	//---------------------------------------------------
	rowAdd01 : function() {
		// 파라미터 설정
		var item = {
			stat				: "C",
			sincheongDt			: "",
			sincheongNo			: "",
			sincheongId			: "${LoginUserVO.userId}",
			sincheongNm			: "${LoginUserVO.userNm}",
			sincheongGyegeup	: "${LoginUserVO.gyegeupCd}",
			sincheongGyegeupNm	: "${LoginUserVO.gyegeupNm}",
			sincheongBuseo		: "${LoginUserVO.buseoCd}",
			sincheongBuseoNm	: "${LoginUserVO.buseoNm}",
			jinhaengSangtae		: "01",
			jinhaengSangtaeNm	: "신청",
			sayongStartDt		: "${SYSDATE}"
		};
		writeApplyGroundModal.paramItem = item;
		
		// 훈련장사용신청 모달 열기
		openModalPopup("writeApplyGroundModal");
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supportStatuaGround.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supportStatuaGround.grid01.activeRow === undefined || supportStatuaGround.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supportStatuaGround.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supportStatuaGround.pagination01.getCurrentPage();
			var activeRow = supportStatuaGround.grid01.activeRow + (supportStatuaGround.pagination01._options.itemsPerPage * (supportStatuaGround.pagination01.getCurrentPage() - 1));
			
			confirmModal.show("삭제확인", "선택하신 훈련장사용신청서를 삭제하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/support/support/ground/applyGround/deleteApplyGround.do",
					data : supportStatuaGround.grid01.data.items[activeRow],
					success : supportStatuaGround.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supportStatuaGround.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (supportStatuaGround.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("훈련장사용신청리스트", supportStatuaGround.grid01.getColumns(), supportStatuaGround.dataView01.getItems(), supportStatuaGround.menuInfo);
		}
	},
};
*/
</script>
