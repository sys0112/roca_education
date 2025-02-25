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

<div class="page-content" id="supervisorProgramMng" style="padding: 10px 3px 3px 3px">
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
			<div class="row align-items-center mb-2">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">프로그램 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center mb-2">
				<div class="col-sm d-flex" id="supervisorProgramMng-myContainer01">
					<div id="supervisorProgramMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
			</div>
			<div class="row align-items-center mb-2">
				<div class="col-sm d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">프로그램 상세정보&nbsp;&nbsp;&nbsp;&nbsp;( 0레벨: 업무ID + 0000&nbsp;&nbsp;&nbsp;&nbsp;1레벨: 업무ID + 순번(2자리) + 00&nbsp;&nbsp;&nbsp;&nbsp;2레벨: 업무ID + 1레벨순번(2자리) + 순번(2자리) )</div>
				</div>
			</div>
			<div class="row">
				<!-- 그리드와 동기화할 폼 영역 -->
				<div class="col-sm-8" id="detailArea">
					<form name="detailForm" id="detailForm">
						<input type="hidden" name="id" id="id" />
						<input type="hidden" name="stat" id="stat" />
						<!-- SQL 모든 컬럼 존재해야 함 -->
						<input type="hidden" name="eopmuCd" id="eopmuCd" />
						<input type="hidden" name="beforeMenuCd" id="beforeMenuCd" />
						<input type="hidden" name="eopmuGb" id="eopmuGb" />
						<input type="hidden" name="fileimg" id="fileimg" />
						<input type="hidden" name="fileimgC" id="fileimgC" />
						<input type="hidden" name="privacyPopYn" id="privacyPopYn" />
						<input type="hidden" name="bigo" id="bigo" />
						<input type="hidden" name="level" id="level" />
						<table class="table table-bordered border-secondary-subtle text-center align-middle">
							<tr>
								<td class="table-primary">프로그램ID</td>
								<td>
									<input class="form-control form-control-sm" name="menuCd" id="menuCd" onChange="supervisorProgramMng.formDataToGrid();" />
								</td>
								<td class="table-primary">Level</td>
								<td>
										<select class="form-select form-select-sm" name="menuLevel" id="menuLevel" onChange="supervisorProgramMng.formDataToGrid();">
											<option value="0">0레벨</option>
											<option value="1">1레벨</option>
											<option value="2">2레벨</option>
											<option value="3">3레벨</option>
										</select>
								</td>
							</tr>
							<tr>
								<td class="table-primary">사용여부</td>
								<td>
									<select class="form-select form-select-sm" name="sayongYn" id="sayongYn" onChange="supervisorProgramMng.formDataToGrid();">
										<option value="Y">사용</option>
										<option value="N">미사용</option>
									</select>
								</td>
								<td class="table-primary">정렬순서</td>
								<td>
									<input class="form-control form-control-sm only-num" name="sort" id="sort" onChange="supervisorProgramMng.formDataToGrid();" />
								</td>
							</tr>
							<tr>
								<td class="table-primary">화면명</td>
								<td>
									<input class="form-control form-control-sm" name="menuNm" id="menuNm" onChange="supervisorProgramMng.formDataToGrid();" />
								</td>
								<td class="table-primary">권한등급</td>
								<td>
									<select class="form-select form-select-sm" name="roleLevel" id="roleLevel" onChange="supervisorProgramMng.formDataToGrid();"></select>
								</td>
							</tr>
							<tr>
								<td class="table-primary">세부업무</td>
								<td>
									<select class="form-select form-select-sm" name="sebueopmuGb" id="sebueopmuGb" onChange="supervisorProgramMng.formDataToGrid();"></select>
								</td>
								<td class="table-primary">개인정보포함여부</td>
								<td>
									<select class="form-select form-select-sm" name="privacyYn" id="privacyYn" onChange="supervisorProgramMng.formDataToGrid();">
										<option value="Y">예</option>
										<option value="N">아니오</option>
									</select>
								</td>
							</tr>
							<tr>
								<td class="table-primary">접속경로</td>
								<td colspan="3">
									<input class="form-control form-control-sm" name="menuPath" id="menuPath" onChange="supervisorProgramMng.formDataToGrid();" />
								</td>
							</tr>
							<tr>
								<td class="table-primary">화면설명</td>
								<td colspan="3">
									<input class="form-control form-control-sm" name="menuComment" id="menuComment" onChange="supervisorProgramMng.formDataToGrid();" />
								</td>
							</tr>
						</table>
					</form>
				</div>
				<div class="col-sm-4">
					<div class="row align-items-center" style="padding-right: 24px;">
						<div class="col-sm-12" id="supervisorProgramMng-myContainer02">
							<div id="supervisorProgramMng-myGrid02" class="slick-container alpine-theme"></div>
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
	supervisorProgramMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	// 권한등급
    $('#supervisorProgramMng').find('#detailForm').find('#roleLevel').setCommonCodeList({
         daeCd       : 'CS360'
        ,sayongYn    : 'Y'
      	,optionLabel : '-선택-'
	});
	// 세부업무
    $('#supervisorProgramMng').find('#detailForm').find('#sebueopmuGb').setCommonCodeList({
         daeCd       : 'SYS220'
        ,sayongYn    : 'Y'
      	,optionLabel : '-선택-'
	});
	
	//---------------------------------------------------
	// 검색조건 select 설정
	//---------------------------------------------------
	// 업무구분
	supervisorProgramMng.setSysGb();

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	supervisorProgramMng.roleLevelList = ${roleLevelList};

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorProgramMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 업무구분 변경
	$('#supervisorProgramMng').find("#s_sysGb").on("change", function(e) {
		// 상세업무 select 설정
		supervisorProgramMng.setEopmuGb();
	});
	// 검색조건: 상세업무 변경
	$('#supervisorProgramMng').find("#s_eopmuGb").on("change", function(e) {
		// 프로그램 리스트 조회
		supervisorProgramMng.selectList01();
	});	
	
	// 조회
	$('#supervisorProgramMng').find("#btnSelect01").on("click", function() {
		supervisorProgramMng.selectList01();
	});
	// 신규
	$('#supervisorProgramMng').find("#btnAdd01").on("click", function() {
		supervisorProgramMng.rowAdd01();
	});
	// 저장
	$('#supervisorProgramMng').find("#btnSave01").on("click", function() {
		supervisorProgramMng.dataSave01();
	});
	// 삭제
	$('#supervisorProgramMng').find("#btnDelete01").on("click", function() {
		supervisorProgramMng.rowDelete01();
	});
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorProgramMng = {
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
		//createPreHeaderPanel: true,	// 헤더 grouping 사용하는 경우 true (default: false)
	    //showPreHeaderPanel: true,		// 단일행 헤더 grouping 사용인 경우 false, 2개행 헤더인 경우 true (default: false)
	    //preHeaderPanelHeight: 30,		// 2개행 헤더 사용하는 경우 상단 행 높이
	},
	options02 : {
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		//createPreHeaderPanel: true,	// 헤더 grouping 사용하는 경우 true (default: false)
	    //showPreHeaderPanel: true,		// 단일행 헤더 grouping 사용인 경우 false, 2개행 헤더인 경우 true (default: false)
	    //preHeaderPanelHeight: 30,		// 2개행 헤더 사용하는 경우 상단 행 높이
	},
	// 그리드 SelectBox 목록 저장할 변수
	roleLevelList : [],
	
	//---------------------------------------------------
	// Form 요소 변경사항 그리드에 반영
	//---------------------------------------------------
	formDataToGrid : async function() {
		// 해당 데이터의 stat="R" 이면 "U"로 변경
		if ($('#supervisorProgramMng').find('#detailForm').find('#stat').val() == "R") $('#supervisorProgramMng').find('#detailForm').find('#stat').val('U');

		// 프로그램ID 변경된 경우 처리
		if ($('#supervisorProgramMng').find('#detailForm').find('#menuCd').val() != $('#supervisorProgramMng').find('#detailForm').find('#beforeMenuCd').val()) {
			var menuCd = $('#supervisorProgramMng').find('#detailForm').find('#menuCd').val();
			var eopmuCd = $('#supervisorProgramMng').find('#detailForm').find('#eopmuCd').val();
			if (menuCd.slice(-4) == "0000") {
				$('#supervisorProgramMng').find('#detailForm').find('#menuLevel').val("0");
			} else if (menuCd.slice(-2) == "00") {
				$('#supervisorProgramMng').find('#detailForm').find('#menuLevel').val("1");
			} else {
				if (menuCd.trim() != "") $('#supervisorProgramMng').find('#detailForm').find('#menuLevel').val("2");
			}
			
			// 서버 체크로직 호출
			var result = await $.ajax({
				url : contextRoot + "/supervisor/system/menu/programMng/checkProgram.do",
				data : {
					menuCd: menuCd,
					eopmuCd: eopmuCd,
					menuLevel: $('#supervisorProgramMng').find('#detailForm').find('#menuLevel').val()
				},
				type : "post",
				dataType : "json"
			});

			if (result.resultCode != "0") {
				dangerModal.show("확인", result.resultMsg);
				if (result.resultCode == "-1") $('#supervisorProgramMng').find('#detailForm').find('#menuCd').val ($('#supervisorProgramMng').find('#detailForm').find('#beforeMenuCd').val() );
			}
			
		}
		
		supervisorProgramMng.dataView01.updateItem($('#supervisorProgramMng').find('#detailForm').find('#id').val() , $('#supervisorProgramMng').find('#detailForm').serializeFormData());
		supervisorProgramMng.grid01.render();
	},
	
	//---------------------------------------------------
	// Formatter 함수
	//---------------------------------------------------
	TaskNameFormatter01 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

	  	var spacer = "";

	  	if (columnDef.field == "menuNm") {
	  		spacer = `<span style='display:inline-block;height:1px;width:\${15 * (dataContext["level"] > 2 ? 1 : 0)}px'></span>`;
	  	} 
	  	
	  	if (dataContext["menuLevel"] < 2) {
	  		return "<b>" + spacer + value + "</b>";
	  	}
    	return spacer + value;
	},

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supervisorProgramMng.initGrid01();
		supervisorProgramMng.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorProgramMng.dataView01) supervisorProgramMng.dataView01.destroy();
		if (supervisorProgramMng.grid01) supervisorProgramMng.grid01.destroy();

		supervisorProgramMng.columns01 = [
		  	{id: "no"			,name: "No"				,field: "no"			,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "menuCd"		,name: "프로그램ID"		,field: "menuCd"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: supervisorProgramMng.TaskNameFormatter01},
		  	{id: "eopmuCd"		,name: "업무ID"			,field: "eopmuCd"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: supervisorProgramMng.TaskNameFormatter01},
		  	{id: "menuLevel"	,name: "레벨"				,field: "menuLevel"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: supervisorProgramMng.TaskNameFormatter01},
		  	{id: "sort"			,name: "정렬순서"			,field: "sort"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: supervisorProgramMng.TaskNameFormatter01},
		  	{id: "menuNm"		,name: "화면명"			,field: "menuNm"		,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,formatter: supervisorProgramMng.TaskNameFormatter01},
		  	{id: "menuPath"		,name: "접속경로"			,field: "menuPath"		,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "privacyYn"	,name: "개인정보포함여부"	,field: "privacyYn"		,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "roleLevel"	,name: "권한등급"			,field: "roleLevel"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: supervisorProgramMng.roleLevelList	},
		  	{id: "sayongYn"		,name: "사용여부"			,field: "sayongYn"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorProgramMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorProgramMng.grid01 = new Slick.Grid("#supervisorProgramMng-myGrid01", supervisorProgramMng.dataView01, supervisorProgramMng.columns01, supervisorProgramMng.options01);
		supervisorProgramMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#supervisorProgramMng').find('#detailArea').height();
		supervisorProgramMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorProgramMng-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 53 + detailAreaHeight,  // defaults to 20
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
		supervisorProgramMng.grid01.registerPlugin(supervisorProgramMng.resizer01);
	  	
		// 총 건수 초기화
	    $('#supervisorProgramMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorProgramMng.createHeaderRow01) supervisorProgramMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorProgramMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorProgramMng.grid01.updateRowCount();
			supervisorProgramMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorProgramMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		supervisorProgramMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorProgramMng.grid01.invalidateRows(args.rows);
			supervisorProgramMng.grid01.render();
		});
		
		supervisorProgramMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorProgramMng.dataView01.sort(comparer, args.sortAsc);
		});

		supervisorProgramMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorProgramMng.dataView01.items[args.row].stat = "U";
		});
		
		supervisorProgramMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = supervisorProgramMng.dataView01.getItem(args.rows[0]);
	    	
			// 현재 Row의 상세정보 표출
			$('#supervisorProgramMng').find('#detailForm').setDataToForm(item);
	    	// 역할 리스트 조회
		    supervisorProgramMng.selectList02(item);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (supervisorProgramMng.dataView02) supervisorProgramMng.dataView02.destroy();
		if (supervisorProgramMng.grid02) supervisorProgramMng.grid02.destroy();

		supervisorProgramMng.columns02 = [
		  	{id: "roleCd"		,name: "역할코드"		,field: "roleCd"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "roleNm"		,name: "역할명칭"		,field: "roleNm"		,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorProgramMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorProgramMng.grid02 = new Slick.Grid("#supervisorProgramMng-myGrid02", supervisorProgramMng.dataView02, supervisorProgramMng.columns02, supervisorProgramMng.options02);
		supervisorProgramMng.grid02.setSelectionModel(new Slick.RowSelectionModel());

		supervisorProgramMng.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#supervisorProgramMng-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		supervisorProgramMng.grid02.registerPlugin(supervisorProgramMng.resizer02);
		
		// 총 건수 초기화
	    $('#supervisorProgramMng').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorProgramMng.createHeaderRow02) supervisorProgramMng.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorProgramMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorProgramMng.grid02.updateRowCount();
			supervisorProgramMng.grid02.render();
			
			// 총 건수 표시
			$('#supervisorProgramMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		supervisorProgramMng.dataView02.onRowsChanged.subscribe(function (e, args) {
			supervisorProgramMng.grid02.invalidateRows(args.rows);
			supervisorProgramMng.grid02.render();
		});
		
		supervisorProgramMng.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorProgramMng.dataView02.sort(comparer, args.sortAsc);
		});

		supervisorProgramMng.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorProgramMng.dataView02.items[args.row].stat = "U";
		});
		
		supervisorProgramMng.grid02.onClick.subscribe(function (e, args) {
			var item = supervisorProgramMng.dataView02.getItem(args.row);
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/menu/programMng/selectProgramList.do",
				data : {
					s_sysGb		: $('#supervisorProgramMng').find("#s_sysGb").val(),
					s_eopmuGb	: $('#supervisorProgramMng').find("#s_eopmuGb").val(),
				},
				success : supervisorProgramMng.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorProgramMng.initGrid01();
		
		supervisorProgramMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorProgramMng.data01.length; i++){
			supervisorProgramMng.data01[i].stat 		= "R";
			supervisorProgramMng.data01[i].id 			= "id_" + i;
			supervisorProgramMng.data01[i].no 			= i + 1;
			supervisorProgramMng.data01[i].sort 		= (supervisorProgramMng.data01[i].sort) ? supervisorProgramMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			supervisorProgramMng.data01[i].menuLevel 	= (supervisorProgramMng.data01[i].menuLevel) ? supervisorProgramMng.data01[i].menuLevel + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorProgramMng.dataView01.beginUpdate();
		supervisorProgramMng.dataView01.setItems(supervisorProgramMng.data01);
		supervisorProgramMng.dataView01.endUpdate();
		
		supervisorProgramMng.grid01.setFocus();
		supervisorProgramMng.grid01.invalidate();
		
		// 첫번째 Row 선택
		supervisorProgramMng.grid01.setActiveCell(0, 1);
		// 상세정보 표출
		$('#supervisorProgramMng').find('#detailForm').setDataToForm(supervisorProgramMng.data01[0]);
		// 역할 리스트 조회
		supervisorProgramMng.selectList02(supervisorProgramMng.data01[0]);
	},
	
	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/menu/programMng/selectRoleList.do",
				data : item,
				success : supervisorProgramMng.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorProgramMng.initGrid02();
		
		supervisorProgramMng.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorProgramMng.data02.length; i++){
			supervisorProgramMng.data02[i].stat = "R";
			supervisorProgramMng.data02[i].id 	= "id_" + i;
			supervisorProgramMng.data02[i].no 	= i + 1;
			supervisorProgramMng.data02[i].sort = (supervisorProgramMng.data02[i].sort) ? supervisorProgramMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorProgramMng.dataView02.beginUpdate();
		supervisorProgramMng.dataView02.setItems(supervisorProgramMng.data02);
		supervisorProgramMng.dataView02.endUpdate();
		
		supervisorProgramMng.grid02.setFocus();
		supervisorProgramMng.grid02.invalidate();
	},

	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		var activeRow = supervisorProgramMng.grid01.activeRow;
		var item = {
				stat		: "C",
				id			: "id_" + (new Date()).getTime(),
				sayongYn	: "Y",
				menuLevel	: "0",
				roleLevel	: "",
				eopmuCd		: $('#supervisorProgramMng').find("#s_eopmuGb").val(),
				eopmuGb		: $('#supervisorProgramMng').find("#s_sysGb").val(),
				};
		
		if (supervisorProgramMng.dataView01.items.length == 0) {
			item.menuCd = $('#supervisorProgramMng').find("#s_eopmuGb").val() + "0000";
			item.menuLevel = "0";
		}
		supervisorProgramMng.dataView01.beginUpdate();
		// 그리드 현재 Row의 다음 행에 삽입
		supervisorProgramMng.dataView01.insertItem(activeRow + 1, item);
		supervisorProgramMng.dataView01.endUpdate();

		supervisorProgramMng.grid01.setFocus();
		supervisorProgramMng.grid01.invalidate();
		
		// 새로 삽입한 Row로 이동
		supervisorProgramMng.grid01.scrollRowIntoView(activeRow + 1);
		supervisorProgramMng.grid01.setActiveCell(activeRow + 1, 0);
		
		// detailForm에 값 표출
		$('#supervisorProgramMng').find('#detailForm').setDataToForm(supervisorProgramMng.dataView01.items[activeRow + 1]);
	},

	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supervisorProgramMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorProgramMng.grid01.activeRow === undefined || supervisorProgramMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorProgramMng.grid01.getEditController().commitCurrentEdit();
			
			var activeRow = supervisorProgramMng.grid01.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (supervisorProgramMng.grid01.data.items[activeRow].stat == "C") {
				supervisorProgramMng.dataView01.deleteItem(supervisorProgramMng.grid01.data.items[activeRow].id);
				supervisorProgramMng.grid01.invalidate();

				// 활성 Row 데이터 detailForm에 값 표출
				if (activeRow == supervisorProgramMng.dataView01.items.length) activeRow--;
				supervisorProgramMng.grid01.scrollRowIntoView(activeRow);
				supervisorProgramMng.grid01.setActiveCell(activeRow, 0);
				$('#supervisorProgramMng').find('#detailForm').setDataToForm(supervisorProgramMng.dataView01.items[activeRow]);
				return;
			}
			
			// 사용중 코드 확인
			if (supervisorProgramMng.grid01.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 프로그램ID는 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supervisorProgramMng.grid01.data.items[activeRow].menuNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/menu/programMng/deleteProgram.do",
					data : supervisorProgramMng.grid01.data.items[activeRow],
					success : supervisorProgramMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorProgramMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		supervisorProgramMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!supervisorProgramMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/menu/programMng/saveProgram.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorProgramMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorProgramMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = supervisorProgramMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorProgramMng.grid01.scrollRowIntoView(items.length - 1);
			supervisorProgramMng.grid01.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 프로그램ID
				if (items[i].menuCd == null || items[i].menuCd.trim() === "") {
					warningModal.show("확인", "프로그램ID를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorProgramMng.grid01.scrollRowIntoView(i);
						supervisorProgramMng.grid01.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#supervisorProgramMng').find('#detailForm').setDataToForm(items[i]);
					});
					return false;
				}
				// Level
				if (items[i].menuLevel == null || items[i].menuLevel === "") {
					warningModal.show("확인", "Level을 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorProgramMng.grid01.scrollRowIntoView(i);
						supervisorProgramMng.grid01.setActiveCell(i, 1);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#supervisorProgramMng').find('#detailForm').setDataToForm(items[i]);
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
	excel01 : function() {
		if (supervisorProgramMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("프로그램리스트", supervisorProgramMng.grid01.getColumns(), supervisorProgramMng.dataView01.getItems(), supervisorProgramMng.menuInfo);
		}
	},

	//---------------------------------------------------
	// 검색조건: 업무구분 select 설정
	//---------------------------------------------------
	setSysGb : function() {
	    $('#supervisorProgramMng').find('#s_sysGb').setCommonCodeList({
	         daeCd       : 'CS210'
	        ,sayongYn	 : 'Y'
			,callbackFunc: supervisorProgramMng.setSysGbCallback
	    });
	},
	setSysGbCallback : function() {
		// 첫번째 선택
		$('#supervisorProgramMng').find('#s_sysGb').prop("selectedIndex", 0).trigger("change");
	},

	//---------------------------------------------------
	// 검색조건: 상세업무 select 설정
	//---------------------------------------------------
	setEopmuGb : function() {
	    $('#supervisorProgramMng').find('#s_eopmuGb').setCommonCodeList({
	         url  	     : contextRoot + '/supervisor/system/menu/programMng/selectEopmuGbList.do'
	        ,valueField  : 'eopmuCd'
	        ,labelField  : 'eopmuNm'
	        ,s_sysGb     : $('#supervisorProgramMng').find("#s_sysGb").val()
			,callbackFunc: supervisorProgramMng.setEopmuGbCallback
		});
	},
	setEopmuGbCallback : function() {
		// 첫번째 선택
		$('#supervisorProgramMng').find('#s_eopmuGb').prop("selectedIndex", 0).trigger("change");
	},
};
</script>