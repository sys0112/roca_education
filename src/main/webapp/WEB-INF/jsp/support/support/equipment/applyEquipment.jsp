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

<!-- 교육장비/교보재 사용신청 모달 -->
<jsp:include page="./popup/writeApplyEquipmentPopup.jsp" />

<div class="page-content" id="supportApplyEquipment" style="padding: 0.25rem 3px 3px 3px">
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
					<div class="input-group input-group-sm d-flex flex-a-c ">
						<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_sdate" id="s_sdate" title="신청시작일자" />
						&nbsp;~&nbsp;
						<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_edate" id="s_edate" title="신청종료일자" />
					</div>
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm text-center" name="s_jakseongId" id="s_jakseongId" title="사용자ID" readonly />
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm text-center" name="s_name" id="s_name" title="사용자명" disabled />
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm text-center" name="s_jikgeup" id="s_jikgeup" title="직급" disabled />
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
					<div class="ms-1">교육장비/교보재 신청현황</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규신청</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center mb-2">
				<div class="col-sm d-flex" id="supportApplyEquipment-myContainer01">
					<div id="supportApplyEquipment-myGrid01" class="slick-container alpine-theme"></div>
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
						<div class="col-sm d-flex" id="supportApplyEquipment-myContainer02">
							<div id="supportApplyEquipment-myGrid02" class="slick-container alpine-theme"></div>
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
						<div class="col-sm d-flex" id="supportApplyEquipment-myContainer03">
							<div id="supportApplyEquipment-myGrid03" class="slick-container alpine-theme"></div>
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
	supportApplyEquipment.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#supportApplyEquipment').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 초기값 설정
	//---------------------------------------------------
