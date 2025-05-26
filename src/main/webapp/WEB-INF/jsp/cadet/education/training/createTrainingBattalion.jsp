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
	#cadetCreateTrainingBattalion-myGrid02 .slick-header-columns {
		display: none;
	}
	#cadetCreateTrainingBattalion-myGrid02 .slick-cell {
		border-style: none;
		background-color: #fff;
	}
	#cadetCreateTrainingBattalion-myGrid02 .toggleMenu {
	  	cursor: pointer;
	  	height: 1em;
	  	width: 1em;
	  	display: inline-block;
	  	font-size: 15px;
	}
</style>

<!-- 일괄생성 모달 -->
<jsp:include page="./popup/batchCreateTrainingBattalionPopup.jsp" />

<div class="page-content" id="cadetCreateTrainingBattalion" style="padding: 0.25rem 3px 3px 3px">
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
		<form name="searchForm" id="searchForm">
			<div class="row align-items-center">
				<div class="col-sm-1">
					<input type="number" size="4" maxlength="4" value="${TrainingSchedule.curYear}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_chasu" id="s_chasu" title="훈련명 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_psDaedae" id="s_psDaedae" title="편성대대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_psJungdae" id="s_psJungdae" title="편성중대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
				</div>
			</div>
		</form>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-7">
					<div class="row align-items-center mb-1">
						<div class="col-sm-3 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">교육대대 편성</div>
						</div>
						<div class="col-sm text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnBatch"><i class="bx bx-layer-plus"></i>일괄생성</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnNew01"><i class="bx bx-book-add"></i>신규</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-add-to-queue"></i>추가</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
							<span class="ms-3" id="rowCnt01">총 0 건</span>
						</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm d-flex" id="cadetCreateTrainingBattalion-myContainer01">
							<div id="cadetCreateTrainingBattalion-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-5">
					<div class="row align-items-center mb-1">
						<div class="col-sm-6 d-flex">
							<div class="align-items-center d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">교육대대 편성현황</div>
							</div>
						</div>
						<div class="col-sm text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnRefesh02"><i class="bx bx-refresh"></i>새로고침</button>
						</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm d-flex" id="cadetCreateTrainingBattalion-myContainer02">
							<div id="cadetCreateTrainingBattalion-myGrid02" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>	
	
	<!-- 양식다운로드용 그리드 -->
	<div id="cadetCreateTrainingBattalion-downloadFormGrid" class="d-none"></div>
	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".xls,.xlsx," onchange="cadetCreateTrainingBattalion.uploadExcel();" />		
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
	cadetCreateTrainingBattalion.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#cadetCreateTrainingBattalion').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#cadetCreateTrainingBattalion').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,callbackFunc : function() {
	    	// 훈련기간인 경우
	    	if ("${trainingSchedule.curYn}" == "Y") $('#cadetCreateTrainingBattalion').find('#s_gwajeongGb').val("${trainingSchedule.curGwajeong}");
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#cadetCreateTrainingBattalion').find('#s_gwajeongGb').val("111");
	    		$('#cadetCreateTrainingBattalion').find('#s_gwajeongGb').attr("disabled", true);	// 비활성화
	    	}
	    	
	    	// 훈련명 설정
	        $('#cadetCreateTrainingBattalion').find('#s_chasu').setCommonCodeList({
	            url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	            ,valueField  : 'chasu'
	            ,labelField  : 'hunryeonNm'
	            ,s_year		 : $('#cadetCreateTrainingBattalion').find("#s_year").val()
	            ,s_gwajeongGb: $('#cadetCreateTrainingBattalion').find("#s_gwajeongGb").val()
	    	    ,callbackFunc : function() {
	    	    	// 훈련기간인 경우
	    	    	if ("${cadetCreateTrainingBattalion.curYn}" == "Y") $('#educationRntcCadetMng').find('#s_chasu').val("${trainingSchedule.curChasu}");
	    	    	
	    	    	// 편성대대 설정
	    	        $('#cadetCreateTrainingBattalion').find('#s_psDaedae').setCommonCodeList({
	    	        	 url  	     : contextRoot + "/common/selectDaedaeList.do"
   			            ,s_year		 : $('#cadetCreateTrainingBattalion').find("#s_year").val()
   			            ,s_gwajeongGb: $('#cadetCreateTrainingBattalion').find("#s_gwajeongGb").val()
   			            ,s_chasu	 : $('#cadetCreateTrainingBattalion').find("#s_chasu").val()
	   			 	    ,optionLabel : "편성대대 선택"
	    	    	});
	    	    }
	    	});
	    }
	});
	// 편성중대 설정
    $('#cadetCreateTrainingBattalion').find('#s_psJungdae').setCommonCodeList({
    	 url  	     : contextRoot + "/common/selectJungdaeList.do"
        ,s_year		 : $('#cadetCreateTrainingBattalion').find("#s_year").val()
        ,s_gwajeongGb: $('#cadetCreateTrainingBattalion').find("#s_gwajeongGb").val()
        ,s_chasu	 : $('#cadetCreateTrainingBattalion').find("#s_chasu").val()
        ,s_psDaedae	 : $('#cadetCreateTrainingBattalion').find("#s_psDaedae").val()
		,optionLabel : "편성중대 선택"
	});

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	cadetCreateTrainingBattalion.daedaeGbList = ${daedaeGbList};	// 편성구분

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	cadetCreateTrainingBattalion.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#cadetCreateTrainingBattalion').find('#s_year').on("change", function(e) {
    	// 훈련명 설정
        $('#cadetCreateTrainingBattalion').find('#s_chasu').setCommonCodeList({
            url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
            ,valueField  : 'chasu'
            ,labelField  : 'hunryeonNm'
            ,s_year		 : $('#cadetCreateTrainingBattalion').find("#s_year").val()
            ,s_gwajeongGb: $('#cadetCreateTrainingBattalion').find("#s_gwajeongGb").val()
    	    ,callbackFunc : function() {}
    	});
	});
	// 검색조건: 과정구분 변경
	$('#cadetCreateTrainingBattalion').find('#s_gwajeongGb').on("change", function(e) {
		// 전체 그리드 초기화
		cadetCreateTrainingBattalion.initGridAll();
		
    	// 훈련명 설정
        $('#cadetCreateTrainingBattalion').find('#s_chasu').setCommonCodeList({
            url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
            ,valueField  : 'chasu'
            ,labelField  : 'hunryeonNm'
            ,s_year		 : $('#cadetCreateTrainingBattalion').find("#s_year").val()
            ,s_gwajeongGb: $('#cadetCreateTrainingBattalion').find("#s_gwajeongGb").val()
    	    ,callbackFunc : function() {}
        });
	});
	// 검색조건: 훈련명 변경
	$('#cadetCreateTrainingBattalion').find('#s_chasu').on("change", function(e) {
		// 편성대대 설정
	    $('#cadetCreateTrainingBattalion').find('#s_psDaedae').setCommonCodeList({
       		 url  	     : contextRoot + "/common/selectDaedaeList.do"
            ,s_year		 : $('#cadetCreateTrainingBattalion').find("#s_year").val()
            ,s_gwajeongGb: $('#cadetCreateTrainingBattalion').find("#s_gwajeongGb").val()
            ,s_chasu	 : $('#cadetCreateTrainingBattalion').find("#s_chasu").val()
	 	    ,optionLabel : "편성대대 선택"
		});
	});
	// 검색조건: 편성대대 변경
	$('#cadetCreateTrainingBattalion').find('#s_psDaedae').on("change", function(e) {
		// 전체 그리드 초기화
		cadetCreateTrainingBattalion.initGridAll();
		
		// 편성중대 설정
	    $('#cadetCreateTrainingBattalion').find('#s_psJungdae').setCommonCodeList({
	    	 url  	     : contextRoot + "/common/selectJungdaeList.do"
	        ,s_year		 : $('#cadetCreateTrainingBattalion').find("#s_year").val()
	        ,s_gwajeongGb: $('#cadetCreateTrainingBattalion').find("#s_gwajeongGb").val()
	        ,s_chasu	 : $('#cadetCreateTrainingBattalion').find("#s_chasu").val()
	        ,s_psDaedae	 : $('#cadetCreateTrainingBattalion').find("#s_psDaedae").val()
			,optionLabel : "편성중대 선택"
		});
	});

	// 조회
	$('#cadetCreateTrainingBattalion').find("#btnSelect01").on("click", function() {
		// 전체 그리드 초기화
		cadetCreateTrainingBattalion.initGridAll();

		cadetCreateTrainingBattalion.selectList01();
	});
	// 일괄생성
	$('#cadetCreateTrainingBattalion').find("#btnBatch").on("click", function() {
		cadetCreateTrainingBattalion.batch();
	});
	// 신규
	$('#cadetCreateTrainingBattalion').find("#btnNew01").on("click", function() {
		cadetCreateTrainingBattalion.rowNew01();
	});
	// 추가
	$('#cadetCreateTrainingBattalion').find("#btnAdd01").on("click", function() {
		cadetCreateTrainingBattalion.rowAdd01();
	});
	// 저장
	$('#cadetCreateTrainingBattalion').find("#btnSave01").on("click", function() {
		cadetCreateTrainingBattalion.dataSave01();
	});
	// 삭제
	$('#cadetCreateTrainingBattalion').find("#btnDelete01").on("click", function() {
		cadetCreateTrainingBattalion.rowDelete01();
	});
	// 새로고침02
	$("#cadetCreateTrainingBattalion").find("#btnRefesh02").on("click", function() {
		cadetCreateTrainingBattalion.selectList02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//cadetCreateTrainingBattalion.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var cadetCreateTrainingBattalion = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	resizer02 : null,
	grid01 : null,
	grid02 : null,
	dataView01 : null,
	dataView02 : null,
	data01 : {},
	data02 : {},
	columns01 : [],
	columns02 : [],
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
	options02 : {
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 그리드 SelectBox 목록 저장할 변수
	daedaeGbList : [],

	//---------------------------------------------------
	// Formatter 함수
	//---------------------------------------------------
	TaskNameFormatter01 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

	  	var spacer = "";

	  	if (columnDef.field == "daedaeNm") {
	  		spacer = `<span style='display:inline-block;height:1px;width:\${15 * parseInt(dataContext["daedaeLevel"])}px'></span>`;
	  	} 

	  	return spacer + value;
	},
	TaskNameFormatter02 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

	  	value = value.replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;");
	  	var spacer = "<span style='display:inline-block;height:1px;width:" + (15 * (dataContext["daedaeLevel"])) + "px'></span>";
	  	var idx = cadetCreateTrainingBattalion.dataView02.getIdxById(dataContext.id);
	  	if (cadetCreateTrainingBattalion.data02[idx + 1] && cadetCreateTrainingBattalion.data02[idx + 1].daedaeLevel > cadetCreateTrainingBattalion.data02[idx].daedaeLevel) {
	    	if (dataContext._collapsed) {
	      		return spacer + " <span class='toggleMenu sgi sgi-plus-box-outline'></span>&nbsp;" + value;
	    	} else {
	      		return spacer + " <span class='toggleMenu sgi sgi-minus-box-outline'></span>&nbsp;" + value;
	    	}
	  	} else {
	    	return spacer + " <span class='toggleMenu'></span>&nbsp;" + value;
	  	}
	},

	//---------------------------------------------------
	// Filter 함수
	//---------------------------------------------------
	myFilter02 : function(item) {
	  	if (typeof item.highCd != null && item.highCd != "") {
	    	var parent = cadetCreateTrainingBattalion.data02[parentIdx(cadetCreateTrainingBattalion.data02, "daedaeCd", item.highCd)];

	    	while (parent) {
	      		if (parent._collapsed) {
	       			return false;
	      		}

	      		parent = cadetCreateTrainingBattalion.data02[parentIdx(cadetCreateTrainingBattalion.data02, "daedaeCd", parent.highCd)];
	    	}
	  	}

	  	return true;
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		cadetCreateTrainingBattalion.initGrid01();
		cadetCreateTrainingBattalion.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (cadetCreateTrainingBattalion.dataView01) cadetCreateTrainingBattalion.dataView01.destroy();
		if (cadetCreateTrainingBattalion.grid01) cadetCreateTrainingBattalion.grid01.destroy();
		
		cadetCreateTrainingBattalion.columns01 = [
		  	{id: "no"		,name: "No."		,field: "no"		,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "daedaeCd"	,name: "대대코드"		,field: "daedaeCd"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "daedaeGb"	,name: "구분"			,field: "daedaeGb"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: cadetCreateTrainingBattalion.daedaeGbList},
		  	{id: "daedaeNm"	,name: "*대대/중대명"	,field: "daedaeNm"	,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	,formatter: cadetCreateTrainingBattalion.TaskNameFormatter01},
		  	{id: "kname"	,name: "대/중대장"		,field: "kname"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyegeupNm",name: "계급"			,field: "gyegeupNm"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "highCd"	,name: "*상위코드"		,field: "highCd"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		cadetCreateTrainingBattalion.dataView01 = new Slick.Data.DataView({
			groupItemMetadataProvider: cadetCreateTrainingBattalion.groupItemMetadataProvider01,
			inlineFilters: true,
		});
		cadetCreateTrainingBattalion.grid01 = new Slick.Grid("#cadetCreateTrainingBattalion-myGrid01", cadetCreateTrainingBattalion.dataView01, cadetCreateTrainingBattalion.columns01, cadetCreateTrainingBattalion.options01);
		cadetCreateTrainingBattalion.grid01.setSelectionModel(new Slick.RowSelectionModel());

		cadetCreateTrainingBattalion.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#cadetCreateTrainingBattalion-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 30,  // defaults to 20
	        minHeight: 124,     // defaults to 180
	        minWidth: 300,      // defaults to 300

	        // you can also add some max values (none by default)
	        //maxHeight: 124,
	        // maxWidth: 2000
	    }
	    // the 2nd argument is an object and is optional
	    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
	    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
	    // { height: 300 }
	  	);
		cadetCreateTrainingBattalion.grid01.registerPlugin(cadetCreateTrainingBattalion.resizer01);
	  	
		// 총 건수 초기화
	    $('#cadetCreateTrainingBattalion').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetCreateTrainingBattalion.createHeaderRow01) cadetCreateTrainingBattalion.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetCreateTrainingBattalion.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetCreateTrainingBattalion.grid01.updateRowCount();
			cadetCreateTrainingBattalion.grid01.render();
			
			// 총 건수 표시
			$('#cadetCreateTrainingBattalion').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		cadetCreateTrainingBattalion.dataView01.onRowsChanged.subscribe(function (e, args) {
			cadetCreateTrainingBattalion.grid01.invalidateRows(args.rows);
			cadetCreateTrainingBattalion.grid01.render();
		});
		
		cadetCreateTrainingBattalion.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetCreateTrainingBattalion.dataView01.sort(comparer, args.sortAsc);
		});

		cadetCreateTrainingBattalion.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") cadetCreateTrainingBattalion.dataView01.items[args.row].stat = "U";
		});

		cadetCreateTrainingBattalion.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = cadetCreateTrainingBattalion.dataView01.getItem(args.rows[0]);
		});

		// 더블클릭 이벤트 처리
		cadetCreateTrainingBattalion.grid01.onDblClick.subscribe(function (e, args) {
			var item = cadetCreateTrainingBattalion.dataView01.getItem(args.row);
		});

		// 클릭 이벤트 처리
		cadetCreateTrainingBattalion.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			cadetCreateTrainingBattalion.grid01.getEditController().commitCurrentEdit();
			var item = cadetCreateTrainingBattalion.dataView01.getItem(args.row);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (cadetCreateTrainingBattalion.dataView02) cadetCreateTrainingBattalion.dataView02.destroy();
		if (cadetCreateTrainingBattalion.grid02) cadetCreateTrainingBattalion.grid02.destroy();

		cadetCreateTrainingBattalion.columns02 = [
		  	{id: "daedaeNm"	,name: "대/중대명"	,field: "daedaeNm"	,minWidth: 250	,cssClass: ""	,resizable: true	,sortable: false	,formatter: cadetCreateTrainingBattalion.TaskNameFormatter02},
		];

		// instantiate SlickGrid and SlickDataView
		cadetCreateTrainingBattalion.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		cadetCreateTrainingBattalion.grid02 = new Slick.Grid("#cadetCreateTrainingBattalion-myGrid02", cadetCreateTrainingBattalion.dataView02, cadetCreateTrainingBattalion.columns02, cadetCreateTrainingBattalion.options02);
		cadetCreateTrainingBattalion.grid02.setSelectionModel(new Slick.RowSelectionModel());

		cadetCreateTrainingBattalion.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#cadetCreateTrainingBattalion-myContainer02', // DOM element selector, can be an ID or a class name
		
		     // optionally define some padding and dimensions
		     rightPadding: 0,    // defaults to 0
		     bottomPadding: 30,  // defaults to 20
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
		cadetCreateTrainingBattalion.grid02.registerPlugin(cadetCreateTrainingBattalion.resizer02);
		
		// 총 건수 초기화
	    $('#cadetCreateTrainingBattalion').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetCreateTrainingBattalion.createHeaderRow02) cadetCreateTrainingBattalion.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetCreateTrainingBattalion.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetCreateTrainingBattalion.grid02.updateRowCount();
			cadetCreateTrainingBattalion.grid02.render();
			
			// 총 건수 표시
			$('#cadetCreateTrainingBattalion').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		cadetCreateTrainingBattalion.dataView02.onRowsChanged.subscribe(function (e, args) {
			cadetCreateTrainingBattalion.grid02.invalidateRows(args.rows);
			cadetCreateTrainingBattalion.grid02.render();
		});
		
		cadetCreateTrainingBattalion.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetCreateTrainingBattalion.dataView02.sort(comparer, args.sortAsc);
		});

		cadetCreateTrainingBattalion.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") cadetCreateTrainingBattalion.dataView02.items[args.row].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		cadetCreateTrainingBattalion.grid02.onRendered.subscribe(function (e, args) {
		});

		// KeyDown 이벤트 처리
		cadetCreateTrainingBattalion.grid02.onKeyDown.subscribe(function (e, args) {
		});
		
		// 클릭 이벤트 처리
		cadetCreateTrainingBattalion.grid02.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			cadetCreateTrainingBattalion.grid02.getEditController().commitCurrentEdit();			
			var item = cadetCreateTrainingBattalion.dataView02.getItem(args.row);

	    	var item = cadetCreateTrainingBattalion.dataView02.getItem(args.row);
		  	if (e.getNativeEvent().target.classList.contains("toggleMenu")) {
		    	if (item) {
		      		if (!item._collapsed) {
		        		item._collapsed = true;
		      		} else {
		        		item._collapsed = false;
		      		}

		      		cadetCreateTrainingBattalion.dataView02.updateItem(item.id, item);
		    	}
		    	e.stopImmediatePropagation();
		  	} else {
		  	}
		});

		// 수정불가 컬럼 처리
		cadetCreateTrainingBattalion.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = cadetCreateTrainingBattalion.dataView01.getItem(args.row);

    		if (args.column.field == "daedaeGb") return false;	// 구분
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var item = $('#cadetCreateTrainingBattalion').find('#searchForm').serializeFormData();
		
		// 검색조건: 훈련명 확인
		if (item.s_chasu == null || item.s_chasu == "") {
			warningModal.show("확인", "훈련명을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#cadetCreateTrainingBattalion').find('#s_chasu').focus();
			});
			return;
		}
		
		var ajaxOption = {
			url : contextRoot + "/cadet/education/training/createTrainingBattalion/selectBattalionList.do",
			data : item,
			success : cadetCreateTrainingBattalion.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		cadetCreateTrainingBattalion.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetCreateTrainingBattalion.data01.length; i++){
			cadetCreateTrainingBattalion.data01[i].stat 	= "R";
			cadetCreateTrainingBattalion.data01[i].id 	= "id_" + i;
			cadetCreateTrainingBattalion.data01[i].no 	= i + 1;
			cadetCreateTrainingBattalion.data01[i].sort 	= (cadetCreateTrainingBattalion.data01[i].sort) ? cadetCreateTrainingBattalion.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		cadetCreateTrainingBattalion.dataView01.beginUpdate();
		cadetCreateTrainingBattalion.dataView01.setItems(cadetCreateTrainingBattalion.data01);
		cadetCreateTrainingBattalion.dataView01.endUpdate();
		
		cadetCreateTrainingBattalion.grid01.setFocus();
		cadetCreateTrainingBattalion.grid01.invalidate();
		
		// 첫번째 Row 선택
		cadetCreateTrainingBattalion.grid01.setActiveCell(0, 0);

		// 트리정보 조회
		cadetCreateTrainingBattalion.selectList02()
	},

	selectList02 : function() {
		var item = $('#cadetCreateTrainingBattalion').find('#searchForm').serializeFormData();

		var ajaxOption = {
			url : contextRoot + "/cadet/education/training/createTrainingBattalion/selectBattalionTreeList.do",
			data : item,
			success : cadetCreateTrainingBattalion.selectListCallback02
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		cadetCreateTrainingBattalion.initGrid02();

		cadetCreateTrainingBattalion.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetCreateTrainingBattalion.data02.length; i++){
			cadetCreateTrainingBattalion.data02[i].stat = "R";
			cadetCreateTrainingBattalion.data02[i].id   = "id_" + i;
			cadetCreateTrainingBattalion.data02[i].no   = i + 1;
			cadetCreateTrainingBattalion.data02[i].sort = (cadetCreateTrainingBattalion.data02[i].sort) ? cadetCreateTrainingBattalion.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		cadetCreateTrainingBattalion.dataView02.beginUpdate();
		cadetCreateTrainingBattalion.dataView02.setItems(cadetCreateTrainingBattalion.data02);
		cadetCreateTrainingBattalion.dataView02.setFilter(cadetCreateTrainingBattalion.myFilter02);
		cadetCreateTrainingBattalion.dataView02.endUpdate();
		
		cadetCreateTrainingBattalion.grid02.setFocus();
		cadetCreateTrainingBattalion.grid02.invalidate();
	},

	//---------------------------------------------------
	// 신규
	//---------------------------------------------------
	rowNew01 : function() {
		var activeRow = cadetCreateTrainingBattalion.grid01.activeRow;		// 그리드01 현재 Row
		if(!activeRow && activeRow != 0) activeRow = -1;
		var item01 = cadetCreateTrainingBattalion.grid01.data.items[activeRow];		
		
		var item = $('#cadetCreateTrainingBattalion').find('#searchForm').serializeFormData();	// 조회조건
		
		// 검색조건: 훈련명 확인
		if (item.s_chasu == null || item.s_chasu == "") {
			warningModal.show("확인", "훈련명을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#cadetCreateTrainingBattalion').find('#s_chasu').focus();
			});
			return;
		}
		
		var befDaedaeGb, befHighCd, befDaedaeCd;
		
		if (cadetCreateTrainingBattalion.grid01.data.items.length == 0) {
			befDaedaeGb = "01";
			befHighCd = "";
			befDaedaeCd = "";
		} else {
			befDaedaeGb = item01.daedaeGb;
			befHighCd = item01.highCd;
			befDaedaeCd = (item01.stat == "C") ? "" : item01.daedaeCd;
		}
		
		// 신규항목 item 설정
		var newItem = {
			stat		: "C",
			id			: "id_" + (new Date()).getTime(),
			nyeondo		: item.s_year,
			gwajeongGb	: item.s_gwajeongGb,
			chasu		: item.s_chasu,
			daedaeGb	: befDaedaeGb,
			daedaeLevel	: befDaedaeGb.substr(1, 1),
			highCd		: befHighCd,
			daedaeCd	: "자동생성",
			befDaedaeCd : befDaedaeCd,
		};
		
		// 그리드01 현재 Row 다음 행에 신규 Row 추가
		cadetCreateTrainingBattalion.dataView01.beginUpdate();
		cadetCreateTrainingBattalion.dataView01.insertItem(activeRow + 1, newItem);
		cadetCreateTrainingBattalion.dataView01.endUpdate();

		cadetCreateTrainingBattalion.grid01.setActiveCell(activeRow + 1, 3);	// 대대/중대명
	},

	//---------------------------------------------------
	// 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		if (cadetCreateTrainingBattalion.grid01.data.items.length == 0) {
			warningModal.show("확인", "추가할 내용이 없습니다.");
			return;
		}
		
		var activeRow = cadetCreateTrainingBattalion.grid01.activeRow;		// 그리드01 현재 Row
		if(!activeRow && activeRow != 0) activeRow = -1;
		var item01 = cadetCreateTrainingBattalion.grid01.data.items[activeRow];
		
		var item = $('#cadetCreateTrainingBattalion').find('#searchForm').serializeFormData();	// 조회조건
		var befDaedaeGb, befHighCd, befDaedaeCd;
		
		befDaedaeGb = item01.daedaeGb;
		befHighCd = item01.highCd;
		befDaedaeCd = item01.daedaeCd;
		
		// 신규항목 item 설정
		var newItem = {
			stat		: "C",
			id			: "id_" + (new Date()).getTime(),
			nyeondo		: item.s_year,
			gwajeongGb	: item.s_gwajeongGb,
			chasu		: item.s_chasu,
			daedaeCd	: "자동생성",
			befDaedaeCd : (item01.stat == "C") ? "" : item01.daedaeCd,
		};
		
		if (befDaedaeGb == "04") {
			newItem.daedaeGb = befDaedaeGb;
			newItem.highCd = befHighCd;
		} else {
			if (befDaedaeGb == "01") newItem.daedaeGb = "02";
			if (befDaedaeGb == "02") newItem.daedaeGb = "03";
			if (befDaedaeGb == "03") newItem.daedaeGb = "04";
			newItem.highCd = befDaedaeCd;
		}
		
		// 레벨 설정
		newItem.daedaeLevel	= newItem.daedaeGb.substr(1, 1);
		
		// 그리드01 현재 Row 다음 행에 신규 Row 추가
		cadetCreateTrainingBattalion.dataView01.beginUpdate();
		cadetCreateTrainingBattalion.dataView01.insertItem(activeRow + 1, newItem);
		cadetCreateTrainingBattalion.dataView01.endUpdate();

		cadetCreateTrainingBattalion.grid01.setActiveCell(activeRow + 1, 3);	// 대대/중대명
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (cadetCreateTrainingBattalion.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (cadetCreateTrainingBattalion.grid01.activeRow === undefined || cadetCreateTrainingBattalion.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			cadetCreateTrainingBattalion.grid01.getEditController().commitCurrentEdit();
			
			var activeRow = cadetCreateTrainingBattalion.grid01.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (cadetCreateTrainingBattalion.grid01.data.items[activeRow].stat == "C") {
				cadetCreateTrainingBattalion.dataView01.deleteItem(cadetCreateTrainingBattalion.grid01.data.items[activeRow].id);
				cadetCreateTrainingBattalion.grid01.invalidate();
				return;
			}
			
			confirmModal.show("삭제확인", "[" + cadetCreateTrainingBattalion.grid01.data.items[activeRow].daedaeNm + "]의 교육대대 편성을 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/cadet/education/training/createTrainingBattalion/deleteBattalion.do",
					data : cadetCreateTrainingBattalion.grid01.data.items[activeRow],
					success : cadetCreateTrainingBattalion.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			cadetCreateTrainingBattalion.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
		
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		cadetCreateTrainingBattalion.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!cadetCreateTrainingBattalion.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "교육대대 편성을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/cadet/education/training/createTrainingBattalion/saveBattalion.do",
				data : {"dataList": JSON.stringify(data)},
				success : cadetCreateTrainingBattalion.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			cadetCreateTrainingBattalion.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = cadetCreateTrainingBattalion.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			cadetCreateTrainingBattalion.grid01.scrollRowIntoView(items.length - 1);
			cadetCreateTrainingBattalion.grid01.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 대대/중대명
				if (items[i].daedaeNm == null || items[i].daedaeNm.trim() === "") {
					warningModal.show("확인", "대대/중대명을 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetCreateTrainingBattalion.grid01.scrollRowIntoView(i);
						cadetCreateTrainingBattalion.grid01.setActiveCell(i, 3);
					});
					return false;
				}
				// 상위코드
				if (items[i].daedaeGb != "01" && (items[i].highCd == null || items[i].highCd.trim() === "")) {
					warningModal.show("확인", "상위코드를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetCreateTrainingBattalion.grid01.scrollRowIntoView(i);
						cadetCreateTrainingBattalion.grid01.setActiveCell(i, 6);
					});
					return false;
				}

				data.push(items[i]);
			}
		}
		
		return true;
	},

	//---------------------------------------------------
	// 일괄생성
	//---------------------------------------------------
	batch : function() {
		var item = $('#cadetCreateTrainingBattalion').find('#searchForm').serializeFormData();

		// 검색조건: 훈련명 확인
		if (item.s_chasu == null || item.s_chasu == "") {
			warningModal.show("확인", "훈련명을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#cadetCreateTrainingBattalion').find('#s_chasu').focus();
			});
			return;
		}

		// 파라미터 설정
		batchCreateTrainingBattalionModal.paramItem = item;
		
		// 일괄생성 모달 열기
		openModalPopup("batchCreateTrainingBattalionModal");
	},

};
</script>
