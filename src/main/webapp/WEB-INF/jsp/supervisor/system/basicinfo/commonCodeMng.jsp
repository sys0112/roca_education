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

<div class="page-content" id="supervisorCommonCodeMng" style="padding: 10px 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_sysGb" id="s_sysGb" title="업무구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_eopmuGb" id="s_eopmuGb" title="상세업무 선택"></select>
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-5">
					<div class="row align-items-center mb-2">
						<div class="col-sm-3 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">대분류 리스트</div>
						</div>
						<div class="col-sm-7 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
						</div>
						<div class="col-sm-2 text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm d-flex" id="supervisorCommonCodeMng-myContainer01">
							<div id="supervisorCommonCodeMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
					<!-- 그리드와 동기화할 폼 영역 -->
					<div class="row" id="detailArea">
						<div class="row align-items-center">
							<div class="col-sm-auto d-flex mb-2">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">대분류 상세내역 (소분류의 ITEM값 사용내역 등을 입력해주세요)</div>
							</div>
						</div>
						<div class="row" style="padding-right: 0px; padding-bottom: 0px;">
							<form class="col-sm" name="detailForm" id="detailForm" style="padding-right: 0px;">
								<input type="hidden" name="id" id="id" />
								<input type="hidden" name="stat" id="stat" />
								<!-- SQL 모든 컬럼 존재해야 함 -->
								<input type="hidden" name="daeCd" id="daeCd" />
								<input type="hidden" name="soCd" id="soCd" />
								<input type="hidden" name="codeNm" id="codeNm" />
								<input type="hidden" name="codeEnm" id="codeEnm" />
								<input type="hidden" name="codeYakeoNm" id="codeYakeoNm" />
								<input type="hidden" name="codeYakeoEnm" id="codeYakeoEnm" />
								<input type="hidden" name="codeNaeyeok" id="codeNaeyeok" />
								<input type="hidden" name="sayongYn" id="sayongYn" />
								<input type="hidden" name="sayongjaSayongYn" id="sayongjaSayongYn" />
								<input type="hidden" name="sort" id="sort" />
								<input type="hidden" name="codeLvl" id="codeLvl" />
								<!-- 그리드 수정 가능하여 양방향 동기화되어야 하는 경우 table onClick 이벤트에 그리드 변경사항 반영하는 스크립트 추가해야 함 -->
								<table class="table table-bordered border-secondary-subtle text-center align-middle" onClick="supervisorCommonCodeMng.grid01.getEditController().commitCurrentEdit();">
									<tr>
										<td class="table-primary">ITEM01</td>
										<td>
											<input class="form-control form-control-sm" name="item01" id="item01" onChange="supervisorCommonCodeMng.formDataToGrid();" />
										</td>
										<td class="table-primary">ITEM02</td>
										<td>
											<input class="form-control form-control-sm" name="item02" id="item02" onChange="supervisorCommonCodeMng.formDataToGrid();" />
										</td>
										<td class="table-primary">ITEM03</td>
										<td>
											<input class="form-control form-control-sm" name="item03" id="item03" onChange="supervisorCommonCodeMng.formDataToGrid();" />
										</td>
									</tr>
									<tr>
										<td class="table-primary">ITEM04</td>
										<td>
											<input class="form-control form-control-sm" name="item04" id="item04" onChange="supervisorCommonCodeMng.formDataToGrid();" />
										</td>
										<td class="table-primary">ITEM05</td>
										<td>
											<input class="form-control form-control-sm" name="item05" id="item05" onChange="supervisorCommonCodeMng.formDataToGrid();" />
										</td>
										<td class="table-primary">ITEM06</td>
										<td>
											<input class="form-control form-control-sm" name="item06" id="item06" onChange="supervisorCommonCodeMng.formDataToGrid();" />
										</td>
									</tr>
									<tr>
										<td class="table-primary">ITEM07</td>
										<td>
											<input class="form-control form-control-sm" name="item07" id="item07" onChange="supervisorCommonCodeMng.formDataToGrid();" />
										</td>
										<td class="table-primary">ITEM08</td>
										<td>
											<input class="form-control form-control-sm" name="item08" id="item08" onChange="supervisorCommonCodeMng.formDataToGrid();" />
										</td>
										<td class="table-primary">ITEM09</td>
										<td>
											<input class="form-control form-control-sm" name="item09" id="item09" onChange="supervisorCommonCodeMng.formDataToGrid();" />
										</td>
									</tr>
									<tr>
										<td class="table-primary">ITEM10</td>
										<td colspan="5">
											<input class="form-control form-control-sm" name="item10" id="item10" onChange="supervisorCommonCodeMng.formDataToGrid();" />
										</td>
									</tr>
									<tr>
										<td class="table-primary">비고</td>
										<td colspan="5">
											<input class="form-control form-control-sm" name="bigo" id="bigo" onChange="supervisorCommonCodeMng.formDataToGrid();" />
										</td>
									</tr>
								</table>
							</form>
						</div>
					</div>
				</div>
				<div class="col-sm-7">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">소분류 리스트</div>
						</div>
						<div class="col-sm-5 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd02"><i class="bx bx-book-add"></i>신규</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-eraser"></i>삭제</button>									
						</div>
						<div class="col-sm-1 text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="row mb-2">
							<div class="col-sm" id="supervisorCommonCodeMng-myContainer02">
								<div id="supervisorCommonCodeMng-myGrid02" class="slick-container alpine-theme"></div>
							</div>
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
	supervisorCommonCodeMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 select 설정
	//---------------------------------------------------
	// 업무구분
	supervisorCommonCodeMng.setSysGb();

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorCommonCodeMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 업무구분 변경
	$('#supervisorCommonCodeMng').find("#s_sysGb").on("change", function(e) {
		// 상세업무 select 설정
		supervisorCommonCodeMng.setEopmuGb();
	});
	// 검색조건: 상세업무 변경
	$('#supervisorCommonCodeMng').find("#s_eopmuGb").on("change", function(e) {
		// 대분류 리스트 조회
		supervisorCommonCodeMng.selectList01();
	});	
	
	// 조회
	$('#supervisorCommonCodeMng').find("#btnSelect01").on("click", function() {
		supervisorCommonCodeMng.selectList01();
	});
	// 신규
	$('#supervisorCommonCodeMng').find("#btnAdd01").on("click", function() {
		supervisorCommonCodeMng.rowAdd01();
	});
	$('#supervisorCommonCodeMng').find("#btnAdd02").on("click", function() {
		supervisorCommonCodeMng.rowAdd02();
	});
	// 저장
	$('#supervisorCommonCodeMng').find("#btnSave01").on("click", function() {
		supervisorCommonCodeMng.dataSave01();
	});
	$('#supervisorCommonCodeMng').find("#btnSave02").on("click", function() {
		supervisorCommonCodeMng.dataSave02();
	});
	// 삭제
	$('#supervisorCommonCodeMng').find("#btnDelete01").on("click", function() {
		supervisorCommonCodeMng.rowDelete01();
	});
	$('#supervisorCommonCodeMng').find("#btnDelete02").on("click", function() {
		supervisorCommonCodeMng.rowDelete02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//supervisorCommonCodeMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorCommonCodeMng = {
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
		//createPreHeaderPanel: true,	// 헤더 grouping 사용하는 경우 true (default: false)
	    //showPreHeaderPanel: true,		// 단일행 헤더 grouping 사용인 경우 false, 2개행 헤더인 경우 true (default: false)
	    //preHeaderPanelHeight: 30,		// 2개행 헤더 사용하는 경우 상단 행 높이
	},
	options02 : {
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: false,
		rowHeight: 30,
		//createPreHeaderPanel: true,	// 헤더 grouping 사용하는 경우 true (default: false)
	    //showPreHeaderPanel: true,		// 단일행 헤더 grouping 사용인 경우 false, 2개행 헤더인 경우 true (default: false)
	    //preHeaderPanelHeight: 30,		// 2개행 헤더 사용하는 경우 상단 행 높이
	},
	
	//---------------------------------------------------
	// Form 요소 변경사항 그리드에 반영
	//---------------------------------------------------
	formDataToGrid : function() {
		// 해당 데이터의 stat="R" 이면 "U"로 변경
		if ($('#supervisorCommonCodeMng').find('#detailForm').find('#stat').val() == "R") $('#supervisorCommonCodeMng').find('#detailForm').find('#stat').val('U');

		supervisorCommonCodeMng.dataView01.updateItem($('#supervisorCommonCodeMng').find('#detailForm').find('#id').val() , $('#supervisorCommonCodeMng').find('#detailForm').serializeFormData());
		supervisorCommonCodeMng.grid01.render();
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supervisorCommonCodeMng.initGrid01();
		supervisorCommonCodeMng.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorCommonCodeMng.dataView01) supervisorCommonCodeMng.dataView01.destroy();
		if (supervisorCommonCodeMng.grid01) supervisorCommonCodeMng.grid01.destroy();

		supervisorCommonCodeMng.columns01 = [
		  	{id: "soCd"			,name: "코드"		,field: "soCd"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "codeNm"		,name: "코드명"	,field: "codeNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "codeYakeoNm"	,name: "약어한글명",field: "codeYakeoNm"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "sayongYn"		,name: "사용여부"	,field: "sayongYn"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox,formatter: Slick.Formatters.Checkbox},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorCommonCodeMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorCommonCodeMng.grid01 = new Slick.Grid("#supervisorCommonCodeMng-myGrid01", supervisorCommonCodeMng.dataView01, supervisorCommonCodeMng.columns01, supervisorCommonCodeMng.options01);
		supervisorCommonCodeMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#supervisorCommonCodeMng').find('#detailArea').height();
		supervisorCommonCodeMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorCommonCodeMng-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 23 + detailAreaHeight,  // defaults to 20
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
		supervisorCommonCodeMng.grid01.registerPlugin(supervisorCommonCodeMng.resizer01);
	  	
		// 총 건수 초기화
	    $('#supervisorCommonCodeMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorCommonCodeMng.createHeaderRow01) supervisorCommonCodeMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorCommonCodeMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorCommonCodeMng.grid01.updateRowCount();
			supervisorCommonCodeMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorCommonCodeMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		supervisorCommonCodeMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorCommonCodeMng.grid01.invalidateRows(args.rows);
			supervisorCommonCodeMng.grid01.render();
		});
		
		supervisorCommonCodeMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorCommonCodeMng.dataView01.sort(comparer, args.sortAsc);
		});

		supervisorCommonCodeMng.grid01.onCellChange.subscribe(function (e, args) {
	    	// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorCommonCodeMng.dataView01.items[args.row].stat = "U";
			
			// 현재 Row의 상세정보 표출
			$('#supervisorCommonCodeMng').find('#detailForm').setDataToForm(args.item);
		});
		
		supervisorCommonCodeMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = supervisorCommonCodeMng.dataView01.getItem(args.rows[0]);
	    	
			// 현재 Row의 상세정보 표출
			$('#supervisorCommonCodeMng').find('#detailForm').setDataToForm(item);
	    	// 소분류 리스트 조회
			setTimeout(function() {
			    supervisorCommonCodeMng.selectList02(item);
			}, 100);
		});

		// 신규(C) 아닌 경우 수정불가 컬럼 처리
		supervisorCommonCodeMng.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = supervisorCommonCodeMng.dataView01.getItem(args.row);

	    	if (item.stat != "C") {
	    		if (args.column.field == "soCd") return false;	// 코드
	    	}
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (supervisorCommonCodeMng.dataView02) supervisorCommonCodeMng.dataView02.destroy();
		if (supervisorCommonCodeMng.grid02) supervisorCommonCodeMng.grid02.destroy();

		supervisorCommonCodeMng.columns02 = [
		  	{id: "soCd"			,name: "코드"		, field: "soCd"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "codeNm"		,name: "코드명"	, field: "codeNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "codeYakeoNm"	,name: "약어한글명", field: "codeYakeoNm"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "codeEnm"		,name: "영문명"	, field: "codeEnm"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "sort"			,name: "정렬순서"	, field: "sort"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer},
		  	{id: "sayongYn"		,name: "사용여부"	, field: "sayongYn"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "item01"		,name: "ITEM01"	, field: "item01"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "item02"		,name: "ITEM02"	, field: "item02"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "item03"		,name: "ITEM03"	, field: "item03"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "item04"		,name: "ITEM04"	, field: "item04"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "item05"		,name: "ITEM05"	, field: "item05"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "item06"		,name: "ITEM06"	, field: "item06"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "item07"		,name: "ITEM07"	, field: "item07"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "item08"		,name: "ITEM08"	, field: "item08"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "item09"		,name: "ITEM09"	, field: "item09"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "item10"		,name: "ITEM10"	, field: "item10"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorCommonCodeMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorCommonCodeMng.grid02 = new Slick.Grid("#supervisorCommonCodeMng-myGrid02", supervisorCommonCodeMng.dataView02, supervisorCommonCodeMng.columns02, supervisorCommonCodeMng.options02);
		supervisorCommonCodeMng.grid02.setSelectionModel(new Slick.RowSelectionModel());

		supervisorCommonCodeMng.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#supervisorCommonCodeMng-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		supervisorCommonCodeMng.grid02.registerPlugin(supervisorCommonCodeMng.resizer02);
		
		// 총 건수 초기화
	    $('#supervisorCommonCodeMng').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorCommonCodeMng.createHeaderRow02) supervisorCommonCodeMng.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorCommonCodeMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorCommonCodeMng.grid02.updateRowCount();
			supervisorCommonCodeMng.grid02.render();
			
			// 총 건수 표시
			$('#supervisorCommonCodeMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		supervisorCommonCodeMng.dataView02.onRowsChanged.subscribe(function (e, args) {
			supervisorCommonCodeMng.grid02.invalidateRows(args.rows);
			supervisorCommonCodeMng.grid02.render();
		});
		
		supervisorCommonCodeMng.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorCommonCodeMng.dataView02.sort(comparer, args.sortAsc);
		});

		supervisorCommonCodeMng.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorCommonCodeMng.dataView02.items[args.row].stat = "U";
		});
		
		supervisorCommonCodeMng.grid02.onClick.subscribe(function (e, args) {
			var item = supervisorCommonCodeMng.dataView02.getItem(args.row);
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/commonCodeMng/selectCodeList.do",
				data : {
					s_sysGb		: $('#supervisorCommonCodeMng').find("#s_sysGb").val(),
					s_eopmuGb	: $('#supervisorCommonCodeMng').find("#s_eopmuGb").val(),
				},
				success : supervisorCommonCodeMng.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorCommonCodeMng.initGrid01();
		
		supervisorCommonCodeMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorCommonCodeMng.data01.length; i++){
			supervisorCommonCodeMng.data01[i].stat 	= "R";
			supervisorCommonCodeMng.data01[i].id 	= "id_" + i;
			supervisorCommonCodeMng.data01[i].no 	= i + 1;
			supervisorCommonCodeMng.data01[i].sort 	= (supervisorCommonCodeMng.data01[i].sort) ? supervisorCommonCodeMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorCommonCodeMng.dataView01.beginUpdate();
		supervisorCommonCodeMng.dataView01.setItems(supervisorCommonCodeMng.data01);
		supervisorCommonCodeMng.dataView01.endUpdate();
		
		supervisorCommonCodeMng.grid01.setFocus();
		supervisorCommonCodeMng.grid01.invalidate();
		
		// 첫번째 Row 선택
		supervisorCommonCodeMng.grid01.setActiveCell(0, 1);
	},
	
	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/commonCodeMng/selectDetailCodeList.do",
				data : item,
				success : supervisorCommonCodeMng.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorCommonCodeMng.initGrid02();
		
		supervisorCommonCodeMng.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorCommonCodeMng.data02.length; i++){
			supervisorCommonCodeMng.data02[i].stat 	= "R";
			supervisorCommonCodeMng.data02[i].id 	= "id_" + i;
			supervisorCommonCodeMng.data02[i].no 	= i + 1;
			supervisorCommonCodeMng.data02[i].sort 	= (supervisorCommonCodeMng.data02[i].sort) ? supervisorCommonCodeMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorCommonCodeMng.dataView02.beginUpdate();
		supervisorCommonCodeMng.dataView02.setItems(supervisorCommonCodeMng.data02);
		supervisorCommonCodeMng.dataView02.endUpdate();
		
		supervisorCommonCodeMng.grid02.setFocus();
		supervisorCommonCodeMng.grid02.invalidate();
	},

	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 코드 최대값 찾기
		var soCd = "";
		var items = supervisorCommonCodeMng.dataView01.items;
		var codeData = items.map(function(p) {
			return p.soCd.substring(2);
		});
		var maxVal = Math.max.apply(null, codeData);
		
		if (maxVal < 990) soCd = $('#supervisorCommonCodeMng').find("#s_eopmuGb").val() + String(maxVal + 10).padStart(3, "0");
		
		var item = {
				stat	: "C",
				id		: "id_" + (new Date()).getTime(),
				sayongYn: "Y",
				daeCd	: $('#supervisorCommonCodeMng').find("#s_eopmuGb").val(),
				soCd	: soCd,
				};
		supervisorCommonCodeMng.dataView01.beginUpdate();
		supervisorCommonCodeMng.dataView01.addItem(item);
		supervisorCommonCodeMng.dataView01.endUpdate();

		supervisorCommonCodeMng.grid01.setFocus();
		supervisorCommonCodeMng.grid01.invalidate();
		
		// 마지막 Row로 이동
		supervisorCommonCodeMng.grid01.scrollRowIntoView(supervisorCommonCodeMng.dataView01.items.length - 1);
		if (soCd == ""){
			supervisorCommonCodeMng.grid01.setActiveCell(supervisorCommonCodeMng.dataView01.items.length - 1, 0);
		} else {
			supervisorCommonCodeMng.grid01.setActiveCell(supervisorCommonCodeMng.dataView01.items.length - 1, 1);
		}
		
		// detailForm에 값 표출
		$('#supervisorCommonCodeMng').find('#detailForm').setDataToForm(supervisorCommonCodeMng.dataView01.items[supervisorCommonCodeMng.dataView01.items.length - 1]);
	},
	rowAdd02 : function() {
		// grid01 변경사항 반영
		supervisorCommonCodeMng.grid01.getEditController().commitCurrentEdit();

		var activeRow = supervisorCommonCodeMng.grid01.activeRow;
		
		// 대분류코드 저장했는지 확인
		if (supervisorCommonCodeMng.grid01.data.items[activeRow].stat == "C") {
			warningModal.show("확인", "대분류를 먼저 저장 후 처리하십시오.");
			return;
		}
		
		var item = {
				stat: "C",
				id: "id_" + (new Date()).getTime(),
				sayongYn: "Y",
				daeCd: supervisorCommonCodeMng.dataView01.items[activeRow].soCd,	// 대분류코드 리스트의 코드
				};
		supervisorCommonCodeMng.dataView02.beginUpdate();
		supervisorCommonCodeMng.dataView02.addItem(item);
		supervisorCommonCodeMng.dataView02.endUpdate();

		supervisorCommonCodeMng.grid02.setFocus();
		supervisorCommonCodeMng.grid02.invalidate();
		
		// 마지막 Row로 이동
		supervisorCommonCodeMng.grid02.scrollRowIntoView(supervisorCommonCodeMng.dataView02.items.length - 1);
		supervisorCommonCodeMng.grid02.setActiveCell(supervisorCommonCodeMng.dataView02.items.length - 1, 0);
	},

	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supervisorCommonCodeMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorCommonCodeMng.grid01.activeRow === undefined || supervisorCommonCodeMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorCommonCodeMng.grid01.getEditController().commitCurrentEdit();
			
			var activeRow = supervisorCommonCodeMng.grid01.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (supervisorCommonCodeMng.grid01.data.items[activeRow].stat == "C") {
				supervisorCommonCodeMng.dataView01.deleteItem(supervisorCommonCodeMng.grid01.data.items[activeRow].id);
				supervisorCommonCodeMng.grid01.invalidate();

				// 활성 Row 데이터 detailForm에 값 표출
				if (activeRow == supervisorCommonCodeMng.dataView01.items.length) activeRow--;
				supervisorCommonCodeMng.grid01.scrollRowIntoView(activeRow);
				supervisorCommonCodeMng.grid01.setActiveCell(activeRow, 0);
				$('#supervisorCommonCodeMng').find('#detailForm').setDataToForm(supervisorCommonCodeMng.dataView01.items[activeRow]);
				return;
			}
			
			// 사용중 코드 확인
			if (supervisorCommonCodeMng.grid01.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 업무코드는 삭제할 수 없습니다.");
				return;
			}
			
			// 하위코드 있는지 확인
			if (supervisorCommonCodeMng.grid02.data.items.length != 0) {
				warningModal.show("확인", "하위코드를 먼저 삭제한 후 처리하십시오.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supervisorCommonCodeMng.grid01.data.items[activeRow].codeNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/basicinfo/commonCodeMng/deleteCode.do",
					data : supervisorCommonCodeMng.grid01.data.items[activeRow],
					success : supervisorCommonCodeMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorCommonCodeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	rowDelete02 : function() {
		if (supervisorCommonCodeMng.grid02.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorCommonCodeMng.grid02.activeRow === undefined || supervisorCommonCodeMng.grid02.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorCommonCodeMng.grid02.getEditController().commitCurrentEdit();
			
			var activeRow = supervisorCommonCodeMng.grid02.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (supervisorCommonCodeMng.grid02.data.items[activeRow].stat == "C") {
				supervisorCommonCodeMng.dataView02.deleteItem(supervisorCommonCodeMng.grid02.data.items[activeRow].id);
				supervisorCommonCodeMng.grid02.invalidate();
				return;
			}
			
			// 사용중 코드 확인
			if (supervisorCommonCodeMng.grid02.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 업무코드는 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supervisorCommonCodeMng.grid02.data.items[activeRow].codeNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/basicinfo/commonCodeMng/deleteDetailCode.do",
					data : supervisorCommonCodeMng.grid02.data.items[activeRow],
					success : supervisorCommonCodeMng.deleteCallback02
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorCommonCodeMng.selectList02();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		supervisorCommonCodeMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!supervisorCommonCodeMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "공통코드(대분류) 변경내역을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/commonCodeMng/saveCode.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorCommonCodeMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorCommonCodeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	dataSave02 : function() {
		// 변경사항 반영
		supervisorCommonCodeMng.grid02.getEditController().commitCurrentEdit();

		var data = [];
		if (!supervisorCommonCodeMng.checkValid02(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "공통코드(소분류) 변경내역을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/commonCodeMng/saveDetailCode.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorCommonCodeMng.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorCommonCodeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = supervisorCommonCodeMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorCommonCodeMng.grid01.scrollRowIntoView(items.length - 1);
			supervisorCommonCodeMng.grid01.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 대분류 코드
				if (items[i].soCd == null || items[i].soCd.trim() === "") {
					warningModal.show("확인", "대분류 코드를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorCommonCodeMng.grid01.scrollRowIntoView(i);
						supervisorCommonCodeMng.grid01.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#supervisorCommonCodeMng').find('#detailForm').setDataToForm(items[i]);
					});
					return false;
				}
				if (items[i].soCd.trim().length != 5) {
					warningModal.show("확인", "대분류 코드를 5자리로 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorCommonCodeMng.grid01.scrollRowIntoView(i);
						supervisorCommonCodeMng.grid01.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#supervisorCommonCodeMng').find('#detailForm').setDataToForm(items[i]);
					});
					return false;
				}
				if (items[i].soCd.trim().substring(0, 2) != $('#supervisorCommonCodeMng').find("#s_eopmuGb").val()) {
					warningModal.show("확인", "상세업무코드와 대분류코드가 맞지 않습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorCommonCodeMng.grid01.scrollRowIntoView(i);
						supervisorCommonCodeMng.grid01.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#supervisorCommonCodeMng').find('#detailForm').setDataToForm(items[i]);
					});
					return false;
				}
				// 입력한 대분류코드가 리스트에 존재하는지 확인
				var count = items.reduce((acc, curr) => {
					if (curr["soCd"] == items[i].soCd) {
						return (acc + 1);
					}
					return acc;
				}, 0);
				if (count > 1) {
					warningModal.show("확인", "이미 사용중인 코드입니다.");
					return false;
				}				
				// 대분류 코드명
				if (items[i].codeNm == null || items[i].codeNm.trim() === "") {
					warningModal.show("확인", "대분류 코드명을 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorCommonCodeMng.grid01.scrollRowIntoView(i);
						supervisorCommonCodeMng.grid01.setActiveCell(i, 1);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#supervisorCommonCodeMng').find('#detailForm').setDataToForm(items[i]);
					});
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},
	checkValid02 : function(data) {
		var items = supervisorCommonCodeMng.grid02.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorCommonCodeMng.grid02.scrollRowIntoView(items.length - 1);
			supervisorCommonCodeMng.grid02.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 대분류 코드
				if (items[i].soCd == null || items[i].soCd.trim() === "") {
					warningModal.show("확인", "소분류 코드를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorCommonCodeMng.grid02.scrollRowIntoView(i);
						supervisorCommonCodeMng.grid02.setActiveCell(i, 0);
					});
					return false;
				}
				// 입력한 소분류코드가 리스트에 존재하는지 확인
				var count = items.reduce((acc, curr) => {
					if (curr["soCd"] == items[i].soCd) {
						return (acc + 1);
					}
					return acc;
				}, 0);
				if (count > 1) {
					warningModal.show("확인", "이미 사용중인 코드입니다.");
					return false;
				}				
				// 소분류 코드명
				if (items[i].codeNm == null || items[i].codeNm.trim() === "") {
					warningModal.show("확인", "소분류 코드명을 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorCommonCodeMng.grid02.scrollRowIntoView(i);
						supervisorCommonCodeMng.grid02.setActiveCell(i, 1);
					});
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// 검색조건: 업무구분 select 설정
	//---------------------------------------------------
	setSysGb : function() {
	    $('#supervisorCommonCodeMng').find('#s_sysGb').setCommonCodeList({
	         codeLvl     : '1'
			,callbackFunc: supervisorCommonCodeMng.setSysGbCallback
	    });
	},
	setSysGbCallback : function() {
		// 첫번째 선택
		$('#supervisorCommonCodeMng').find('#s_sysGb').prop("selectedIndex", 0).trigger("change");
	},

	//---------------------------------------------------
	// 검색조건: 상세업무 select 설정
	//---------------------------------------------------
	setEopmuGb : function() {
	    $('#supervisorCommonCodeMng').find('#s_eopmuGb').setCommonCodeList({
	         codeLvl     : '2'
	        ,daeCd       : $('#supervisorCommonCodeMng').find("#s_sysGb").val()
			,callbackFunc: supervisorCommonCodeMng.setEopmuGbCallback
		});
	},
	setEopmuGbCallback : function() {
		// 첫번째 선택
		$('#supervisorCommonCodeMng').find('#s_eopmuGb').prop("selectedIndex", 0).trigger("change");
	},
};
</script>