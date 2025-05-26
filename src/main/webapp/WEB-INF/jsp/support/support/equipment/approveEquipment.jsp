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

<!-- 교육장비/교보재 사용신청 상세보기 모달 -->
<jsp:include page="./popup/detailApplyEquipmentPopup.jsp" />

<div class="page-content" id="supportApproveEquipment" style="padding: 0.25rem 3px 3px 3px">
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
					<div class="input-group input-group-sm d-flex flex-a-c">
						<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_sdate" id="s_sdate" title="신청시작일자" value="${fn:substring(SYSDATE, 0, 8)}01" />
						&nbsp;~&nbsp;
						<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_edate" id="s_edate" title="신청종료일자" value="${SYSDATE}" />
					</div>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_jinhaengSangtae" id="s_jinhaengSangtae" title="진행상태 선택"></select>
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm text-center" placeholder="용도 입력..." name="s_name" id="s_name" title="용도" />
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
				<div class="col-sm-auto d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">교육장비/교보재 신청현황</div>
				</div>
				<div class="col-sm-auto">
					<div>(상세조회 : 더블클릭)</div>
				</div>
				<div class="col-sm-3 text-end" style="padding-right: 0px;">
					승인구분
				</div>
				<div class="col-sm-1">
					<select class="form-select form-select-sm" name="s_jechulGb" id="s_jechulGb" title="승인상태 선택"></select>
				</div>
				<div class="col-sm-1 text-end" style="padding-right: 0px;">
					반려사유
				</div>
				<div class="col-sm-2">
					<input type="text" class="form-control form-control-sm" placeholder="반려사유 입력..." name="s_sayu" id="s_sayu" title="반려사유 입력" />
				</div>
				<div class="col-sm-auto text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnBatch"><i class="bx bx-layer-plus"></i>일괄적용</button>
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center mb-2">
				<div class="col-sm d-flex" id="supportApproveEquipment-myContainer01">
					<div id="supportApproveEquipment-myGrid01" class="slick-container alpine-theme"></div>
				</div>
			</div>
			<div class="row">
				<div class="col-sm-8">
					<div class="row align-items-center mb-1">
						<div class="col-sm d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">교육장비/교보재 상세내역</div>
						</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm d-flex" id="supportApproveEquipment-myContainer02">
							<div id="supportApproveEquipment-myGrid02" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-4">
					<div class="row align-items-center mb-1">
						<div class="col-sm d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">수령 및 반납 정보</div>
						</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm d-flex" id="supportApproveEquipment-myContainer03">
							<div id="supportApproveEquipment-myGrid03" class="slick-container alpine-theme"></div>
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
	supportApproveEquipment.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#supportApproveEquipment').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#supportApproveEquipment').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,optionLabel : "과정구분 선택"
	});
	// 진행상태
    $('#supportApproveEquipment').find('#s_jinhaengSangtae').setCommonCodeList({
	     daeCd       : 'ES120'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "진행상태 선택"
	});

	//---------------------------------------------------
	// 승인구분 SelectBox 설정
	//---------------------------------------------------
	// 승인구분
    $('#supportApproveEquipment').find('#s_jechulGb').setCommonCodeList({
	     daeCd       : 'ES120'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "승인구분 선택"
	    ,callbackFunc : function() {
	    	// 불출(04), 반납(05) 제거
	    	$('#supportApproveEquipment').find('#s_jechulGb option[value=04]').remove();
	    	$('#supportApproveEquipment').find('#s_jechulGb option[value=05]').remove();
    	}
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supportApproveEquipment.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$('#supportApproveEquipment').find("#btnSelect01").on("click", function() {
		supportApproveEquipment.selectList01();
	});
	// 엑셀
	$('#supportApproveEquipment').find("#btnExcel01").on("click", function() {
		supportApproveEquipment.excel01();
	});
	// 일괄적용
	$('#supportApproveEquipment').find("#btnBatch").on("click", function() {
		supportApproveEquipment.batch();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supportApproveEquipment.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var supportApproveEquipment = {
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
		headerHeight: headerHeight*2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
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
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
		enableCellRowSpan: true,
	},
	// 체크박스 행 선택기 할당 변수
	checkboxSelector01 : null,
	metadata03 : {},

	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = supportApproveEquipment.grid01.getHeader();
	    var headerColumnWidthDiff = supportApproveEquipment.grid01.getHeaderColumnWidthDiff();
	    const columns = supportApproveEquipment.grid01.getColumns();

		var preHeaderPanelElm = supportApproveEquipment.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${supportApproveEquipment.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#supportApproveEquipment").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#supportApproveEquipment").find("#" + m.id + "_colspan")[0]);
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
		        if ( (i==0 && m.headerColspan) || (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup)) {
		        	// 병합 대상 첫번째 컬럼 정보
		        	var info = {"id": m.id, "left": $("#"+ supportApproveEquipment.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ supportApproveEquipment.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ supportApproveEquipment.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	createHeaderRow03 : function() {
		var header = supportApproveEquipment.grid03.getHeader();
	    var headerColumnWidthDiff = supportApproveEquipment.grid03.getHeaderColumnWidthDiff();
	    const columns = supportApproveEquipment.grid03.getColumns();

		var preHeaderPanelElm = supportApproveEquipment.grid03.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${supportApproveEquipment.grid03.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#supportApproveEquipment").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#supportApproveEquipment").find("#" + m.id + "_colspan")[0]);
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
		        if ( (i==0 && m.headerColspan) || (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup)) {
		        	// 병합 대상 첫번째 컬럼 정보
		        	var info = {"id": m.id, "left": $("#"+ supportApproveEquipment.grid03.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ supportApproveEquipment.grid03.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ supportApproveEquipment.grid03.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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

		// 장비/교보재명 컬럼 링크표시
		if (columnDef.field == "jangbiNm") {
			return `<a href="#">\${value}</a>`;
		}
	},
	TaskNameFormatter03 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

		// 구분 컬럼 볼드체
		if (columnDef.field == "gbNm") {
			return `<b>\${value}</b>`;
		}
	},

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supportApproveEquipment.initGrid01();
		supportApproveEquipment.initGrid02();
		supportApproveEquipment.initGrid03();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supportApproveEquipment.dataView01) supportApproveEquipment.dataView01.destroy();
		if (supportApproveEquipment.grid01) supportApproveEquipment.grid01.destroy();

		// checkboxSelector 생성
		supportApproveEquipment.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		supportApproveEquipment.columns01 = [
			supportApproveEquipment.checkboxSelector01.getColumnDefinition(),
		  	{id: "no"					,name: "No."		,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sincheongDt"			,name: "신청일자"		,field: "sincheongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jakseongNm"			,name: "신청자"		,field: "jakseongNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jakseongBuseoNm"		,name: "소속부서"		,field: "jakseongBuseoNm"	,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "hunryeonGwajeongNm"	,name: "과정구분"		,field: "hunryeonGwajeongNm",minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jangbiNm"				,name: "장비/교보재명"	,field: "jangbiNm"			,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,formatter: supportApproveEquipment.TaskNameFormatter01},
		  	{id: "suryang"				,name: "수량"			,field: "suryang"			,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false},
		  	{id: "sayongStartF"			,name: "시작일자"		,field: "sayongStartF"		,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "사용기간"	,columnGroupText: "사용기간"	,headerColspan: true},
		  	{id: "sayongEndF"			,name: "종료일자"		,field: "sayongEndF"		,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "사용기간"	,columnGroupText: "사용기간"	,headerColspan: true},
		  	{id: "yongdo"				,name: "사용용도"		,field: "yongdo"			,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jinhaengSangtaeNm"	,name: "진행상태"		,field: "jinhaengSangtaeNm"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sayu"					,name: "반려사유"		,field: "sayu"				,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supportApproveEquipment.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supportApproveEquipment.grid01 = new Slick.Grid("#supportApproveEquipment-myGrid01", supportApproveEquipment.dataView01, supportApproveEquipment.columns01, supportApproveEquipment.options01);
		supportApproveEquipment.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		supportApproveEquipment.grid01.registerPlugin(supportApproveEquipment.checkboxSelector01);

		supportApproveEquipment.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supportApproveEquipment-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 350,  // defaults to 20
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
		supportApproveEquipment.grid01.registerPlugin(supportApproveEquipment.resizer01);
	  	
		// 총 건수 초기화
	    $('#supportApproveEquipment').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportApproveEquipment.createHeaderRow01) supportApproveEquipment.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportApproveEquipment.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supportApproveEquipment.grid01.updateRowCount();
			supportApproveEquipment.grid01.render();
			
			// 총 건수 표시
			$('#supportApproveEquipment').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		supportApproveEquipment.dataView01.onRowsChanged.subscribe(function (e, args) {
			supportApproveEquipment.grid01.invalidateRows(args.rows);
			supportApproveEquipment.grid01.render();
		});
		
		supportApproveEquipment.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportApproveEquipment.dataView01.sort(comparer, args.sortAsc);
		});

		supportApproveEquipment.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supportApproveEquipment.dataView01.items[args.row].stat = "U";
		});

		supportApproveEquipment.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = supportApproveEquipment.dataView01.getItem(args.rows[0]);
		});

		// 헤더 grouping 관련 다시 그리기
		supportApproveEquipment.grid01.onRendered.subscribe(function (e, args) {
			supportApproveEquipment.createHeaderRow01();
		});

		// 더블클릭 이벤트 처리
		supportApproveEquipment.grid01.onDblClick.subscribe(function (e, args) {
			var item = supportApproveEquipment.dataView01.getItem(args.row);
			
			// 교육장비/교보재 상세내역, 수령 및 반납 정보 조회
			setTimeout(function() {
				supportApproveEquipment.selectList02(item);
				supportApproveEquipment.selectList03(item);
			}, 100);
		});

		// 클릭 이벤트 처리
		supportApproveEquipment.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supportApproveEquipment.grid01.getEditController().commitCurrentEdit();

			var item = supportApproveEquipment.dataView01.getItem(args.row);
	    	    	
	    	// 장비/교보재명
	    	if (args.cell == 6) {
	    		//---------------------------------------------------
	    		// 교육장비/교보재 사용신청 상세보기 팝업
	    		//---------------------------------------------------
	    		// 파라미터 설정
	    		item.stat = "V";
	    		detailApplyEquipmentModal.paramItem = item;

	    		// 교육장비/교보재 사용신청 상세보기 모달 열기
	    		openModalPopup("detailApplyEquipmentModal");
	    	}
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (supportApproveEquipment.dataView02) supportApproveEquipment.dataView02.destroy();
		if (supportApproveEquipment.grid02) supportApproveEquipment.grid02.destroy();

		supportApproveEquipment.columns02 = [
		  	{id: "no"				,name: "No."	,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "deungrokNo"		,name: "등록번호"	,field: "deungrokNo"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jangbiGbNm"		,name: "장비구분"	,field: "jangbiGbNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jangbiBunryuNm"	,name: "장비분류"	,field: "jangbiBunryuNm",minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jangbiNm"			,name: "장비명"	,field: "jangbiNm"		,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "boyuSuryang"		,name: "보유수량"	,field: "boyuSuryang"	,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false},
		  	{id: "suryang"			,name: "신청수량"	,field: "suryang"		,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false},
		  	{id: "lotNo"			,name: "LOT번호"	,field: "lotNo"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supportApproveEquipment.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		supportApproveEquipment.grid02 = new Slick.Grid("#supportApproveEquipment-myGrid02", supportApproveEquipment.dataView02, supportApproveEquipment.columns02, supportApproveEquipment.options02);
		supportApproveEquipment.grid02.setSelectionModel(new Slick.RowSelectionModel());

		supportApproveEquipment.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#supportApproveEquipment-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		supportApproveEquipment.grid02.registerPlugin(supportApproveEquipment.resizer02);
		
		// 총 건수 초기화
	    //$('#supportApproveEquipment').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportApproveEquipment.createHeaderRow02) supportApproveEquipment.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportApproveEquipment.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			supportApproveEquipment.grid02.updateRowCount();
			supportApproveEquipment.grid02.render();
			
			// 총 건수 표시
			//$('#supportApproveEquipment').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		supportApproveEquipment.dataView02.onRowsChanged.subscribe(function (e, args) {
			supportApproveEquipment.grid02.invalidateRows(args.rows);
			supportApproveEquipment.grid02.render();
		});
		
		supportApproveEquipment.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportApproveEquipment.dataView02.sort(comparer, args.sortAsc);
		});

		supportApproveEquipment.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supportApproveEquipment.dataView02.items[args.row].stat = "U";
		});
		
		// 클릭 이벤트 처리
		supportApproveEquipment.grid02.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supportApproveEquipment.grid02.getEditController().commitCurrentEdit();
		});
	},
	
	//---------------------------------------------------
	// grid03, dataView03 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (supportApproveEquipment.dataView03) supportApproveEquipment.dataView03.destroy();
		if (supportApproveEquipment.grid03) supportApproveEquipment.grid03.destroy();

		supportApproveEquipment.columns03 = [
		  	{id: "gbNm"		,name: "구분"		,field: "gbNm"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,columnGroup: "구분"	,columnGroupText: "구분"	,headerColspan: true	,formatter: supportApproveEquipment.TaskNameFormatter03},
		  	{id: "titleNm"	,name: "구분명"	,field: "titleNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "구분"	,columnGroupText: "구분"	,headerColspan: true},
		  	{id: "cheoriNm"	,name: "성명"		,field: "cheoriNm"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "cheoriDt"	,name: "일시"		,field: "cheoriDt"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supportApproveEquipment.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
		supportApproveEquipment.grid03 = new Slick.Grid("#supportApproveEquipment-myGrid03", supportApproveEquipment.dataView03, supportApproveEquipment.columns03, supportApproveEquipment.options03);
		supportApproveEquipment.grid03.setSelectionModel(new Slick.RowSelectionModel());

		supportApproveEquipment.resizer03 = new Slick.Plugins.Resizer({
	    	container: '#supportApproveEquipment-myContainer03', // DOM element selector, can be an ID or a class name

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
		supportApproveEquipment.grid03.registerPlugin(supportApproveEquipment.resizer03);
	  	
		// 총 건수 초기화
	    //$('#supportApproveEquipment').find('#rowCnt03').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportApproveEquipment.createHeaderRow03) supportApproveEquipment.createHeaderRow03();	    

		//---------------------------------------------------
		// rowspan 처리
		//---------------------------------------------------
		supportApproveEquipment.metadata03 = {
			0: {
				columns: {
					0: { rowspan: 3 }
				}
			},
			3: {
				columns: {
					0: { rowspan: 3 }
				}
			},
		};
		supportApproveEquipment.dataView03.getItemMetadata = (row) => {
			return supportApproveEquipment.metadata03[row] && supportApproveEquipment.metadata03.attributes ? supportApproveEquipment.metadata03[row] : (supportApproveEquipment.metadata03[row] = {attributes: {'data-row': row}, ...supportApproveEquipment.metadata03[row]});
		};
		
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportApproveEquipment.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			supportApproveEquipment.grid03.updateRowCount();
			supportApproveEquipment.grid03.render();
			
			// 총 건수 표시
			//$('#supportApproveEquipment').find('#rowCnt03').text("총 " + args.itemCount + " 건");
		});
		
		supportApproveEquipment.dataView03.onRowsChanged.subscribe(function (e, args) {
			supportApproveEquipment.grid03.invalidateRows(args.rows);
			supportApproveEquipment.grid03.render();
		});
		
		supportApproveEquipment.grid03.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportApproveEquipment.dataView03.sort(comparer, args.sortAsc);
		});

		supportApproveEquipment.grid03.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supportApproveEquipment.dataView03.items[args.row].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		supportApproveEquipment.grid03.onRendered.subscribe(function (e, args) {
			supportApproveEquipment.createHeaderRow03();
		});
	},

	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/equipment/applyEquipment/selectApplyEquipmentList.do",
			data : {
				s_sdate				: $("#supportApproveEquipment").find("#s_sdate").val(),
				s_edate				: $("#supportApproveEquipment").find("#s_edate").val(),
				s_gwajeongGb		: $("#supportApproveEquipment").find("#s_gwajeongGb").val(),
				s_jinhaengSangtae	: $("#supportApproveEquipment").find("#s_jinhaengSangtae").val(),
				s_name				: $("#supportApproveEquipment").find("#s_name").val(),
			},
			success : supportApproveEquipment.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 전체 그리드 초기화
		supportApproveEquipment.initGridAll();
		
		supportApproveEquipment.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportApproveEquipment.data01.length; i++){
			supportApproveEquipment.data01[i].stat 	= "R";
			supportApproveEquipment.data01[i].id 		= "id_" + i;
			supportApproveEquipment.data01[i].no 		= i + 1;
			supportApproveEquipment.data01[i].sort 	= (supportApproveEquipment.data01[i].sort) ? supportApproveEquipment.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supportApproveEquipment.dataView01.beginUpdate();
		supportApproveEquipment.dataView01.setItems(supportApproveEquipment.data01);
		supportApproveEquipment.dataView01.endUpdate();
		
		supportApproveEquipment.grid01.setFocus();
		supportApproveEquipment.grid01.invalidate();
		
		// 첫번째 Row 선택
		supportApproveEquipment.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/support/support/equipment/applyEquipment/selectApplyEquipmentDetailList.do",
				data : item,
				success : supportApproveEquipment.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		supportApproveEquipment.initGrid02();
		
		supportApproveEquipment.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportApproveEquipment.data02.length; i++){
			supportApproveEquipment.data02[i].stat = "R";
			supportApproveEquipment.data02[i].id = "id_" + i;
			supportApproveEquipment.data02[i].no = i + 1;
			supportApproveEquipment.data02[i].sort = (supportApproveEquipment.data02[i].sort) ? supportApproveEquipment.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supportApproveEquipment.dataView02.beginUpdate();
		supportApproveEquipment.dataView02.setItems(supportApproveEquipment.data02);
		supportApproveEquipment.dataView02.endUpdate();
		
		supportApproveEquipment.grid02.setFocus();
		supportApproveEquipment.grid02.invalidate();
	},

	selectList03 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/support/support/equipment/applyEquipment/selectApplyEquipmentInOutList.do",
				data : item,
				showsLoadingImage : false,
				success : supportApproveEquipment.selectListCallback03
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback03 : function(responseData, resultList) {
		// 그리드 초기화
		supportApproveEquipment.initGrid03();
		
		supportApproveEquipment.data03 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportApproveEquipment.data03.length; i++){
			supportApproveEquipment.data03[i].stat 	= "R";
			supportApproveEquipment.data03[i].id 		= "id_" + i;
			supportApproveEquipment.data03[i].no 		= i + 1;
			supportApproveEquipment.data03[i].sort 	= (supportApproveEquipment.data03[i].sort) ? supportApproveEquipment.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supportApproveEquipment.dataView03.beginUpdate();
		supportApproveEquipment.dataView03.setItems(supportApproveEquipment.data03);
		supportApproveEquipment.dataView03.endUpdate();
		
		supportApproveEquipment.grid03.setFocus();
		supportApproveEquipment.grid03.invalidate();
	},

	//---------------------------------------------------
	// 일괄적용
	//---------------------------------------------------
	batch : function() {
		var data = [];
		var items = supportApproveEquipment.grid01.data.rows;
		
		var selctedIdx = supportApproveEquipment.grid01.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			items[selctedIdx[i]].s_jechulGb = $("#supportApproveEquipment").find("#s_jechulGb").val();
			items[selctedIdx[i]].s_sayu = $("#supportApproveEquipment").find("#s_sayu").val();
			data.push(items[selctedIdx[i]]);
		}

		if (data.length == 0) {
			warningModal.show("확인", "처리할 데이터가 없습니다.");
			return;
		}

		// 승인구분 확인
		if ($("#supportApproveEquipment").find("#s_jechulGb").val() == null || $("#supportApproveEquipment").find("#s_jechulGb").val().trim() === "") {
			warningModal.show("확인", "일괄적용하고자 하는 승인구분을 선택 하십시오.");
			$("#supportApproveEquipment").find("#s_jechulGb").focus();
			return;
		}
		
		// 선택된 내역 중 체크사항 확인
		for (var i = 0; i < data.length; i++) {
			// 불출처리건 포함되었는지 확인
			if (data[i].jinhaengSangtae == "04" || data[i].jinhaengSangtae == "05") {
				warningModal.show("확인", "이미 불출 처리된 내역이 포함되어있습니다.");
				return;
			}
			// 처리하려는 승인구분과 같은 진행상태건인지 확인
			if (data[i].jinhaengSangtae == $("#supportApproveEquipment").find("#s_jechulGb").val()) {
				warningModal.show("확인", "선택된 내역 중 " + $("#supportApproveEquipment").find("#s_jechulGb :selected").text() + "내역이 포함되어있습니다.");
				return;
			}
		}

		// 반려인 경우
		if ($("#supportApproveEquipment").find("#s_jechulGb").val() == "03") {
			// 반려사유
			if ($("#supportApproveEquipment").find("#s_sayu").val() == null || $("#supportApproveEquipment").find("#s_sayu").val().trim() === "") {
				warningModal.show("확인", "반려사유를 입력 하십시오.");
				$("#supportApproveEquipment").find("#s_sayu").focus();
				return;
			}
		}

		confirmModal.show("저장확인", "선택한 " + data.length + "건을 일괄" + $("#supportApproveEquipment").find("#s_jechulGb :selected").text() + "처리 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/support/support/equipment/approveEquipment/saveBatch.do",
				data : {"dataList": JSON.stringify(data)},
				success : supportApproveEquipment.batchCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	batchCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supportApproveEquipment.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (supportApproveEquipment.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("교육장비-교보재신청현황", supportApproveEquipment.grid01.getColumns(), supportApproveEquipment.dataView01.getItems(), supportApproveEquipment.menuInfo);
		}
	},
};
</script>
