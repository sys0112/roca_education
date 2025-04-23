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
<jsp:include page="./popup/detailApplyEquipmentPopup2.jsp" />

<div class="page-content" id="educationSubmitEquipment" style="padding: 0.25rem 3px 3px 3px">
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
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center mb-2">
				<div class="col-sm d-flex" id="educationSubmitEquipment-myContainer01">
					<div id="educationSubmitEquipment-myGrid01" class="slick-container alpine-theme"></div>
				</div>
			</div>
			<div class="row">
				<div class="col-sm-8">
					<div class="row align-items-center mb-1">
						<div class="col-sm-auto d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">교육장비/교보재 상세내역</div>
						</div>
						<div class="col-sm-5 text-end" style="padding-right: 0px;">
							수령관
						</div>
						<div class="col-sm-3">
							<div class="input-group input-group-sm">
								<input type="text" class="form-control form-control-sm text-center" placeholder="성명 입력..." name="s_userId" id="s_userId" title="성명 입력" />
								<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="s_btnSearchUser" id="s_btnSearchUser">검색</button>
								<input type="text" class="form-control form-control-sm text-center" name="s_userNm" id="s_userNm" disabled />
							</div>
						</div>
						<div class="col-sm-auto text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnBatch" disabled><i class="bx bx-layer-plus"></i>불출처리</button>
						</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm d-flex" id="educationSubmitEquipment-myContainer02">
							<div id="educationSubmitEquipment-myGrid02" class="slick-container alpine-theme"></div>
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
						<div class="col-sm d-flex" id="educationSubmitEquipment-myContainer03">
							<div id="educationSubmitEquipment-myGrid03" class="slick-container alpine-theme"></div>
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
	educationSubmitEquipment.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#educationSubmitEquipment').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#educationSubmitEquipment').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,optionLabel : "과정구분 선택"
	});
	// 진행상태
    $('#educationSubmitEquipment').find('#s_jinhaengSangtae').setCommonCodeList({
	     daeCd       : 'ES120'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "진행상태 선택"
	    ,defaultValue: "02"	// 승인
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	educationSubmitEquipment.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 불출처리: 수령관 input 엔터키
	$('#educationSubmitEquipment').find("#s_userId").on("keydown", function(e) {
		// 사용자 검색 실행
		if (e.keyCode == 13) educationSubmitEquipment.searchUser();
	});
	// 불출처리: 수령관 검색 버튼
	$('#educationSubmitEquipment').find("#s_btnSearchUser").on("click", function(e) {
		// 사용자 검색 실행
		educationSubmitEquipment.searchUser();
	});

	// 조회
	$('#educationSubmitEquipment').find("#btnSelect01").on("click", function() {
		educationSubmitEquipment.selectList01();
	});
	// 엑셀
	$('#educationSubmitEquipment').find("#btnExcel01").on("click", function() {
		educationSubmitEquipment.excel01();
	});
	// 불출처리
	$('#educationSubmitEquipment').find("#btnBatch").on("click", function() {
		educationSubmitEquipment.batch();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	educationSubmitEquipment.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var educationSubmitEquipment = {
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
	metadata03 : {},

	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = educationSubmitEquipment.grid01.getHeader();
	    var headerColumnWidthDiff = educationSubmitEquipment.grid01.getHeaderColumnWidthDiff();
	    const columns = educationSubmitEquipment.grid01.getColumns();

		var preHeaderPanelElm = educationSubmitEquipment.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${educationSubmitEquipment.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#educationSubmitEquipment").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#educationSubmitEquipment").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ educationSubmitEquipment.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ educationSubmitEquipment.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ educationSubmitEquipment.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	createHeaderRow03 : function() {
		var header = educationSubmitEquipment.grid03.getHeader();
	    var headerColumnWidthDiff = educationSubmitEquipment.grid03.getHeaderColumnWidthDiff();
	    const columns = educationSubmitEquipment.grid03.getColumns();

		var preHeaderPanelElm = educationSubmitEquipment.grid03.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${educationSubmitEquipment.grid03.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#educationSubmitEquipment").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#educationSubmitEquipment").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ educationSubmitEquipment.grid03.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ educationSubmitEquipment.grid03.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ educationSubmitEquipment.grid03.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		educationSubmitEquipment.initGrid01();
		educationSubmitEquipment.initGrid02();
		educationSubmitEquipment.initGrid03();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (educationSubmitEquipment.dataView01) educationSubmitEquipment.dataView01.destroy();
		if (educationSubmitEquipment.grid01) educationSubmitEquipment.grid01.destroy();

		educationSubmitEquipment.columns01 = [
		  	{id: "no"					,name: "No."		,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sincheongDt"			,name: "신청일자"		,field: "sincheongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jakseongNm"			,name: "신청자"		,field: "jakseongNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jakseongBuseoNm"		,name: "소속부서"		,field: "jakseongBuseoNm"	,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "hunryeonGwajeongNm"	,name: "과정구분"		,field: "hunryeonGwajeongNm",minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jangbiNm"				,name: "장비/교보재명"	,field: "jangbiNm"			,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,formatter: educationSubmitEquipment.TaskNameFormatter01},
		  	{id: "suryang"				,name: "수량"			,field: "suryang"			,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false},
		  	{id: "sayongStartF"			,name: "시작일자"		,field: "sayongStartF"		,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "사용기간"	,columnGroupText: "사용기간"	,headerColspan: true},
		  	{id: "sayongEndF"			,name: "종료일자"		,field: "sayongEndF"		,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "사용기간"	,columnGroupText: "사용기간"	,headerColspan: true},
		  	{id: "yongdo"				,name: "사용용도"		,field: "yongdo"			,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jinhaengSangtaeNm"	,name: "진행상태"		,field: "jinhaengSangtaeNm"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sayu"					,name: "반려사유"		,field: "sayu"				,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		educationSubmitEquipment.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		educationSubmitEquipment.grid01 = new Slick.Grid("#educationSubmitEquipment-myGrid01", educationSubmitEquipment.dataView01, educationSubmitEquipment.columns01, educationSubmitEquipment.options01);
		educationSubmitEquipment.grid01.setSelectionModel(new Slick.RowSelectionModel());

		educationSubmitEquipment.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#educationSubmitEquipment-myContainer01', // DOM element selector, can be an ID or a class name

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
		educationSubmitEquipment.grid01.registerPlugin(educationSubmitEquipment.resizer01);
	  	
		// 총 건수 초기화
	    $('#educationSubmitEquipment').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationSubmitEquipment.createHeaderRow01) educationSubmitEquipment.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationSubmitEquipment.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			educationSubmitEquipment.grid01.updateRowCount();
			educationSubmitEquipment.grid01.render();
			
			// 총 건수 표시
			$('#educationSubmitEquipment').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		educationSubmitEquipment.dataView01.onRowsChanged.subscribe(function (e, args) {
			educationSubmitEquipment.grid01.invalidateRows(args.rows);
			educationSubmitEquipment.grid01.render();
		});
		
		educationSubmitEquipment.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationSubmitEquipment.dataView01.sort(comparer, args.sortAsc);
		});

		educationSubmitEquipment.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") educationSubmitEquipment.dataView01.items[args.row].stat = "U";
		});

		educationSubmitEquipment.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = educationSubmitEquipment.dataView01.getItem(args.rows[0]);
			
			// 진행상태에 따라 처리
			if (item.jinhaengSangtae == "02") {
				// 승인
				$("#educationSubmitEquipment").find("#btnBatch").attr("disabled", false);	// 일괄처리 버튼 활성화
			} else {
				$("#educationSubmitEquipment").find("#btnBatch").attr("disabled", true);	// 일괄처리 버튼 비활성화
			}
			
			// 수령관 정보 설정
			$("#educationSubmitEquipment").find("#s_userId").val(item.jakseongId);
			$("#educationSubmitEquipment").find("#s_userNm").val(item.jakseongNm);
			
			// 교육장비/교보재 상세내역, 수령 및 반납 정보 조회
			setTimeout(function() {
				educationSubmitEquipment.selectList02(item);
				educationSubmitEquipment.selectList03(item);
			}, 100);
		});

		// 헤더 grouping 관련 다시 그리기
		educationSubmitEquipment.grid01.onRendered.subscribe(function (e, args) {
			educationSubmitEquipment.createHeaderRow01();
		});

		// 더블클릭 이벤트 처리
		educationSubmitEquipment.grid01.onDblClick.subscribe(function (e, args) {
			var item = educationSubmitEquipment.dataView01.getItem(args.row);
		});

		// 클릭 이벤트 처리
		educationSubmitEquipment.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			educationSubmitEquipment.grid01.getEditController().commitCurrentEdit();

			var item = educationSubmitEquipment.dataView01.getItem(args.row);
	    	    	
	    	// 장비/교보재명
	    	if (args.cell == 5) {
	    		//---------------------------------------------------
	    		// 교육장비/교보재 사용신청 상세보기 팝업
	    		//---------------------------------------------------
	    		// 파라미터 설정
	    		item.stat = "V";
	    		detailApplyEquipmentModal2.paramItem = item;

	    		// 교육장비/교보재 사용신청 상세보기 모달 열기
	    		openModalPopup("detailApplyEquipmentModal2");
	    	}
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (educationSubmitEquipment.dataView02) educationSubmitEquipment.dataView02.destroy();
		if (educationSubmitEquipment.grid02) educationSubmitEquipment.grid02.destroy();

		educationSubmitEquipment.columns02 = [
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
		educationSubmitEquipment.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		educationSubmitEquipment.grid02 = new Slick.Grid("#educationSubmitEquipment-myGrid02", educationSubmitEquipment.dataView02, educationSubmitEquipment.columns02, educationSubmitEquipment.options02);
		educationSubmitEquipment.grid02.setSelectionModel(new Slick.RowSelectionModel());

		educationSubmitEquipment.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#educationSubmitEquipment-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		educationSubmitEquipment.grid02.registerPlugin(educationSubmitEquipment.resizer02);
		
		// 총 건수 초기화
	    //$('#educationSubmitEquipment').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationSubmitEquipment.createHeaderRow02) educationSubmitEquipment.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationSubmitEquipment.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			educationSubmitEquipment.grid02.updateRowCount();
			educationSubmitEquipment.grid02.render();
			
			// 총 건수 표시
			//$('#educationSubmitEquipment').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		educationSubmitEquipment.dataView02.onRowsChanged.subscribe(function (e, args) {
			educationSubmitEquipment.grid02.invalidateRows(args.rows);
			educationSubmitEquipment.grid02.render();
		});
		
		educationSubmitEquipment.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationSubmitEquipment.dataView02.sort(comparer, args.sortAsc);
		});

		educationSubmitEquipment.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") educationSubmitEquipment.dataView02.items[args.row].stat = "U";
		});
		
		// 클릭 이벤트 처리
		educationSubmitEquipment.grid02.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			educationSubmitEquipment.grid02.getEditController().commitCurrentEdit();
		});
	},
	
	//---------------------------------------------------
	// grid03, dataView03 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (educationSubmitEquipment.dataView03) educationSubmitEquipment.dataView03.destroy();
		if (educationSubmitEquipment.grid03) educationSubmitEquipment.grid03.destroy();

		educationSubmitEquipment.columns03 = [
		  	{id: "gbNm"		,name: "구분"		,field: "gbNm"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,columnGroup: "구분"	,columnGroupText: "구분"	,headerColspan: true	,formatter: educationSubmitEquipment.TaskNameFormatter03},
		  	{id: "titleNm"	,name: "구분명"	,field: "titleNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "구분"	,columnGroupText: "구분"	,headerColspan: true},
		  	{id: "cheoriNm"	,name: "성명"		,field: "cheoriNm"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "cheoriDt"	,name: "일시"		,field: "cheoriDt"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		educationSubmitEquipment.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
		educationSubmitEquipment.grid03 = new Slick.Grid("#educationSubmitEquipment-myGrid03", educationSubmitEquipment.dataView03, educationSubmitEquipment.columns03, educationSubmitEquipment.options03);
		educationSubmitEquipment.grid03.setSelectionModel(new Slick.RowSelectionModel());

		educationSubmitEquipment.resizer03 = new Slick.Plugins.Resizer({
	    	container: '#educationSubmitEquipment-myContainer03', // DOM element selector, can be an ID or a class name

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
		educationSubmitEquipment.grid03.registerPlugin(educationSubmitEquipment.resizer03);
	  	
		// 총 건수 초기화
	    //$('#educationSubmitEquipment').find('#rowCnt03').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationSubmitEquipment.createHeaderRow03) educationSubmitEquipment.createHeaderRow03();	    

		//---------------------------------------------------
		// rowspan 처리
		//---------------------------------------------------
		educationSubmitEquipment.metadata03 = {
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
		educationSubmitEquipment.dataView03.getItemMetadata = (row) => {
			return educationSubmitEquipment.metadata03[row] && educationSubmitEquipment.metadata03.attributes ? educationSubmitEquipment.metadata03[row] : (educationSubmitEquipment.metadata03[row] = {attributes: {'data-row': row}, ...educationSubmitEquipment.metadata03[row]});
		};
		
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationSubmitEquipment.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			educationSubmitEquipment.grid03.updateRowCount();
			educationSubmitEquipment.grid03.render();
			
			// 총 건수 표시
			//$('#educationSubmitEquipment').find('#rowCnt03').text("총 " + args.itemCount + " 건");
		});
		
		educationSubmitEquipment.dataView03.onRowsChanged.subscribe(function (e, args) {
			educationSubmitEquipment.grid03.invalidateRows(args.rows);
			educationSubmitEquipment.grid03.render();
		});
		
		educationSubmitEquipment.grid03.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationSubmitEquipment.dataView03.sort(comparer, args.sortAsc);
		});

		educationSubmitEquipment.grid03.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") educationSubmitEquipment.dataView03.items[args.row].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		educationSubmitEquipment.grid03.onRendered.subscribe(function (e, args) {
			educationSubmitEquipment.createHeaderRow03();
		});
	},

	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/education/support/equipment/applyEquipment/selectApplyEquipmentList.do",
			data : {
				s_sdate				: $("#educationSubmitEquipment").find("#s_sdate").val(),
				s_edate				: $("#educationSubmitEquipment").find("#s_edate").val(),
				s_gwajeongGb		: $("#educationSubmitEquipment").find("#s_gwajeongGb").val(),
				s_jinhaengSangtae	: $("#educationSubmitEquipment").find("#s_jinhaengSangtae").val(),
				s_name				: $("#educationSubmitEquipment").find("#s_name").val(),
			},
			success : educationSubmitEquipment.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 전체 그리드 초기화
		educationSubmitEquipment.initGridAll();
		
		educationSubmitEquipment.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationSubmitEquipment.data01.length; i++){
			educationSubmitEquipment.data01[i].stat 	= "R";
			educationSubmitEquipment.data01[i].id 		= "id_" + i;
			educationSubmitEquipment.data01[i].no 		= i + 1;
			educationSubmitEquipment.data01[i].sort 	= (educationSubmitEquipment.data01[i].sort) ? educationSubmitEquipment.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationSubmitEquipment.dataView01.beginUpdate();
		educationSubmitEquipment.dataView01.setItems(educationSubmitEquipment.data01);
		educationSubmitEquipment.dataView01.endUpdate();
		
		educationSubmitEquipment.grid01.setFocus();
		educationSubmitEquipment.grid01.invalidate();
		
		// 첫번째 Row 선택
		educationSubmitEquipment.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/education/support/equipment/applyEquipment/selectApplyEquipmentDetailList.do",
				data : item,
				success : educationSubmitEquipment.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		educationSubmitEquipment.initGrid02();
		
		educationSubmitEquipment.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationSubmitEquipment.data02.length; i++){
			educationSubmitEquipment.data02[i].stat = "R";
			educationSubmitEquipment.data02[i].id = "id_" + i;
			educationSubmitEquipment.data02[i].no = i + 1;
			educationSubmitEquipment.data02[i].sort = (educationSubmitEquipment.data02[i].sort) ? educationSubmitEquipment.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationSubmitEquipment.dataView02.beginUpdate();
		educationSubmitEquipment.dataView02.setItems(educationSubmitEquipment.data02);
		educationSubmitEquipment.dataView02.endUpdate();
		
		educationSubmitEquipment.grid02.setFocus();
		educationSubmitEquipment.grid02.invalidate();
	},

	selectList03 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/education/support/equipment/applyEquipment/selectApplyEquipmentInOutList.do",
				data : item,
				showsLoadingImage : false,
				success : educationSubmitEquipment.selectListCallback03
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback03 : function(responseData, resultList) {
		// 그리드 초기화
		educationSubmitEquipment.initGrid03();
		
		educationSubmitEquipment.data03 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationSubmitEquipment.data03.length; i++){
			educationSubmitEquipment.data03[i].stat 	= "R";
			educationSubmitEquipment.data03[i].id 		= "id_" + i;
			educationSubmitEquipment.data03[i].no 		= i + 1;
			educationSubmitEquipment.data03[i].sort 	= (educationSubmitEquipment.data03[i].sort) ? educationSubmitEquipment.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationSubmitEquipment.dataView03.beginUpdate();
		educationSubmitEquipment.dataView03.setItems(educationSubmitEquipment.data03);
		educationSubmitEquipment.dataView03.endUpdate();
		
		educationSubmitEquipment.grid03.setFocus();
		educationSubmitEquipment.grid03.invalidate();
	},

	//---------------------------------------------------
	// 불출처리
	//---------------------------------------------------
	batch : function() {
		var item = {
			s_userId : $("#educationSubmitEquipment").find("#s_userId").val(),
			s_userNm : $("#educationSubmitEquipment").find("#s_userNm").val(),
			sincheongNo : educationSubmitEquipment.grid01.data.items[educationSubmitEquipment.grid01.activeRow].sincheongNo,
			userId		: "${LoginUserVO.userId}",
			userNm		: "${LoginUserVO.userNm}",
			jikchaekCd	: "${LoginUserVO.jikchaekCd}",
			gyegeupCd	: "${LoginUserVO.gyegeupCd}",
			buseoCd		: "${LoginUserVO.buseoCd}",
		}
		
		if (educationSubmitEquipment.grid01.data.items.length == 0) {
			warningModal.show("확인", "조회된 자료가 없습니다.");
			return;
		}
		if (educationSubmitEquipment.grid02.data.items.length == 0) {
			warningModal.show("확인", "조회된 자료가 없습니다.");
			return;
		}
		
		if (item.userId == "" || item.userNm == "") {
			warningModal.show("확인", "수령관을 올바르게 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#educationSubmitEquipment').find('#s_userId').focus();
			});
			return;
		}
		
		confirmModal.show("저장확인", "장비불출 처리하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/support/equipment/submitEquipmentMng/saveBatch.do",
				data : item,
				success : educationSubmitEquipment.batchCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	batchCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			educationSubmitEquipment.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// 불출처리 : 수령관 검색
	//---------------------------------------------------
	searchUser : function() {
		// 성명 입력값 있으면 사용자 검색창 조회조건 설정
		if ($('#educationSubmitEquipment').find('#s_userId').val().trim() != "") {
			$("#searchUserModal").find("#s_userNm").val($('#educationSubmitEquipment').find('#s_userId').val().trim());
		}

		// 부서검색 모달 열기
		openModalPopup("searchUserModal");
		
		$("#searchUserModal").find(".confirm").off("click").on("click", function() {
			if (!searchUserModal.setReturnItem()) return;
			
			$('#educationSubmitEquipment').find('#s_userId').val(searchUserModal.returnItem.userId);
			$('#educationSubmitEquipment').find('#s_userNm').val(searchUserModal.returnItem.userNm);
			
			closeModalPopup("searchUserModal");
		});
	},

	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (educationSubmitEquipment.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("교육장비-교보재신청현황", educationSubmitEquipment.grid01.getColumns(), educationSubmitEquipment.dataView01.getItems(), educationSubmitEquipment.menuInfo);
		}
	},
};
</script>
