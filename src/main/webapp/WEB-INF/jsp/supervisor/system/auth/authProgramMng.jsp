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

<div class="page-content" id="supervisorAuthProgramMng" style="padding: 10px 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_roleCd" id="s_roleCd" title="권한명 선택" onChange="supervisorAuthProgramMng.initGridAll();"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_sysGb" id="s_sysGb" title="업무구분 선택" onChange="supervisorAuthProgramMng.initGridAll();"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_eopmuGb" id="s_eopmuGb" title="상세업무 선택" onChange="supervisorAuthProgramMng.initGridAll();">
						<option value="">-선택-</option>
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
				<div class="col-sm-6">
					<div class="row align-items-center mb-2" style="height: 32px;">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">권한 부여된 프로그램 목록</div>
						</div>
						<!--  
						<div class="col-sm-4 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
						</div>
						-->
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="supervisorAuthProgramMng-myContainer01">
							<div id="supervisorAuthProgramMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-6">
					<div class="row align-items-center">
						<div class="col-sm-1 text-center">
							<button type="button" class="btn btn-sm btn-outline-primary mb-4" id="btnSave"><i class="lni lni-angle-double-left"></i></button>
							<button type="button" class="btn btn-sm btn-outline-primary" id="btnDelete"><i class="lni lni-angle-double-right"></i></button>
						</div>
						<div class="col-sm-11">
							<div class="row align-items-center mb-2" style="height: 32px;">
								<div class="col-sm-6 d-flex">
									<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
									<div class="ms-1">권한 미부여된 프로그램 목록</div>
								</div>
								<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
							</div>
							<div class="row align-items-center">
								<div class="row">
									<div class="col-sm" id="supervisorAuthProgramMng-myContainer02">
										<div id="supervisorAuthProgramMng-myGrid02" class="slick-container alpine-theme"></div>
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
	supervisorAuthProgramMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 select 설정
	//---------------------------------------------------
	// 권한명
    $('#supervisorAuthProgramMng').find('#s_roleCd').setCommonCodeList({
    	 url		 : contextRoot + "/supervisor/system/auth/authMng/selectAuthList.do"
        ,valueField  : 'roleCd'
        ,labelField  : 'roleNm'
      	,optionLabel : '-선택-'
	});
	// 업무구분
    $('#supervisorAuthProgramMng').find('#s_sysGb').setCommonCodeList({
    	 codeLvl	 : '4'
	    ,daeCd       : 'CS210'
	 	,sayongYn	 : 'Y'
      	,optionLabel : '-선택-'
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorAuthProgramMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 업무구분 변경
	$('#supervisorAuthProgramMng').find("#s_sysGb").on("change", function(e) {
		// 상세업무 select 설정
		supervisorAuthProgramMng.setEopmuGb();
	});

	// 조회
	$('#supervisorAuthProgramMng').find("#btnSelect01").on("click", function() {
		supervisorAuthProgramMng.selectList01();
	});
	// 저장 (권한 부여)
	$('#supervisorAuthProgramMng').find("#btnSave").on("click", function() {
		supervisorAuthProgramMng.dataSave02();
	});
	// 삭제 (권한 삭제)
	$('#supervisorAuthProgramMng').find("#btnDelete").on("click", function() {
		supervisorAuthProgramMng.rowDelete01();
	});
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorAuthProgramMng = {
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
		supervisorAuthProgramMng.initGrid01();
		supervisorAuthProgramMng.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorAuthProgramMng.dataView01) supervisorAuthProgramMng.dataView01.destroy();
		if (supervisorAuthProgramMng.grid01) supervisorAuthProgramMng.grid01.destroy();

		supervisorAuthProgramMng.columns01 = [
		  	{id: "chk"		,name: "선택"	,	field: "chk"		,maxWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: supervisorAuthProgramMng.TaskNameFormatter01},
		  	{id: "menuCd"	,name: "메뉴코드"	,field: "menuCd"	,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: supervisorAuthProgramMng.TaskNameFormatter01},
		  	{id: "menuNm"	,name: "화면명"	,field: "menuNm"	,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false	,formatter: supervisorAuthProgramMng.TaskNameFormatter01},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorAuthProgramMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorAuthProgramMng.grid01 = new Slick.Grid("#supervisorAuthProgramMng-myGrid01", supervisorAuthProgramMng.dataView01, supervisorAuthProgramMng.columns01, supervisorAuthProgramMng.options01);
		supervisorAuthProgramMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorAuthProgramMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorAuthProgramMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorAuthProgramMng.grid01.registerPlugin(supervisorAuthProgramMng.resizer01);
	  	
		// 총 건수 초기화
	    $('#supervisorAuthProgramMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorAuthProgramMng.createHeaderRow01) supervisorAuthProgramMng.createHeaderRow01();	    

	    //---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorAuthProgramMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorAuthProgramMng.grid01.updateRowCount();
			supervisorAuthProgramMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorAuthProgramMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		supervisorAuthProgramMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorAuthProgramMng.grid01.invalidateRows(args.rows);
			supervisorAuthProgramMng.grid01.render();
		});
		
		supervisorAuthProgramMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorAuthProgramMng.dataView01.sort(comparer, args.sortAsc);
		});

		supervisorAuthProgramMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorAuthProgramMng.dataView01.items[args.row].stat = "U";
		});

		// 메뉴레벨 0, 1인 경우 체크박스 수정불가 처리
		supervisorAuthProgramMng.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = supervisorAuthProgramMng.dataView01.getItem(args.row);

	    	if (item.menuLevel < 2) {
	    		if (args.column.field == "chk") return false;	// 선택 체크박스
	    	}
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (supervisorAuthProgramMng.dataView02) supervisorAuthProgramMng.dataView02.destroy();
		if (supervisorAuthProgramMng.grid02) supervisorAuthProgramMng.grid02.destroy();

		supervisorAuthProgramMng.columns02 = [
		  	{id: "chk"		,name: "선택"		,field: "chk"		,maxWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: supervisorAuthProgramMng.TaskNameFormatter01},
		  	{id: "menuCd"	,name: "메뉴코드"	,field: "menuCd"	,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: supervisorAuthProgramMng.TaskNameFormatter01},
		  	{id: "menuNm"	,name: "화면명"	,field: "menuNm"	,minWidth: 350	,cssClass: ""			,resizable: true	,sortable: false	,formatter: supervisorAuthProgramMng.TaskNameFormatter01},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorAuthProgramMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorAuthProgramMng.grid02 = new Slick.Grid("#supervisorAuthProgramMng-myGrid02", supervisorAuthProgramMng.dataView02, supervisorAuthProgramMng.columns02, supervisorAuthProgramMng.options02);
		supervisorAuthProgramMng.grid02.setSelectionModel(new Slick.RowSelectionModel());

		supervisorAuthProgramMng.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#supervisorAuthProgramMng-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		supervisorAuthProgramMng.grid02.registerPlugin(supervisorAuthProgramMng.resizer02);
		
		// 총 건수 초기화
	    $('#supervisorAuthProgramMng').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorAuthProgramMng.createHeaderRow02) supervisorAuthProgramMng.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorAuthProgramMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorAuthProgramMng.grid02.updateRowCount();
			supervisorAuthProgramMng.grid02.render();
			
			// 총 건수 표시
			$('#supervisorAuthProgramMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		supervisorAuthProgramMng.dataView02.onRowsChanged.subscribe(function (e, args) {
			supervisorAuthProgramMng.grid02.invalidateRows(args.rows);
			supervisorAuthProgramMng.grid02.render();
		});
		
		supervisorAuthProgramMng.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorAuthProgramMng.dataView02.sort(comparer, args.sortAsc);
		});

		supervisorAuthProgramMng.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorAuthProgramMng.dataView02.items[args.row].stat = "U";
		});

		// 메뉴레벨 0, 1인 경우 체크박스 수정불가 처리
		supervisorAuthProgramMng.grid02.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = supervisorAuthProgramMng.dataView02.getItem(args.row);

	    	if (item.menuLevel < 2) {
	    		if (args.column.field == "chk") return false;	// 선택 체크박스
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		// 검색조건 : 권한명
		if ($('#supervisorAuthProgramMng').find("#s_roleCd").val() == null || $('#supervisorAuthProgramMng').find("#s_roleCd").val() === "") {
			warningModal.show("확인", "권한명을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#supervisorAuthProgramMng').find("#s_roleCd").focus();
			});
			return;
		}
		// 검색조건 : 업무구분
		if ($('#supervisorAuthProgramMng').find("#s_sysGb").val() == null || $('#supervisorAuthProgramMng').find("#s_sysGb").val() === "") {
			warningModal.show("확인", "업무구분을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#supervisorAuthProgramMng').find("#s_sysGb").focus();
			});
			return;
		}
		// 검색조건 : 상세업무
		if ($('#supervisorAuthProgramMng').find("#s_eopmuGb").val() == null || $('#supervisorAuthProgramMng').find("#s_eopmuGb").val() === "") {
			warningModal.show("확인", "상세업무를 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#supervisorAuthProgramMng').find("#s_eopmuGb").focus();
			});
			return;
		}
		
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/authProgramMng/selectAuthProgramList.do",
				data : {
					s_roleCd	: $('#supervisorAuthProgramMng').find("#s_roleCd").val(),
					s_sysGb		: $('#supervisorAuthProgramMng').find("#s_sysGb").val(),
					s_eopmuGb	: $('#supervisorAuthProgramMng').find("#s_eopmuGb").val()
				},
				success : supervisorAuthProgramMng.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorAuthProgramMng.initGrid01();
		
		supervisorAuthProgramMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorAuthProgramMng.data01.length; i++){
			supervisorAuthProgramMng.data01[i].stat = "R";
			supervisorAuthProgramMng.data01[i].id 	= "id_" + i;
			supervisorAuthProgramMng.data01[i].no 	= i + 1;
			supervisorAuthProgramMng.data01[i].sort = (supervisorAuthProgramMng.data01[i].sort) ? supervisorAuthProgramMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			supervisorAuthProgramMng.data01[i].chk 	= "N";
		}
		supervisorAuthProgramMng.dataView01.beginUpdate();
		supervisorAuthProgramMng.dataView01.setItems(supervisorAuthProgramMng.data01);
		supervisorAuthProgramMng.dataView01.endUpdate();
		
		supervisorAuthProgramMng.grid01.setFocus();
		supervisorAuthProgramMng.grid01.invalidate();
		
		// 권한 미부여된 프로그램 리스트 조회
		supervisorAuthProgramMng.selectList02();
	},
	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/authProgramMng/selectUnauthProgramList.do",
				data : {
					s_roleCd	: $('#supervisorAuthProgramMng').find("#s_roleCd").val(),
					s_sysGb		: $('#supervisorAuthProgramMng').find("#s_sysGb").val(),
					s_eopmuGb	: $('#supervisorAuthProgramMng').find("#s_eopmuGb").val()
				},
				success : supervisorAuthProgramMng.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorAuthProgramMng.initGrid02();
		
		supervisorAuthProgramMng.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorAuthProgramMng.data02.length; i++){
			supervisorAuthProgramMng.data02[i].stat = "R";
			supervisorAuthProgramMng.data02[i].id 	= "id_" + i;
			supervisorAuthProgramMng.data02[i].no 	= i + 1;
			supervisorAuthProgramMng.data02[i].sort = (supervisorAuthProgramMng.data02[i].sort) ? supervisorAuthProgramMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			supervisorAuthProgramMng.data02[i].chk 	= "N";
		}
		supervisorAuthProgramMng.dataView02.beginUpdate();
		supervisorAuthProgramMng.dataView02.setItems(supervisorAuthProgramMng.data02);
		supervisorAuthProgramMng.dataView02.endUpdate();
		
		supervisorAuthProgramMng.grid02.setFocus();
		supervisorAuthProgramMng.grid02.invalidate();
	},
	
	//---------------------------------------------------
	// Row 삭제 (권한 삭제)
	//---------------------------------------------------
	rowDelete01 : function() {
		// 변경사항 반영
		supervisorAuthProgramMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		var items = supervisorAuthProgramMng.grid01.data.items;
		
		for (var i = 0; i < items.length; i++) {
			// 선택 체크박스 확인
			if (items[i].chk == "Y") {
				items[i].stat = "D";
				items[i].s_roleCd = $('#supervisorAuthProgramMng').find("#s_roleCd").val();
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
					url : contextRoot + "/supervisor/system/auth/authProgramMng/saveAuthProgram.do",
					data : {"dataList": JSON.stringify(data)},
					success : supervisorAuthProgramMng.deleteCallback01
				};
			ajaxRequest(ajaxOption);
		});
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorAuthProgramMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
		
	//---------------------------------------------------
	// Data 저장 (권한 부여)
	//---------------------------------------------------
	dataSave02 : function() {
		// 변경사항 반영
		supervisorAuthProgramMng.grid02.getEditController().commitCurrentEdit();

		var data = [];
		var items = supervisorAuthProgramMng.grid02.data.items;
		
		for (var i = 0; i < items.length; i++) {
			// 선택 체크박스 확인
			if (items[i].chk == "Y") {
				items[i].stat = "C";
				items[i].s_roleCd = $('#supervisorAuthProgramMng').find("#s_roleCd").val();
				data.push(items[i]);
			}
		}
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "선택한 프로그램 권한을 부여하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/authProgramMng/saveAuthProgram.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorAuthProgramMng.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorAuthProgramMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 검색조건: 상세업무 select 설정
	//---------------------------------------------------
	setEopmuGb : function() {
	    $('#supervisorAuthProgramMng').find('#s_eopmuGb').setCommonCodeList({
	         url  	     : contextRoot + '/supervisor/system/menu/programMng/selectEopmuGbList.do'
	        ,valueField  : 'eopmuCd'
	        ,labelField  : 'eopmuNm'
          	,optionLabel : '-선택-'
	        ,s_sysGb     : $('#supervisorAuthProgramMng').find("#s_sysGb").val()
			,callbackFunc: supervisorAuthProgramMng.setEopmuGbCallback
		});
	},
	setEopmuGbCallback : function() {
	},
};
</script>
