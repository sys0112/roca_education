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

<div class="page-content" id="supervisorUserProgramMng" style="padding: 10px 3px 3px 3px">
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
					<div class="input-group input-group-sm d-flex">
						<input type="text" class="form-control form-control-sm text-center" placeholder="사용자 입력..." name="s_userId" id="s_userId" title="사용자명 입력"  onChange="supervisorUserProgramMng.initGridAll();" />
						<button type="button" class="font-14 btn btn-sm btn-info" style="padding-top: 2px; padding-bottom: 2px;" name="s_btnSearchUser" id="s_btnSearchUser">검색</button>
						<input type="text" class="form-control form-control-sm text-center" name="s_userNm" id="s_userNm" disabled />
					</div>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_sysGb" id="s_sysGb" title="업무구분 선택" onChange="supervisorUserProgramMng.initGridAll();"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_eopmuGb" id="s_eopmuGb" title="상세업무 선택" onChange="supervisorUserProgramMng.initGridAll();">
						<option value="">전체</option>
					</select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-7">
					<div class="row align-items-center mb-2" style="height: 32px;">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">사용자 프로그램 목록</div>
						</div>
						<div class="col-sm-5 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="supervisorUserProgramMng-myContainer01">
							<div id="supervisorUserProgramMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-5">
					<div class="row align-items-center">
						<div class="col-sm-1 text-center">
							<button type="button" class="btn btn-sm btn-outline-primary mb-4" id="btnSave02"><i class="lni lni-angle-double-left"></i></button>
							<button type="button" class="btn btn-sm btn-outline-primary" id="btnDelete01"><i class="lni lni-angle-double-right"></i></button>
						</div>
						<div class="col-sm-11">
							<div class="row align-items-center mb-2" style="height: 32px;">
								<div class="col-sm-6 d-flex">
									<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
									<div class="ms-1">메뉴 목록</div>
								</div>
								<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
							</div>
							<div class="row align-items-center">
								<div class="col-sm">
									<table class="table table-bordered border-secondary-subtle text-center align-middle">
										<tr>
											<td class="table-primary" style="width: 40%;">권한부여기간</td>
											<td>
												<div class="input-group input-group-sm d-flex">
													<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_sdate" id="s_sdate" />
													&nbsp;~&nbsp;
													<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_edate" id="s_edate" />
												</div>
											</td>
										</tr>
									</table>
								</div>
							</div>
							<div class="row align-items-center">
								<div class="row">
									<div class="col-sm" id="supervisorUserProgramMng-myContainer02">
										<div id="supervisorUserProgramMng-myGrid02" class="slick-container alpine-theme"></div>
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

