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

<div class="page-content" id="supervisorAuthUserMng" style="padding: 0.25rem 3px 3px 3px">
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
					<input type="text" class="form-control form-control-sm" placeholder="권한명 입력..." name="s_roleNm" id="s_roleNm" title="권한명 입력" onChange="supervisorAuthUserMng.initGridAll();" />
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
				<div class="col-sm-3">
					<div class="row align-items-center mb-2" style="height: 32px;">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">권한 목록</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="supervisorAuthUserMng-myContainer01">
							<div id="supervisorAuthUserMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-9">
					<div class="row align-items-center mb-2" style="height: 32px;">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">권한별 사용자 리스트</div>
						</div>
						<div class="col-sm-5 text-end">
							<!-- <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnGrant">권한부여</button> -->									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd02"><i class="bx bx-book-add"></i>신규</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-eraser"></i>삭제</button>									
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="row">
							<div class="col-sm-12" id="supervisorAuthUserMng-myContainer02">
								<div id="supervisorAuthUserMng-myGrid02" class="slick-container alpine-theme"></div>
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
							<div class="col-sm-12" id="supervisorAuthUserMng-myContainer03">
								<div id="supervisorAuthUserMng-myGrid03" class="slick-container alpine-theme"></div>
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
	supervisorAuthUserMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	supervisorAuthUserMng.userGbList = ${userGbList};		// 사용자구분
	supervisorAuthUserMng.roleLevelList = ${roleLevelList};	// 권한등급

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorAuthUserMng.initGridAll();

	//---------------------------------------------------
	// 헤더 Grouping
	//---------------------------------------------------
	supervisorAuthUserMng.createHeaderRow02();
	supervisorAuthUserMng.grid02.resizeCanvas()

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$('#supervisorAuthUserMng').find("#btnSelect01").on("click", function() {
		supervisorAuthUserMng.selectList01();
	});
	// 신규
	$('#supervisorAuthUserMng').find("#btnAdd02").on("click", function() {
		supervisorAuthUserMng.rowAdd02();
	});
	// 저장
	$('#supervisorAuthUserMng').find("#btnSave02").on("click", function() {
		supervisorAuthUserMng.dataSave02();
	});
	// 삭제
	$('#supervisorAuthUserMng').find("#btnDelete02").on("click", function() {
		supervisorAuthUserMng.rowDelete02();
	});
	// 권한부여
	$('#supervisorAuthUserMng').find("#btnGrant").on("click", function() {
		//supervisorAuthUserMng.grant();
	});
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var supervisorAuthUserMng = {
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
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	options03 : {
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 체크박스 행 선택기 할당 변수
	checkboxSelector02 : null,
	// 그리드 SelectBox 목록 저장할 변수
	userGbList : [],
	roleLevelList : [],

	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow02 : function() {
		var header = supervisorAuthUserMng.grid02.getHeader();
	    var headerColumnWidthDiff = supervisorAuthUserMng.grid02.getHeaderColumnWidthDiff();
	    const columns = supervisorAuthUserMng.grid02.getColumns();

		var preHeaderPanelElm = supervisorAuthUserMng.grid02.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${supervisorAuthUserMng.grid02.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#supervisorAuthUserMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#supervisorAuthUserMng").find("#" + m.id + "_colspan")[0]);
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
		        
        		// 헤더 Merge 처리 시작
		        if (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup) {
		        	// 병합 대상 첫번째 컬럼 정보
		        	var info = {"id": m.id, "left": $("#"+ supervisorAuthUserMng.grid02.getHeaderColumn(m.id).id).position().left};
		        	mergeStartInfo.push(info);
		        }
		        
		        if (m.headerColspan && (i == (columns.length-1) || m.columnGroup != columns[i+1].columnGroup)) {
		        	var mergeCol = headerElm.cloneNode(true);
		        	mergeCol.id = m.id + "_colspan";
		        	//mergeCol.classList.remove("slick-group-header-span");
		        	mergeCol.style.position = "absolute";
		        	//mergeCol.style.backgroundColor = "var(--alpine-header-bg-color,#f8f8f8)";
		        	mergeCol.style.left = mergeStartInfo.pop().left + "px";
		        	header.appendChild(mergeCol);
		        }
		        
		        if (m.headerColspan) {
		        	// 헤더 Merge 대상 컬럼인 경우  height, top 조정
		        	$("#"+ supervisorAuthUserMng.grid02.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ supervisorAuthUserMng.grid02.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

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
		supervisorAuthUserMng.initGrid01();
		supervisorAuthUserMng.initGrid02();
		supervisorAuthUserMng.initGrid03();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorAuthUserMng.dataView01) supervisorAuthUserMng.dataView01.destroy();
		if (supervisorAuthUserMng.grid01) supervisorAuthUserMng.grid01.destroy();

		supervisorAuthUserMng.columns01 = [
		  	{id: "no"		,name: "No."	,field: "no"	,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "roleNm"	,name: "권한명"	,field: "roleNm",minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorAuthUserMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorAuthUserMng.grid01 = new Slick.Grid("#supervisorAuthUserMng-myGrid01", supervisorAuthUserMng.dataView01, supervisorAuthUserMng.columns01, supervisorAuthUserMng.options01);
		supervisorAuthUserMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorAuthUserMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorAuthUserMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorAuthUserMng.grid01.registerPlugin(supervisorAuthUserMng.resizer01);
	  	
		// 총 건수 초기화
	    $('#supervisorAuthUserMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorAuthUserMng.createHeaderRow01) supervisorAuthUserMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorAuthUserMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorAuthUserMng.grid01.updateRowCount();
			supervisorAuthUserMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorAuthUserMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		supervisorAuthUserMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorAuthUserMng.grid01.invalidateRows(args.rows);
			supervisorAuthUserMng.grid01.render();
		});
		
		supervisorAuthUserMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorAuthUserMng.dataView01.sort(comparer, args.sortAsc);
		});

		supervisorAuthUserMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorAuthUserMng.dataView01.items[args.row].stat = "U";
		});

		supervisorAuthUserMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = supervisorAuthUserMng.dataView01.getItem(args.rows[0]);
			
			// 권한별 사용자, 권한별 프로그램 조회
			setTimeout(function() {
				supervisorAuthUserMng.selectList02(item);
				supervisorAuthUserMng.selectList03(item);
			}, 100);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (supervisorAuthUserMng.dataView02) supervisorAuthUserMng.dataView02.destroy();
		if (supervisorAuthUserMng.grid02) supervisorAuthUserMng.grid02.destroy();

		// checkboxSelector 생성
		supervisorAuthUserMng.checkboxSelector02 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		supervisorAuthUserMng.columns02 = [
			supervisorAuthUserMng.checkboxSelector02.getColumnDefinition(),
		  	{id: "userGb"	,name: "사용자구분"	,field: "userGb"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: supervisorAuthUserMng.userGbList	,focusable: false},
		  	{id: "userId"	,name: ""			,field: "userId"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false																					,columnGroup: "사용자ID"	,columnGroupText: "사용자ID"	,headerColspan: true},
		  	{id: "btnSearch",name: ""			,field: "btnSearch"	,maxWidth: 	50	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "사용자ID"	,columnGroupText: "사용자ID"	,headerColspan: true},
		  	{id: "userNm"	,name: "사용자명"		,field: "userNm"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "buseoNm"	,name: "소속"			,field: "buseoNm"	,minWidth: 150	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyegeupNm",name: "계급"			,field: "gyegeupNm"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "roleLevel",name: "권한등급"		,field: "roleLevel"	,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: supervisorAuthUserMng.roleLevelList},
		  	{id: "sayu"		,name: "권한부여사유"	,field: "sayu"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "inputDt"	,name: "권한부여일자"	,field: "inputDt"	,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorAuthUserMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorAuthUserMng.grid02 = new Slick.Grid("#supervisorAuthUserMng-myGrid02", supervisorAuthUserMng.dataView02, supervisorAuthUserMng.columns02, supervisorAuthUserMng.options02);
		supervisorAuthUserMng.grid02.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		supervisorAuthUserMng.grid02.registerPlugin(supervisorAuthUserMng.checkboxSelector02);

		supervisorAuthUserMng.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#supervisorAuthUserMng-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		supervisorAuthUserMng.grid02.registerPlugin(supervisorAuthUserMng.resizer02);
		
		// 총 건수 초기화
	    $('#supervisorAuthUserMng').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorAuthUserMng.createHeaderRow02) supervisorAuthUserMng.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorAuthUserMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorAuthUserMng.grid02.updateRowCount();
			supervisorAuthUserMng.grid02.render();
			
			// 총 건수 표시
			$('#supervisorAuthUserMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		supervisorAuthUserMng.dataView02.onRowsChanged.subscribe(function (e, args) {
			supervisorAuthUserMng.grid02.invalidateRows(args.rows);
			supervisorAuthUserMng.grid02.render();
		});
		
		supervisorAuthUserMng.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorAuthUserMng.dataView02.sort(comparer, args.sortAsc);
		});

		supervisorAuthUserMng.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorAuthUserMng.dataView02.items[args.row].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		supervisorAuthUserMng.grid02.onRendered.subscribe(function (e, args) {
			supervisorAuthUserMng.createHeaderRow02();
		});
		
		// 클릭 이벤트 처리
		supervisorAuthUserMng.grid02.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supervisorAuthUserMng.grid02.getEditController().commitCurrentEdit();

			var item = supervisorAuthUserMng.dataView02.getItem(args.row);
			
			// 신규(C) 아니면 return
			if (item.stat != "C") return;
	    	    	
	    	// 사용자검색 버튼
	    	if (args.cell == 3) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		supervisorAuthUserMng.searchUser02(item, "all");
			  	}
	    	}
		});
	},
	
	//---------------------------------------------------
	// grid03, dataView03 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (supervisorAuthUserMng.dataView03) supervisorAuthUserMng.dataView03.destroy();
		if (supervisorAuthUserMng.grid03) supervisorAuthUserMng.grid03.destroy();

		supervisorAuthUserMng.columns03 = [
		  	{id: "menuCd"	,name: "메뉴코드"	,field: "menuCd"	,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "menuNm"	,name: "화면명"	,field: "menuNm"	,minWidth: 400	,cssClass: ""			,resizable: true	,sortable: false									,formatter: supervisorAuthUserMng.TaskNameFormatter03},
		  	{id: "searchYn"	,name: "조회"		,field: "searchYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "insertYn"	,name: "입력"		,field: "insertYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "updateYn"	,name: "수정"		,field: "updateYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "deleteYn"	,name: "삭제"		,field: "deleteYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "printYn"	,name: "출력"		,field: "printYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "excelYn"	,name: "엑셀"		,field: "excelYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorAuthUserMng.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorAuthUserMng.grid03 = new Slick.Grid("#supervisorAuthUserMng-myGrid03", supervisorAuthUserMng.dataView03, supervisorAuthUserMng.columns03, supervisorAuthUserMng.options03);
		supervisorAuthUserMng.grid03.setSelectionModel(new Slick.RowSelectionModel());

		supervisorAuthUserMng.resizer03 = new Slick.Plugins.Resizer({
	    	container: '#supervisorAuthUserMng-myContainer03', // DOM element selector, can be an ID or a class name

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
		supervisorAuthUserMng.grid03.registerPlugin(supervisorAuthUserMng.resizer03);
	  	
		// 총 건수 초기화
	    $('#supervisorAuthUserMng').find('#rowCnt03').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorAuthUserMng.createHeaderRow03) supervisorAuthUserMng.createHeaderRow03();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorAuthUserMng.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorAuthUserMng.grid03.updateRowCount();
			supervisorAuthUserMng.grid03.render();
			
			// 총 건수 표시
			$('#supervisorAuthUserMng').find('#rowCnt03').text("총 " + args.itemCount + " 건");
		});
		
		supervisorAuthUserMng.dataView03.onRowsChanged.subscribe(function (e, args) {
			supervisorAuthUserMng.grid03.invalidateRows(args.rows);
			supervisorAuthUserMng.grid03.render();
		});
		
		supervisorAuthUserMng.grid03.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorAuthUserMng.dataView03.sort(comparer, args.sortAsc);
		});

		supervisorAuthUserMng.grid03.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorAuthUserMng.dataView03.items[args.row].stat = "U";
		});
	},

	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/authUserMng/selectAuthList.do",
				data : {
					s_roleNm	: $('#supervisorAuthUserMng').find("#s_roleNm").val(),
				},
				success : supervisorAuthUserMng.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorAuthUserMng.initGrid01();
		
		supervisorAuthUserMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorAuthUserMng.data01.length; i++){
			supervisorAuthUserMng.data01[i].stat 	= "R";
			supervisorAuthUserMng.data01[i].id 		= "id_" + i;
			supervisorAuthUserMng.data01[i].no 		= i + 1;
			supervisorAuthUserMng.data01[i].sort 	= (supervisorAuthUserMng.data01[i].sort) ? supervisorAuthUserMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorAuthUserMng.dataView01.beginUpdate();
		supervisorAuthUserMng.dataView01.setItems(supervisorAuthUserMng.data01);
		supervisorAuthUserMng.dataView01.endUpdate();
		
		supervisorAuthUserMng.grid01.setFocus();
		supervisorAuthUserMng.grid01.invalidate();
		
		// 첫번째 Row 선택
		supervisorAuthUserMng.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/authUserMng/selectAuthUserList.do",
				data : item,
				success : supervisorAuthUserMng.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorAuthUserMng.initGrid02();
		
		supervisorAuthUserMng.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorAuthUserMng.data02.length; i++){
			supervisorAuthUserMng.data02[i].stat = "R";
			supervisorAuthUserMng.data02[i].id = "id_" + i;
			supervisorAuthUserMng.data02[i].no = i + 1;
			supervisorAuthUserMng.data02[i].sort = (supervisorAuthUserMng.data02[i].sort) ? supervisorAuthUserMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			supervisorAuthUserMng.data02[i].btnSearch = "검색";	// 버튼의 텍스트로 사용할 문구 설정
		}
		supervisorAuthUserMng.dataView02.beginUpdate();
		supervisorAuthUserMng.dataView02.setItems(supervisorAuthUserMng.data02);
		supervisorAuthUserMng.dataView02.endUpdate();
		
		supervisorAuthUserMng.grid02.setFocus();
		supervisorAuthUserMng.grid02.invalidate();
	},

	selectList03 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/authUserMng/selectAuthProgramList.do",
				data : item,
				showsLoadingImage : false,
				success : supervisorAuthUserMng.selectListCallback03
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback03 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorAuthUserMng.initGrid03();
		
		supervisorAuthUserMng.data03 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorAuthUserMng.data03.length; i++){
			supervisorAuthUserMng.data03[i].stat 	= "R";
			supervisorAuthUserMng.data03[i].id 		= "id_" + i;
			supervisorAuthUserMng.data03[i].no 		= i + 1;
			supervisorAuthUserMng.data03[i].sort 	= (supervisorAuthUserMng.data03[i].sort) ? supervisorAuthUserMng.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorAuthUserMng.dataView03.beginUpdate();
		supervisorAuthUserMng.dataView03.setItems(supervisorAuthUserMng.data03);
		supervisorAuthUserMng.dataView03.endUpdate();
		
		supervisorAuthUserMng.grid03.setFocus();
		supervisorAuthUserMng.grid03.invalidate();
	},

	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd02 : function() {
		// 변경사항 반영
		supervisorAuthUserMng.grid02.getEditController().commitCurrentEdit();

		if (supervisorAuthUserMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "역할을 선택한 후 처리하십시오.");
			return;
		}
			
		var item = {
				stat		: "C",
				id			: "id_" + (new Date()).getTime(),
				sayongYn	: "Y",
				roleCd		: supervisorAuthUserMng.grid01.data.items[supervisorAuthUserMng.grid01.activeRow].roleCd,
				btnSearch	: "검색",	// 버튼의 텍스트로 사용할 문구 설정
				};
		supervisorAuthUserMng.dataView02.beginUpdate();
		supervisorAuthUserMng.dataView02.addItem(item);
		supervisorAuthUserMng.dataView02.endUpdate();

		supervisorAuthUserMng.grid02.setFocus();
		supervisorAuthUserMng.grid02.invalidate();
		
		// 마지막 Row로 이동
		supervisorAuthUserMng.grid02.scrollRowIntoView(supervisorAuthUserMng.dataView02.items.length - 1);
		supervisorAuthUserMng.grid02.setActiveCell(supervisorAuthUserMng.dataView02.items.length - 1, 2);
		
		// 사용자검색 오픈
  		supervisorAuthUserMng.searchUser02(item);
	},

	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete02 : function() {
		// 변경사항 반영
		supervisorAuthUserMng.grid02.getEditController().commitCurrentEdit();

		var data = [];
		var items = supervisorAuthUserMng.grid02.data.rows;
		
		var selctedIdx = supervisorAuthUserMng.grid02.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			items[selctedIdx[i]].stat = "D";
			data.push(items[selctedIdx[i]]);
		}
		
		if (data.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("삭제확인", "선택한 사용자를 삭제하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
					url : contextRoot + "/supervisor/system/auth/authUserMng/saveAuthUser.do",
					data : {"dataList": JSON.stringify(data)},
					success : supervisorAuthUserMng.deleteCallback02
				};
			ajaxRequest(ajaxOption);
		});
	},
	deleteCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorAuthUserMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : function() {
		// 변경사항 반영
		supervisorAuthUserMng.grid02.getEditController().commitCurrentEdit();

		var data = [];
		if (!supervisorAuthUserMng.checkValid02(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/authUserMng/saveAuthUser.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorAuthUserMng.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorAuthUserMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid02 : function(data) {
		var items = supervisorAuthUserMng.grid02.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorAuthUserMng.grid02.scrollRowIntoView(items.length - 1);
			supervisorAuthUserMng.grid02.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 사용자
				if (items[i].userId == null || items[i].userId.trim() === "") {
					warningModal.show("확인", "사용자를 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorAuthUserMng.grid02.scrollRowIntoView(i);
						supervisorAuthUserMng.grid02.setActiveCell(i, 3);
					});
					return false;
				}
				// 입력한 사용자가 리스트에 존재하는지 확인
				var count = items.reduce((acc, curr) => {
					if (curr["userId"] == items[i].userId) {
						return (acc + 1);
					}
					return acc;
				}, 0);
				if (count > 1) {
					warningModal.show("확인", "사용자ID가 중복되었습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorAuthUserMng.grid02.scrollRowIntoView(i);
						supervisorAuthUserMng.grid02.setActiveCell(i, 3);
					});
					return false;
				}				
				// 권한등급
				if (items[i].roleLevel == null || items[i].roleLevel.trim() === "") {
					warningModal.show("확인", "권한등급을 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorAuthUserMng.grid02.scrollRowIntoView(i);
						supervisorAuthUserMng.grid02.setActiveCell(i, 7);
					});
					return false;
				}
				// 권한부여사유
				if (items[i].sayu == null || items[i].sayu.trim() === "") {
					warningModal.show("확인", "권한부여사유를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorAuthUserMng.grid02.scrollRowIntoView(i);
						supervisorAuthUserMng.grid02.setActiveCell(i, 8);
					});
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},

	
	//---------------------------------------------------
	// 사용자검색
	//---------------------------------------------------
	searchUser02 : function(item, all) {
		// 사용자검색 모달 열기
		openModalPopup("searchUserModal");
		
		$("#searchUserModal").find(".confirm").off("click").on("click", function() {
			if (!searchUserModal.setReturnItem()) return;
			
			item.userGb 	= searchUserModal.returnItem.userGb;
			item.userId 	= searchUserModal.returnItem.userId;
			item.userNm 	= searchUserModal.returnItem.userNm;
			item.buseoCd 	= searchUserModal.returnItem.buseoCd;
			item.buseoNm 	= searchUserModal.returnItem.buseoNm;
			item.gyegeupCd 	= searchUserModal.returnItem.gyegeupCd;
			item.gyegeupNm 	= searchUserModal.returnItem.gyegeupNm;
			if (item.stat == "R") item.stat = "U";
			supervisorAuthUserMng.dataView02.updateItem(item.id, item);
			
			closeModalPopup("searchUserModal");
		});
	},

};
</script>