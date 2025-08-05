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

<div class="page-content" id="cadetInterviewMng" style="padding: 0.25rem 3px 3px 3px">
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
	<form name="searchForm" id="searchForm">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center">
				<div class="col-sm-1">
					<input type="number" size="4" maxlength="4" value="${TrainingSchedule.curYear}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_jungdaeCd" id="s_jungdaeCd" title="중대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_sodaeCd" id="s_sodaeCd" title="소대 선택">
						<option value="">소대 선택</option>
						<option value="">전체</option>
						<option value="1">1소대</option>
						<option value="2">2소대</option>
						<option value="3">3소대</option>
						<option value="4">4소대</option>
						<option value="5">5소대</option>
					</select>
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="후보생명 입력..." name="s_userNm" id="s_userNm" title="후보생명 입력" />
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
				</div>
			</div>
		</div>
	</form>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2">
				<div class="col-sm-auto d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">훈련일정</div>
				</div>
				<!--  
				<div class="col-sm-auto">
					<div>(대상자 조회 : 더블클릭)</div>
				</div>
				-->
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center mb-2">
				<div class="col-sm d-flex" id="cadetInterviewMng-myContainer01">
					<div id="cadetInterviewMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
			</div>
			<div class="row align-items-start mb-1">
				<div class="col-sm-3">
					<div class="row align-items-center mb-1" style="height: 29px;">
						<div class="col-sm-auto d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">후보생 리스트</div>
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="cadetInterviewMng-myContainer02">
							<div id="cadetInterviewMng-myGrid02" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-9">
					<div class="row align-items-center mb-1">
						<div class="col-sm text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd03"><i class="bx bx-book-add"></i>신규</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave03"><i class="bx bx-save"></i>저장</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete03"><i class="bx bx-eraser"></i>삭제</button>									
							<!--  
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel03"><i class="bx bx-spreadsheet"></i>엑셀</button>									
							-->
							<span class="ms-3" id="rowCnt03">총 0 건</span>
						</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="cadetInterviewMng-myContainer03">
							<div id="cadetInterviewMng-myGrid03" class="slick-container alpine-theme"></div>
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
	cadetInterviewMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#cadetInterviewMng').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#cadetInterviewMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,callbackFunc : function() {
	    }
	});
	// 교육대
    $('#cadetInterviewMng').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
	    ,callbackFunc : function() {
	    	// 관리자 아닌 경우
	    	if ("${LoginUserVO.adminYn}" != "Y") {
	    		$('#cadetInterviewMng').find('#s_hunryeonGb').val("${LoginUserVO.buseoCd}".substr(2,1)).trigger("change");
	    		$('#cadetInterviewMng').find('#s_hunryeonGb').attr("disabled", true);	// 비활성화
	    	}
	    }
	});

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	cadetInterviewMng.myeondamGbList 	= ${myeondamGbList};	// 후보생지도구분

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	cadetInterviewMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#cadetInterviewMng').find('#s_year').on("change", function(e) {
		// 전체 그리드 초기화
		cadetInterviewMng.initGridAll();
	});
	// 검색조건: 과정구분 변경
	$('#cadetInterviewMng').find('#s_gwajeongGb').on("change", function(e) {
		// 전체 그리드 초기화
		cadetInterviewMng.initGridAll();
	});
 	// 검색조건: 교육대 변경
    $('#cadetInterviewMng').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#cadetInterviewMng').find('#s_jungdaeCd').setCommonCodeList({
	    	 daeCd       : 'EE160'
	    	,sayongYn	 : 'Y'
	        ,item01      : $('#cadetInterviewMng').find("#s_hunryeonGb").val()
	        ,optionLabel : "중대 선택"
    	    ,callbackFunc : function() {
    	    	// 관리자 아닌 경우
    	    	if ("${LoginUserVO.adminYn}" != "Y") {
    	    		$('#cadetInterviewMng').find('#s_jungdaeCd').val("${LoginUserVO.buseoCd}".substr(3,2).replace("0","")).trigger("change");
    	    		$('#cadetInterviewMng').find('#s_jungdaeCd').attr("disabled", true);	// 비활성화
    	    	}
    	    }
		});
	});

	// 조회
	$('#cadetInterviewMng').find("#btnSelect01").on("click", function() {
		cadetInterviewMng.selectList01();
	});
	// 신규
	$('#cadetInterviewMng').find("#btnAdd03").on("click", function() {
		cadetInterviewMng.rowAdd03();
	});
	// 저장
	$('#cadetInterviewMng').find("#btnSave03").on("click", function() {
		cadetInterviewMng.dataSave03();
	});
	// 삭제
	$('#cadetInterviewMng').find("#btnDelete03").on("click", function() {
		cadetInterviewMng.rowDelete03();
	});
	// 엑셀
	$("#cadetInterviewMng").find("#btnExcel03").on("click", function() {
		cadetInterviewMng.excel03();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//cadetInterviewMng.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var cadetInterviewMng = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	resizer02 : null,
	resizer03 : null,
	grid01 : null,
	grid02 : null,
	grid03 : null,
	dataView01 : null,
	dataView02 : null,
	dataView03 : null,
	data01 : {},
	data02 : {},
	data03 : {},
	columns01 : [],
	columns02 : [],
	columns03 : [],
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
	options03 : {
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	myeondamGbList : [],

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		cadetInterviewMng.initGrid01();
		cadetInterviewMng.initGrid02();
		cadetInterviewMng.initGrid03();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (cadetInterviewMng.dataView01) cadetInterviewMng.dataView01.destroy();
		if (cadetInterviewMng.grid01) cadetInterviewMng.grid01.destroy();

		cadetInterviewMng.columns01 = [
		  	{id: "no"					,name: "No."		,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "hunryeonGbNm"			,name: "교육대"		,field: "hunryeonGbNm"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gisu"					,name: "기수"			,field: "gisu"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "startDt"				,name: "훈련시작일자"	,field: "startDt"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "endDt"				,name: "훈련종료일자"	,field: "endDt"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jusu"					,name: "훈련기간(주)"	,field: "jusu"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "bigo"					,name: "비고"			,field: "bigo"				,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		cadetInterviewMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		cadetInterviewMng.grid01 = new Slick.Grid("#cadetInterviewMng-myGrid01", cadetInterviewMng.dataView01, cadetInterviewMng.columns01, cadetInterviewMng.options01);
		cadetInterviewMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		cadetInterviewMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#cadetInterviewMng-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 350,  // defaults to 20
	        minHeight: 124,     // defaults to 180
	        minWidth: 300,      // defaults to 300

	        // you can also add some max values (none by default)
	        maxHeight: 124,
	        // maxWidth: 2000
	    }
	    // the 2nd argument is an object and is optional
	    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
	    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
	    // { height: 300 }
	  	);
		cadetInterviewMng.grid01.registerPlugin(cadetInterviewMng.resizer01);
	  	
		// 총 건수 초기화
	    $('#cadetInterviewMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetInterviewMng.createHeaderRow01) cadetInterviewMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetInterviewMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetInterviewMng.grid01.updateRowCount();
			cadetInterviewMng.grid01.render();
			
			// 총 건수 표시
			$('#cadetInterviewMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		cadetInterviewMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			cadetInterviewMng.grid01.invalidateRows(args.rows);
			cadetInterviewMng.grid01.render();
		});
		
		cadetInterviewMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetInterviewMng.dataView01.sort(comparer, args.sortAsc);
		});

		cadetInterviewMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") cadetInterviewMng.dataView01.items[args.row].stat = "U";
		});

		cadetInterviewMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = cadetInterviewMng.dataView01.getItem(args.rows[0]);
			
			// 과정별 대상자 조회
			setTimeout(function() {
				cadetInterviewMng.selectList02(item);
			}, 100);
		});

		// 더블클릭 이벤트 처리
		cadetInterviewMng.grid01.onDblClick.subscribe(function (e, args) {
			var item = cadetInterviewMng.dataView01.getItem(args.row);
		});

		// 클릭 이벤트 처리
		cadetInterviewMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			cadetInterviewMng.grid01.getEditController().commitCurrentEdit();
			var item = cadetInterviewMng.dataView01.getItem(args.row);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (cadetInterviewMng.dataView02) cadetInterviewMng.dataView02.destroy();
		if (cadetInterviewMng.grid02) cadetInterviewMng.grid02.destroy();

		cadetInterviewMng.columns02 = [
		  	{id: "yeonbeon"				,name: "연번"			,field: "yeonbeon"			,minWidth: 60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "seonbalGisu"			,name: "선발기수"		,field: "seonbalGisu"		,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "kname"				,name: "성명"			,field: "kname"				,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		cadetInterviewMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		cadetInterviewMng.grid02 = new Slick.Grid("#cadetInterviewMng-myGrid02", cadetInterviewMng.dataView02, cadetInterviewMng.columns02, cadetInterviewMng.options02);
		cadetInterviewMng.grid02.setSelectionModel(new Slick.RowSelectionModel());

		cadetInterviewMng.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#cadetInterviewMng-myContainer02', // DOM element selector, can be an ID or a class name
		
		     // optionally define some padding and dimensions
		     rightPadding: 0,    // defaults to 0
		     bottomPadding: 30,  // defaults to 20
		     minHeight: 180,     // defaults to 180
		     minWidth: 100,      // defaults to 300
		
		     // you can also add some max values (none by default)
		     // maxHeight: 1000
		     // maxWidth: 2000
		 }
		 // the 2nd argument is an object and is optional
		 // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
		 // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
		 // { height: 300 }
		);
		cadetInterviewMng.grid02.registerPlugin(cadetInterviewMng.resizer02);
		
		// 총 건수 초기화
	    $('#cadetInterviewMng').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetInterviewMng.createHeaderRow02) cadetInterviewMng.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetInterviewMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetInterviewMng.grid02.updateRowCount();
			cadetInterviewMng.grid02.render();
			
			// 총 건수 표시
			$('#cadetInterviewMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		cadetInterviewMng.dataView02.onRowsChanged.subscribe(function (e, args) {
			cadetInterviewMng.grid02.invalidateRows(args.rows);
			cadetInterviewMng.grid02.render();
		});
		
		cadetInterviewMng.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetInterviewMng.dataView02.sort(comparer, args.sortAsc);
		});

		cadetInterviewMng.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") cadetInterviewMng.dataView02.items[args.row].stat = "U";
			
		});
		
		cadetInterviewMng.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = cadetInterviewMng.dataView02.getItem(args.rows[0]);
			
			// 면담리스트 조회
			setTimeout(function() {
				cadetInterviewMng.selectList03();
			}, 100);
		});

		// KeyDown 이벤트 처리
		cadetInterviewMng.grid02.onKeyDown.subscribe(function (e, args) {
		});
		
		// 클릭 이벤트 처리
		cadetInterviewMng.grid02.onClick.subscribe(function (e, args) {
		});
	},
	
	//---------------------------------------------------
	// grid03, dataView03 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (cadetInterviewMng.dataView03) cadetInterviewMng.dataView03.destroy();
		if (cadetInterviewMng.grid03) cadetInterviewMng.grid03.destroy();

		cadetInterviewMng.columns03 = [
		  	{id: "no"				,name: "No."				,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "myeondamGb"		,name: "구분"					,field: "myeondamGb"		,maxWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: cadetInterviewMng.myeondamGbList},
		  	{id: "myeondamDt"		,name: "면담일자"				,field: "myeondamDt"		,maxWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Flatpickr},
		  	{id: "myeondamja"		,name: "면담자"				,field: "myeondamja"		,maxWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "myeondamNaeyong"	,name: "면담내용(클릭하여 확인)"	,field: "myeondamNaeyong"	,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.LongText},
		];

		// instantiate SlickGrid and SlickDataView
		cadetInterviewMng.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
		cadetInterviewMng.grid03 = new Slick.Grid("#cadetInterviewMng-myGrid03", cadetInterviewMng.dataView03, cadetInterviewMng.columns03, cadetInterviewMng.options03);
		cadetInterviewMng.grid03.setSelectionModel(new Slick.RowSelectionModel());

		cadetInterviewMng.resizer03 = new Slick.Plugins.Resizer({
	    	container: '#cadetInterviewMng-myContainer03', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 30,  // defaults to 20
	        minHeight: 100,     // defaults to 180
	        minWidth: 100,      // defaults to 300

	        // you can also add some max values (none by default)
	        //maxHeight: 124,
	        // maxWidth: 2000
	    }
	    // the 2nd argument is an object and is optional
	    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
	    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
	    // { height: 300 }
	  	);
		cadetInterviewMng.grid03.registerPlugin(cadetInterviewMng.resizer03);
	  	
		// 총 건수 초기화
	    $('#cadetInterviewMng').find('#rowCnt03').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetInterviewMng.createHeaderRow03) cadetInterviewMng.createHeaderRow03();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetInterviewMng.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetInterviewMng.grid03.updateRowCount();
			cadetInterviewMng.grid03.render();
			
			// 총 건수 표시
			$('#cadetInterviewMng').find('#rowCnt03').text("총 " + args.itemCount + " 건");
		});
		
		cadetInterviewMng.dataView03.onRowsChanged.subscribe(function (e, args) {
			cadetInterviewMng.grid03.invalidateRows(args.rows);
			cadetInterviewMng.grid03.render();
		});
		
		cadetInterviewMng.grid03.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetInterviewMng.dataView03.sort(comparer, args.sortAsc);
		});

		cadetInterviewMng.grid03.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") cadetInterviewMng.dataView03.items[args.row].stat = "U";
		});

		cadetInterviewMng.grid03.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = cadetInterviewMng.dataView03.getItem(args.rows[0]);
		});

		// 더블클릭 이벤트 처리
		cadetInterviewMng.grid03.onDblClick.subscribe(function (e, args) {
			var item = cadetInterviewMng.dataView03.getItem(args.row);
		});

		// 클릭 이벤트 처리
		cadetInterviewMng.grid03.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			cadetInterviewMng.grid03.getEditController().commitCurrentEdit();
			var item = cadetInterviewMng.dataView03.getItem(args.row);
		});
	},

	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		// 전체 그리드 초기화
		cadetInterviewMng.initGridAll();
		
		var ajaxOption = {
			url : contextRoot + "/cadet/education/training/interviewMng/selectTrainingList.do",
			data : {
				s_year				: $("#cadetInterviewMng").find("#s_year").val(),
				s_gwajeongGb		: $("#cadetInterviewMng").find("#s_gwajeongGb").val(),
				s_hunryeonGb		: $("#cadetInterviewMng").find("#s_hunryeonGb").val(),
			},
			success : cadetInterviewMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 전체 그리드 초기화
		cadetInterviewMng.initGridAll();
		
		cadetInterviewMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetInterviewMng.data01.length; i++){
			cadetInterviewMng.data01[i].stat 	= "R";
			cadetInterviewMng.data01[i].id 		= "id_" + i;
			cadetInterviewMng.data01[i].no 		= i + 1;
			cadetInterviewMng.data01[i].sort 	= (cadetInterviewMng.data01[i].sort) ? cadetInterviewMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		cadetInterviewMng.dataView01.beginUpdate();
		cadetInterviewMng.dataView01.setItems(cadetInterviewMng.data01);
		cadetInterviewMng.dataView01.endUpdate();
		
		cadetInterviewMng.grid01.setFocus();
		cadetInterviewMng.grid01.invalidate();
		
		// 첫번째 Row 선택
		cadetInterviewMng.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		// 조회조건 값 합치기
		item = Object.assign(item, $('#cadetInterviewMng').find('#searchForm').serializeFormData());
		
		var ajaxOption = {
				url : contextRoot + "/cadet/education/training/interviewMng/selectPersonList.do",
				data : item,
				success : cadetInterviewMng.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		cadetInterviewMng.initGrid02();
		
		cadetInterviewMng.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetInterviewMng.data02.length; i++){
			cadetInterviewMng.data02[i].stat = "R";
			cadetInterviewMng.data02[i].id = "id_" + i;
			cadetInterviewMng.data02[i].no = i + 1;
			cadetInterviewMng.data02[i].sort = (cadetInterviewMng.data02[i].sort) ? cadetInterviewMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		cadetInterviewMng.dataView02.beginUpdate();
		cadetInterviewMng.dataView02.setItems(cadetInterviewMng.data02);
		cadetInterviewMng.dataView02.endUpdate();
		
		cadetInterviewMng.grid02.setFocus();
		cadetInterviewMng.grid02.invalidate();
		
		// 첫번째 Row 선택
		cadetInterviewMng.grid02.setActiveCell(0, 0);
	},

	selectList03 : function() {
		var activeRow = cadetInterviewMng.grid02.activeRow;		// 그리드02 현재 Row
		var item02 = cadetInterviewMng.grid02.data.items[activeRow];
		
		var ajaxOption = {
				url : contextRoot + "/cadet/education/training/interviewMng/selectInterviewList.do",
				data : item02,
				success : cadetInterviewMng.selectListCallback03
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback03 : function(responseData, resultList) {
		// 그리드 초기화
		cadetInterviewMng.initGrid03();
		
		cadetInterviewMng.data03 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetInterviewMng.data03.length; i++){
			cadetInterviewMng.data03[i].stat = "R";
			cadetInterviewMng.data03[i].id = "id_" + i;
			cadetInterviewMng.data03[i].no = i + 1;
			cadetInterviewMng.data03[i].sort = (cadetInterviewMng.data03[i].sort) ? cadetInterviewMng.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		cadetInterviewMng.dataView03.beginUpdate();
		cadetInterviewMng.dataView03.setItems(cadetInterviewMng.data03);
		cadetInterviewMng.dataView03.endUpdate();
		
		cadetInterviewMng.grid03.setFocus();
		cadetInterviewMng.grid03.invalidate();
	},

	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd03 : function() {
		var activeRow = cadetInterviewMng.grid02.activeRow;		// 그리드02 현재 Row
		var item02 = cadetInterviewMng.grid02.data.items[activeRow];
		
		if(!item02) {
			warningModal.show("확인", "후보생을 선택해 주십시오.");
			return;
		};

		var item = getCreateRowItem(cadetInterviewMng.grid03);
		item.nyeondo = item02.nyeondo;
		item.gwajeongGb = item02.gwajeongGb;
		item.chasu = item02.chasu;
		item.yeonbeon = item02.yeonbeon;
		item.myeondamGb = "11";

		cadetInterviewMng.dataView03.beginUpdate();
		cadetInterviewMng.dataView03.addItem(item);
		cadetInterviewMng.dataView03.endUpdate();

		cadetInterviewMng.grid03.setFocus();
		cadetInterviewMng.grid03.invalidate();
		
		// 마지막 Row로 이동
		cadetInterviewMng.grid03.scrollRowIntoView(cadetInterviewMng.dataView03.items.length - 1);
		cadetInterviewMng.grid03.setActiveCell(cadetInterviewMng.dataView03.items.length - 1, 1);	// 연번
	},

	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete03 : function() {
		if (cadetInterviewMng.grid03.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (cadetInterviewMng.grid03.activeRow === undefined || cadetInterviewMng.grid03.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			cadetInterviewMng.grid03.getEditController().commitCurrentEdit();
			
			var activeRow = cadetInterviewMng.grid03.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (cadetInterviewMng.grid03.data.items[activeRow].stat == "C") {
				cadetInterviewMng.dataView03.deleteItem(cadetInterviewMng.grid03.data.items[activeRow].id);
				cadetInterviewMng.grid03.invalidate();
				return;
			}
			
			confirmModal.show("삭제확인", "[" + cadetInterviewMng.grid03.data.items[activeRow].myeondamDt + "]의 면담내용을 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/cadet/education/training/interviewMng/deleteInterview.do",
					data : cadetInterviewMng.grid03.data.items[activeRow],
					success : cadetInterviewMng.deleteCallback03
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback03 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			cadetInterviewMng.selectList03();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
		
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave03 : function() {
		// 변경사항 반영
		cadetInterviewMng.grid03.getEditController().commitCurrentEdit();

		var data = [];
		if (!cadetInterviewMng.checkValid03(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/cadet/education/training/interviewMng/saveInterview.do",
				data : {"dataList": JSON.stringify(data)},
				success : cadetInterviewMng.saveCallback03
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback03 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			
			// 저장 성공이므로 재조회
			cadetInterviewMng.selectList03();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid03 : function(data) {
		var items = cadetInterviewMng.grid03.data.items;
		for (var i = 0; i < items.length; i++) {
			cadetInterviewMng.grid03.scrollRowIntoView(items.length - 1);
			cadetInterviewMng.grid03.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 면담일자
				if (items[i].myeondamDt == null || items[i].myeondamDt.trim() === "") {
					warningModal.show("확인", "면담일자를 입력해 주십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetInterviewMng.grid03.scrollRowIntoView(i);
						cadetInterviewMng.grid03.setActiveCell(i, 2);
					});
					return false;
				}
				// 면담자
				if (items[i].myeondamja == null || items[i].myeondamja.trim() === "") {
					warningModal.show("확인", "면담자를 입력해 주십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetInterviewMng.grid03.scrollRowIntoView(i);
						cadetInterviewMng.grid03.setActiveCell(i, 3);
					});
					return false;
				}
				// 면담내용
				if (items[i].myeondamNaeyong == null || items[i].myeondamNaeyong.trim() === "") {
					warningModal.show("확인", "면담내용을 입력해 주십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetInterviewMng.grid03.scrollRowIntoView(i);
						cadetInterviewMng.grid03.setActiveCell(i, 4);
					});
					return false;
				}

				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel03 : function() {
		if (cadetInterviewMng.grid03.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("면담리스트", cadetInterviewMng.grid03.getColumns(), cadetInterviewMng.dataView03.getItems(), cadetInterviewMng.menuInfo);
		}
	},
};
</script>
