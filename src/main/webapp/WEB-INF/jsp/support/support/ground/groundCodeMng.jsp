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

<div class="page-content" id="supportGroundCodeMng" style="padding: 0.25rem 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_geonmulGb" id="s_geonmulGb" title="시설구분 선택"></select> 
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_geonmulDetlGb" id="s_geonmulDetlGb" title="훈련장구분 선택"></select> 
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="훈련장명 입력..." name="s_name" id="s_name" title="훈련장명 입력" />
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
			<div class="row align-items-center mb-2">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">훈련장 코드 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supportGroundCodeMng-myContainer01">
					<div id="supportGroundCodeMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supportGroundCodeMng-pagination01" class="tui-pagination"></div>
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
	supportGroundCodeMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 Select 설정
	//---------------------------------------------------
	// 시설구분
    $('#supportGroundCodeMng').find('#s_geonmulGb').setCommonCodeList({
	     daeCd  	 : 'ES040'
	    ,sayongYn 	 : "Y"
	    ,soCd		 : "1"	// 훈련장
	    ,callbackFunc : function() {
	    	// 조회
	    	supportGroundCodeMng.selectList01();
    	}
	});
	// 훈련장구분
    $('#supportGroundCodeMng').find('#s_geonmulDetlGb').setCommonCodeList({
	     daeCd  	 : 'ES045'
	    ,sayongYn 	 : "Y"
	    ,optionLabel : "전체"
	});

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	supportGroundCodeMng.geonmulDetlGbList = ${geonmulDetlGbList};				// 훈련장구분

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supportGroundCodeMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#supportGroundCodeMng").find("#btnSelect01").on("click", function() {
		supportGroundCodeMng.selectList01();
	});
	// 신규
	$("#supportGroundCodeMng").find("#btnAdd01").on("click", function() {
		supportGroundCodeMng.rowAdd01();
	});
	// 저장
	$("#supportGroundCodeMng").find("#btnSave01").on("click", function() {
		supportGroundCodeMng.dataSave01();
	});
	// 삭제
	$("#supportGroundCodeMng").find("#btnDelete01").on("click", function() {
		supportGroundCodeMng.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//supportGroundCodeMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supportGroundCodeMng = {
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
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: false,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 그리드 SelectBox 목록 저장할 변수
	geonmulDetlGbList : [],
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = supportGroundCodeMng.grid01.getHeader();
	    var headerColumnWidthDiff = supportGroundCodeMng.grid01.getHeaderColumnWidthDiff();
	    const columns = supportGroundCodeMng.grid01.getColumns();

		var preHeaderPanelElm = supportGroundCodeMng.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${supportGroundCodeMng.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#supportGroundCodeMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#supportGroundCodeMng").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ supportGroundCodeMng.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ supportGroundCodeMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ supportGroundCodeMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supportGroundCodeMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supportGroundCodeMng.dataView01) supportGroundCodeMng.dataView01.destroy();
		if (supportGroundCodeMng.grid01) supportGroundCodeMng.grid01.destroy();

		supportGroundCodeMng.columns01 = [
		  	{id: "no"				,name: "No."		,field: "no"				,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "geonmulDetlGb"	,name: "*훈련장구분"	,field: "geonmulDetlGb"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: supportGroundCodeMng.geonmulDetlGbList	},
		  	{id: "geonmulCd"		,name: "코드"			,field: "geonmulCd"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "geonmulNm"		,name: "*훈련장명"		,field: "geonmulNm"			,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "geonmulYakNm"		,name: "표준명칭"		,field: "geonmulYakNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "haengjeongGuyeok"	,name: "행정구역"		,field: "haengjeongGuyeok"	,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "sincheongYn"		,name: "사용신청여부"	,field: "sincheongYn"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "sayongYn"			,name: "사용여부"		,field: "sayongYn"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "bulgaStartDt"		,name: "사용불가시작일"	,field: "bulgaStartDt"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr},
		  	{id: "bulgaEndDt"		,name: "사용불가종료일"	,field: "bulgaEndDt"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr},
		  	{id: "bulgaSayu"		,name: "사용불가사유"	,field: "bulgaSayu"			,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "tongjeBuseoCd"	,name: "부서코드"		,field: "tongjeBuseoCd"		,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text														,columnGroup: "통제부대"	,columnGroupText: "통제부대"	,headerColspan: true	},
		  	{id: "btnSearchTongje"	,name: "검색"			,field: "btnSearchTongje"	,maxWidth: 	50	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "통제부대"	,columnGroupText: "통제부대"	,headerColspan: true	},
		  	{id: "tongjeBuseoNm"	,name: "부서명"		,field: "tongjeBuseoNm"		,minWidth: 150	,cssClass: ""			,resizable: false	,sortable: false																					,columnGroup: "통제부대"	,columnGroupText: "통제부대"	,headerColspan: true	},
		  	{id: "gwanriBuseoCd"	,name: "부서코드"		,field: "gwanriBuseoCd"		,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text														,columnGroup: "관리부대"	,columnGroupText: "관리부대"	,headerColspan: true	},
		  	{id: "btnSearchGwanri"	,name: "검색"			,field: "btnSearchGwanri"	,maxWidth: 	50	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "관리부대"	,columnGroupText: "관리부대"	,headerColspan: true	},
		  	{id: "gwanriBuseoNm"	,name: "부서명"		,field: "gwanriBuseoNm"		,minWidth: 150	,cssClass: ""			,resizable: false	,sortable: false																					,columnGroup: "관리부대"	,columnGroupText: "관리부대"	,headerColspan: true	},
		  	{id: "bigo"				,name: "비고"			,field: "bigo"				,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		];

		// instantiate SlickGrid and SlickDataView
		supportGroundCodeMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supportGroundCodeMng.grid01 = new Slick.Grid("#supportGroundCodeMng-myGrid01", supportGroundCodeMng.dataView01, supportGroundCodeMng.columns01, supportGroundCodeMng.options01);
		supportGroundCodeMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supportGroundCodeMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supportGroundCodeMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		supportGroundCodeMng.grid01.registerPlugin(supportGroundCodeMng.resizer01);
	  	
	  	// 페이징 처리
	    supportGroundCodeMng.pagination01 = new tui.Pagination('#supportGroundCodeMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supportGroundCodeMng.dataView01.setPagingOptions({ pageSize: 20 });
	    supportGroundCodeMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supportGroundCodeMng.grid01.getEditController().commitCurrentEdit();
			supportGroundCodeMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#supportGroundCodeMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportGroundCodeMng.createHeaderRow01) supportGroundCodeMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportGroundCodeMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supportGroundCodeMng.grid01.updateRowCount();
			supportGroundCodeMng.grid01.render();
			
			// 총 건수 표시
			$('#supportGroundCodeMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supportGroundCodeMng.pagination01.reset(args.itemCount);
		});
		
		supportGroundCodeMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supportGroundCodeMng.grid01.invalidateRows(args.rows);
			supportGroundCodeMng.grid01.render();
		});
		
		supportGroundCodeMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportGroundCodeMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supportGroundCodeMng.pagination01.movePageTo(1);
		});

		supportGroundCodeMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supportGroundCodeMng.pagination01.getCurrentPage();
			var activeRow = supportGroundCodeMng.grid01.activeRow + (supportGroundCodeMng.pagination01._options.itemsPerPage * (supportGroundCodeMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supportGroundCodeMng.dataView01.items[activeRow].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		supportGroundCodeMng.grid01.onRendered.subscribe(function (e, args) {
			supportGroundCodeMng.createHeaderRow01();
		});

		// KeyDown 이벤트 처리
		supportGroundCodeMng.grid01.onKeyDown.subscribe(function (e, args) {
			if (e.keyCode == 13) {
				// 변경사항 반영
				supportGroundCodeMng.grid01.getEditController().commitCurrentEdit();
				var item = supportGroundCodeMng.dataView01.getItem(args.row);
				
				// 통제부대 검색 실행
				if (args.cell == 8) supportGroundCodeMng.searchOrganizationTongje01(item);
				// 관리부대 검색 실행
				if (args.cell == 11) supportGroundCodeMng.searchOrganizationGwanri01(item);
			}
		});
		
		// 클릭 이벤트 처리
		supportGroundCodeMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supportGroundCodeMng.grid01.getEditController().commitCurrentEdit();

			var item = supportGroundCodeMng.dataView01.getItem(args.row);
	    	    	
			// 통제부대 검색 버튼
	    	if (args.cell == 9) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		supportGroundCodeMng.searchOrganizationTongje01(item, "all");
			  	}
	    	}
			// 관리부대 검색 버튼
	    	if (args.cell == 12) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		supportGroundCodeMng.searchOrganizationGwanri01(item, "all");
			  	}
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/ground/groundCodeMng/selectGroundCodeList.do",
			data : {
				s_geonmulGb		: $("#supportGroundCodeMng").find("#s_geonmulGb").val(),
				s_geonmulDetlGb	: $("#supportGroundCodeMng").find("#s_geonmulDetlGb").val(),
				s_name			: $("#supportGroundCodeMng").find("#s_name").val(),
			},
			success : supportGroundCodeMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supportGroundCodeMng.initGrid01();
		
		supportGroundCodeMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportGroundCodeMng.data01.length; i++){
			supportGroundCodeMng.data01[i].stat 			= "R";
			supportGroundCodeMng.data01[i].id 			= "id_" + i;
			supportGroundCodeMng.data01[i].no 			= i + 1;
			supportGroundCodeMng.data01[i].sort 			= (supportGroundCodeMng.data01[i].sort) ? supportGroundCodeMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			supportGroundCodeMng.data01[i].btnSearchTongje= "검색";		// 버튼의 텍스트로 사용할 문구 설정
			supportGroundCodeMng.data01[i].btnSearchGwanri= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		supportGroundCodeMng.dataView01.beginUpdate();
		supportGroundCodeMng.dataView01.setItems(supportGroundCodeMng.data01);
		supportGroundCodeMng.dataView01.endUpdate();
		
		supportGroundCodeMng.grid01.setFocus();
		supportGroundCodeMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		supportGroundCodeMng.grid01.getEditController().commitCurrentEdit();

		var item = {
			stat			: "C",
			id				: "id_" + (new Date()).getTime(),
			sayongYn		: "Y",
			geonmulGb		: $("#supportGroundCodeMng").find("#s_geonmulGb").val(),	// 검색조건의 시설구분
			geonmulCd		: "자동생성",
			btnSearchTongje	: "검색",		// 버튼의 텍스트로 사용할 문구 설정
			btnSearchGwanri	: "검색",		// 버튼의 텍스트로 사용할 문구 설정
		};
		supportGroundCodeMng.dataView01.beginUpdate();
		supportGroundCodeMng.dataView01.addItem(item);
		supportGroundCodeMng.dataView01.endUpdate();
		
		supportGroundCodeMng.grid01.setFocus();
		supportGroundCodeMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		supportGroundCodeMng.pagination01.reset(supportGroundCodeMng.dataView01.items.length);
		supportGroundCodeMng.dataView01.setPagingOptions({ pageNum: supportGroundCodeMng.pagination01._getLastPage() - 1 });
		supportGroundCodeMng.pagination01.movePageTo(supportGroundCodeMng.pagination01._getLastPage());
		supportGroundCodeMng.grid01.scrollRowIntoView((supportGroundCodeMng.dataView01.items.length - (supportGroundCodeMng.pagination01._options.itemsPerPage * (supportGroundCodeMng.pagination01._getLastPage() - 1))) - 1);
		supportGroundCodeMng.grid01.setActiveCell((supportGroundCodeMng.dataView01.items.length - (supportGroundCodeMng.pagination01._options.itemsPerPage * (supportGroundCodeMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supportGroundCodeMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supportGroundCodeMng.grid01.activeRow === undefined || supportGroundCodeMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supportGroundCodeMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supportGroundCodeMng.pagination01.getCurrentPage();
			var activeRow = supportGroundCodeMng.grid01.activeRow + (supportGroundCodeMng.pagination01._options.itemsPerPage * (supportGroundCodeMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (supportGroundCodeMng.grid01.data.items[activeRow].stat == "C") {
				supportGroundCodeMng.dataView01.deleteItem(supportGroundCodeMng.grid01.data.items[activeRow].id);
				supportGroundCodeMng.grid01.invalidate();
				supportGroundCodeMng.pagination01.reset(supportGroundCodeMng.grid01.data.items.length);
				supportGroundCodeMng.pagination01.movePageTo(activePage);
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supportGroundCodeMng.grid01.data.items[activeRow].geonmulNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/support/support/ground/groundCodeMng/deleteGroundCode.do",
					data : supportGroundCodeMng.grid01.data.items[activeRow],
					success : supportGroundCodeMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supportGroundCodeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		supportGroundCodeMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!supportGroundCodeMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/support/support/ground/groundCodeMng/saveGroundCode.do",
				data : {"dataList": JSON.stringify(data)},
				success : supportGroundCodeMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supportGroundCodeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = supportGroundCodeMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			supportGroundCodeMng.grid01.scrollRowIntoView((items.length - (supportGroundCodeMng.pagination01._options.itemsPerPage * (supportGroundCodeMng.pagination01._getLastPage() - 1))) - 1);
			supportGroundCodeMng.grid01.setActiveCell((supportGroundCodeMng.dataView01.items.length - (supportGroundCodeMng.pagination01._options.itemsPerPage * (supportGroundCodeMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / supportGroundCodeMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % supportGroundCodeMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				supportGroundCodeMng.pagination01.movePageTo(activePage);
				
				// 훈련장구분
				if (items[i].geonmulDetlGb == null || items[i].geonmulDetlGb === "") {
					warningModal.show("확인", "훈련장 구분을 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supportGroundCodeMng.grid01.scrollRowIntoView(activeRow);
						supportGroundCodeMng.grid01.setActiveCell(activeRow, 1);
					});
					return false;
				}
				// 훈련장명
				if (items[i].geonmulNm == null || items[i].geonmulNm.trim() === "") {
					warningModal.show("확인", "훈련장명을 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supportGroundCodeMng.grid01.scrollRowIntoView(activeRow);
						supportGroundCodeMng.grid01.setActiveCell(activeRow, 3);
					});
					return false;
				}

				data.push(items[i]);
			}
		}
		
		return true;
	},

	//---------------------------------------------------
	// 그리드01 : 통제부대 검색
	//---------------------------------------------------
	searchOrganizationTongje01 : function(item, all) {
		// 코드 입력값 있으면 부서검색창 조회조건 설정
		if (item.tongjeBuseoCd && all != "all") {
			$("#searchOrganizationModal").find("#s_buseoNm").val(item.tongjeBuseoCd);
		}

		// 부서검색 모달 열기
		openModalPopup("searchOrganizationModal");
		
		$("#searchOrganizationModal").find(".confirm").off("click").on("click", function() {
			if (!searchOrganizationModal.setReturnItem()) return;
			
			// 현재 페이지 변수
			var activePage = supportGroundCodeMng.pagination01._currentPage;
			
			item.tongjeBuseoCd = searchOrganizationModal.returnItem.buseoCd;
			item.tongjeBuseoNm = searchOrganizationModal.returnItem.buseoNm;
			if (item.stat == "R") item.stat = "U";
			supportGroundCodeMng.dataView01.updateItem(item.id, item);
			
			// 현재 페이지로 이동
			supportGroundCodeMng.pagination01.movePageTo(activePage);
			
			closeModalPopup("searchOrganizationModal");
		});
	},
	
	//---------------------------------------------------
	// 그리드01 : 관리부대 검색
	//---------------------------------------------------
	searchOrganizationGwanri01 : function(item, all) {
		// 코드 입력값 있으면 부서검색창 조회조건 설정
		if (item.gwanriBuseoCd && all != "all") {
			$("#searchOrganizationModal").find("#s_buseoNm").val(item.gwanriBuseoCd);
		}

		// 부서검색 모달 열기
		openModalPopup("searchOrganizationModal");
		
		$("#searchOrganizationModal").find(".confirm").off("click").on("click", function() {
			if (!searchOrganizationModal.setReturnItem()) return;
			
			// 현재 페이지 변수
			var activePage = supportGroundCodeMng.pagination01._currentPage;
			
			item.gwanriBuseoCd = searchOrganizationModal.returnItem.buseoCd;
			item.gwanriBuseoNm = searchOrganizationModal.returnItem.buseoNm;
			if (item.stat == "R") item.stat = "U";
			supportGroundCodeMng.dataView01.updateItem(item.id, item);
			
			// 현재 페이지로 이동
			supportGroundCodeMng.pagination01.movePageTo(activePage);
			
			closeModalPopup("searchOrganizationModal");
		});
	},
	
};
</script>
