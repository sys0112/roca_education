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

<!-- 교범 등록 및 수정 모달 -->
<jsp:include page="./popup/writeManualMngPopup.jsp" />

<!-- 교범 분할처리 모달 -->
<jsp:include page="./popup/divideManualMngPopup.jsp" />

<div class="page-content" id="educationManualMng" style="padding: 0.25rem 3px 3px 3px">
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
			<div class="row align-items-center mb-1">
				<div class="col-sm-2">
					<select class="form-select form-select-sm" name="s_gyobeomGb" id="s_gyobeomGb" title="교범구분 선택"></select>
				</div>
				<div class="col-sm-2">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gyobeomBunryuCd" title="교범분류 선택"></select>
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="교범명/번호 입력..." name="s_name" id="s_name" title="교범명/번호 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_jaryoSangtae" id="s_jaryoSangtae" title="교범상태 선택"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
				</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm-2">
					<input type="text" class="form-control form-control-sm" placeholder="저작자 입력..." name="s_jeoja" id="s_jeoja" title="저작자 입력" />
				</div>
				<div class="col-sm-2">
					<input type="text" class="form-control form-control-sm" placeholder="발행자 입력..." name="s_bahaengja" id="s_bahaengja" title="발행자 입력" />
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
					<div class="ms-1">교범 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDiscard"><i class="bx bx-trash"></i>폐기처리</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDivide"><i class="bx bx-trim"></i>분할처리</button>
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="educationManualMng-myContainer01">
					<div id="educationManualMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="educationManualMng-pagination01" class="tui-pagination"></div>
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
	educationManualMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#educationManualMng').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 교범구분
    $('#educationManualMng').find('#s_gyobeomGb').setCommonCodeList({
	     daeCd       : 'ES010'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교범구분 선택"
	});
	// 교범분류
    $('#educationManualMng').find('#s_gyobeomBunryuCd').setCommonCodeList({
        url  	     : contextRoot + "/education/support/manual/registManualClass/selectManualClassList.do"
        ,valueField  : 'gyobeomBunryuCd'
        ,labelField  : 'gyobeomBunryuNm'
        ,s_gyobeomGb : $('#educationManualMng').find("#s_gyobeomGb").val()
	    ,optionLabel : "교범분류 선택"
	});
	// 교범상태
    $('#educationManualMng').find('#s_jaryoSangtae').setCommonCodeList({
	     daeCd       : 'ES210'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교범상태 선택"
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	educationManualMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 교범구분 변경
	$('#educationManualMng').find('#s_gyobeomGb').on("click", function() {
		// 교범분류 설정
	    $('#educationManualMng').find('#s_gyobeomBunryuCd').setCommonCodeList({
	        url  	     : contextRoot + "/education/support/manual/registManualClass/selectManualClassList.do"
	        ,valueField  : 'gyobeomBunryuCd'
	        ,labelField  : 'gyobeomBunryuNm'
	        ,s_gyobeomGb : $('#educationManualMng').find("#s_gyobeomGb").val()
		    ,optionLabel : "교범분류 선택"
		});
	});
	
	// 조회
	$("#educationManualMng").find("#btnSelect01").on("click", function() {
		educationManualMng.selectList01();
	});
	// 신규
	$("#educationManualMng").find("#btnAdd01").on("click", function() {
		educationManualMng.rowAdd01();
	});
	// 삭제
	$("#educationManualMng").find("#btnDelete01").on("click", function() {
		educationManualMng.rowDelete01();
	});
	// 폐기처리
	$("#educationManualMng").find("#btnDiscard").on("click", function() {
		educationManualMng.discard();
	});
	// 분할처리
	$("#educationManualMng").find("#btnDivide").on("click", function() {
		educationManualMng.divide();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//educationManualMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var educationManualMng = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	pagination01 : null,
	grid01 : null,
	dataView01 : null,
	data01 : {},
	columns01 : [],
	options01 : {
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: false,
		rowHeight: 30,
		headerHeight: headerHeight*2,	// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 체크박스 행 선택기 할당 변수
	checkboxSelector01 : null,
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = educationManualMng.grid01.getHeader();
	    var headerColumnWidthDiff = educationManualMng.grid01.getHeaderColumnWidthDiff();
	    const columns = educationManualMng.grid01.getColumns();

		var preHeaderPanelElm = educationManualMng.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${educationManualMng.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#educationManualMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#educationManualMng").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ educationManualMng.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ educationManualMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ educationManualMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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

		// 교범명 컬럼 링크표시
		if (columnDef.field == "gyobeomNm") {
			return `<a href="#">\${value}</a>`;
		}
	},

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		educationManualMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (educationManualMng.dataView01) educationManualMng.dataView01.destroy();
		if (educationManualMng.grid01) educationManualMng.grid01.destroy();

		// checkboxSelector 생성
		educationManualMng.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		educationManualMng.columns01 = [
			educationManualMng.checkboxSelector01.getColumnDefinition(),
		  	{id: "no"					,name: "No."	,field: "no"					,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "balhaengHyeongtaeNm"	,name: "발행형태"	,field: "balhaengHyeongtaeNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyobeomNm"			,name: "교범명"	,field: "gyobeomNm"				,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,formatter: educationManualMng.TaskNameFormatter01},
		  	{id: "gyobeomNo"			,name: "교범번호"	,field: "gyobeomNo"				,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "deungrokNo"			,name: "등록번호"	,field: "deungrokNo"			,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "suryang"				,name: "수량"		,field: "suryang"				,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false},
		  	{id: "daeyeoCnt"			,name: "대여"		,field: "daeyeoCnt"				,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false	,columnGroup: "대여정보"	,columnGroupText: "대여정보"	,headerColspan: true},
		  	{id: "janyeoCnt"			,name: "잔여"		,field: "janyeoCnt"				,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false	,columnGroup: "대여정보"	,columnGroupText: "대여정보"	,headerColspan: true},
		  	{id: "daegiCnt"				,name: "대기"		,field: "daegiCnt"				,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false	,columnGroup: "대여정보"	,columnGroupText: "대여정보"	,headerColspan: true},
		  	{id: "jeoja"				,name: "저작자"	,field: "jeoja"					,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "balhaengja"			,name: "발행자"	,field: "balhaengja"			,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "balhaengDt"			,name: "발행일자"	,field: "balhaengDt"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyobeomGbNm"			,name: "교범구분"	,field: "gyobeomGbNm"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyobeomBunryuNm"		,name: "교범분류"	,field: "gyobeomBunryuNm"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "tongjeGbNm"			,name: "통제구분"	,field: "tongjeGbNm"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jaryoSangtaeNm"		,name: "교범상태"	,field: "jaryoSangtaeNm"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		educationManualMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		educationManualMng.grid01 = new Slick.Grid("#educationManualMng-myGrid01", educationManualMng.dataView01, educationManualMng.columns01, educationManualMng.options01);
		educationManualMng.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		educationManualMng.grid01.registerPlugin(educationManualMng.checkboxSelector01);

		educationManualMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#educationManualMng-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 90,  // defaults to 20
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
		educationManualMng.grid01.registerPlugin(educationManualMng.resizer01);
	  	
	  	// 페이징 처리
	    educationManualMng.pagination01 = new tui.Pagination('#educationManualMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    educationManualMng.dataView01.setPagingOptions({ pageSize: 20 });
	    educationManualMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			educationManualMng.grid01.getEditController().commitCurrentEdit();
			educationManualMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

			// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
			educationManualMng.grid01.setSelectedRows([]);
	    });
	  	
		// 총 건수 초기화
	    $('#educationManualMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationManualMng.createHeaderRow01) educationManualMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationManualMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			educationManualMng.grid01.updateRowCount();
			educationManualMng.grid01.render();
			
			// 총 건수 표시
			$('#educationManualMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			educationManualMng.pagination01.reset(args.itemCount);
		});
		
		educationManualMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			educationManualMng.grid01.invalidateRows(args.rows);
			educationManualMng.grid01.render();
		});
		
		educationManualMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationManualMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			educationManualMng.pagination01.movePageTo(1);
		});

		educationManualMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = educationManualMng.pagination01.getCurrentPage();
			var activeRow = educationManualMng.grid01.activeRow + (educationManualMng.pagination01._options.itemsPerPage * (educationManualMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") educationManualMng.dataView01.items[activeRow].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		educationManualMng.grid01.onRendered.subscribe(function (e, args) {
			educationManualMng.createHeaderRow01();
		});

		// 클릭 이벤트 처리
		educationManualMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			educationManualMng.grid01.getEditController().commitCurrentEdit();

			var item = educationManualMng.dataView01.getItem(args.row);
	    	    	
	    	// 교범명
	    	if (args.cell == 3) {
	    		//---------------------------------------------------
	    		// 교범 수정 팝업
	    		//---------------------------------------------------
	    		// 파라미터 설정
	    		item.stat = "U";
	    		item.suryang = item.suryang.replace(',', '')	// 수량 콤마 제거
	    		writeManualMngModal.paramItem = item;

	    		// 교범 수정 모달 열기
	    		openModalPopup("writeManualMngModal");
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/education/support/manual/manualMng/selectManualClassList.do",
			data : {
				s_gyobeomGb			: $("#educationManualMng").find("#s_gyobeomGb").val(),
				s_gyobeomBunryuCd	: $("#educationManualMng").find("#s_gyobeomBunryuCd").val(),
				s_name				: $("#educationManualMng").find("#s_name").val(),				
				s_jaryoSangtae		: $("#educationManualMng").find("#s_jaryoSangtae").val(),
				s_jeoja				: $("#educationManualMng").find("#s_jeoja").val(),
				s_balhaengja		: $("#educationManualMng").find("#s_balhaengja").val(),
			},
			success : educationManualMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		educationManualMng.initGrid01();
		
		educationManualMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationManualMng.data01.length; i++){
			educationManualMng.data01[i].stat 		= "R";
			educationManualMng.data01[i].id 		= "id_" + i;
			educationManualMng.data01[i].no 		= i + 1;
			educationManualMng.data01[i].sort 		= (educationManualMng.data01[i].sort) ? educationManualMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			educationManualMng.data01[i].janyeoCnt 	= (parseInt(educationManualMng.data01[i].suryang.replace(/,/, "")) - parseInt(educationManualMng.data01[i].daeyeoCnt.replace(/,/, ""))).toString().replace(/\B(?<!\.\d*)(?=(\d{3})+(?!\d))/g, ",");	// 잔여수량 계산
		}
		educationManualMng.dataView01.beginUpdate();
		educationManualMng.dataView01.setItems(educationManualMng.data01);
		educationManualMng.dataView01.endUpdate();
		
		educationManualMng.grid01.setFocus();
		educationManualMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가(신규)
	//---------------------------------------------------
	rowAdd01 : function() {
		var item = {
			stat			: "C",
			deungrokNo		: "(저장시 자동생성)",
		};
		writeManualMngModal.paramItem = item;
		
		// 교범 등록 및 수정 모달 열기
		openModalPopup("writeManualMngModal");
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		var data = [];
		var items = educationManualMng.grid01.data.rows;
		
		var selctedIdx = educationManualMng.grid01.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			data.push(items[selctedIdx[i]]);
		}

		if (data.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
			return;
		}
		
		confirmModal.show("저장확인", "선택한 " + data.length + "건의 교범을 삭제 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/support/manual/manualMng/deleteManual.do",
				data : {"dataList": JSON.stringify(data)},
				success : educationManualMng.deleteCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			educationManualMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 폐기처리
	//---------------------------------------------------
	discard : function() {
		var data = [];
		var items = educationManualMng.grid01.data.rows;
		
		var selctedIdx = educationManualMng.grid01.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			data.push(items[selctedIdx[i]]);
		}

		if (data.length == 0) {
			warningModal.show("확인", "폐기처리할 데이터가 없습니다.");
			return;
		}
		
		// 유효성 체크
		for (var i = 0; i < data.length; i++) {
			// 장비상태
			if (data[i].jangbiSangtae == "99") {
				warningModal.show("확인", "[" + data[i].gyobeomNm + "] 이미 폐기처리된 교범입니다.");
				return;
			}
		}

		confirmModal.show("저장확인", "선택한 " + data.length + "건의 교범을 폐기처리 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/support/manual/manualMng/discardManual.do",
				data : {"dataList": JSON.stringify(data)},
				success : educationManualMng.discardCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	discardCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 처리 성공이므로 재조회
			educationManualMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 분할처리
	//---------------------------------------------------
	divide : function() {
		var data = [];
		var items = educationManualMng.grid01.data.rows;
		
		var selctedIdx = educationManualMng.grid01.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			data.push(items[selctedIdx[i]]);
		}

		if (data.length == 0) {
			warningModal.show("확인", "분할처리할 데이터를 선택해 주십시오.");
			return;
		}		
		if (data.length > 1) {
			warningModal.show("확인", "분할처리할 데이터를 한 건만 선택해 주십시오.");
			return;
		}		
		
		var item = educationManualMng.grid01.data.items[educationManualMng.grid01.activeRow];
		
		divideManualMngModal.paramItem = item;
		
		// 교범 분할처리 모달 열기
		openModalPopup("divideManualMngModal");
	},
	
};
</script>