//    $('#supportApplyEquipment').find('#s_sdate').val("2020-03-01");
//   $('#supportApplyEquipment').find('#s_edate').val("${SYSDATE}");
//    $('#supportApplyEquipment').find('#s_jakseongId').val("0614231");

	$('#supportApplyEquipment').find('#s_sdate').val("${fn:substring(SYSDATE, 0, 8)}01");
    $('#supportApplyEquipment').find('#s_edate').val("${SYSDATE}");
    $('#supportApplyEquipment').find('#s_jakseongId').val("${LoginUserVO.userId}");
    $('#supportApplyEquipment').find('#s_name').val("${LoginUserVO.userNm}");
    $('#supportApplyEquipment').find('#s_jikgeup').val("${LoginUserVO.gyegeupNm}");

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supportApplyEquipment.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$('#supportApplyEquipment').find("#btnSelect01").on("click", function() {
		supportApplyEquipment.selectList01();
	});
	// 엑셀
	$('#supportApplyEquipment').find("#btnExcel01").on("click", function() {
		supportApplyEquipment.excel01();
	});
	// 신청
	$('#supportApplyEquipment').find("#btnAdd01").on("click", function() {
		supportApplyEquipment.rowAdd01();
	});
	// 삭제
	$('#supportApplyEquipment').find("#btnDelete01").on("click", function() {
		supportApplyEquipment.rowDelete01();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supportApplyEquipment.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var supportApplyEquipment = {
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
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
		enableCellRowSpan: true,
	},
	metadata03 : {},

	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow03 : function() {
		var header = supportApplyEquipment.grid03.getHeader();
	    var headerColumnWidthDiff = supportApplyEquipment.grid03.getHeaderColumnWidthDiff();
	    const columns = supportApplyEquipment.grid03.getColumns();

		var preHeaderPanelElm = supportApplyEquipment.grid03.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${supportApplyEquipment.grid03.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#supportApplyEquipment").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#supportApplyEquipment").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ supportApplyEquipment.grid03.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ supportApplyEquipment.grid03.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ supportApplyEquipment.grid03.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		supportApplyEquipment.initGrid01();
		supportApplyEquipment.initGrid02();
		supportApplyEquipment.initGrid03();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supportApplyEquipment.dataView01) supportApplyEquipment.dataView01.destroy();
		if (supportApplyEquipment.grid01) supportApplyEquipment.grid01.destroy();

		supportApplyEquipment.columns01 = [
		  	{id: "no"					,name: "No."		,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sincheongDt"			,name: "신청일자"		,field: "sincheongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jakseongNm"			,name: "신청자"		,field: "jakseongNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jakseongBuseoNm"		,name: "소속부서"		,field: "jakseongBuseoNm"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "hunryeonGwajeongNm"	,name: "과정구분"		,field: "hunryeonGwajeongNm",minWidth: 150	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jangbiNm"				,name: "장비/교보재명"	,field: "jangbiNm"			,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,formatter: supportApplyEquipment.TaskNameFormatter01},
		  	{id: "suryang"				,name: "수량"			,field: "suryang"			,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false},
		  	{id: "yongdo"				,name: "용도"			,field: "yongdo"			,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jinhaengSangtaeNm"	,name: "진행상태"		,field: "jinhaengSangtaeNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supportApplyEquipment.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supportApplyEquipment.grid01 = new Slick.Grid("#supportApplyEquipment-myGrid01", supportApplyEquipment.dataView01, supportApplyEquipment.columns01, supportApplyEquipment.options01);
		supportApplyEquipment.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supportApplyEquipment.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supportApplyEquipment-myContainer01', // DOM element selector, can be an ID or a class name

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
		supportApplyEquipment.grid01.registerPlugin(supportApplyEquipment.resizer01);
	  	
		// 총 건수 초기화
	    $('#supportApplyEquipment').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportApplyEquipment.createHeaderRow01) supportApplyEquipment.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportApplyEquipment.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supportApplyEquipment.grid01.updateRowCount();
			supportApplyEquipment.grid01.render();
			
			// 총 건수 표시
			$('#supportApplyEquipment').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		supportApplyEquipment.dataView01.onRowsChanged.subscribe(function (e, args) {
			supportApplyEquipment.grid01.invalidateRows(args.rows);
			supportApplyEquipment.grid01.render();
		});
		
		supportApplyEquipment.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportApplyEquipment.dataView01.sort(comparer, args.sortAsc);
		});

		supportApplyEquipment.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supportApplyEquipment.dataView01.items[args.row].stat = "U";
		});

		supportApplyEquipment.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = supportApplyEquipment.dataView01.getItem(args.rows[0]);
			
			// 교육장비/교보재 상세내역, 수령 및 반납 정보 조회
			setTimeout(function() {
				supportApplyEquipment.selectList02(item);
				supportApplyEquipment.selectList03(item);
			}, 100);
		});
		
		// 클릭 이벤트 처리
		supportApplyEquipment.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supportApplyEquipment.grid01.getEditController().commitCurrentEdit();

			var item = supportApplyEquipment.dataView01.getItem(args.row);
	    	    	
	    	// 장비/교보재명
	    	if (args.cell == 5) {
	    		//---------------------------------------------------
	    		// 교육장비/교보재 사용신청 상세보기 팝업
	    		//---------------------------------------------------
	    		// 파라미터 설정
	    		item.stat = "U";
	    		writeApplyEquipmentModal.paramItem = item;

	    		// 교육장비/교보재 사용신청 모달 열기
	    		openModalPopup("writeApplyEquipmentModal");
	    	}
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (supportApplyEquipment.dataView02) supportApplyEquipment.dataView02.destroy();
		if (supportApplyEquipment.grid02) supportApplyEquipment.grid02.destroy();

		supportApplyEquipment.columns02 = [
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
		supportApplyEquipment.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		supportApplyEquipment.grid02 = new Slick.Grid("#supportApplyEquipment-myGrid02", supportApplyEquipment.dataView02, supportApplyEquipment.columns02, supportApplyEquipment.options02);
		supportApplyEquipment.grid02.setSelectionModel(new Slick.RowSelectionModel());

		supportApplyEquipment.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#supportApplyEquipment-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		supportApplyEquipment.grid02.registerPlugin(supportApplyEquipment.resizer02);
		
		// 총 건수 초기화
	    //$('#supportApplyEquipment').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportApplyEquipment.createHeaderRow02) supportApplyEquipment.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportApplyEquipment.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			supportApplyEquipment.grid02.updateRowCount();
			supportApplyEquipment.grid02.render();
			
			// 총 건수 표시
			//$('#supportApplyEquipment').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		supportApplyEquipment.dataView02.onRowsChanged.subscribe(function (e, args) {
			supportApplyEquipment.grid02.invalidateRows(args.rows);
			supportApplyEquipment.grid02.render();
		});
		
		supportApplyEquipment.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportApplyEquipment.dataView02.sort(comparer, args.sortAsc);
		});

		supportApplyEquipment.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supportApplyEquipment.dataView02.items[args.row].stat = "U";
		});
		
		// 클릭 이벤트 처리
		supportApplyEquipment.grid02.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supportApplyEquipment.grid02.getEditController().commitCurrentEdit();
		});
	},
	
	//---------------------------------------------------
	// grid03, dataView03 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (supportApplyEquipment.dataView03) supportApplyEquipment.dataView03.destroy();
		if (supportApplyEquipment.grid03) supportApplyEquipment.grid03.destroy();

		supportApplyEquipment.columns03 = [
		  	{id: "gbNm"		,name: "구분"		,field: "gbNm"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,columnGroup: "구분"	,columnGroupText: "구분"	,headerColspan: true	,formatter: supportApplyEquipment.TaskNameFormatter03},
		  	{id: "titleNm"	,name: "구분명"	,field: "titleNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "구분"	,columnGroupText: "구분"	,headerColspan: true},
		  	{id: "cheoriNm"	,name: "성명"		,field: "cheoriNm"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "cheoriDt"	,name: "일시"		,field: "cheoriDt"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supportApplyEquipment.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
		supportApplyEquipment.grid03 = new Slick.Grid("#supportApplyEquipment-myGrid03", supportApplyEquipment.dataView03, supportApplyEquipment.columns03, supportApplyEquipment.options03);
		supportApplyEquipment.grid03.setSelectionModel(new Slick.RowSelectionModel());

		supportApplyEquipment.resizer03 = new Slick.Plugins.Resizer({
	    	container: '#supportApplyEquipment-myContainer03', // DOM element selector, can be an ID or a class name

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
		supportApplyEquipment.grid03.registerPlugin(supportApplyEquipment.resizer03);
	  	
		// 총 건수 초기화
	    //$('#supportApplyEquipment').find('#rowCnt03').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportApplyEquipment.createHeaderRow03) supportApplyEquipment.createHeaderRow03();	    

		//---------------------------------------------------
		// rowspan 처리
		//---------------------------------------------------
		supportApplyEquipment.metadata03 = {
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
		supportApplyEquipment.dataView03.getItemMetadata = (row) => {
			return supportApplyEquipment.metadata03[row] && supportApplyEquipment.metadata03.attributes ? supportApplyEquipment.metadata03[row] : (supportApplyEquipment.metadata03[row] = {attributes: {'data-row': row}, ...supportApplyEquipment.metadata03[row]});
		};
		
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportApplyEquipment.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			supportApplyEquipment.grid03.updateRowCount();
			supportApplyEquipment.grid03.render();
			
			// 총 건수 표시
			//$('#supportApplyEquipment').find('#rowCnt03').text("총 " + args.itemCount + " 건");
		});
		
		supportApplyEquipment.dataView03.onRowsChanged.subscribe(function (e, args) {
			supportApplyEquipment.grid03.invalidateRows(args.rows);
			supportApplyEquipment.grid03.render();
		});
		
		supportApplyEquipment.grid03.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportApplyEquipment.dataView03.sort(comparer, args.sortAsc);
		});

		supportApplyEquipment.grid03.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supportApplyEquipment.dataView03.items[args.row].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		supportApplyEquipment.grid03.onRendered.subscribe(function (e, args) {
			supportApplyEquipment.createHeaderRow03();
		});
	},

	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/equipment/applyEquipment/selectApplyEquipmentList.do",
			data : {
				s_sdate		: $("#supportApplyEquipment").find("#s_sdate").val(),
				s_edate		: $("#supportApplyEquipment").find("#s_edate").val(),
				s_jakseongId: $("#supportApplyEquipment").find("#s_jakseongId").val(),
			},
			success : supportApplyEquipment.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 전체 그리드 초기화
		supportApplyEquipment.initGridAll();
		
		supportApplyEquipment.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportApplyEquipment.data01.length; i++){
			supportApplyEquipment.data01[i].stat 	= "R";
			supportApplyEquipment.data01[i].id 		= "id_" + i;
			supportApplyEquipment.data01[i].no 		= i + 1;
			supportApplyEquipment.data01[i].sort 	= (supportApplyEquipment.data01[i].sort) ? supportApplyEquipment.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supportApplyEquipment.dataView01.beginUpdate();
		supportApplyEquipment.dataView01.setItems(supportApplyEquipment.data01);
		supportApplyEquipment.dataView01.endUpdate();
		
		supportApplyEquipment.grid01.setFocus();
		supportApplyEquipment.grid01.invalidate();
		
		// 첫번째 Row 선택
		supportApplyEquipment.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/support/support/equipment/applyEquipment/selectApplyEquipmentDetailList.do",
				data : item,
				success : supportApplyEquipment.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		supportApplyEquipment.initGrid02();
		
		supportApplyEquipment.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportApplyEquipment.data02.length; i++){
			supportApplyEquipment.data02[i].stat = "R";
			supportApplyEquipment.data02[i].id = "id_" + i;
			supportApplyEquipment.data02[i].no = i + 1;
			supportApplyEquipment.data02[i].sort = (supportApplyEquipment.data02[i].sort) ? supportApplyEquipment.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supportApplyEquipment.dataView02.beginUpdate();
		supportApplyEquipment.dataView02.setItems(supportApplyEquipment.data02);
		supportApplyEquipment.dataView02.endUpdate();
		
		supportApplyEquipment.grid02.setFocus();
		supportApplyEquipment.grid02.invalidate();
	},

	selectList03 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/support/support/equipment/applyEquipment/selectApplyEquipmentInOutList.do",
				data : item,
				showsLoadingImage : false,
				success : supportApplyEquipment.selectListCallback03
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback03 : function(responseData, resultList) {
		// 그리드 초기화
		supportApplyEquipment.initGrid03();
		
		supportApplyEquipment.data03 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportApplyEquipment.data03.length; i++){
			supportApplyEquipment.data03[i].stat 	= "R";
			supportApplyEquipment.data03[i].id 		= "id_" + i;
			supportApplyEquipment.data03[i].no 		= i + 1;
			supportApplyEquipment.data03[i].sort 	= (supportApplyEquipment.data03[i].sort) ? supportApplyEquipment.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supportApplyEquipment.dataView03.beginUpdate();
		supportApplyEquipment.dataView03.setItems(supportApplyEquipment.data03);
		supportApplyEquipment.dataView03.endUpdate();
		
		supportApplyEquipment.grid03.setFocus();
		supportApplyEquipment.grid03.invalidate();
	},

	//---------------------------------------------------
	// Row 추가 (신청)
	//---------------------------------------------------
	rowAdd01 : function() {
		// 파라미터 설정
		var item = {
			stat				: "C",
			sincheongDt			: "${SYSDATE}",
			jakseongId			: "${LoginUserVO.userId}",
			jakseongNm			: "${LoginUserVO.userNm}",
			jakseongBuseoCd		: "${LoginUserVO.buseoCd}",
			jakseongBuseoNm		: "${LoginUserVO.buseoNm}",
		};
		writeApplyEquipmentModal.paramItem = item;
		
		// 교육장비/교보재 신청 모달 열기
		openModalPopup("writeApplyEquipmentModal");
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supportApplyEquipment.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supportApplyEquipment.grid01.activeRow === undefined || supportApplyEquipment.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supportApplyEquipment.grid01.getEditController().commitCurrentEdit();
			
			var activeRow = supportApplyEquipment.grid01.activeRow;
			
			confirmModal.show("삭제확인", "선택하신 교육장비/교보재 신청서를 삭제하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/support/support/equipment/applyEquipment/deleteApplyEquipment.do",
					data : supportApplyEquipment.grid01.data.items[activeRow],
					success : supportApplyEquipment.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supportApplyEquipment.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (supportApplyEquipment.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("교육장비-교보재신청현황", supportApplyEquipment.grid01.getColumns(), supportApplyEquipment.dataView01.getItems(), supportApplyEquipment.menuInfo);
		}
	},
};
</script>