<script>
/* jshint esversion : 6 */
//==================================================
// DOMContentLoaded
//==================================================
$(document).ready(function() {
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	supervisorUserProgramMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// 검색조건 select 설정
	//---------------------------------------------------
	// 업무구분
    $('#supervisorUserProgramMng').find('#s_sysGb').setCommonCodeList({
    	 codeLvl	 : '4'
	    ,daeCd       : 'CS210'
	 	,sayongYn	 : 'Y'
      	,optionLabel : '전체'
	});

	//---------------------------------------------------
	// Form flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#supervisorUserProgramMng').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorUserProgramMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 사용자 input 엔터키
	$('#supervisorUserProgramMng').find("#s_userId").on("keydown", function(e) {
		// 사용자검색 실행
		if (e.keyCode == 13) supervisorUserProgramMng.searchUser();
	});
	// 검색조건: 사용자 검색 버튼
	$('#supervisorUserProgramMng').find("#s_btnSearchUser").on("click", function(e) {
		// 사용자검색 실행
		supervisorUserProgramMng.searchUser();
	});
	// 검색조건: 업무구분 변경
	$('#supervisorUserProgramMng').find("#s_sysGb").on("change", function(e) {
		// 상세업무 select 설정
		supervisorUserProgramMng.setEopmuGb();
	});

	// 조회
	$('#supervisorUserProgramMng').find("#btnSelect01").on("click", function() {
		supervisorUserProgramMng.selectList01();
	});
	// 저장 (권한 부여)
	$('#supervisorUserProgramMng').find("#btnSave02").on("click", function() {
		supervisorUserProgramMng.dataSave02();
	});
	// 삭제 (권한 삭제)
	$('#supervisorUserProgramMng').find("#btnDelete01").on("click", function() {
		supervisorUserProgramMng.rowDelete01();
	});
	// 저장 (수정)
	$('#supervisorUserProgramMng').find("#btnSave01").on("click", function() {
		supervisorUserProgramMng.dataSave01();
	});
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorUserProgramMng = {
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
	data01 : [],
	data02 : [],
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
		forceFitColumns: true,
		rowHeight: 30,
		//createPreHeaderPanel: true,	// 헤더 grouping 사용하는 경우 true (default: false)
	    //showPreHeaderPanel: true,		// 단일행 헤더 grouping 사용인 경우 false, 2개행 헤더인 경우 true (default: false)
	    //preHeaderPanelHeight: 30,		// 2개행 헤더 사용하는 경우 상단 행 높이
	},

	//---------------------------------------------------
	// Formatter 함수
	//---------------------------------------------------
	TaskNameFormatter01 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

	  	var spacer = "";

	  	if (columnDef.field == "menuNm") {
	  		spacer = `<span style='display:inline-block;height:1px;width:\${15 * (dataContext["menuLevel"] > 1 ? 1 : 0)}px'></span>`;
	  	} 
	  	if (columnDef.field == "chk") {
		  	if (dataContext["menuLevel"] > 1) {
		  		return `<span class="sgi sgi-checkbox-\${(value == "Y") ? "marked-outline" : "blank-outline"}"></span>`;
		  	}
		  	return "";
	  	} 
	  	
	  	if (dataContext["menuLevel"] < 2) {
	  		return "<b>" + spacer + value + "</b>";
	  	}
    	return spacer + value;
	},
	TaskNameFormatter02 : function (row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

	  	var spacer = "";

	  	if (columnDef.field == "menuNm") {
	  		spacer = `<span style='display:inline-block;height:1px;width:\${15 * (dataContext["menuLevel"] > 1 ? 1 : 0)}px'></span>`;
	  	} 
	  	if (columnDef.field == "chk") {
		  	if (dataContext["menuLevel"] > 1) {
		  		return `<span class="sgi sgi-checkbox-\${(value == "Y") ? "marked-outline" : "blank-outline"}"></span>`;
		  	}
		  	return "";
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
		supervisorUserProgramMng.initGrid01();
		supervisorUserProgramMng.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorUserProgramMng.dataView01) supervisorUserProgramMng.dataView01.destroy();
		if (supervisorUserProgramMng.grid01) supervisorUserProgramMng.grid01.destroy();

		supervisorUserProgramMng.columns01 = [
		  	{id: "chk"		,name: "선택"		,field: "chk"		,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: supervisorUserProgramMng.TaskNameFormatter01},
		  	{id: "menuCd"	,name: "메뉴코드"	,field: "menuCd"	,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: supervisorUserProgramMng.TaskNameFormatter01},
		  	{id: "menuNm"	,name: "화면명"	,field: "menuNm"	,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false	,formatter: supervisorUserProgramMng.TaskNameFormatter01},
		  	{id: "startDt"	,name: "시작일자"	,field: "startDt"	,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr},
		  	{id: "endDt"	,name: "종료일자"	,field: "endDt"	,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr},
		  	{id: "chkAll"	,name: "전체선택"	,field: "chkAll"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "searchYn"	,name: "조회"		,field: "searchYn"	,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "insertYn"	,name: "입력"		,field: "insertYn"	,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "updateYn"	,name: "수정"		,field: "updateYn"	,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "deleteYn"	,name: "삭제"		,field: "deleteYn"	,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "printYn"	,name: "출력"		,field: "printYn"	,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "excelYn"	,name: "엑셀"		,field: "excelYn"	,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		];
		
		// instantiate SlickGrid and SlickDataView
		supervisorUserProgramMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorUserProgramMng.grid01 = new Slick.Grid("#supervisorUserProgramMng-myGrid01", supervisorUserProgramMng.dataView01, supervisorUserProgramMng.columns01, supervisorUserProgramMng.options01);
		supervisorUserProgramMng.grid01.setSelectionModel(new Slick.RowSelectionModel());
		
		supervisorUserProgramMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorUserProgramMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorUserProgramMng.grid01.registerPlugin(supervisorUserProgramMng.resizer01);
	  	
		// 총 건수 초기화
	    $('#supervisorUserProgramMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorUserProgramMng.createHeaderRow01) supervisorUserProgramMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorUserProgramMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorUserProgramMng.grid01.updateRowCount();
			supervisorUserProgramMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorUserProgramMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		supervisorUserProgramMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorUserProgramMng.grid01.invalidateRows(args.rows);
			supervisorUserProgramMng.grid01.render();
		});
		
		supervisorUserProgramMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorUserProgramMng.dataView01.sort(comparer, args.sortAsc);
		});

		supervisorUserProgramMng.grid01.onCellChange.subscribe(function (e, args) {
			var item = args.item
			
			// 전체선택 컬럼 값 변경
			if (args.cell == 5) {
				if (args.item.chkAll == "Y") {
					item.searchYn = "Y";	// 1
					item.insertYn = "Y";	// 2
					item.updateYn = "Y";	// 4
					item.deleteYn = "Y";	// 8
					item.printYn  = "Y";	// 16
					item.excelYn  = "Y";	// 32
					item.permission = 63;
				} else {
					item.searchYn = "N";	// 1
					item.insertYn = "N";	// 2
					item.updateYn = "N";	// 4
					item.deleteYn = "N";	// 8
					item.printYn  = "N";	// 16
					item.excelYn  = "N";	// 32
					item.permission = 0;
				}
				// 변경값 적용
				supervisorUserProgramMng.dataView01.updateItem(item.id, item);
			}
			
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorUserProgramMng.dataView01.items[args.row].stat = "U";
		});

		// 메뉴레벨 0, 1인 경우 체크박스 수정불가 처리
		supervisorUserProgramMng.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = supervisorUserProgramMng.dataView01.getItem(args.row);

	    	if (item.menuLevel < 2) {
	    		if (args.column.field == "chk") return false;	// 선택 체크박스
	    	}
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (supervisorUserProgramMng.dataView02) supervisorUserProgramMng.dataView02.destroy();
		if (supervisorUserProgramMng.grid02) supervisorUserProgramMng.grid02.destroy();

		supervisorUserProgramMng.columns02 = [
		  	{id: "chk"			,name: "선택"		,field: "chk"			,maxWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: supervisorUserProgramMng.TaskNameFormatter01},
		  	{id: "menuCd"		,name: "메뉴코드"	,field: "menuCd"		,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: supervisorUserProgramMng.TaskNameFormatter01},
		  	{id: "menuSebuNm"	,name: "화면명"	,field: "menuSebuNm"	,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false	,formatter: supervisorUserProgramMng.TaskNameFormatter01},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorUserProgramMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorUserProgramMng.grid02 = new Slick.Grid("#supervisorUserProgramMng-myGrid02", supervisorUserProgramMng.dataView02, supervisorUserProgramMng.columns02, supervisorUserProgramMng.options02);
		supervisorUserProgramMng.grid02.setSelectionModel(new Slick.RowSelectionModel());

		supervisorUserProgramMng.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#supervisorUserProgramMng-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		supervisorUserProgramMng.grid02.registerPlugin(supervisorUserProgramMng.resizer02);
		
		// 총 건수 초기화
	    $('#supervisorUserProgramMng').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorUserProgramMng.createHeaderRow02) supervisorUserProgramMng.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorUserProgramMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorUserProgramMng.grid02.updateRowCount();
			supervisorUserProgramMng.grid02.render();
			
			// 총 건수 표시
			$('#supervisorUserProgramMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		supervisorUserProgramMng.dataView02.onRowsChanged.subscribe(function (e, args) {
			supervisorUserProgramMng.grid02.invalidateRows(args.rows);
			supervisorUserProgramMng.grid02.render();
		});
		
		supervisorUserProgramMng.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorUserProgramMng.dataView02.sort(comparer, args.sortAsc);
		});

		supervisorUserProgramMng.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorUserProgramMng.dataView02.items[args.row].stat = "U";
		});

		// 메뉴레벨 0, 1인 경우 체크박스 수정불가 처리
		supervisorUserProgramMng.grid02.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = supervisorUserProgramMng.dataView02.getItem(args.row);

	    	if (item.menuLevel < 2) {
	    		if (args.column.field == "chk") return false;	// 선택 체크박스
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		// 검색조건 : 사용자
		if ($('#supervisorUserProgramMng').find("#s_userId").val() == null || $('#supervisorUserProgramMng').find("#s_userId").val().trim() === "") {
			warningModal.show("확인", "사용자를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#supervisorUserProgramMng').find("#s_userId").focus();
			});
			return;
		}
		
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/userProgramMng/selectUserProgramList.do",
				data : {
					s_userId	: $('#supervisorUserProgramMng').find("#s_userId").val(),
					s_sysGb		: $('#supervisorUserProgramMng').find("#s_sysGb").val(),
					s_eopmuGb	: $('#supervisorUserProgramMng').find("#s_eopmuGb").val()
				},
				success : supervisorUserProgramMng.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorUserProgramMng.initGrid01();
		
		supervisorUserProgramMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorUserProgramMng.data01.length; i++){
			supervisorUserProgramMng.data01[i].stat 	= "R";
			supervisorUserProgramMng.data01[i].id 		= "id_" + i;
			supervisorUserProgramMng.data01[i].no 		= i + 1;
			supervisorUserProgramMng.data01[i].sort 	= (supervisorUserProgramMng.data01[i].sort) ? supervisorUserProgramMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			supervisorUserProgramMng.data01[i].chk 		= "N";
			supervisorUserProgramMng.data01[i].chkAll 	= "";
		}
		
		// colspan 정보 설정
		supervisorUserProgramMng.dataView01.getItemMetadata = function(row) {
			// menuLevel 2 미만이면 menuNm 컬럼 colspan=9
			if (supervisorUserProgramMng.data01[row].menuLevel < 2) {
				return {
					"columns": {
						"menuNm": { "colspan": 10 }
					}
				};
			}
		};

		supervisorUserProgramMng.dataView01.beginUpdate();
		supervisorUserProgramMng.dataView01.setItems(supervisorUserProgramMng.data01);
		supervisorUserProgramMng.dataView01.endUpdate();
		
		supervisorUserProgramMng.grid01.setFocus();
		supervisorUserProgramMng.grid01.invalidate();
		
		// 프로그램 리스트 조회
		setTimeout(function() {
			supervisorUserProgramMng.selectList02();
		}, 100);
	},
	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/userProgramMng/selectProgramList.do",
				data : {
					s_userId	: $('#supervisorUserProgramMng').find("#s_userId").val(),
					s_sysGb		: $('#supervisorUserProgramMng').find("#s_sysGb").val(),
					s_eopmuGb	: $('#supervisorUserProgramMng').find("#s_eopmuGb").val()
				},
				success : supervisorUserProgramMng.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorUserProgramMng.initGrid02();
		
		supervisorUserProgramMng.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorUserProgramMng.data02.length; i++){
			supervisorUserProgramMng.data02[i].stat = "R";
			supervisorUserProgramMng.data02[i].id 	= "id_" + i;
			supervisorUserProgramMng.data02[i].no 	= i + 1;
			supervisorUserProgramMng.data02[i].sort = (supervisorUserProgramMng.data02[i].sort) ? supervisorUserProgramMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			supervisorUserProgramMng.data02[i].chk 	= "N";
		}
		supervisorUserProgramMng.dataView02.beginUpdate();
		supervisorUserProgramMng.dataView02.setItems(supervisorUserProgramMng.data02);
		supervisorUserProgramMng.dataView02.endUpdate();
		
		supervisorUserProgramMng.grid02.setFocus();
		supervisorUserProgramMng.grid02.invalidate();
	},
	
	//---------------------------------------------------
	// Row 삭제 (권한 삭제)
	//---------------------------------------------------
	rowDelete01 : function() {
		// 변경사항 반영
		supervisorUserProgramMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		var items = supervisorUserProgramMng.grid01.data.items;
		
		for (var i = 0; i < items.length; i++) {
			// 선택 체크박스 확인
			if (items[i].chk == "Y") {
				items[i].stat = "D";
				items[i].s_userId = $('#supervisorUserProgramMng').find("#s_userId").val();
				data.push(items[i]);
			}
		}
		
		if (data.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("삭제확인", "선택한 프로그램 권한을 삭제하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
					url : contextRoot + "/supervisor/system/auth/userProgramMng/saveUserProgram.do",
					data : {"dataList": JSON.stringify(data)},
					success : supervisorUserProgramMng.deleteCallback01
				};
			ajaxRequest(ajaxOption);
		});
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorUserProgramMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
		
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	// 수정
	dataSave01 : function() {
		// 변경사항 반영
		supervisorUserProgramMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		var items = supervisorUserProgramMng.grid01.data.items;
		
		for (var i = 0; i < items.length; i++) {
			// 선택 체크박스 확인
			if (items[i].stat == "U") {
				// 권한부여 시작일자
				if (items[i].startDt === "") {
					warningModal.show("확인", "권한부여 시작일자를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorUserProgramMng.grid01.scrollRowIntoView(i);
						supervisorUserProgramMng.grid01.setActiveCell(i, 3);
					});
					return false;
				}
				// 권한부여 종료일자
				if (items[i].endDt === "") {
					warningModal.show("확인", "권한부여 종료일자를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorUserProgramMng.grid01.scrollRowIntoView(i);
						supervisorUserProgramMng.grid01.setActiveCell(i, 4);
					});
					return false;
				}
				// 시작일자 > 종료일자 체크
				if (items[i].startDt.replace(/-/g, "") > items[i].endDt.replace(/-/g, "")) {
					warningModal.show("확인", "종료일자가 시작일자보다 빠릅니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorUserProgramMng.grid01.scrollRowIntoView(i);
						supervisorUserProgramMng.grid01.setActiveCell(i, 3);
					});
					return false;
				}
				data.push(items[i]);
			}
		}
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		
		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/userProgramMng/saveUserProgram.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorUserProgramMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorUserProgramMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	// 권한 부여
	dataSave02 : function() {
		// 변경사항 반영
		supervisorUserProgramMng.grid02.getEditController().commitCurrentEdit();

		var data = [];
		var items = supervisorUserProgramMng.grid02.data.items;
		
		for (var i = 0; i < items.length; i++) {
			// 선택 체크박스 확인
			if (items[i].chk == "Y") {
				items[i].stat 		= "C";
				items[i].s_userId 	= $('#supervisorUserProgramMng').find("#s_userId").val();
				items[i].s_sdate 	= $('#supervisorUserProgramMng').find("#s_sdate").val();
				items[i].s_edate 	= $('#supervisorUserProgramMng').find("#s_edate").val();
				data.push(items[i]);
			}
		}
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		
		// 권한부여 시작일자
		if ($('#supervisorUserProgramMng').find("#s_sdate").val() === "") {
			warningModal.show("확인", "권한부여 시작일자를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#supervisorUserProgramMng').find("#s_sdate").focus();
			});
			return false;
		}
		// 권한부여 종료일자
		if ($('#supervisorUserProgramMng').find("#s_edate").val() === "") {
			warningModal.show("확인", "권한부여 종료일자를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#supervisorUserProgramMng').find("#s_edate").focus();
			});
			return false;
		}
		// 시작일자 > 종료일자 체크
		if ($('#supervisorUserProgramMng').find("#s_sdate").val().replace(/-/g, "") > $('#supervisorUserProgramMng').find("#s_edate").val().replace(/-/g, "")) {
			warningModal.show("확인", "종료일자가 시작일자보다 빠릅니다.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#supervisorUserProgramMng').find("#s_sdate").focus();
			});
			return false;
		}

		confirmModal.show("저장확인", "선택한 프로그램 권한을 부여하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/userProgramMng/saveUserProgram.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorUserProgramMng.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorUserProgramMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 검색조건: 상세업무 select 설정
	//---------------------------------------------------
	setEopmuGb : function() {
	    $('#supervisorUserProgramMng').find('#s_eopmuGb').setCommonCodeList({
	         url  	     : contextRoot + '/supervisor/system/menu/programMng/selectEopmuGbList.do'
	        ,valueField  : 'eopmuCd'
	        ,labelField  : 'eopmuNm'
          	,optionLabel : '전체'
	        ,s_sysGb     : $('#supervisorUserProgramMng').find("#s_sysGb").val()
			,callbackFunc: supervisorUserProgramMng.setEopmuGbCallback
		});
	},
	setEopmuGbCallback : function() {
	},
	
	//---------------------------------------------------
	// 검색조건: 사용자검색
	//---------------------------------------------------
	searchUser : function() {
		// 사용자 입력값 있으면 사용자검색창 조회조건 설정
		if ($('#supervisorUserProgramMng').find('#s_userId').val().trim() != "") {
			$("#searchUserModal").find("#s_userNm").val($('#supervisorUserProgramMng').find('#s_userId').val().trim());
		}
		
		// 사용자검색 모달 열기
		openModalPopup("searchUserModal");
		
		$("#searchUserModal").find(".confirm").off("click").on("click", function() {
			if (!searchUserModal.setReturnItem()) return;
			
			$('#supervisorUserProgramMng').find('#s_userId').val(searchUserModal.returnItem.userId);
			$('#supervisorUserProgramMng').find('#s_userNm').val(searchUserModal.returnItem.userNm);
			
			closeModalPopup("searchUserModal");
		});
	},
};
</script>
