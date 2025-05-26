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

<div class="page-content" id="cadetIncompletionPersonMng" style="padding: 0.25rem 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="훈련구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_value" id="s_value" title="훈련명 선택"></select>
				</div>
				<div class="col-sm-auto" id="searchSub">
					<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 선택"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>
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
					<div class="row align-items-center mb-1" style="height: 28px;">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">과목미이수 후보생 명단</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm d-flex" id="cadetIncompletionPersonMng-myContainer01">
							<div id="cadetIncompletionPersonMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-5">
					<div class="row align-items-center mb-1">
						<div class="col-sm-6 d-flex">
							<div class="align-items-center d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">차수별 진행과목 목록</div>
							</div>
						</div>
						<div class="col-sm-4 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm d-flex" id="cadetIncompletionPersonMng-myContainer02">
							<div id="cadetIncompletionPersonMng-myGrid02" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>	
	
	<!-- 양식다운로드용 그리드 -->
	<div id="cadetIncompletionPersonMng-downloadExcelGrid" class="d-none"></div>
	<!-- 양식다운로드용 그리드 -->
	<div id="cadetIncompletionPersonMng-downloadFormGrid" class="d-none"></div>
	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".xls,.xlsx," onchange="cadetIncompletionPersonMng.uploadExcel();" />		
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
	cadetIncompletionPersonMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#cadetIncompletionPersonMng').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#cadetIncompletionPersonMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,callbackFunc : function() {
	    	// 훈련기간인 경우
	    	if ("${trainingSchedule.curYn}" == "Y") $('#cadetIncompletionPersonMng').find('#s_gwajeongGb').val("${trainingSchedule.curGwajeong}");
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#cadetIncompletionPersonMng').find('#s_gwajeongGb').val("111");
	    		$('#cadetIncompletionPersonMng').find('#s_gwajeongGb').attr("disabled", true);	// 비활성화
	    	}
	    }
	});
	// 훈련구분
    $('#cadetIncompletionPersonMng').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "훈련구분 선택"
	    ,callbackFunc : function() {
	    }
	});
	// 학군단
    $('#cadetIncompletionPersonMng').find('#s_hakgundanCd').setCommonCodeList({
        url  	     : contextRoot + "/common/selectRntcList.do"
        ,valueField  : 'hakgundanCd'
        ,labelField  : 'hakgundanNm'
        ,s_gwonyeokGb: $('#cadetIncompletionPersonMng').find("#s_gwonyeokGb").val()
	    ,optionLabel : "학군단 선택"
	    ,callbackFunc : function() {
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#cadetIncompletionPersonMng').find('#s_hakgundanCd').val("${LoginUserVO.buseoCd.substring(2)}");
	    		$('#cadetIncompletionPersonMng').find('#s_hakgundanCd').attr("disabled", true);	// 비활성화
	    	}
	    }
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	cadetIncompletionPersonMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#cadetIncompletionPersonMng').find('#s_year').on("change", function(e) {
		// 전체 그리드 초기화
		cadetIncompletionPersonMng.initGridAll();

		// 검색조건: 훈련명 설정
		var item = $('#cadetIncompletionPersonMng').find('#searchForm').serializeFormData()
		// disabled input 수동 설정
		item.s_gwajeongGb = $('#cadetIncompletionPersonMng').find('#s_gwajeongGb').val();
		item.s_hakgundanCd = $('#cadetIncompletionPersonMng').find('#s_hakgundanCd').val();
		var params = {
           	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
           	,valueField  : 'chasu'
           	,labelField  : 'hunryeonNm'
           	,s_year		 : item.s_year
           	,s_gwajeongGb: item.s_gwajeongGb
           	,s_hunryeonGb: item.s_hunryeonGb
	   	    ,optionLabel : "훈련명 선택"
   		    ,callbackFunc : function() {
   		    }
		};
		$('#cadetIncompletionPersonMng').find('#s_value').setCommonCodeList(params);
	});
	// 검색조건: 과정구분 변경
	$('#cadetIncompletionPersonMng').find('#s_gwajeongGb').on("change", function(e) {
		// 전체 그리드 초기화
		cadetIncompletionPersonMng.initGridAll();
		
		// 학군사관(111) 여부에 따라 서브 조회조건 Visible 처리
		if ($('#cadetIncompletionPersonMng').find('#s_gwajeongGb').val() == "111") {
			$('#cadetIncompletionPersonMng').find('#searchSub').removeClass("d-none");
		} else {
			$('#cadetIncompletionPersonMng').find('#searchSub').addClass("d-none");
			$('#cadetIncompletionPersonMng').find('#s_hakgundanCd').val("");
		}

		// 검색조건: 훈련명 설정
		var item = $('#cadetIncompletionPersonMng').find('#searchForm').serializeFormData()
		// disabled input 수동 설정
		item.s_gwajeongGb = $('#cadetIncompletionPersonMng').find('#s_gwajeongGb').val();
		item.s_hakgundanCd = $('#cadetIncompletionPersonMng').find('#s_hakgundanCd').val();
		var params = {
           	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
           	,valueField  : 'chasu'
           	,labelField  : 'hunryeonNm'
           	,s_year		 : item.s_year
           	,s_gwajeongGb: item.s_gwajeongGb
           	,s_hunryeonGb: item.s_hunryeonGb
	   	    ,optionLabel : "훈련명 선택"
   		    ,callbackFunc : function() {
   		    }
		};
		$('#cadetIncompletionPersonMng').find('#s_value').setCommonCodeList(params);
	});
	// 검색조건: 훈련구분 변경
	$('#cadetIncompletionPersonMng').find('#s_hunryeonGb').on("change", function(e) {
		// 전체 그리드 초기화
		cadetIncompletionPersonMng.initGridAll();
		
		// 검색조건: 훈련명 설정
		var item = $('#cadetIncompletionPersonMng').find('#searchForm').serializeFormData()
		// disabled input 수동 설정
		item.s_gwajeongGb = $('#cadetIncompletionPersonMng').find('#s_gwajeongGb').val();
		item.s_hakgundanCd = $('#cadetIncompletionPersonMng').find('#s_hakgundanCd').val();
		var params = {
           	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
           	,valueField  : 'chasu'
           	,labelField  : 'hunryeonNm'
           	,s_year		 : item.s_year
           	,s_gwajeongGb: item.s_gwajeongGb
           	,s_hunryeonGb: item.s_hunryeonGb
	   	    ,optionLabel : "훈련명 선택"
   		    ,callbackFunc : function() {
   		    }
		};
		$('#cadetIncompletionPersonMng').find('#s_value').setCommonCodeList(params);
	});
	// 검색조건: 학군단 변경
	$('#cadetIncompletionPersonMng').find('#s_hakgundanCd').on("change", function(e) {
		// 전체 그리드 초기화
		cadetIncompletionPersonMng.initGridAll();
	});

	// 조회
	$('#cadetIncompletionPersonMng').find("#btnSelect01").on("click", function() {
		// 전체 그리드 초기화
		cadetIncompletionPersonMng.initGridAll();

		cadetIncompletionPersonMng.selectList01();
	});
	// 엑셀01
	$("#cadetIncompletionPersonMng").find("#btnExcel01").on("click", function() {
		cadetIncompletionPersonMng.excel01();
	});
	// 저장02
	$("#cadetIncompletionPersonMng").find("#btnSave02").on("click", function() {
		cadetIncompletionPersonMng.dataSave02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//cadetIncompletionPersonMng.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var cadetIncompletionPersonMng = {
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
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
		// 합계 보여줄 Footer
		createFooterRow: true,
		showFooterRow: true,
		footerRowHeight: headerHeight,	
	},
	options02 : {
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
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		cadetIncompletionPersonMng.initGrid01();
		cadetIncompletionPersonMng.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (cadetIncompletionPersonMng.dataView01) cadetIncompletionPersonMng.dataView01.destroy();
		if (cadetIncompletionPersonMng.grid01) cadetIncompletionPersonMng.grid01.destroy();
		
		cadetIncompletionPersonMng.columns01 = [
		  	{id: "no"				,name: "No."	,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "hunryeonNm"		,name: "훈련명"	,field: "hunryeonNm"	,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "sagwanNo"			,name: "후보생번호",field: "sagwanNo"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "kname"			,name: "성명"		,field: "kname"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hakgundanNmSub"	,name: "학군단"	,field: "hakgundanNmSub",minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gwamokCnt"		,name: "선택과목수",field: "gwamokCnt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		cadetIncompletionPersonMng.dataView01 = new Slick.Data.DataView({
			groupItemMetadataProvider: cadetIncompletionPersonMng.groupItemMetadataProvider01,
			inlineFilters: true,
		});
		cadetIncompletionPersonMng.grid01 = new Slick.Grid("#cadetIncompletionPersonMng-myGrid01", cadetIncompletionPersonMng.dataView01, cadetIncompletionPersonMng.columns01, cadetIncompletionPersonMng.options01);
		cadetIncompletionPersonMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		cadetIncompletionPersonMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#cadetIncompletionPersonMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		cadetIncompletionPersonMng.grid01.registerPlugin(cadetIncompletionPersonMng.resizer01);
	  	
		// 총 건수 초기화
	    $('#cadetIncompletionPersonMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetIncompletionPersonMng.createHeaderRow01) cadetIncompletionPersonMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetIncompletionPersonMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetIncompletionPersonMng.grid01.updateRowCount();
			cadetIncompletionPersonMng.grid01.render();
			
			// 총 건수 표시
			$('#cadetIncompletionPersonMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		cadetIncompletionPersonMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			cadetIncompletionPersonMng.grid01.invalidateRows(args.rows);
			cadetIncompletionPersonMng.grid01.render();
		});
		
		cadetIncompletionPersonMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetIncompletionPersonMng.dataView01.sort(comparer, args.sortAsc);
		});

		cadetIncompletionPersonMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") cadetIncompletionPersonMng.dataView01.items[args.row].stat = "U";
		});

		cadetIncompletionPersonMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = cadetIncompletionPersonMng.dataView01.getItem(args.rows[0]);

			// 차수별 진행과목 목록 조회
			setTimeout(function() {
				cadetIncompletionPersonMng.selectList02(item);
			}, 100);
		});

		// 더블클릭 이벤트 처리
		cadetIncompletionPersonMng.grid01.onDblClick.subscribe(function (e, args) {
			var item = cadetIncompletionPersonMng.dataView01.getItem(args.row);
		});

		// 클릭 이벤트 처리
		cadetIncompletionPersonMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			cadetIncompletionPersonMng.grid01.getEditController().commitCurrentEdit();
			var item = cadetIncompletionPersonMng.dataView01.getItem(args.row);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (cadetIncompletionPersonMng.dataView02) cadetIncompletionPersonMng.dataView02.destroy();
		if (cadetIncompletionPersonMng.grid02) cadetIncompletionPersonMng.grid02.destroy();

		cadetIncompletionPersonMng.columns02 = [
		  	{id: "no"			,name: "No."	,field: "no"		,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "dsGwamokYn"	,name: "대상여부"	,field: "dsGwamokYn",minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "gwamokGbNm"	,name: "과목구분"	,field: "gwamokGbNm",minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gwamokNm"		,name: "과목명"	,field: "gwamokNm"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		cadetIncompletionPersonMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		cadetIncompletionPersonMng.grid02 = new Slick.Grid("#cadetIncompletionPersonMng-myGrid02", cadetIncompletionPersonMng.dataView02, cadetIncompletionPersonMng.columns02, cadetIncompletionPersonMng.options02);
		cadetIncompletionPersonMng.grid02.setSelectionModel(new Slick.RowSelectionModel());

		cadetIncompletionPersonMng.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#cadetIncompletionPersonMng-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		cadetIncompletionPersonMng.grid02.registerPlugin(cadetIncompletionPersonMng.resizer02);
		
		// 총 건수 초기화
	    $('#cadetIncompletionPersonMng').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetIncompletionPersonMng.createHeaderRow02) cadetIncompletionPersonMng.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetIncompletionPersonMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetIncompletionPersonMng.grid02.updateRowCount();
			cadetIncompletionPersonMng.grid02.render();
			
			// 총 건수 표시
			$('#cadetIncompletionPersonMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		cadetIncompletionPersonMng.dataView02.onRowsChanged.subscribe(function (e, args) {
			cadetIncompletionPersonMng.grid02.invalidateRows(args.rows);
			cadetIncompletionPersonMng.grid02.render();
		});
		
		cadetIncompletionPersonMng.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetIncompletionPersonMng.dataView02.sort(comparer, args.sortAsc);
		});

		cadetIncompletionPersonMng.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") cadetIncompletionPersonMng.dataView02.items[args.row].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		cadetIncompletionPersonMng.grid02.onRendered.subscribe(function (e, args) {
		});

		// KeyDown 이벤트 처리
		cadetIncompletionPersonMng.grid02.onKeyDown.subscribe(function (e, args) {
		});
		
		// 클릭 이벤트 처리
		cadetIncompletionPersonMng.grid02.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			cadetIncompletionPersonMng.grid02.getEditController().commitCurrentEdit();			
			var item = cadetIncompletionPersonMng.dataView02.getItem(args.row);
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var item = $('#cadetIncompletionPersonMng').find('#searchForm').serializeFormData()
		// disabled input 수동 설정
		item.s_gwajeongGb = $('#cadetIncompletionPersonMng').find('#s_gwajeongGb').val();
		item.s_hakgundanCd = $('#cadetIncompletionPersonMng').find('#s_hakgundanCd').val();
		
		// 검색조건: 훈련구분
		if (item.s_hunryeonGb == "") {
			warningModal.show("확인", "훈련구분을 반드시 선택해 주십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("#cadetIncompletionPersonMng").find("#s_hunryeonGb").focus();
			});
			return;
		}
		// 검색조건: 학군사관(111)인 경우 학군단 확인
		if (item.s_gwajeongGb == "111" && item.s_hakgundanCd == "") {
			warningModal.show("확인", "학군단을 반드시 선택해 주십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#cadetIncompletionPersonMng').find('#s_hakgundanCd').focus();
			});
			return;
		}
		
		var ajaxOption = {
			url : contextRoot + "/cadet/education/training/incompletionPersonMng/selectCadetList.do",
			data : item,
			success : cadetIncompletionPersonMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		cadetIncompletionPersonMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetIncompletionPersonMng.data01.length; i++){
			cadetIncompletionPersonMng.data01[i].stat 	= "R";
			cadetIncompletionPersonMng.data01[i].id 	= "id_" + i;
			cadetIncompletionPersonMng.data01[i].no 	= i + 1;
			cadetIncompletionPersonMng.data01[i].sort 	= (cadetIncompletionPersonMng.data01[i].sort) ? cadetIncompletionPersonMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		cadetIncompletionPersonMng.dataView01.beginUpdate();
		cadetIncompletionPersonMng.dataView01.setItems(cadetIncompletionPersonMng.data01);
		cadetIncompletionPersonMng.dataView01.endUpdate();
		
		cadetIncompletionPersonMng.grid01.setFocus();
		cadetIncompletionPersonMng.grid01.invalidate();
		
		// 첫번째 Row 선택
		cadetIncompletionPersonMng.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/cadet/education/training/incompletionPersonMng/selectSubjectList.do",
				data : item,
				success : cadetIncompletionPersonMng.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		cadetIncompletionPersonMng.initGrid02();

		cadetIncompletionPersonMng.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetIncompletionPersonMng.data02.length; i++){
			cadetIncompletionPersonMng.data02[i].stat = "R";
			cadetIncompletionPersonMng.data02[i].id   = "id_" + i;
			cadetIncompletionPersonMng.data02[i].no   = i + 1;
			cadetIncompletionPersonMng.data02[i].sort = (cadetIncompletionPersonMng.data02[i].sort) ? cadetIncompletionPersonMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		cadetIncompletionPersonMng.dataView02.beginUpdate();
		cadetIncompletionPersonMng.dataView02.setItems(cadetIncompletionPersonMng.data02);
		cadetIncompletionPersonMng.dataView02.endUpdate();
		
		cadetIncompletionPersonMng.grid02.setFocus();
		cadetIncompletionPersonMng.grid02.invalidate();
	},

	//---------------------------------------------------
	// 저장
	//---------------------------------------------------
	dataSave02 : function() {
		// 그리드02 변경사항 반영
		cadetIncompletionPersonMng.grid02.getEditController().commitCurrentEdit();
		
		var data = [], dataDetail = [];
		var activeRow = cadetIncompletionPersonMng.grid01.activeRow;		// 그리드01 현재 Row

		data[0] =  cadetIncompletionPersonMng.grid01.data.items[activeRow];
		
		var items = cadetIncompletionPersonMng.grid02.data.items;
		for (var i = 0; i < items.length; i++) {
			if (items[i].stat == "C" || items[i].stat == "U") {
				dataDetail.push(items[i]);
			}
		}

		if (dataDetail.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		
		confirmModal.show("저장확인", "[" + data[0].kname + "] 후보생의 미이수 과목을 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var param = data[0];							// 마스터 데이터
			param.dataList = JSON.stringify(dataDetail);	// 디테일 데이터

			var ajaxOption = {
				url : contextRoot + "/cadet/education/training/incompletionPersonMng/saveSubject.do",
				data : param,
				success : cadetIncompletionPersonMng.dataSave02Callback
			};
			ajaxRequest(ajaxOption);
		});
	},
	dataSave02Callback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 리스트 재조회
			cadetIncompletionPersonMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		// 엑셀다운로드용 그리드 관련 변수
		var downloadExcelGrid = null;
		var downloadExcelDataView = null;
		var downloadExcelOptions = [];
		var downloadExcelData = [];
		var downloadExcelColumns = [
		  	{id: "no"				,name: "No."	,field: "no"			},
		  	{id: "hunryeonNm"		,name: "훈련명"	,field: "hunryeonNm"	},
		  	{id: "sagwanNo"			,name: "후보생번호",field: "sagwanNo"		},
		  	{id: "kname"			,name: "성명"		,field: "kname"			},
		  	{id: "hakgundanNmSub"	,name: "학군단"	,field: "hakgundanNmSub"},
		  	{id: "gwamokCnt"		,name: "선택과목수",field: "gwamokCnt"		},
		  	{id: "gwamokNms"		,name: "과목명"	,field: "gwamokNms"		},
		];
		
		// 그리드 설정
		downloadExcelDataView = new Slick.Data.DataView({ inlineFilters: true });
		downloadExcelGrid = new Slick.Grid("#cadetIncompletionPersonMng-downloadExcelGrid", downloadExcelDataView, downloadExcelColumns, downloadExcelOptions);
		
		var item = $('#cadetIncompletionPersonMng').find('#searchForm').serializeFormData()
 
		var ajaxOption = {
				url : contextRoot + "/cadet/education/training/incompletionPersonMng/selectDataForExcel.do",
				data : item,
				success : function (responseData, resultList) {
					downloadExcelData = resultList;
					
					// stat, id, No. 설정
					for (var i = 0; i < downloadExcelData.length; i++){
						downloadExcelData[i].id   = "id_" + i;
						downloadExcelData[i].no   = i + 1;
					}
					downloadExcelDataView.beginUpdate();
					downloadExcelDataView.setItems(downloadExcelData);
					downloadExcelDataView.endUpdate();
					
					// 엑셀 저장
					if (downloadExcelGrid.data.items.length == 0) {
						warningModal.show("확인", "저장할 데이터가 없습니다.");
					} else {
						exportExcelForGrid("후보생별선택과목리스트", downloadExcelGrid.getColumns(), downloadExcelDataView.getItems(), cadetIncompletionPersonMng.menuInfo);
					}
				}
			};
			ajaxRequest(ajaxOption);
	},
};
</script>
