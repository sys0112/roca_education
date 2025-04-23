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

<div class="page-content" id="supervisorLoginHistory" style="padding: 0.25rem 3px 3px 3px">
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

	<!-- 검색 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center">
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="사용자명 입력..." name="s_name" id="s_name" title="사용자명 입력" onChange="supervisorLoginHistory.initGridAll();" />
				</div>
				<div class="col-sm-auto">
					<div class="input-group input-group-sm d-flex flex-a-c">
						<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_startDt" id="s_startDt" title="시작일자" onChange="supervisorLoginHistory.initGridAll();" />
						&nbsp;~&nbsp;
						<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_endDt" id="s_endDt" title="종료일자" onChange="supervisorLoginHistory.initGridAll();" />
					</div>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_userGb" id="s_userGb" title="사용자구분 선택" onChange="supervisorLoginHistory.initGridAll();"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>									
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2" style="height: 32px;">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">로그인 이력 리스트</div>
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supervisorLoginHistory-myContainer01">
					<div id="supervisorLoginHistory-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supervisorLoginHistory-pagination01" class="tui-pagination"></div>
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
	supervisorLoginHistory.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#supervisorLoginHistory').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 기간 설정
	//---------------------------------------------------
	$('#supervisorLoginHistory').find('#s_startDt').val("${SYSDATE}");
	$('#supervisorLoginHistory').find('#s_endDt').val("${SYSDATE}");

	//---------------------------------------------------
	// 검색조건 select 설정
	//---------------------------------------------------
	// 사용자구분
    $('#supervisorLoginHistory').find('#s_userGb').setCommonCodeList({
	     daeCd       : 'CS130'
	    ,optionLabel : "사용자구분 선택"
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorLoginHistory.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#supervisorLoginHistory").find("#btnSelect01").on("click", function() {
		supervisorLoginHistory.selectList01();
	});
	// 엑셀
	$("#supervisorLoginHistory").find("#btnExcel01").on("click", function() {
		supervisorLoginHistory.excel01();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//supervisorLoginHistory.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorLoginHistory = {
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
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supervisorLoginHistory.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorLoginHistory.dataView01) supervisorLoginHistory.dataView01.destroy();
		if (supervisorLoginHistory.grid01) supervisorLoginHistory.grid01.destroy();

		supervisorLoginHistory.columns01 = [
		  	{id: "no"		,name: "No."		,field: "no"		,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "logNo"	,name: "로그번호"		,field: "logNo"		,minWidth: 150	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "userId"	,name: "사용자ID"		,field: "userId"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "userNm"	,name: "사용자명"		,field: "userNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "userGbNm"	,name: "사용자구분"	,field: "userGbNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "buseoNm"	,name: "소속"			,field: "buseoNm"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "startDt"	,name: "로그인 일시"	,field: "startDt"	,minWidth: 150	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "endDt"	,name: "로그아웃 일시"	,field: "endDt"		,minWidth: 150	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "userIp"	,name: "사용자 IP"		,field: "userIp"	,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorLoginHistory.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorLoginHistory.grid01 = new Slick.Grid("#supervisorLoginHistory-myGrid01", supervisorLoginHistory.dataView01, supervisorLoginHistory.columns01, supervisorLoginHistory.options01);
		supervisorLoginHistory.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorLoginHistory.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorLoginHistory-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorLoginHistory.grid01.registerPlugin(supervisorLoginHistory.resizer01);
	  	
	  	// 페이징 처리
	    supervisorLoginHistory.pagination01 = new tui.Pagination('#supervisorLoginHistory-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supervisorLoginHistory.dataView01.setPagingOptions({ pageSize: 20 });
	    supervisorLoginHistory.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supervisorLoginHistory.grid01.getEditController().commitCurrentEdit();
			supervisorLoginHistory.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#supervisorLoginHistory').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorLoginHistory.createHeaderRow01) supervisorLoginHistory.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorLoginHistory.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorLoginHistory.grid01.updateRowCount();
			supervisorLoginHistory.grid01.render();
			
			// 총 건수 표시
			$('#supervisorLoginHistory').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supervisorLoginHistory.pagination01.reset(args.itemCount);
		});
		
		supervisorLoginHistory.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorLoginHistory.grid01.invalidateRows(args.rows);
			supervisorLoginHistory.grid01.render();
		});
		
		supervisorLoginHistory.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorLoginHistory.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supervisorLoginHistory.pagination01.movePageTo(1);
		});

		supervisorLoginHistory.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supervisorLoginHistory.pagination01.getCurrentPage();
			var activeRow = supervisorLoginHistory.grid01.activeRow + (supervisorLoginHistory.pagination01._options.itemsPerPage * (supervisorLoginHistory.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supervisorLoginHistory.dataView01.items[activeRow].stat = "U";
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/log/loginHistory/selectLoginHistoryList.do",
			data : {
				s_name		: $("#supervisorLoginHistory").find("#s_name").val(),
				s_startDt	: $("#supervisorLoginHistory").find("#s_startDt").val(),
				s_endDt		: $("#supervisorLoginHistory").find("#s_endDt").val(),
				s_userGb	: $("#supervisorLoginHistory").find("#s_userGb").val(),
			},
			success : supervisorLoginHistory.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorLoginHistory.initGrid01();
		
		supervisorLoginHistory.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorLoginHistory.data01.length; i++){
			supervisorLoginHistory.data01[i].stat 	= "R";
			supervisorLoginHistory.data01[i].id 	= "id_" + i;
			supervisorLoginHistory.data01[i].no 	= i + 1;
			supervisorLoginHistory.data01[i].sort 	= (supervisorLoginHistory.data01[i].sort) ? supervisorLoginHistory.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorLoginHistory.dataView01.beginUpdate();
		supervisorLoginHistory.dataView01.setItems(supervisorLoginHistory.data01);
		supervisorLoginHistory.dataView01.endUpdate();
		
		supervisorLoginHistory.grid01.setFocus();
		supervisorLoginHistory.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (supervisorLoginHistory.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("로그인이력리스트", supervisorLoginHistory.grid01.getColumns(), supervisorLoginHistory.dataView01.getItems(), supervisorLoginHistory.menuInfo);
		}
	},
};
</script>
