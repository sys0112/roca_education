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

<div class="page-content" id="educationGroundCodeMng" style="padding: 0.25rem 3px 3px 3px">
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
				<div class="col-sm d-flex" id="educationGroundCodeMng-myContainer01">
					<div id="educationGroundCodeMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="educationGroundCodeMng-pagination01" class="tui-pagination"></div>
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
	educationGroundCodeMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 Select 설정
	//---------------------------------------------------
	// 시설구분
    $('#educationGroundCodeMng').find('#s_geonmulGb').setCommonCodeList({
	     daeCd  	 : 'ES040'
	    ,sayongYn 	 : "Y"
	    ,soCd		 : "1"	// 훈련장
	    ,callbackFunc : function() {
	    	// 조회
	    	educationGroundCodeMng.selectList01();
    	}
	});
	// 훈련장구분
    $('#educationGroundCodeMng').find('#s_geonmulDetlGb').setCommonCodeList({
	     daeCd  	 : 'ES045'
	    ,sayongYn 	 : "Y"
	    ,optionLabel : "전체"
	});

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	educationGroundCodeMng.geonmulDetlGbList = ${geonmulDetlGbList};				// 훈련장구분

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	educationGroundCodeMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#educationGroundCodeMng").find("#btnSelect01").on("click", function() {
		educationGroundCodeMng.selectList01();
	});
	// 신규
	$("#educationGroundCodeMng").find("#btnAdd01").on("click", function() {
		educationGroundCodeMng.rowAdd01();
	});
	// 저장
	$("#educationGroundCodeMng").find("#btnSave01").on("click", function() {
		educationGroundCodeMng.dataSave01();
	});
	// 삭제
	$("#educationGroundCodeMng").find("#btnDelete01").on("click", function() {
		educationGroundCodeMng.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//educationGroundCodeMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var educationGroundCodeMng = {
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
		var header = educationGroundCodeMng.grid01.getHeader();
	    var headerColumnWidthDiff = educationGroundCodeMng.grid01.getHeaderColumnWidthDiff();
	    const columns = educationGroundCodeMng.grid01.getColumns();

		var preHeaderPanelElm = educationGroundCodeMng.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${educationGroundCodeMng.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#educationGroundCodeMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#educationGroundCodeMng").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ educationGroundCodeMng.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ educationGroundCodeMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ educationGroundCodeMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		educationGroundCodeMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (educationGroundCodeMng.dataView01) educationGroundCodeMng.dataView01.destroy();
		if (educationGroundCodeMng.grid01) educationGroundCodeMng.grid01.destroy();

		educationGroundCodeMng.columns01 = [
		  	{id: "no"				,name: "No."		,field: "no"				,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "geonmulDetlGb"	,name: "*훈련장구분"	,field: "geonmulDetlGb"		,minWidth: 180	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: educationGroundCodeMng.geonmulDetlGbList	},
		  	{id: "geonmulCd"		,name: "코드"			,field: "geonmulCd"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "geonmulNm"		,name: "*훈련장명"		,field: "geonmulNm"			,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "geonmulYakNm"		,name: "표준명칭"		,field: "geonmulYakNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "haengjeongGuyeok"	,name: "행정구역"		,field: "haengjeongGuyeok"	,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "sincheongYn"		,name: "사용신청여부"	,field: "sincheongYn"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "sayongYn"			,name: "사용여부"		,field: "sayongYn"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "tongjeBuseoCd"	,name: "부서코드"		,field: "tongjeBuseoCd"		,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text														,columnGroup: "통제부대"	,columnGroupText: "통제부대"	,headerColspan: true	},
		  	{id: "btnSearchTongje"	,name: "검색"			,field: "btnSearchTongje"	,maxWidth: 	50	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "통제부대"	,columnGroupText: "통제부대"	,headerColspan: true	},
		  	{id: "tongjeBuseoNm"	,name: "부서명"		,field: "tongjeBuseoNm"		,minWidth: 150	,cssClass: ""			,resizable: false	,sortable: false																					,columnGroup: "통제부대"	,columnGroupText: "통제부대"	,headerColspan: true	},
		  	{id: "gwanriBuseoCd"	,name: "부서코드"		,field: "gwanriBuseoCd"		,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text														,columnGroup: "관리부대"	,columnGroupText: "관리부대"	,headerColspan: true	},
		  	{id: "btnSearchGwanri"	,name: "검색"			,field: "btnSearchGwanri"	,maxWidth: 	50	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "관리부대"	,columnGroupText: "관리부대"	,headerColspan: true	},
		  	{id: "gwanriBuseoNm"	,name: "부서명"		,field: "gwanriBuseoNm"		,minWidth: 150	,cssClass: ""			,resizable: false	,sortable: false																					,columnGroup: "관리부대"	,columnGroupText: "관리부대"	,headerColspan: true	},
		  	{id: "bigo"				,name: "비고"			,field: "bigo"				,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		];

		// instantiate SlickGrid and SlickDataView
		educationGroundCodeMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		educationGroundCodeMng.grid01 = new Slick.Grid("#educationGroundCodeMng-myGrid01", educationGroundCodeMng.dataView01, educationGroundCodeMng.columns01, educationGroundCodeMng.options01);
		educationGroundCodeMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		educationGroundCodeMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#educationGroundCodeMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		educationGroundCodeMng.grid01.registerPlugin(educationGroundCodeMng.resizer01);
	  	
	  	// 페이징 처리
	    educationGroundCodeMng.pagination01 = new tui.Pagination('#educationGroundCodeMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    educationGroundCodeMng.dataView01.setPagingOptions({ pageSize: 20 });
	    educationGroundCodeMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			educationGroundCodeMng.grid01.getEditController().commitCurrentEdit();
			educationGroundCodeMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#educationGroundCodeMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationGroundCodeMng.createHeaderRow01) educationGroundCodeMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationGroundCodeMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			educationGroundCodeMng.grid01.updateRowCount();
			educationGroundCodeMng.grid01.render();
			
			// 총 건수 표시
			$('#educationGroundCodeMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			educationGroundCodeMng.pagination01.reset(args.itemCount);
		});
		
		educationGroundCodeMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			educationGroundCodeMng.grid01.invalidateRows(args.rows);
			educationGroundCodeMng.grid01.render();
		});
		
		educationGroundCodeMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationGroundCodeMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			educationGroundCodeMng.pagination01.movePageTo(1);
		});

		educationGroundCodeMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = educationGroundCodeMng.pagination01.getCurrentPage();
			var activeRow = educationGroundCodeMng.grid01.activeRow + (educationGroundCodeMng.pagination01._options.itemsPerPage * (educationGroundCodeMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") educationGroundCodeMng.dataView01.items[activeRow].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		educationGroundCodeMng.grid01.onRendered.subscribe(function (e, args) {
			educationGroundCodeMng.createHeaderRow01();
		});

		// KeyDown 이벤트 처리
		educationGroundCodeMng.grid01.onKeyDown.subscribe(function (e, args) {
			if (e.keyCode == 13) {
				// 변경사항 반영
				educationGroundCodeMng.grid01.getEditController().commitCurrentEdit();
				var item = educationGroundCodeMng.dataView01.getItem(args.row);
				
				// 통제부대 검색 실행
				if (args.cell == 8) educationGroundCodeMng.searchOrganizationTongje01(item);
				// 관리부대 검색 실행
				if (args.cell == 11) educationGroundCodeMng.searchOrganizationGwanri01(item);
			}
		});
		
		// 클릭 이벤트 처리
		educationGroundCodeMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			educationGroundCodeMng.grid01.getEditController().commitCurrentEdit();

			var item = educationGroundCodeMng.dataView01.getItem(args.row);
	    	    	
			// 통제부대 검색 버튼
	    	if (args.cell == 9) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		educationGroundCodeMng.searchOrganizationTongje01(item, "all");
			  	}
	    	}
			// 관리부대 검색 버튼
	    	if (args.cell == 12) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		educationGroundCodeMng.searchOrganizationGwanri01(item, "all");
			  	}
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/education/support/ground/groundCodeMng/selectGroundCodeList.do",
			data : {
				s_geonmulGb		: $("#educationGroundCodeMng").find("#s_geonmulGb").val(),
				s_geonmulDetlGb	: $("#educationGroundCodeMng").find("#s_geonmulDetlGb").val(),
				s_name			: $("#educationGroundCodeMng").find("#s_name").val(),
			},
			success : educationGroundCodeMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		educationGroundCodeMng.initGrid01();
		
		educationGroundCodeMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationGroundCodeMng.data01.length; i++){
			educationGroundCodeMng.data01[i].stat 			= "R";
			educationGroundCodeMng.data01[i].id 			= "id_" + i;
			educationGroundCodeMng.data01[i].no 			= i + 1;
			educationGroundCodeMng.data01[i].sort 			= (educationGroundCodeMng.data01[i].sort) ? educationGroundCodeMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			educationGroundCodeMng.data01[i].btnSearchTongje= "검색";		// 버튼의 텍스트로 사용할 문구 설정
			educationGroundCodeMng.data01[i].btnSearchGwanri= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		educationGroundCodeMng.dataView01.beginUpdate();
		educationGroundCodeMng.dataView01.setItems(educationGroundCodeMng.data01);
		educationGroundCodeMng.dataView01.endUpdate();
		
		educationGroundCodeMng.grid01.setFocus();
		educationGroundCodeMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		educationGroundCodeMng.grid01.getEditController().commitCurrentEdit();

		var item = {
			stat			: "C",
			id				: "id_" + (new Date()).getTime(),
			sayongYn		: "Y",
			geonmulGb		: $("#educationGroundCodeMng").find("#s_geonmulGb").val(),	// 검색조건의 시설구분
			geonmulCd		: "자동생성",
			btnSearchTongje	: "검색",		// 버튼의 텍스트로 사용할 문구 설정
			btnSearchGwanri	: "검색",		// 버튼의 텍스트로 사용할 문구 설정
		};
		educationGroundCodeMng.dataView01.beginUpdate();
		educationGroundCodeMng.dataView01.addItem(item);
		educationGroundCodeMng.dataView01.endUpdate();
		
		educationGroundCodeMng.grid01.setFocus();
		educationGroundCodeMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		educationGroundCodeMng.pagination01.reset(educationGroundCodeMng.dataView01.items.length);
		educationGroundCodeMng.dataView01.setPagingOptions({ pageNum: educationGroundCodeMng.pagination01._getLastPage() - 1 });
		educationGroundCodeMng.pagination01.movePageTo(educationGroundCodeMng.pagination01._getLastPage());
		educationGroundCodeMng.grid01.scrollRowIntoView((educationGroundCodeMng.dataView01.items.length - (educationGroundCodeMng.pagination01._options.itemsPerPage * (educationGroundCodeMng.pagination01._getLastPage() - 1))) - 1);
		educationGroundCodeMng.grid01.setActiveCell((educationGroundCodeMng.dataView01.items.length - (educationGroundCodeMng.pagination01._options.itemsPerPage * (educationGroundCodeMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (educationGroundCodeMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (educationGroundCodeMng.grid01.activeRow === undefined || educationGroundCodeMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			educationGroundCodeMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = educationGroundCodeMng.pagination01.getCurrentPage();
			var activeRow = educationGroundCodeMng.grid01.activeRow + (educationGroundCodeMng.pagination01._options.itemsPerPage * (educationGroundCodeMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (educationGroundCodeMng.grid01.data.items[activeRow].stat == "C") {
				educationGroundCodeMng.dataView01.deleteItem(educationGroundCodeMng.grid01.data.items[activeRow].id);
				educationGroundCodeMng.grid01.invalidate();
				educationGroundCodeMng.pagination01.reset(educationGroundCodeMng.grid01.data.items.length);
				educationGroundCodeMng.pagination01.movePageTo(activePage);
				return;
			}
			
			confirmModal.show("삭제확인", "[" + educationGroundCodeMng.grid01.data.items[activeRow].geonmulNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/education/support/ground/groundCodeMng/deleteGroundCode.do",
					data : educationGroundCodeMng.grid01.data.items[activeRow],
					success : educationGroundCodeMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			educationGroundCodeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		educationGroundCodeMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!educationGroundCodeMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/support/ground/groundCodeMng/saveGroundCode.do",
				data : {"dataList": JSON.stringify(data)},
				success : educationGroundCodeMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			educationGroundCodeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = educationGroundCodeMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			educationGroundCodeMng.grid01.scrollRowIntoView((items.length - (educationGroundCodeMng.pagination01._options.itemsPerPage * (educationGroundCodeMng.pagination01._getLastPage() - 1))) - 1);
			educationGroundCodeMng.grid01.setActiveCell((educationGroundCodeMng.dataView01.items.length - (educationGroundCodeMng.pagination01._options.itemsPerPage * (educationGroundCodeMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / educationGroundCodeMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % educationGroundCodeMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				educationGroundCodeMng.pagination01.movePageTo(activePage);
				
				// 훈련장구분
				if (items[i].geonmulDetlGb == null || items[i].geonmulDetlGb === "") {
					warningModal.show("확인", "훈련장 구분을 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationGroundCodeMng.grid01.scrollRowIntoView(activeRow);
						educationGroundCodeMng.grid01.setActiveCell(activeRow, 1);
					});
					return false;
				}
				// 훈련장명
				if (items[i].geonmulNm == null || items[i].geonmulNm.trim() === "") {
					warningModal.show("확인", "훈련장명을 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationGroundCodeMng.grid01.scrollRowIntoView(activeRow);
						educationGroundCodeMng.grid01.setActiveCell(activeRow, 3);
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
			var activePage = educationGroundCodeMng.pagination01._currentPage;
			
			item.tongjeBuseoCd = searchOrganizationModal.returnItem.buseoCd;
			item.tongjeBuseoNm = searchOrganizationModal.returnItem.buseoNm;
			if (item.stat == "R") item.stat = "U";
			educationGroundCodeMng.dataView01.updateItem(item.id, item);
			
			// 현재 페이지로 이동
			educationGroundCodeMng.pagination01.movePageTo(activePage);
			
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
			var activePage = educationGroundCodeMng.pagination01._currentPage;
			
			item.gwanriBuseoCd = searchOrganizationModal.returnItem.buseoCd;
			item.gwanriBuseoNm = searchOrganizationModal.returnItem.buseoNm;
			if (item.stat == "R") item.stat = "U";
			educationGroundCodeMng.dataView01.updateItem(item.id, item);
			
			// 현재 페이지로 이동
			educationGroundCodeMng.pagination01.movePageTo(activePage);
			
			closeModalPopup("searchOrganizationModal");
		});
	},
	
};
</script>
