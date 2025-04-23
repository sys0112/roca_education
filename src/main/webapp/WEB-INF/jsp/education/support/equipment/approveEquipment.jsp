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

<div class="page-content" id="educationApproveEquipment" style="padding: 0.25rem 3px 3px 3px">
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
				<div class="col-sm d-flex" id="educationApproveEquipment-myContainer01">
					<div id="educationApproveEquipment-myGrid01" class="slick-container alpine-theme"></div>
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
						<div class="col-sm d-flex" id="educationApproveEquipment-myContainer02">
							<div id="educationApproveEquipment-myGrid02" class="slick-container alpine-theme"></div>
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
						<div class="col-sm d-flex" id="educationApproveEquipment-myContainer03">
							<div id="educationApproveEquipment-myGrid03" class="slick-container alpine-theme"></div>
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
	educationApproveEquipment.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#educationApproveEquipment').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#educationApproveEquipment').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,optionLabel : "과정구분 선택"
	});
	// 진행상태
    $('#educationApproveEquipment').find('#s_jinhaengSangtae').setCommonCodeList({
	     daeCd       : 'ES120'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "진행상태 선택"
	});

	//---------------------------------------------------
	// 승인구분 SelectBox 설정
	//---------------------------------------------------
	// 승인구분
    $('#educationApproveEquipment').find('#s_jechulGb').setCommonCodeList({
	     daeCd       : 'ES120'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "승인구분 선택"
	    ,callbackFunc : function() {
	    	// 불출(04), 반납(05) 제거
	    	$('#educationApproveEquipment').find('#s_jechulGb option[value=04]').remove();
	    	$('#educationApproveEquipment').find('#s_jechulGb option[value=05]').remove();
    	}
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	educationApproveEquipment.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$('#educationApproveEquipment').find("#btnSelect01").on("click", function() {
		educationApproveEquipment.selectList01();
	});
	// 엑셀
	$('#educationApproveEquipment').find("#btnExcel01").on("click", function() {
		educationApproveEquipment.excel01();
	});
	// 일괄적용
	$('#educationApproveEquipment').find("#btnBatch").on("click", function() {
		educationApproveEquipment.batch();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	educationApproveEquipment.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var educationApproveEquipment = {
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
		var header = educationApproveEquipment.grid01.getHeader();
	    var headerColumnWidthDiff = educationApproveEquipment.grid01.getHeaderColumnWidthDiff();
	    const columns = educationApproveEquipment.grid01.getColumns();

		var preHeaderPanelElm = educationApproveEquipment.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${educationApproveEquipment.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#educationApproveEquipment").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#educationApproveEquipment").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ educationApproveEquipment.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ educationApproveEquipment.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ educationApproveEquipment.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	createHeaderRow03 : function() {
		var header = educationApproveEquipment.grid03.getHeader();
	    var headerColumnWidthDiff = educationApproveEquipment.grid03.getHeaderColumnWidthDiff();
	    const columns = educationApproveEquipment.grid03.getColumns();

		var preHeaderPanelElm = educationApproveEquipment.grid03.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${educationApproveEquipment.grid03.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#educationApproveEquipment").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#educationApproveEquipment").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ educationApproveEquipment.grid03.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ educationApproveEquipment.grid03.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ educationApproveEquipment.grid03.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		educationApproveEquipment.initGrid01();
		educationApproveEquipment.initGrid02();
		educationApproveEquipment.initGrid03();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (educationApproveEquipment.dataView01) educationApproveEquipment.dataView01.destroy();
		if (educationApproveEquipment.grid01) educationApproveEquipment.grid01.destroy();

		// checkboxSelector 생성
		educationApproveEquipment.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		educationApproveEquipment.columns01 = [
			educationApproveEquipment.checkboxSelector01.getColumnDefinition(),
		  	{id: "no"					,name: "No."		,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sincheongDt"			,name: "신청일자"		,field: "sincheongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jakseongNm"			,name: "신청자"		,field: "jakseongNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jakseongBuseoNm"		,name: "소속부서"		,field: "jakseongBuseoNm"	,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "hunryeonGwajeongNm"	,name: "과정구분"		,field: "hunryeonGwajeongNm",minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jangbiNm"				,name: "장비/교보재명"	,field: "jangbiNm"			,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,formatter: educationApproveEquipment.TaskNameFormatter01},
		  	{id: "suryang"				,name: "수량"			,field: "suryang"			,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false},
		  	{id: "sayongStartF"			,name: "시작일자"		,field: "sayongStartF"		,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "사용기간"	,columnGroupText: "사용기간"	,headerColspan: true},
		  	{id: "sayongEndF"			,name: "종료일자"		,field: "sayongEndF"		,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "사용기간"	,columnGroupText: "사용기간"	,headerColspan: true},
		  	{id: "yongdo"				,name: "사용용도"		,field: "yongdo"			,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jinhaengSangtaeNm"	,name: "진행상태"		,field: "jinhaengSangtaeNm"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sayu"					,name: "반려사유"		,field: "sayu"				,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		educationApproveEquipment.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		educationApproveEquipment.grid01 = new Slick.Grid("#educationApproveEquipment-myGrid01", educationApproveEquipment.dataView01, educationApproveEquipment.columns01, educationApproveEquipment.options01);
		educationApproveEquipment.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		educationApproveEquipment.grid01.registerPlugin(educationApproveEquipment.checkboxSelector01);

		educationApproveEquipment.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#educationApproveEquipment-myContainer01', // DOM element selector, can be an ID or a class name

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
		educationApproveEquipment.grid01.registerPlugin(educationApproveEquipment.resizer01);
	  	
		// 총 건수 초기화
	    $('#educationApproveEquipment').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationApproveEquipment.createHeaderRow01) educationApproveEquipment.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationApproveEquipment.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			educationApproveEquipment.grid01.updateRowCount();
			educationApproveEquipment.grid01.render();
			
			// 총 건수 표시
			$('#educationApproveEquipment').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		educationApproveEquipment.dataView01.onRowsChanged.subscribe(function (e, args) {
			educationApproveEquipment.grid01.invalidateRows(args.rows);
			educationApproveEquipment.grid01.render();
		});
		
		educationApproveEquipment.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationApproveEquipment.dataView01.sort(comparer, args.sortAsc);
		});

		educationApproveEquipment.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") educationApproveEquipment.dataView01.items[args.row].stat = "U";
		});

		educationApproveEquipment.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = educationApproveEquipment.dataView01.getItem(args.rows[0]);
		});

		// 헤더 grouping 관련 다시 그리기
		educationApproveEquipment.grid01.onRendered.subscribe(function (e, args) {
			educationApproveEquipment.createHeaderRow01();
		});

		// 더블클릭 이벤트 처리
		educationApproveEquipment.grid01.onDblClick.subscribe(function (e, args) {
			var item = educationApproveEquipment.dataView01.getItem(args.row);
			
			// 교육장비/교보재 상세내역, 수령 및 반납 정보 조회
			setTimeout(function() {
				educationApproveEquipment.selectList02(item);
				educationApproveEquipment.selectList03(item);
			}, 100);
		});

		// 클릭 이벤트 처리
		educationApproveEquipment.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			educationApproveEquipment.grid01.getEditController().commitCurrentEdit();

			var item = educationApproveEquipment.dataView01.getItem(args.row);
	    	    	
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
		if (educationApproveEquipment.dataView02) educationApproveEquipment.dataView02.destroy();
		if (educationApproveEquipment.grid02) educationApproveEquipment.grid02.destroy();

		educationApproveEquipment.columns02 = [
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
		educationApproveEquipment.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		educationApproveEquipment.grid02 = new Slick.Grid("#educationApproveEquipment-myGrid02", educationApproveEquipment.dataView02, educationApproveEquipment.columns02, educationApproveEquipment.options02);
		educationApproveEquipment.grid02.setSelectionModel(new Slick.RowSelectionModel());

		educationApproveEquipment.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#educationApproveEquipment-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		educationApproveEquipment.grid02.registerPlugin(educationApproveEquipment.resizer02);
		
		// 총 건수 초기화
	    //$('#educationApproveEquipment').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationApproveEquipment.createHeaderRow02) educationApproveEquipment.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationApproveEquipment.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			educationApproveEquipment.grid02.updateRowCount();
			educationApproveEquipment.grid02.render();
			
			// 총 건수 표시
			//$('#educationApproveEquipment').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		educationApproveEquipment.dataView02.onRowsChanged.subscribe(function (e, args) {
			educationApproveEquipment.grid02.invalidateRows(args.rows);
			educationApproveEquipment.grid02.render();
		});
		
		educationApproveEquipment.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationApproveEquipment.dataView02.sort(comparer, args.sortAsc);
		});

		educationApproveEquipment.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") educationApproveEquipment.dataView02.items[args.row].stat = "U";
		});
		
		// 클릭 이벤트 처리
		educationApproveEquipment.grid02.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			educationApproveEquipment.grid02.getEditController().commitCurrentEdit();
		});
	},
	
	//---------------------------------------------------
	// grid03, dataView03 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (educationApproveEquipment.dataView03) educationApproveEquipment.dataView03.destroy();
		if (educationApproveEquipment.grid03) educationApproveEquipment.grid03.destroy();

		educationApproveEquipment.columns03 = [
		  	{id: "gbNm"		,name: "구분"		,field: "gbNm"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,columnGroup: "구분"	,columnGroupText: "구분"	,headerColspan: true	,formatter: educationApproveEquipment.TaskNameFormatter03},
		  	{id: "titleNm"	,name: "구분명"	,field: "titleNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "구분"	,columnGroupText: "구분"	,headerColspan: true},
		  	{id: "cheoriNm"	,name: "성명"		,field: "cheoriNm"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "cheoriDt"	,name: "일시"		,field: "cheoriDt"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		educationApproveEquipment.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
		educationApproveEquipment.grid03 = new Slick.Grid("#educationApproveEquipment-myGrid03", educationApproveEquipment.dataView03, educationApproveEquipment.columns03, educationApproveEquipment.options03);
		educationApproveEquipment.grid03.setSelectionModel(new Slick.RowSelectionModel());

		educationApproveEquipment.resizer03 = new Slick.Plugins.Resizer({
	    	container: '#educationApproveEquipment-myContainer03', // DOM element selector, can be an ID or a class name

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
		educationApproveEquipment.grid03.registerPlugin(educationApproveEquipment.resizer03);
	  	
		// 총 건수 초기화
	    //$('#educationApproveEquipment').find('#rowCnt03').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationApproveEquipment.createHeaderRow03) educationApproveEquipment.createHeaderRow03();	    

		//---------------------------------------------------
		// rowspan 처리
		//---------------------------------------------------
		educationApproveEquipment.metadata03 = {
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
		educationApproveEquipment.dataView03.getItemMetadata = (row) => {
			return educationApproveEquipment.metadata03[row] && educationApproveEquipment.metadata03.attributes ? educationApproveEquipment.metadata03[row] : (educationApproveEquipment.metadata03[row] = {attributes: {'data-row': row}, ...educationApproveEquipment.metadata03[row]});
		};
		
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationApproveEquipment.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			educationApproveEquipment.grid03.updateRowCount();
			educationApproveEquipment.grid03.render();
			
			// 총 건수 표시
			//$('#educationApproveEquipment').find('#rowCnt03').text("총 " + args.itemCount + " 건");
		});
		
		educationApproveEquipment.dataView03.onRowsChanged.subscribe(function (e, args) {
			educationApproveEquipment.grid03.invalidateRows(args.rows);
			educationApproveEquipment.grid03.render();
		});
		
		educationApproveEquipment.grid03.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationApproveEquipment.dataView03.sort(comparer, args.sortAsc);
		});

		educationApproveEquipment.grid03.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") educationApproveEquipment.dataView03.items[args.row].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		educationApproveEquipment.grid03.onRendered.subscribe(function (e, args) {
			educationApproveEquipment.createHeaderRow03();
		});
	},

	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/education/support/equipment/applyEquipment/selectApplyEquipmentList.do",
			data : {
				s_sdate				: $("#educationApproveEquipment").find("#s_sdate").val(),
				s_edate				: $("#educationApproveEquipment").find("#s_edate").val(),
				s_gwajeongGb		: $("#educationApproveEquipment").find("#s_gwajeongGb").val(),
				s_jinhaengSangtae	: $("#educationApproveEquipment").find("#s_jinhaengSangtae").val(),
				s_name				: $("#educationApproveEquipment").find("#s_name").val(),
			},
			success : educationApproveEquipment.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 전체 그리드 초기화
		educationApproveEquipment.initGridAll();
		
		educationApproveEquipment.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationApproveEquipment.data01.length; i++){
			educationApproveEquipment.data01[i].stat 	= "R";
			educationApproveEquipment.data01[i].id 		= "id_" + i;
			educationApproveEquipment.data01[i].no 		= i + 1;
			educationApproveEquipment.data01[i].sort 	= (educationApproveEquipment.data01[i].sort) ? educationApproveEquipment.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationApproveEquipment.dataView01.beginUpdate();
		educationApproveEquipment.dataView01.setItems(educationApproveEquipment.data01);
		educationApproveEquipment.dataView01.endUpdate();
		
		educationApproveEquipment.grid01.setFocus();
		educationApproveEquipment.grid01.invalidate();
		
		// 첫번째 Row 선택
		educationApproveEquipment.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/education/support/equipment/applyEquipment/selectApplyEquipmentDetailList.do",
				data : item,
				success : educationApproveEquipment.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		educationApproveEquipment.initGrid02();
		
		educationApproveEquipment.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationApproveEquipment.data02.length; i++){
			educationApproveEquipment.data02[i].stat = "R";
			educationApproveEquipment.data02[i].id = "id_" + i;
			educationApproveEquipment.data02[i].no = i + 1;
			educationApproveEquipment.data02[i].sort = (educationApproveEquipment.data02[i].sort) ? educationApproveEquipment.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationApproveEquipment.dataView02.beginUpdate();
		educationApproveEquipment.dataView02.setItems(educationApproveEquipment.data02);
		educationApproveEquipment.dataView02.endUpdate();
		
		educationApproveEquipment.grid02.setFocus();
		educationApproveEquipment.grid02.invalidate();
	},

	selectList03 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/education/support/equipment/applyEquipment/selectApplyEquipmentInOutList.do",
				data : item,
				showsLoadingImage : false,
				success : educationApproveEquipment.selectListCallback03
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback03 : function(responseData, resultList) {
		// 그리드 초기화
		educationApproveEquipment.initGrid03();
		
		educationApproveEquipment.data03 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationApproveEquipment.data03.length; i++){
			educationApproveEquipment.data03[i].stat 	= "R";
			educationApproveEquipment.data03[i].id 		= "id_" + i;
			educationApproveEquipment.data03[i].no 		= i + 1;
			educationApproveEquipment.data03[i].sort 	= (educationApproveEquipment.data03[i].sort) ? educationApproveEquipment.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationApproveEquipment.dataView03.beginUpdate();
		educationApproveEquipment.dataView03.setItems(educationApproveEquipment.data03);
		educationApproveEquipment.dataView03.endUpdate();
		
		educationApproveEquipment.grid03.setFocus();
		educationApproveEquipment.grid03.invalidate();
	},

	//---------------------------------------------------
	// 일괄적용
	//---------------------------------------------------
	batch : function() {
		var data = [];
		var items = educationApproveEquipment.grid01.data.rows;
		
		var selctedIdx = educationApproveEquipment.grid01.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			items[selctedIdx[i]].s_jechulGb = $("#educationApproveEquipment").find("#s_jechulGb").val();
			items[selctedIdx[i]].s_sayu = $("#educationApproveEquipment").find("#s_sayu").val();
			data.push(items[selctedIdx[i]]);
		}

		if (data.length == 0) {
			warningModal.show("확인", "처리할 데이터가 없습니다.");
			return;
		}

		// 승인구분 확인
		if ($("#educationApproveEquipment").find("#s_jechulGb").val() == null || $("#educationApproveEquipment").find("#s_jechulGb").val().trim() === "") {
			warningModal.show("확인", "일괄적용하고자 하는 승인구분을 선택 하십시오.");
			$("#educationApproveEquipment").find("#s_jechulGb").focus();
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
			if (data[i].jinhaengSangtae == $("#educationApproveEquipment").find("#s_jechulGb").val()) {
				warningModal.show("확인", "선택된 내역 중 " + $("#educationApproveEquipment").find("#s_jechulGb :selected").text() + "내역이 포함되어있습니다.");
				return;
			}
		}

		// 반려인 경우
		if ($("#educationApproveEquipment").find("#s_jechulGb").val() == "03") {
			// 반려사유
			if ($("#educationApproveEquipment").find("#s_sayu").val() == null || $("#educationApproveEquipment").find("#s_sayu").val().trim() === "") {
				warningModal.show("확인", "반려사유를 입력 하십시오.");
				$("#educationApproveEquipment").find("#s_sayu").focus();
				return;
			}
		}

		confirmModal.show("저장확인", "선택한 " + data.length + "건을 일괄" + $("#educationApproveEquipment").find("#s_jechulGb :selected").text() + "처리 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/support/equipment/approveEquipment/saveBatch.do",
				data : {"dataList": JSON.stringify(data)},
				success : educationApproveEquipment.batchCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	batchCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			educationApproveEquipment.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (educationApproveEquipment.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("교육장비-교보재신청현황", educationApproveEquipment.grid01.getColumns(), educationApproveEquipment.dataView01.getItems(), educationApproveEquipment.menuInfo);
		}
	},
};
</script>
