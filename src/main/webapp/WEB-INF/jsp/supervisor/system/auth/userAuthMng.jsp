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

<div class="page-content" id="supervisorUserAuthMng" style="padding: 10px 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_userGb" id="s_userGb" title="사용자구분 선택" onChange="supervisorUserAuthMng.initGridAll();"></select>
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="사용자명 입력..." name="s_userNm" id="s_userNm" title="사용자명 입력" onChange="supervisorUserAuthMng.initGridAll();" />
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
				<div class="col-sm-4">
					<div class="row align-items-center mb-2" style="height: 32px;">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">사용자 목록</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="supervisorUserAuthMng-myContainer01">
							<div id="supervisorUserAuthMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-8">
					<div class="row align-items-center mb-2" style="height: 32px;">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">사용자별 권한 목록</div>
						</div>
						<div class="col-sm-5 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd02"><i class="bx bx-book-add"></i>신규</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-eraser"></i>삭제</button>									
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="row">
							<div class="col-sm-12" id="supervisorUserAuthMng-myContainer02">
								<div id="supervisorUserAuthMng-myGrid02" class="slick-container alpine-theme"></div>
							</div>
						</div>
					</div>
					<div class="row align-items-center mb-2" style="height: 32px;">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">권한별 프로그램 목록</div>
						</div>
						<div class="col-sm text-end" id="rowCnt03">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="row">
							<div class="col-sm-12" id="supervisorUserAuthMng-myContainer03">
								<div id="supervisorUserAuthMng-myGrid03" class="slick-container alpine-theme"></div>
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
	supervisorUserAuthMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 select 설정
	//---------------------------------------------------
	// 사용자구분
    $('#supervisorUserAuthMng').find('#s_userGb').setCommonCodeList({
	     daeCd       : 'CS130'
	});

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	supervisorUserAuthMng.roleLevelList = ${roleLevelList};	// 권한등급

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorUserAuthMng.initGridAll();

	//---------------------------------------------------
	// 헤더 Grouping
	//---------------------------------------------------
	supervisorUserAuthMng.createHeaderRow02();
	supervisorUserAuthMng.grid02.resizeCanvas()

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$('#supervisorUserAuthMng').find("#btnSelect01").on("click", function() {
		supervisorUserAuthMng.selectList01();
	});
	// 신규
	$('#supervisorUserAuthMng').find("#btnAdd02").on("click", function() {
		supervisorUserAuthMng.rowAdd02();
	});
	// 저장
	$('#supervisorUserAuthMng').find("#btnSave02").on("click", function() {
		supervisorUserAuthMng.dataSave02();
	});
	// 삭제
	$('#supervisorUserAuthMng').find("#btnDelete02").on("click", function() {
		supervisorUserAuthMng.rowDelete02();
	});
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var supervisorUserAuthMng = {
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
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 true (default: false)
	    //showPreHeaderPanel: true,		// 단일행 헤더 grouping 사용인 경우 false, 2개행 헤더인 경우 true (default: false)
	    //preHeaderPanelHeight: 30,		// 2개행 헤더 사용하는 경우 상단 행 높이
	},
	options03 : {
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
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow02 : function() {
		var header = supervisorUserAuthMng.grid02.getHeader();
	    var headerColumnWidthDiff = supervisorUserAuthMng.grid02.getHeaderColumnWidthDiff();
	    const columns = supervisorUserAuthMng.grid02.getColumns();

		var preHeaderPanelElm = supervisorUserAuthMng.grid02.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${supervisorUserAuthMng.grid02.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#supervisorUserAuthMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#supervisorUserAuthMng").find("#" + m.id + "_colspan")[0]);
	    	}
	    	
    		if (m) {
        		if (lastColumnGroup === m.columnGroup && i>0) {
          			widthTotal += m.width;
          			headerElm.style.width = `\${widthTotal - headerColumnWidthDiff}px`;
        		} else {
            		widthTotal = m.width;
		            headerElm = document.createElement("div");
		            headerElm.className = "slick-group-header-span slick-group-header-cell slick-header-column";
		            headerElm.style.width = `\${m.width - headerColumnWidthDiff}px`;
		            headerElm.dataset.group = m.columnGroup || "";
	
		            const spanElm = document.createElement("span");
		            spanElm.className = "slick-column-name";
		            spanElm.textContent = m.columnGroupText || "";
		            headerElm.appendChild(spanElm);
		            if (spanElm.textContent == "") headerElm.classList.remove("slick-group-header-span");
		            preHeaderPanelElm.appendChild(headerElm);
		        }
		        
        		// 헤더 Merge 처리 시작 (단일행 헤더만 적용됨)
		        if (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup) {
		        	// 병합 대상 첫번째 컬럼 정보
		        	var info = {"id": m.id, "left": $("#"+ supervisorUserAuthMng.grid02.getHeaderColumn(m.id).id).position().left};
		        	mergeStartInfo.push(info);
		        }
		        
		        if (m.headerColspan && (i == (columns.length-1) || m.columnGroup != columns[i+1].columnGroup)) {
		        	var mergeCol = headerElm.cloneNode(true);
		        	mergeCol.id = m.id + "_colspan";
		        	mergeCol.classList.remove("slick-group-header-span");
		        	mergeCol.style.position = "absolute";
		        	mergeCol.style.backgroundColor = "var(--alpine-header-bg-color,#f8f8f8)";
		        	mergeCol.style.left = mergeStartInfo.pop().left + "px";
		        	header.appendChild(mergeCol);
		        }
		        // 헤더 Merge 처리 끝 (단일행 헤더만 적용됨)

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},

	//---------------------------------------------------
	// Formatter 함수
	//---------------------------------------------------
	TaskNameFormatter03 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

	  	var spacer = "";

	  	if (columnDef.field == "menuNm") {
	  		spacer = `<span style='display:inline-block;height:1px;width:\${15 * (dataContext["menuLevel"] > 1 ? 1 : 0)}px'></span>`;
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
		supervisorUserAuthMng.initGrid01();
		supervisorUserAuthMng.initGrid02();
		supervisorUserAuthMng.initGrid03();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorUserAuthMng.dataView01) supervisorUserAuthMng.dataView01.destroy();
		if (supervisorUserAuthMng.grid01) supervisorUserAuthMng.grid01.destroy();

		supervisorUserAuthMng.columns01 = [
		  	{id: "no"		,name: "No."	,field: "no"		,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "userId"	,name: "아이디"	,field: "userId"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "userNm"	,name: "성명"		,field: "userNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "buseoNm"	,name: "부서명"	,field: "buseoNm"	,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorUserAuthMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorUserAuthMng.grid01 = new Slick.Grid("#supervisorUserAuthMng-myGrid01", supervisorUserAuthMng.dataView01, supervisorUserAuthMng.columns01, supervisorUserAuthMng.options01);
		supervisorUserAuthMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorUserAuthMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorUserAuthMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorUserAuthMng.grid01.registerPlugin(supervisorUserAuthMng.resizer01);
	  	
		// 총 건수 초기화
	    $('#supervisorUserAuthMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorUserAuthMng.createHeaderRow01) supervisorUserAuthMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorUserAuthMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorUserAuthMng.grid01.updateRowCount();
			supervisorUserAuthMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorUserAuthMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		supervisorUserAuthMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorUserAuthMng.grid01.invalidateRows(args.rows);
			supervisorUserAuthMng.grid01.render();
		});
		
		supervisorUserAuthMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorUserAuthMng.dataView01.sort(comparer, args.sortAsc);
		});

		supervisorUserAuthMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorUserAuthMng.dataView01.items[args.row].stat = "U";
		});

		supervisorUserAuthMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = supervisorUserAuthMng.dataView01.getItem(args.rows[0]);
			
			// 권한별 사용자, 권한별 프로그램 조회
			setTimeout(function() {
				supervisorUserAuthMng.selectList02(item);
				supervisorUserAuthMng.selectList03(item);
			}, 100);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (supervisorUserAuthMng.dataView02) supervisorUserAuthMng.dataView02.destroy();
		if (supervisorUserAuthMng.grid02) supervisorUserAuthMng.grid02.destroy();

		supervisorUserAuthMng.columns02 = [
		  	{id: "no"		,name: "No."	,field: "no"		,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "roleCd"	,name: ""			,field: "roleCd"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false																					,columnGroup: "권한코드"	,columnGroupText: "권한코드"	,headerColspan: true},
		  	{id: "btnSearch",name: ""			,field: "btnSearch"	,maxWidth: 	50	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "권한코드"	,columnGroupText: "권한코드"	,headerColspan: true},
		  	{id: "roleNm"	,name: "권한명"		,field: "roleNm"	,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "roleLevel",name: "권한등급"		,field: "roleLevel"	,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: supervisorUserAuthMng.roleLevelList},
		  	{id: "sayu"		,name: "권한부여사유"	,field: "sayu"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "inputDt"	,name: "권한부여일자"	,field: "inputDt"	,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorUserAuthMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorUserAuthMng.grid02 = new Slick.Grid("#supervisorUserAuthMng-myGrid02", supervisorUserAuthMng.dataView02, supervisorUserAuthMng.columns02, supervisorUserAuthMng.options02);
		supervisorUserAuthMng.grid02.setSelectionModel(new Slick.RowSelectionModel());

		supervisorUserAuthMng.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#supervisorUserAuthMng-myContainer02', // DOM element selector, can be an ID or a class name
		
		     // optionally define some padding and dimensions
		     rightPadding: 0,    // defaults to 0
		     bottomPadding: 400,  // defaults to 20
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
		supervisorUserAuthMng.grid02.registerPlugin(supervisorUserAuthMng.resizer02);
		
		// 총 건수 초기화
	    $('#supervisorUserAuthMng').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorUserAuthMng.createHeaderRow02) supervisorUserAuthMng.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorUserAuthMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorUserAuthMng.grid02.updateRowCount();
			supervisorUserAuthMng.grid02.render();
			
			// 총 건수 표시
			$('#supervisorUserAuthMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		supervisorUserAuthMng.dataView02.onRowsChanged.subscribe(function (e, args) {
			supervisorUserAuthMng.grid02.invalidateRows(args.rows);
			supervisorUserAuthMng.grid02.render();
		});
		
		supervisorUserAuthMng.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorUserAuthMng.dataView02.sort(comparer, args.sortAsc);
		});

		supervisorUserAuthMng.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorUserAuthMng.dataView02.items[args.row].stat = "U";
		});
		
		supervisorUserAuthMng.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = supervisorUserAuthMng.dataView02.getItem(args.rows[0]);
			
			// 사용자별 프로그램 조회
			setTimeout(function() {
				supervisorUserAuthMng.selectList03(item);
			}, 100);
		});

		// 헤더 grouping 관련 다시 그리기
		supervisorUserAuthMng.grid02.onRendered.subscribe(function (e, args) {
			supervisorUserAuthMng.createHeaderRow02();
		});
		
		// 클릭 이벤트 처리
		supervisorUserAuthMng.grid02.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supervisorUserAuthMng.grid02.getEditController().commitCurrentEdit();

			var item = supervisorUserAuthMng.dataView02.getItem(args.row);
			
			// 신규(C) 아니면 return
			if (item.stat != "C") return;
	    	    	
	    	// 권한검색 버튼
	    	if (args.cell == 2) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		supervisorUserAuthMng.searchRole02(item);
			  	}
	    	}
		});
	},
	
	//---------------------------------------------------
	// grid03, dataView03 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (supervisorUserAuthMng.dataView03) supervisorUserAuthMng.dataView03.destroy();
		if (supervisorUserAuthMng.grid03) supervisorUserAuthMng.grid03.destroy();

		supervisorUserAuthMng.columns03 = [
		  	{id: "menuCd"	,name: "메뉴코드"	,field: "menuCd"	,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "menuNm"	,name: "화면명"	,field: "menuNm"	,minWidth: 400	,cssClass: ""			,resizable: true	,sortable: false									,formatter: supervisorUserAuthMng.TaskNameFormatter03},
		  	{id: "searchYn"	,name: "조회"		,field: "searchYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "insertYn"	,name: "입력"		,field: "insertYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "updateYn"	,name: "수정"		,field: "updateYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "deleteYn"	,name: "삭제"		,field: "deleteYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "printYn"	,name: "출력"		,field: "printYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "excelYn"	,name: "엑셀"		,field: "excelYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorUserAuthMng.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorUserAuthMng.grid03 = new Slick.Grid("#supervisorUserAuthMng-myGrid03", supervisorUserAuthMng.dataView03, supervisorUserAuthMng.columns03, supervisorUserAuthMng.options03);
		supervisorUserAuthMng.grid03.setSelectionModel(new Slick.RowSelectionModel());

		supervisorUserAuthMng.resizer03 = new Slick.Plugins.Resizer({
	    	container: '#supervisorUserAuthMng-myContainer03', // DOM element selector, can be an ID or a class name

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
		supervisorUserAuthMng.grid03.registerPlugin(supervisorUserAuthMng.resizer03);
	  	
		// 총 건수 초기화
	    $('#supervisorUserAuthMng').find('#rowCnt03').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorUserAuthMng.createHeaderRow03) supervisorUserAuthMng.createHeaderRow03();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorUserAuthMng.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorUserAuthMng.grid03.updateRowCount();
			supervisorUserAuthMng.grid03.render();
			
			// 총 건수 표시
			$('#supervisorUserAuthMng').find('#rowCnt03').text("총 " + args.itemCount + " 건");
		});
		
		supervisorUserAuthMng.dataView03.onRowsChanged.subscribe(function (e, args) {
			supervisorUserAuthMng.grid03.invalidateRows(args.rows);
			supervisorUserAuthMng.grid03.render();
		});
		
		supervisorUserAuthMng.grid03.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorUserAuthMng.dataView03.sort(comparer, args.sortAsc);
		});

		supervisorUserAuthMng.grid03.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorUserAuthMng.dataView03.items[args.row].stat = "U";
		});
	},

	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/userAuthMng/selectUserList.do",
				data : {
					s_userGb	: $('#supervisorUserAuthMng').find("#s_userGb").val(),
					s_userNm	: $('#supervisorUserAuthMng').find("#s_userNm").val(),
				},
				success : supervisorUserAuthMng.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorUserAuthMng.initGrid01();
		
		supervisorUserAuthMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorUserAuthMng.data01.length; i++){
			supervisorUserAuthMng.data01[i].stat 	= "R";
			supervisorUserAuthMng.data01[i].id 		= "id_" + i;
			supervisorUserAuthMng.data01[i].no 		= i + 1;
			supervisorUserAuthMng.data01[i].sort 	= (supervisorUserAuthMng.data01[i].sort) ? supervisorUserAuthMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorUserAuthMng.dataView01.beginUpdate();
		supervisorUserAuthMng.dataView01.setItems(supervisorUserAuthMng.data01);
		supervisorUserAuthMng.dataView01.endUpdate();
		
		supervisorUserAuthMng.grid01.setFocus();
		supervisorUserAuthMng.grid01.invalidate();
		
		// 첫번째 Row 선택
		supervisorUserAuthMng.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/userAuthMng/selectUserAuthList.do",
				data : item,
				success : supervisorUserAuthMng.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorUserAuthMng.initGrid02();
		
		supervisorUserAuthMng.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorUserAuthMng.data02.length; i++){
			supervisorUserAuthMng.data02[i].stat 		= "R";
			supervisorUserAuthMng.data02[i].id 			= "id_" + i;
			supervisorUserAuthMng.data02[i].no 			= i + 1;
			supervisorUserAuthMng.data02[i].sort 		= (supervisorUserAuthMng.data02[i].sort) ? supervisorUserAuthMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			supervisorUserAuthMng.data02[i].btnSearch	= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		supervisorUserAuthMng.dataView02.beginUpdate();
		supervisorUserAuthMng.dataView02.setItems(supervisorUserAuthMng.data02);
		supervisorUserAuthMng.dataView02.endUpdate();
		
		supervisorUserAuthMng.grid02.setFocus();
		supervisorUserAuthMng.grid02.invalidate();
		
		// 첫번째 Row 선택
		supervisorUserAuthMng.grid02.setActiveCell(0, 0);
	},

	selectList03 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/userAuthMng/selectUserProgramList.do",
				data : item,
				success : supervisorUserAuthMng.selectListCallback03
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback03 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorUserAuthMng.initGrid03();
		
		supervisorUserAuthMng.data03 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorUserAuthMng.data03.length; i++){
			supervisorUserAuthMng.data03[i].stat 	= "R";
			supervisorUserAuthMng.data03[i].id 		= "id_" + i;
			supervisorUserAuthMng.data03[i].no 		= i + 1;
			supervisorUserAuthMng.data03[i].sort 	= (supervisorUserAuthMng.data03[i].sort) ? supervisorUserAuthMng.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorUserAuthMng.dataView03.beginUpdate();
		supervisorUserAuthMng.dataView03.setItems(supervisorUserAuthMng.data03);
		supervisorUserAuthMng.dataView03.endUpdate();
		
		supervisorUserAuthMng.grid03.setFocus();
		supervisorUserAuthMng.grid03.invalidate();
	},

	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd02 : function() {
		// 변경사항 반영
		supervisorUserAuthMng.grid02.getEditController().commitCurrentEdit();

		if (supervisorUserAuthMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "사용자를 선택한 후 처리하십시오.");
			return;
		}
			
		var item = {
				stat		: "C",
				id			: "id_" + (new Date()).getTime(),
				sayongYn	: "Y",
				userId		: supervisorUserAuthMng.grid01.data.items[supervisorUserAuthMng.grid01.activeRow].userId,
				btnSearch	: "검색",			// 버튼의 텍스트로 사용할 문구 설정
				};
		supervisorUserAuthMng.dataView02.beginUpdate();
		supervisorUserAuthMng.dataView02.addItem(item);
		supervisorUserAuthMng.dataView02.endUpdate();

		supervisorUserAuthMng.grid02.setFocus();
		supervisorUserAuthMng.grid02.invalidate();
		
		// 마지막 Row로 이동
		supervisorUserAuthMng.grid02.scrollRowIntoView(supervisorUserAuthMng.dataView02.items.length - 1);
		supervisorUserAuthMng.grid02.setActiveCell(supervisorUserAuthMng.dataView02.items.length - 1, 2);
		
		// 권한검색 오픈
  		supervisorUserAuthMng.searchRole02(item);
	},

	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete02 : function() {
		if (supervisorUserAuthMng.grid02.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorUserAuthMng.grid02.activeRow === undefined || supervisorUserAuthMng.grid02.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorUserAuthMng.grid02.getEditController().commitCurrentEdit();
			
			var activeRow = supervisorUserAuthMng.grid02.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (supervisorUserAuthMng.grid02.data.items[activeRow].stat == "C") {
				supervisorUserAuthMng.dataView02.deleteItem(supervisorUserAuthMng.grid02.data.items[activeRow].id);
				supervisorUserAuthMng.grid02.invalidate();
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supervisorUserAuthMng.grid02.data.items[activeRow].roleNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/auth/userAuthMng/deleteUserAuth.do",
					data : supervisorUserAuthMng.grid02.data.items[activeRow],
					success : supervisorUserAuthMng.deleteCallback02
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorUserAuthMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : function() {
		// 변경사항 반영
		supervisorUserAuthMng.grid02.getEditController().commitCurrentEdit();

		var data = [];
		if (!supervisorUserAuthMng.checkValid02(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/userAuthMng/saveUserAuth.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorUserAuthMng.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorUserAuthMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid02 : function(data) {
		var items = supervisorUserAuthMng.grid02.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorUserAuthMng.grid02.scrollRowIntoView(items.length - 1);
			supervisorUserAuthMng.grid02.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 권한코드
				if (items[i].roleCd == null || items[i].roleCd.trim() === "") {
					warningModal.show("확인", "권한코드를 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorUserAuthMng.grid02.scrollRowIntoView(i);
						supervisorUserAuthMng.grid02.setActiveCell(i, 2);
					});
					return false;
				}
				// 입력한 권한코드가 리스트에 존재하는지 확인
				var count = items.reduce((acc, curr) => {
					if (curr["roleCd"] == items[i].roleCd) {
						return (acc + 1);
					}
					return acc;
				}, 0);
				if (count > 1) {
					warningModal.show("확인", "권한코드가 중복되었습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorUserAuthMng.grid02.scrollRowIntoView(i);
						supervisorUserAuthMng.grid02.setActiveCell(i, 2);
					});
					return false;
				}				
				// 권한등급
				if (items[i].roleLevel == null || items[i].roleLevel.trim() === "") {
					warningModal.show("확인", "권한등급을 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorUserAuthMng.grid02.scrollRowIntoView(i);
						supervisorUserAuthMng.grid02.setActiveCell(i, 4);
					});
					return false;
				}
				// 권한부여사유
				if (items[i].sayu == null || items[i].sayu.trim() === "") {
					warningModal.show("확인", "권한부여사유를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorUserAuthMng.grid02.scrollRowIntoView(i);
						supervisorUserAuthMng.grid02.setActiveCell(i, 5);
					});
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},

	
	//---------------------------------------------------
	// 권한검색
	//---------------------------------------------------
	searchRole02 : function(item) {
		// 사용자검색 모달 열기
		openModalPopup("searchRoleModal");
		
		$("#searchRoleModal").find(".confirm").off("click").on("click", function() {
			if (!searchRoleModal.setReturnItem()) return;
			
			item.roleCd = searchRoleModal.returnItem.roleCd;
			item.roleNm = searchRoleModal.returnItem.roleNm;
			if (item.stat == "R") item.stat = "U";
			supervisorUserAuthMng.dataView02.updateItem(item.id, item);
			
			closeModalPopup("searchRoleModal");
		});
	},

};
</script>