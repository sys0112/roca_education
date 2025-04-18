<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!-- Multi Row 헤더인 경우 주석처리 -->
<!--
<style>
.slick-group-header {
	border-top: 1px solid #d3d3d3;
	border-bottom: 1px solid #d3d3d3;
}
</style>
-->
<style>
	#supervisorChangeOrganizationMng-myGrid01 div div div  .slick-cell.l0.r0,
	#supervisorChangeOrganizationMng-myGrid02 div div div  .slick-cell.l0.r0 {
		display: flex;
	}
</style>


<%-- 오늘날짜 yyyy-MM-dd --%>
<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<div class="page-content" id="supervisorChangeOrganizationMng" style="padding: 0.25rem 3px 3px 3px">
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
					<input type="text" class="form-control form-control-sm" placeholder="부서명 입력..." name="s_buseoNm" id="s_buseoNm" title="부서명 입력" />
				</div>
				<div class="col-sm">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"  data-bs-toggle="modal"><i class="bx bx-spreadsheet"></i>엑셀</button>									
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-3">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">부서 리스트</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="supervisorChangeOrganizationMng-myContainer01">
							<div id="supervisorChangeOrganizationMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-9">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">부서 상세내역</div>
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="row">
							<div class="col-sm-12" id="supervisorChangeOrganizationMng-myContainer02">
								<div id="supervisorChangeOrganizationMng-myGrid02" class="slick-container alpine-theme"></div>
							</div>
						</div>
					</div>
					<div class="row align-items-center mb-2" id="detailArea">
						<div class="row mb-2">
							<div class="col-sm-6 d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">부서 변경이력</div>
							</div>
							<div class="col-sm text-end" id="rowCnt03">총 0 건</div>
						</div>
						<div class="row">
							<div class="col-sm-12" id="supervisorChangeOrganizationMng-myContainer03">
								<div id="supervisorChangeOrganizationMng-myGrid03" class="slick-container alpine-theme"></div>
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
	supervisorChangeOrganizationMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorChangeOrganizationMng.initGridAll();

	//---------------------------------------------------
	// 헤더 Grouping
	//---------------------------------------------------
	supervisorChangeOrganizationMng.createHeaderRow03();
	supervisorChangeOrganizationMng.grid03.resizeCanvas()

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$('#supervisorChangeOrganizationMng').find("#btnSelect01").on("click", function() {
		supervisorChangeOrganizationMng.selectList01();
	});
	// 엑셀
	$('#supervisorChangeOrganizationMng').find("#btnExcel01").on("click", function() {
		supervisorChangeOrganizationMng.excel01();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supervisorChangeOrganizationMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorChangeOrganizationMng = {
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
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight*2,	// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},

	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow03 : function() {
		var header = supervisorChangeOrganizationMng.grid03.getHeader();
	    var headerColumnWidthDiff = supervisorChangeOrganizationMng.grid03.getHeaderColumnWidthDiff();
	    const columns = supervisorChangeOrganizationMng.grid03.getColumns();

		var preHeaderPanelElm = supervisorChangeOrganizationMng.grid03.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${supervisorChangeOrganizationMng.grid03.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#supervisorChangeOrganizationMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#supervisorChangeOrganizationMng").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ supervisorChangeOrganizationMng.grid03.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ supervisorChangeOrganizationMng.grid03.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ supervisorChangeOrganizationMng.grid03.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},

	//---------------------------------------------------
	// Formatter 함수
	//---------------------------------------------------
	TaskNameFormatter01 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

	  	value = value.replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;");
	  	var spacer = "<span style='display:inline-block;height:1px;width:" + (15 * (dataContext["codeLvl"])) + "px'></span>";
	  	var idx = supervisorChangeOrganizationMng.dataView01.getIdxById(dataContext.id);
	  	if (supervisorChangeOrganizationMng.data01[idx + 1] && supervisorChangeOrganizationMng.data01[idx + 1].codeLvl > supervisorChangeOrganizationMng.data01[idx].codeLvl) {
	    	if (dataContext._collapsed) {
	      		return spacer + " <span class='toggleMenu sgi sgi-plus-box-outline'></span>&nbsp;" + value;
	    	} else {
	      		return spacer + " <span class='toggleMenu sgi sgi-minus-box-outline'></span>&nbsp;" + value;
	    	}
	  	} else {
	    	return spacer + " <span class='toggleMenu'></span>&nbsp;" + value;
	  	}
	},
	TaskNameFormatter02 : function (row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

		value = value.replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;");
	  	var spacer = "<span style='display:inline-block;height:1px;width:" + (15 * (dataContext["codeLvl"])) + "px'></span>";
	  	var idx = supervisorChangeOrganizationMng.dataView02.getIdxById(dataContext.id);
	  	if (supervisorChangeOrganizationMng.data02[idx + 1] && supervisorChangeOrganizationMng.data02[idx + 1].codeLvl > supervisorChangeOrganizationMng.data02[idx].codeLvl) {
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
	myFilter01 : function(item) {
	  	if (typeof item.sangwiBuseo != -1 && item.sangwiBuseo != "") {
	    	var parent = supervisorChangeOrganizationMng.data01[parentIdx(supervisorChangeOrganizationMng.data01, "buseoCd", item.sangwiBuseo)];

	    	while (parent) {
	      		if (parent._collapsed) {
	       			return false;
	      		}

	      		parent = supervisorChangeOrganizationMng.data01[parentIdx(supervisorChangeOrganizationMng.data01, "buseoCd", parent.sangwiBuseo)];
	    	}
	  	}

	  	return true;
	},
	myFilter02 : function(item) {
	  	if (typeof item.sangwiBuseo != -1 && item.sangwiBuseo != "") {
	    	var parent = supervisorChangeOrganizationMng.data02[parentIdx(supervisorChangeOrganizationMng.data02, "buseoCd", item.sangwiBuseo)];

	    	while (parent) {
	      		if (parent._collapsed) {
	       			return false;
	      		}

	      		parent = supervisorChangeOrganizationMng.data02[parentIdx(supervisorChangeOrganizationMng.data02, "buseoCd", parent.sangwiBuseo)];
	    	}
	  	}

	  	return true;
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supervisorChangeOrganizationMng.initGrid01();
		supervisorChangeOrganizationMng.initGrid02();
		supervisorChangeOrganizationMng.initGrid03();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorChangeOrganizationMng.dataView01) supervisorChangeOrganizationMng.dataView01.destroy();
		if (supervisorChangeOrganizationMng.grid01) supervisorChangeOrganizationMng.grid01.destroy();

		supervisorChangeOrganizationMng.columns01 = [
		  	{id: "buseoNm"	,name: "부서명"	,field: "buseoNm"	,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text		,formatter: supervisorChangeOrganizationMng.TaskNameFormatter01	},
		  	{id: "sayongYn"	,name: "사용여부"	,field: "sayongYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox	},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorChangeOrganizationMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorChangeOrganizationMng.grid01 = new Slick.Grid("#supervisorChangeOrganizationMng-myGrid01", supervisorChangeOrganizationMng.dataView01, supervisorChangeOrganizationMng.columns01, supervisorChangeOrganizationMng.options01);
		supervisorChangeOrganizationMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorChangeOrganizationMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorChangeOrganizationMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorChangeOrganizationMng.grid01.registerPlugin(supervisorChangeOrganizationMng.resizer01);
	  	
		// 총 건수 초기화
	    $('#supervisorChangeOrganizationMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorChangeOrganizationMng.createHeaderRow01) supervisorChangeOrganizationMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorChangeOrganizationMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorChangeOrganizationMng.grid01.updateRowCount();
			supervisorChangeOrganizationMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorChangeOrganizationMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		supervisorChangeOrganizationMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorChangeOrganizationMng.grid01.invalidateRows(args.rows);
			supervisorChangeOrganizationMng.grid01.render();
		});
		
		supervisorChangeOrganizationMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorChangeOrganizationMng.dataView01.sort(comparer, args.sortAsc);
		});

		supervisorChangeOrganizationMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorChangeOrganizationMng.dataView01.items[args.row].stat = "U";
		});
		
		supervisorChangeOrganizationMng.grid01.onClick.subscribe(function (e, args) {
	    	var item = supervisorChangeOrganizationMng.dataView01.getItem(args.row);
		  	if (e.getNativeEvent().target.classList.contains("toggleMenu")) {
		    	if (item) {
		      		if (!item._collapsed) {
		        		item._collapsed = true;
		      		} else {
		        		item._collapsed = false;
		      		}

		      		supervisorChangeOrganizationMng.dataView01.updateItem(item.id, item);
		    	}
		    	e.stopImmediatePropagation();
		  	}
		});

		supervisorChangeOrganizationMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = supervisorChangeOrganizationMng.dataView01.getItem(args.rows[0]);
	    	
	    	// 부서 하위리스트 조회
	    	supervisorChangeOrganizationMng.selectList02(item);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (supervisorChangeOrganizationMng.dataView02) supervisorChangeOrganizationMng.dataView02.destroy();
		if (supervisorChangeOrganizationMng.grid02) supervisorChangeOrganizationMng.grid02.destroy();

		supervisorChangeOrganizationMng.columns02 = [
		  	{id: "buseoNm"		,name: "부서명"	,field: "buseoNm"		,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text		,formatter: supervisorChangeOrganizationMng.TaskNameFormatter02	},
		  	{id: "buseoYakeoNm"	,name: "한글약어명",field: "buseoYakeoNm"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "buseoEnm"		,name: "영문부서명",field: "buseoEnm"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "buseoYakeoEnm",name: "영문약어명",field: "buseoYakeoEnm"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "sangwiBuseo"	,name: "상위부서"	,field: "sangwiBuseo"	,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "buseoCd"		,name: "부서코드"	,field: "buseoCd"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "sort"			,name: "정렬순서"	,field: "sort"			,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "sayongYn"		,name: "사용여부"	,field: "sayongYn"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox	},
		  	{id: "seolchiDt"	,name: "설치일자"	,field: "seolchiDt"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr	},
		  	{id: "pyejiDt"		,name: "폐지일자"	,field: "pyejiDt"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr	},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorChangeOrganizationMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorChangeOrganizationMng.grid02 = new Slick.Grid("#supervisorChangeOrganizationMng-myGrid02", supervisorChangeOrganizationMng.dataView02, supervisorChangeOrganizationMng.columns02, supervisorChangeOrganizationMng.options02);
		supervisorChangeOrganizationMng.grid02.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#supervisorChangeOrganizationMng').find('#detailArea').height();
		supervisorChangeOrganizationMng.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#supervisorChangeOrganizationMng-myContainer02', // DOM element selector, can be an ID or a class name
		
		     // optionally define some padding and dimensions
		     rightPadding: 0,    // defaults to 0
		     bottomPadding: 300, //23 + detailAreaHeight,  // defaults to 20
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
		supervisorChangeOrganizationMng.grid02.registerPlugin(supervisorChangeOrganizationMng.resizer02);
		
		// 총 건수 초기화
	    $('#supervisorChangeOrganizationMng').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorChangeOrganizationMng.createHeaderRow02) supervisorChangeOrganizationMng.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorChangeOrganizationMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorChangeOrganizationMng.grid02.updateRowCount();
			supervisorChangeOrganizationMng.grid02.render();
			
			// 총 건수 표시
			$('#supervisorChangeOrganizationMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		supervisorChangeOrganizationMng.dataView02.onRowsChanged.subscribe(function (e, args) {
			supervisorChangeOrganizationMng.grid02.invalidateRows(args.rows);
			supervisorChangeOrganizationMng.grid02.render();
		});
		
		supervisorChangeOrganizationMng.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorChangeOrganizationMng.dataView02.sort(comparer, args.sortAsc);
		});

		supervisorChangeOrganizationMng.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorChangeOrganizationMng.dataView02.items[args.row].stat = "U";
		});
		
		supervisorChangeOrganizationMng.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = supervisorChangeOrganizationMng.dataView02.getItem(args.rows[0]);
	    	
			// 부서 변경이력 조회
			supervisorChangeOrganizationMng.selectList03(item);
		});
	},

	//---------------------------------------------------
	// grid03, dataView03 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (supervisorChangeOrganizationMng.dataView03) supervisorChangeOrganizationMng.dataView03.destroy();
		if (supervisorChangeOrganizationMng.grid03) supervisorChangeOrganizationMng.grid03.destroy();

		supervisorChangeOrganizationMng.columns03 = [
		  	{id: "updateDt"				,name: "변경일자"	,field: "updateDt"			,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "변경일자"	,columnGroupText: ""		},
		  	{id: "sangwiBuseo"			,name: "상위부서"	,field: "sangwiBuseo"		,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "변경 전"	,columnGroupText: "변경 전"	,headerColspan: true},
		  	{id: "sangwiBuseoNm"		,name: "부서명칭"	,field: "sangwiBuseoNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,columnGroup: "변경 전"	,columnGroupText: "변경 전"	,headerColspan: true},
		  	{id: "afterSangwiBuseo"		,name: "상위부서"	,field: "afterSangwiBuseo"	,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "변경 후"	,columnGroupText: "변경 후"	,headerColspan: true},
		  	{id: "afterSangwiBuseoNm"	,name: "부서명칭"	,field: "afterSangwiBuseoNm",minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,columnGroup: "변경 후"	,columnGroupText: "변경 후"	,headerColspan: true},
		  	{id: "updateId"				,name: "변경자"	,field: "updateId"			,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "변경자"	,columnGroupText: ""		},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorChangeOrganizationMng.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorChangeOrganizationMng.grid03 = new Slick.Grid("#supervisorChangeOrganizationMng-myGrid03", supervisorChangeOrganizationMng.dataView03, supervisorChangeOrganizationMng.columns03, supervisorChangeOrganizationMng.options03);
		supervisorChangeOrganizationMng.grid03.setSelectionModel(new Slick.RowSelectionModel());

		supervisorChangeOrganizationMng.resizer03 = new Slick.Plugins.Resizer({
		 	container: '#supervisorChangeOrganizationMng-myContainer03', // DOM element selector, can be an ID or a class name
		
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
		supervisorChangeOrganizationMng.grid03.registerPlugin(supervisorChangeOrganizationMng.resizer03);
		
		// 총 건수 초기화
	    $('#supervisorChangeOrganizationMng').find('#rowCnt03').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorChangeOrganizationMng.createHeaderRow03) supervisorChangeOrganizationMng.createHeaderRow03();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorChangeOrganizationMng.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorChangeOrganizationMng.grid03.updateRowCount();
			supervisorChangeOrganizationMng.grid03.render();
			
			// 총 건수 표시
			$('#supervisorChangeOrganizationMng').find('#rowCnt03').text("총 " + args.itemCount + " 건");
		});
		
		supervisorChangeOrganizationMng.dataView03.onRowsChanged.subscribe(function (e, args) {
			supervisorChangeOrganizationMng.grid03.invalidateRows(args.rows);
			supervisorChangeOrganizationMng.grid03.render();
		});
		
		supervisorChangeOrganizationMng.grid03.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorChangeOrganizationMng.dataView03.sort(comparer, args.sortAsc);
		});

		supervisorChangeOrganizationMng.grid03.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorChangeOrganizationMng.dataView03.items[args.row].stat = "U";
		});
		
		// 헤더 grouping 관련
		supervisorChangeOrganizationMng.grid03.onRendered.subscribe(function (e, args) {
			supervisorChangeOrganizationMng.createHeaderRow03();
		});
	},

	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/changeOrganizationMng/selectBuseoList.do",
				data : {
					s_buseoNm: $('#supervisorChangeOrganizationMng').find("#s_buseoNm").val(),
				},
				success : supervisorChangeOrganizationMng.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorChangeOrganizationMng.initGrid01();
		
		supervisorChangeOrganizationMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorChangeOrganizationMng.data01.length; i++){
			supervisorChangeOrganizationMng.data01[i].stat 	= "R";
			supervisorChangeOrganizationMng.data01[i].id 	= "id_" + i;
			supervisorChangeOrganizationMng.data01[i].no 	= i + 1;
			supervisorChangeOrganizationMng.data01[i].sort 	= (supervisorChangeOrganizationMng.data01[i].sort) ? supervisorChangeOrganizationMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorChangeOrganizationMng.dataView01.beginUpdate();
		supervisorChangeOrganizationMng.dataView01.setItems(supervisorChangeOrganizationMng.data01);
		supervisorChangeOrganizationMng.dataView01.setFilter(supervisorChangeOrganizationMng.myFilter01);
		supervisorChangeOrganizationMng.dataView01.endUpdate();
		
		supervisorChangeOrganizationMng.grid01.setFocus();
		supervisorChangeOrganizationMng.grid01.invalidate();
		
		// 첫번째 Row 선택
		supervisorChangeOrganizationMng.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/changeOrganizationMng/selectBuseoDetailList.do",
				data : item,
				success : supervisorChangeOrganizationMng.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorChangeOrganizationMng.initGrid02();
		
		supervisorChangeOrganizationMng.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorChangeOrganizationMng.data02.length; i++){
			supervisorChangeOrganizationMng.data02[i].stat 	= "R";
			supervisorChangeOrganizationMng.data02[i].id 	= "id_" + i;
			supervisorChangeOrganizationMng.data02[i].no	= i + 1;
			supervisorChangeOrganizationMng.data02[i].sort 	= (supervisorChangeOrganizationMng.data02[i].sort) ? supervisorChangeOrganizationMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorChangeOrganizationMng.dataView02.beginUpdate();
		supervisorChangeOrganizationMng.dataView02.setItems(supervisorChangeOrganizationMng.data02);
		// 필터 설정된 dataView는 addItem 등 오류 발생함 (조회 그리드에만 사용해야 함)
		//supervisorChangeOrganizationMng.dataView02.setFilter(supervisorChangeOrganizationMng.myFilter02);
		supervisorChangeOrganizationMng.dataView02.endUpdate();
		
		supervisorChangeOrganizationMng.grid02.setFocus();
		supervisorChangeOrganizationMng.grid02.invalidate();

		// 첫번째 Row 선택
		supervisorChangeOrganizationMng.grid02.setActiveCell(0, 0);
	},
	selectList03 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/changeOrganizationMng/selectChangeBuseoList.do",
				data : item,
				success : supervisorChangeOrganizationMng.selectListCallback03
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback03 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorChangeOrganizationMng.initGrid03();
		
		supervisorChangeOrganizationMng.data03 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorChangeOrganizationMng.data03.length; i++){
			supervisorChangeOrganizationMng.data03[i].stat = "R";
			supervisorChangeOrganizationMng.data03[i].id = "id_" + i;
			supervisorChangeOrganizationMng.data03[i].no = i + 1;
			supervisorChangeOrganizationMng.data03[i].sort = (supervisorChangeOrganizationMng.data03[i].sort) ? supervisorChangeOrganizationMng.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorChangeOrganizationMng.dataView03.beginUpdate();
		supervisorChangeOrganizationMng.dataView03.setItems(supervisorChangeOrganizationMng.data03);
		supervisorChangeOrganizationMng.dataView03.endUpdate();
		
		supervisorChangeOrganizationMng.grid03.setFocus();
		supervisorChangeOrganizationMng.grid03.invalidate();
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (supervisorChangeOrganizationMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("부서리스트", supervisorChangeOrganizationMng.grid01.getColumns(), supervisorChangeOrganizationMng.dataView01.getItems(), supervisorChangeOrganizationMng.menuInfo);
		}
	},
};
</script>
