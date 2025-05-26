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

<div class="page-content" id="supportSubmitEquipment" style="padding: 0.25rem 3px 3px 3px">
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
				<div class="col-sm d-flex" id="supportSubmitEquipment-myContainer01">
					<div id="supportSubmitEquipment-myGrid01" class="slick-container alpine-theme"></div>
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
						<div class="col-sm d-flex" id="supportSubmitEquipment-myContainer02">
							<div id="supportSubmitEquipment-myGrid02" class="slick-container alpine-theme"></div>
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
						<div class="col-sm d-flex" id="supportSubmitEquipment-myContainer03">
							<div id="supportSubmitEquipment-myGrid03" class="slick-container alpine-theme"></div>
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
	supportSubmitEquipment.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#supportSubmitEquipment').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#supportSubmitEquipment').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,optionLabel : "과정구분 선택"
	});
	// 진행상태
    $('#supportSubmitEquipment').find('#s_jinhaengSangtae').setCommonCodeList({
	     daeCd       : 'ES120'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "진행상태 선택"
	    ,defaultValue: "02"	// 승인
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supportSubmitEquipment.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 불출처리: 수령관 input 엔터키
	$('#supportSubmitEquipment').find("#s_userId").on("keydown", function(e) {
		// 사용자 검색 실행
		if (e.keyCode == 13) supportSubmitEquipment.searchUser();
	});
	// 불출처리: 수령관 검색 버튼
	$('#supportSubmitEquipment').find("#s_btnSearchUser").on("click", function(e) {
		// 사용자 검색 실행
		supportSubmitEquipment.searchUser();
	});

	// 조회
	$('#supportSubmitEquipment').find("#btnSelect01").on("click", function() {
		supportSubmitEquipment.selectList01();
	});
	// 엑셀
	$('#supportSubmitEquipment').find("#btnExcel01").on("click", function() {
		supportSubmitEquipment.excel01();
	});
	// 불출처리
	$('#supportSubmitEquipment').find("#btnBatch").on("click", function() {
		supportSubmitEquipment.batch();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supportSubmitEquipment.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var supportSubmitEquipment = {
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
		var header = supportSubmitEquipment.grid01.getHeader();
	    var headerColumnWidthDiff = supportSubmitEquipment.grid01.getHeaderColumnWidthDiff();
	    const columns = supportSubmitEquipment.grid01.getColumns();

		var preHeaderPanelElm = supportSubmitEquipment.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${supportSubmitEquipment.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#supportSubmitEquipment").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#supportSubmitEquipment").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ supportSubmitEquipment.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ supportSubmitEquipment.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ supportSubmitEquipment.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	createHeaderRow03 : function() {
		var header = supportSubmitEquipment.grid03.getHeader();
	    var headerColumnWidthDiff = supportSubmitEquipment.grid03.getHeaderColumnWidthDiff();
	    const columns = supportSubmitEquipment.grid03.getColumns();

		var preHeaderPanelElm = supportSubmitEquipment.grid03.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${supportSubmitEquipment.grid03.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#supportSubmitEquipment").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#supportSubmitEquipment").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ supportSubmitEquipment.grid03.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ supportSubmitEquipment.grid03.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ supportSubmitEquipment.grid03.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		supportSubmitEquipment.initGrid01();
		supportSubmitEquipment.initGrid02();
		supportSubmitEquipment.initGrid03();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supportSubmitEquipment.dataView01) supportSubmitEquipment.dataView01.destroy();
		if (supportSubmitEquipment.grid01) supportSubmitEquipment.grid01.destroy();

		supportSubmitEquipment.columns01 = [
		  	{id: "no"					,name: "No."		,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sincheongDt"			,name: "신청일자"		,field: "sincheongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jakseongNm"			,name: "신청자"		,field: "jakseongNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jakseongBuseoNm"		,name: "소속부서"		,field: "jakseongBuseoNm"	,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "hunryeonGwajeongNm"	,name: "과정구분"		,field: "hunryeonGwajeongNm",minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jangbiNm"				,name: "장비/교보재명"	,field: "jangbiNm"			,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,formatter: supportSubmitEquipment.TaskNameFormatter01},
		  	{id: "suryang"				,name: "수량"			,field: "suryang"			,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false},
		  	{id: "sayongStartF"			,name: "시작일자"		,field: "sayongStartF"		,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "사용기간"	,columnGroupText: "사용기간"	,headerColspan: true},
		  	{id: "sayongEndF"			,name: "종료일자"		,field: "sayongEndF"		,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "사용기간"	,columnGroupText: "사용기간"	,headerColspan: true},
		  	{id: "yongdo"				,name: "사용용도"		,field: "yongdo"			,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jinhaengSangtaeNm"	,name: "진행상태"		,field: "jinhaengSangtaeNm"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sayu"					,name: "반려사유"		,field: "sayu"				,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supportSubmitEquipment.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supportSubmitEquipment.grid01 = new Slick.Grid("#supportSubmitEquipment-myGrid01", supportSubmitEquipment.dataView01, supportSubmitEquipment.columns01, supportSubmitEquipment.options01);
		supportSubmitEquipment.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supportSubmitEquipment.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supportSubmitEquipment-myContainer01', // DOM element selector, can be an ID or a class name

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
		supportSubmitEquipment.grid01.registerPlugin(supportSubmitEquipment.resizer01);
	  	
		// 총 건수 초기화
	    $('#supportSubmitEquipment').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportSubmitEquipment.createHeaderRow01) supportSubmitEquipment.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportSubmitEquipment.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supportSubmitEquipment.grid01.updateRowCount();
			supportSubmitEquipment.grid01.render();
			
			// 총 건수 표시
			$('#supportSubmitEquipment').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		supportSubmitEquipment.dataView01.onRowsChanged.subscribe(function (e, args) {
			supportSubmitEquipment.grid01.invalidateRows(args.rows);
			supportSubmitEquipment.grid01.render();
		});
		
		supportSubmitEquipment.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportSubmitEquipment.dataView01.sort(comparer, args.sortAsc);
		});

		supportSubmitEquipment.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supportSubmitEquipment.dataView01.items[args.row].stat = "U";
		});

		supportSubmitEquipment.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = supportSubmitEquipment.dataView01.getItem(args.rows[0]);
			
			// 진행상태에 따라 처리
			if (item.jinhaengSangtae == "02") {
				// 승인
				$("#supportSubmitEquipment").find("#btnBatch").attr("disabled", false);	// 일괄처리 버튼 활성화
			} else {
				$("#supportSubmitEquipment").find("#btnBatch").attr("disabled", true);	// 일괄처리 버튼 비활성화
			}
			
			// 수령관 정보 설정
			$("#supportSubmitEquipment").find("#s_userId").val(item.jakseongId);
			$("#supportSubmitEquipment").find("#s_userNm").val(item.jakseongNm);
			
			// 교육장비/교보재 상세내역, 수령 및 반납 정보 조회
			setTimeout(function() {
				supportSubmitEquipment.selectList02(item);
				supportSubmitEquipment.selectList03(item);
			}, 100);
		});

		// 헤더 grouping 관련 다시 그리기
		supportSubmitEquipment.grid01.onRendered.subscribe(function (e, args) {
			supportSubmitEquipment.createHeaderRow01();
		});

		// 더블클릭 이벤트 처리
		supportSubmitEquipment.grid01.onDblClick.subscribe(function (e, args) {
			var item = supportSubmitEquipment.dataView01.getItem(args.row);
		});

		// 클릭 이벤트 처리
		supportSubmitEquipment.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supportSubmitEquipment.grid01.getEditController().commitCurrentEdit();

			var item = supportSubmitEquipment.dataView01.getItem(args.row);
	    	    	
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
		if (supportSubmitEquipment.dataView02) supportSubmitEquipment.dataView02.destroy();
		if (supportSubmitEquipment.grid02) supportSubmitEquipment.grid02.destroy();

		supportSubmitEquipment.columns02 = [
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
		supportSubmitEquipment.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		supportSubmitEquipment.grid02 = new Slick.Grid("#supportSubmitEquipment-myGrid02", supportSubmitEquipment.dataView02, supportSubmitEquipment.columns02, supportSubmitEquipment.options02);
		supportSubmitEquipment.grid02.setSelectionModel(new Slick.RowSelectionModel());

		supportSubmitEquipment.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#supportSubmitEquipment-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		supportSubmitEquipment.grid02.registerPlugin(supportSubmitEquipment.resizer02);
		
		// 총 건수 초기화
	    //$('#supportSubmitEquipment').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportSubmitEquipment.createHeaderRow02) supportSubmitEquipment.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportSubmitEquipment.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			supportSubmitEquipment.grid02.updateRowCount();
			supportSubmitEquipment.grid02.render();
			
			// 총 건수 표시
			//$('#supportSubmitEquipment').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		supportSubmitEquipment.dataView02.onRowsChanged.subscribe(function (e, args) {
			supportSubmitEquipment.grid02.invalidateRows(args.rows);
			supportSubmitEquipment.grid02.render();
		});
		
		supportSubmitEquipment.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportSubmitEquipment.dataView02.sort(comparer, args.sortAsc);
		});

		supportSubmitEquipment.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supportSubmitEquipment.dataView02.items[args.row].stat = "U";
		});
		
		// 클릭 이벤트 처리
		supportSubmitEquipment.grid02.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supportSubmitEquipment.grid02.getEditController().commitCurrentEdit();
		});
	},
	
	//---------------------------------------------------
	// grid03, dataView03 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (supportSubmitEquipment.dataView03) supportSubmitEquipment.dataView03.destroy();
		if (supportSubmitEquipment.grid03) supportSubmitEquipment.grid03.destroy();

		supportSubmitEquipment.columns03 = [
		  	{id: "gbNm"		,name: "구분"		,field: "gbNm"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,columnGroup: "구분"	,columnGroupText: "구분"	,headerColspan: true	,formatter: supportSubmitEquipment.TaskNameFormatter03},
		  	{id: "titleNm"	,name: "구분명"	,field: "titleNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "구분"	,columnGroupText: "구분"	,headerColspan: true},
		  	{id: "cheoriNm"	,name: "성명"		,field: "cheoriNm"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "cheoriDt"	,name: "일시"		,field: "cheoriDt"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supportSubmitEquipment.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
		supportSubmitEquipment.grid03 = new Slick.Grid("#supportSubmitEquipment-myGrid03", supportSubmitEquipment.dataView03, supportSubmitEquipment.columns03, supportSubmitEquipment.options03);
		supportSubmitEquipment.grid03.setSelectionModel(new Slick.RowSelectionModel());

		supportSubmitEquipment.resizer03 = new Slick.Plugins.Resizer({
	    	container: '#supportSubmitEquipment-myContainer03', // DOM element selector, can be an ID or a class name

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
		supportSubmitEquipment.grid03.registerPlugin(supportSubmitEquipment.resizer03);
	  	
		// 총 건수 초기화
	    //$('#supportSubmitEquipment').find('#rowCnt03').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportSubmitEquipment.createHeaderRow03) supportSubmitEquipment.createHeaderRow03();	    

		//---------------------------------------------------
		// rowspan 처리
		//---------------------------------------------------
		supportSubmitEquipment.metadata03 = {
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
		supportSubmitEquipment.dataView03.getItemMetadata = (row) => {
			return supportSubmitEquipment.metadata03[row] && supportSubmitEquipment.metadata03.attributes ? supportSubmitEquipment.metadata03[row] : (supportSubmitEquipment.metadata03[row] = {attributes: {'data-row': row}, ...supportSubmitEquipment.metadata03[row]});
		};
		
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportSubmitEquipment.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			supportSubmitEquipment.grid03.updateRowCount();
			supportSubmitEquipment.grid03.render();
			
			// 총 건수 표시
			//$('#supportSubmitEquipment').find('#rowCnt03').text("총 " + args.itemCount + " 건");
		});
		
		supportSubmitEquipment.dataView03.onRowsChanged.subscribe(function (e, args) {
			supportSubmitEquipment.grid03.invalidateRows(args.rows);
			supportSubmitEquipment.grid03.render();
		});
		
		supportSubmitEquipment.grid03.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportSubmitEquipment.dataView03.sort(comparer, args.sortAsc);
		});

		supportSubmitEquipment.grid03.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supportSubmitEquipment.dataView03.items[args.row].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		supportSubmitEquipment.grid03.onRendered.subscribe(function (e, args) {
			supportSubmitEquipment.createHeaderRow03();
		});
	},

	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/equipment/applyEquipment/selectApplyEquipmentList.do",
			data : {
				s_sdate				: $("#supportSubmitEquipment").find("#s_sdate").val(),
				s_edate				: $("#supportSubmitEquipment").find("#s_edate").val(),
				s_gwajeongGb		: $("#supportSubmitEquipment").find("#s_gwajeongGb").val(),
				s_jinhaengSangtae	: $("#supportSubmitEquipment").find("#s_jinhaengSangtae").val(),
				s_name				: $("#supportSubmitEquipment").find("#s_name").val(),
			},
			success : supportSubmitEquipment.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 전체 그리드 초기화
		supportSubmitEquipment.initGridAll();
		
		supportSubmitEquipment.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportSubmitEquipment.data01.length; i++){
			supportSubmitEquipment.data01[i].stat 	= "R";
			supportSubmitEquipment.data01[i].id 		= "id_" + i;
			supportSubmitEquipment.data01[i].no 		= i + 1;
			supportSubmitEquipment.data01[i].sort 	= (supportSubmitEquipment.data01[i].sort) ? supportSubmitEquipment.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supportSubmitEquipment.dataView01.beginUpdate();
		supportSubmitEquipment.dataView01.setItems(supportSubmitEquipment.data01);
		supportSubmitEquipment.dataView01.endUpdate();
		
		supportSubmitEquipment.grid01.setFocus();
		supportSubmitEquipment.grid01.invalidate();
		
		// 첫번째 Row 선택
		supportSubmitEquipment.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/support/support/equipment/applyEquipment/selectApplyEquipmentDetailList.do",
				data : item,
				success : supportSubmitEquipment.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		supportSubmitEquipment.initGrid02();
		
		supportSubmitEquipment.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportSubmitEquipment.data02.length; i++){
			supportSubmitEquipment.data02[i].stat = "R";
			supportSubmitEquipment.data02[i].id = "id_" + i;
			supportSubmitEquipment.data02[i].no = i + 1;
			supportSubmitEquipment.data02[i].sort = (supportSubmitEquipment.data02[i].sort) ? supportSubmitEquipment.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supportSubmitEquipment.dataView02.beginUpdate();
		supportSubmitEquipment.dataView02.setItems(supportSubmitEquipment.data02);
		supportSubmitEquipment.dataView02.endUpdate();
		
		supportSubmitEquipment.grid02.setFocus();
		supportSubmitEquipment.grid02.invalidate();
	},

	selectList03 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/support/support/equipment/applyEquipment/selectApplyEquipmentInOutList.do",
				data : item,
				showsLoadingImage : false,
				success : supportSubmitEquipment.selectListCallback03
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback03 : function(responseData, resultList) {
		// 그리드 초기화
		supportSubmitEquipment.initGrid03();
		
		supportSubmitEquipment.data03 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportSubmitEquipment.data03.length; i++){
			supportSubmitEquipment.data03[i].stat 	= "R";
			supportSubmitEquipment.data03[i].id 		= "id_" + i;
			supportSubmitEquipment.data03[i].no 		= i + 1;
			supportSubmitEquipment.data03[i].sort 	= (supportSubmitEquipment.data03[i].sort) ? supportSubmitEquipment.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supportSubmitEquipment.dataView03.beginUpdate();
		supportSubmitEquipment.dataView03.setItems(supportSubmitEquipment.data03);
		supportSubmitEquipment.dataView03.endUpdate();
		
		supportSubmitEquipment.grid03.setFocus();
		supportSubmitEquipment.grid03.invalidate();
	},

	//---------------------------------------------------
	// 불출처리
	//---------------------------------------------------
	batch : function() {
		var item = {
			s_userId : $("#supportSubmitEquipment").find("#s_userId").val(),
			s_userNm : $("#supportSubmitEquipment").find("#s_userNm").val(),
			sincheongNo : supportSubmitEquipment.grid01.data.items[supportSubmitEquipment.grid01.activeRow].sincheongNo,
			userId		: "${LoginUserVO.userId}",
			userNm		: "${LoginUserVO.userNm}",
			jikchaekCd	: "${LoginUserVO.jikchaekCd}",
			gyegeupCd	: "${LoginUserVO.gyegeupCd}",
			buseoCd		: "${LoginUserVO.buseoCd}",
		}
		
		if (supportSubmitEquipment.grid01.data.items.length == 0) {
			warningModal.show("확인", "조회된 자료가 없습니다.");
			return;
		}
		if (supportSubmitEquipment.grid02.data.items.length == 0) {
			warningModal.show("확인", "조회된 자료가 없습니다.");
			return;
		}
		
		if (item.userId == "" || item.userNm == "") {
			warningModal.show("확인", "수령관을 올바르게 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#supportSubmitEquipment').find('#s_userId').focus();
			});
			return;
		}
		
		confirmModal.show("저장확인", "장비불출 처리하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/support/support/equipment/submitEquipmentMng/saveBatch.do",
				data : item,
				success : supportSubmitEquipment.batchCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	batchCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supportSubmitEquipment.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// 불출처리 : 수령관 검색
	//---------------------------------------------------
	searchUser : function() {
		// 성명 입력값 있으면 사용자 검색창 조회조건 설정
		if ($('#supportSubmitEquipment').find('#s_userId').val().trim() != "") {
			$("#searchUserModal").find("#s_userNm").val($('#supportSubmitEquipment').find('#s_userId').val().trim());
		}

		// 부서검색 모달 열기
		openModalPopup("searchUserModal");
		
		$("#searchUserModal").find(".confirm").off("click").on("click", function() {
			if (!searchUserModal.setReturnItem()) return;
			
			$('#supportSubmitEquipment').find('#s_userId').val(searchUserModal.returnItem.userId);
			$('#supportSubmitEquipment').find('#s_userNm').val(searchUserModal.returnItem.userNm);
			
			closeModalPopup("searchUserModal");
		});
	},

	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (supportSubmitEquipment.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("교육장비-교보재신청현황", supportSubmitEquipment.grid01.getColumns(), supportSubmitEquipment.dataView01.getItems(), supportSubmitEquipment.menuInfo);
		}
	},
};
</script>
