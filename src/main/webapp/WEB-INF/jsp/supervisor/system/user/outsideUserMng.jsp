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

<div class="page-content" id="supervisorOutsideUserMng" style="padding: 0.25rem 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_gubun" id="s_gubun" title="외부인구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="사용자명 입력..." name="s_name" id="s_name" title="사용자명 입력" />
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
					<div class="ms-1">외부사용자 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supervisorOutsideUserMng-myContainer01">
					<div id="supervisorOutsideUserMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supervisorOutsideUserMng-pagination01" class="tui-pagination"></div>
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
	supervisorOutsideUserMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 Select 설정
	//---------------------------------------------------
	// 외부인구분
    $('#supervisorOutsideUserMng').find('#s_gubun').setCommonCodeList({
	     daeCd       : 'CS370'
	    ,optionLabel : "외부인구분 선택"
	});

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	supervisorOutsideUserMng.userGbList = ${userGbList};
	supervisorOutsideUserMng.sexCdList = ${sexCdList};

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorOutsideUserMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#supervisorOutsideUserMng").find("#btnSelect01").on("click", function() {
		supervisorOutsideUserMng.selectList01();
	});
	// 엑셀
	$("#supervisorOutsideUserMng").find("#btnExcel01").on("click", function() {
		supervisorOutsideUserMng.excel01();
	});
	// 신규
	$("#supervisorOutsideUserMng").find("#btnAdd01").on("click", function() {
		supervisorOutsideUserMng.rowAdd01();
	});
	// 저장
	$("#supervisorOutsideUserMng").find("#btnSave01").on("click", function() {
		supervisorOutsideUserMng.dataSave01();
	});
	// 삭제
	$("#supervisorOutsideUserMng").find("#btnDelete01").on("click", function() {
		supervisorOutsideUserMng.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//supervisorOutsideUserMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorOutsideUserMng = {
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
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 그리드 SelectBox 목록 저장할 변수
	userGbList : [],
	sexCdList : [],
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = supervisorOutsideUserMng.grid01.getHeader();
	    var headerColumnWidthDiff = supervisorOutsideUserMng.grid01.getHeaderColumnWidthDiff();
	    const columns = supervisorOutsideUserMng.grid01.getColumns();

		var preHeaderPanelElm = supervisorOutsideUserMng.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${supervisorOutsideUserMng.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#supervisorOutsideUserMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#supervisorOutsideUserMng").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ supervisorOutsideUserMng.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ supervisorOutsideUserMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ supervisorOutsideUserMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		supervisorOutsideUserMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorOutsideUserMng.dataView01) supervisorOutsideUserMng.dataView01.destroy();
		if (supervisorOutsideUserMng.grid01) supervisorOutsideUserMng.grid01.destroy();

		supervisorOutsideUserMng.columns01 = [
		  	{id: "no"				,name: "No."		,field: "no"				,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "userGb"			,name: "사용자구분"	,field: "userGb"			,minWidth: 150	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: supervisorOutsideUserMng.userGbList},
		  	{id: "userId"			,name: "아이디"		,field: "userId"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text		,inputFormat: "engnum"	},
		  	{id: "bimilNo"			,name: "비밀번호"		,field: "bimilNo"			,minWidth: 150	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Password	,formatter: Slick.Formatters.Password},
		  	{id: "userNm"			,name: "성명"			,field: "userNm"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "sexCd"			,name: "성별"			,field: "sexCd"				,minWidth:  65	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: supervisorOutsideUserMng.sexCdList	},
		  	{id: "birthDt"			,name: "생년월일"		,field: "birthDt"			,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr},
		  	{id: "buseoCd"			,name: ""			,field: "buseoCd"			,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text														,columnGroup: "소속"	,columnGroupText: "소속"	,headerColspan: true	},
		  	{id: "btnSearchBuseo"	,name: ""			,field: "btnSearchBuseo"	,maxWidth: 	50	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "소속"	,columnGroupText: "소속"	,headerColspan: true	},
		  	{id: "buseoNm"			,name: ""			,field: "buseoNm"			,minWidth: 120	,cssClass: ""			,resizable: false	,sortable: false																					,columnGroup: "소속"	,columnGroupText: "소속"	,headerColspan: true	},
		  	{id: "htel"				,name: "휴대전화"		,field: "htel"				,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "email"			,name: "이메일"		,field: "email"				,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "bigo"				,name: "비고"			,field: "bigo"				,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorOutsideUserMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorOutsideUserMng.grid01 = new Slick.Grid("#supervisorOutsideUserMng-myGrid01", supervisorOutsideUserMng.dataView01, supervisorOutsideUserMng.columns01, supervisorOutsideUserMng.options01);
		supervisorOutsideUserMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorOutsideUserMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorOutsideUserMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorOutsideUserMng.grid01.registerPlugin(supervisorOutsideUserMng.resizer01);
	  	
	  	// 페이징 처리
	    supervisorOutsideUserMng.pagination01 = new tui.Pagination('#supervisorOutsideUserMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supervisorOutsideUserMng.dataView01.setPagingOptions({ pageSize: 20 });
	    supervisorOutsideUserMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supervisorOutsideUserMng.grid01.getEditController().commitCurrentEdit();
			supervisorOutsideUserMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#supervisorOutsideUserMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorOutsideUserMng.createHeaderRow01) supervisorOutsideUserMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorOutsideUserMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorOutsideUserMng.grid01.updateRowCount();
			supervisorOutsideUserMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorOutsideUserMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supervisorOutsideUserMng.pagination01.reset(args.itemCount);
		});
		
		supervisorOutsideUserMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorOutsideUserMng.grid01.invalidateRows(args.rows);
			supervisorOutsideUserMng.grid01.render();
		});
		
		supervisorOutsideUserMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorOutsideUserMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supervisorOutsideUserMng.pagination01.movePageTo(1);
		});

		supervisorOutsideUserMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supervisorOutsideUserMng.pagination01.getCurrentPage();
			var activeRow = supervisorOutsideUserMng.grid01.activeRow + (supervisorOutsideUserMng.pagination01._options.itemsPerPage * (supervisorOutsideUserMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supervisorOutsideUserMng.dataView01.items[activeRow].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		supervisorOutsideUserMng.grid01.onRendered.subscribe(function (e, args) {
			supervisorOutsideUserMng.createHeaderRow01();
		});

		// KeyDown 이벤트 처리
		supervisorOutsideUserMng.grid01.onKeyDown.subscribe(function (e, args) {
			if (e.keyCode == 13) {
				// 변경사항 반영
				supervisorOutsideUserMng.grid01.getEditController().commitCurrentEdit();
				var item = supervisorOutsideUserMng.dataView01.getItem(args.row);
				
				// 소속 검색 실행
				if (args.cell == 7) supervisorOutsideUserMng.searchOrganization01(item);
			}
		});
		
		// 클릭 이벤트 처리
		supervisorOutsideUserMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supervisorOutsideUserMng.grid01.getEditController().commitCurrentEdit();

			var item = supervisorOutsideUserMng.dataView01.getItem(args.row);
	    	    	
	    	// 소속 검색 버튼
	    	if (args.cell == 8) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		supervisorOutsideUserMng.searchOrganization01(item, "all");
			  	}
	    	}
		});

		// 신규(C) 아닌 경우 수정불가 컬럼 처리
		supervisorOutsideUserMng.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = supervisorOutsideUserMng.dataView01.getItem(args.row);

	    	if (item.stat != "C") {
	    		if (args.column.field == "userId") return false;	// 아이디
	    		if (args.column.field == "bimilNo") return false;	// 비밀번호
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/user/outsideUserMng/selectOutsideUserList.do",
			data : {
				s_gubun	: $("#supervisorOutsideUserMng").find("#s_gubun").val(),
				s_name	: $("#supervisorOutsideUserMng").find("#s_name").val(),
			},
			success : supervisorOutsideUserMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorOutsideUserMng.initGrid01();
		
		supervisorOutsideUserMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorOutsideUserMng.data01.length; i++){
			supervisorOutsideUserMng.data01[i].stat 			= "R";
			supervisorOutsideUserMng.data01[i].id 				= "id_" + i;
			supervisorOutsideUserMng.data01[i].no 				= i + 1;
			supervisorOutsideUserMng.data01[i].sort 			= (supervisorOutsideUserMng.data01[i].sort) ? supervisorOutsideUserMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			supervisorOutsideUserMng.data01[i].btnSearchBuseo	= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		supervisorOutsideUserMng.dataView01.beginUpdate();
		supervisorOutsideUserMng.dataView01.setItems(supervisorOutsideUserMng.data01);
		supervisorOutsideUserMng.dataView01.endUpdate();
		
		supervisorOutsideUserMng.grid01.setFocus();
		supervisorOutsideUserMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		supervisorOutsideUserMng.grid01.getEditController().commitCurrentEdit();

		var item = {
			stat			: "C",
			id				: "id_" + (new Date()).getTime(),
			sayongYn		: "Y",
			btnSearchBuseo	: "검색",		// 버튼의 텍스트로 사용할 문구 설정
		};
		supervisorOutsideUserMng.dataView01.beginUpdate();
		supervisorOutsideUserMng.dataView01.addItem(item);
		supervisorOutsideUserMng.dataView01.endUpdate();
		
		supervisorOutsideUserMng.grid01.setFocus();
		supervisorOutsideUserMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		supervisorOutsideUserMng.pagination01.reset(supervisorOutsideUserMng.dataView01.items.length);
		supervisorOutsideUserMng.dataView01.setPagingOptions({ pageNum: supervisorOutsideUserMng.pagination01._getLastPage() - 1 });
		supervisorOutsideUserMng.pagination01.movePageTo(supervisorOutsideUserMng.pagination01._getLastPage());
		supervisorOutsideUserMng.grid01.scrollRowIntoView((supervisorOutsideUserMng.dataView01.items.length - (supervisorOutsideUserMng.pagination01._options.itemsPerPage * (supervisorOutsideUserMng.pagination01._getLastPage() - 1))) - 1);
		supervisorOutsideUserMng.grid01.setActiveCell((supervisorOutsideUserMng.dataView01.items.length - (supervisorOutsideUserMng.pagination01._options.itemsPerPage * (supervisorOutsideUserMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supervisorOutsideUserMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorOutsideUserMng.grid01.activeRow === undefined || supervisorOutsideUserMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorOutsideUserMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supervisorOutsideUserMng.pagination01.getCurrentPage();
			var activeRow = supervisorOutsideUserMng.grid01.activeRow + (supervisorOutsideUserMng.pagination01._options.itemsPerPage * (supervisorOutsideUserMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (supervisorOutsideUserMng.grid01.data.items[activeRow].stat == "C") {
				supervisorOutsideUserMng.dataView01.deleteItem(supervisorOutsideUserMng.grid01.data.items[activeRow].id);
				supervisorOutsideUserMng.grid01.invalidate();
				supervisorOutsideUserMng.pagination01.reset(supervisorOutsideUserMng.grid01.data.items.length);
				supervisorOutsideUserMng.pagination01.movePageTo(activePage);
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supervisorOutsideUserMng.grid01.data.items[activeRow].userNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/user/outsideUserMng/deleteOutsideUser.do",
					data : supervisorOutsideUserMng.grid01.data.items[activeRow],
					success : supervisorOutsideUserMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorOutsideUserMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		supervisorOutsideUserMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!supervisorOutsideUserMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/user/outsideUserMng/saveOutsideUser.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorOutsideUserMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorOutsideUserMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = supervisorOutsideUserMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorOutsideUserMng.grid01.scrollRowIntoView((items.length - (supervisorOutsideUserMng.pagination01._options.itemsPerPage * (supervisorOutsideUserMng.pagination01._getLastPage() - 1))) - 1);
			supervisorOutsideUserMng.grid01.setActiveCell((supervisorOutsideUserMng.dataView01.items.length - (supervisorOutsideUserMng.pagination01._options.itemsPerPage * (supervisorOutsideUserMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / supervisorOutsideUserMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % supervisorOutsideUserMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				supervisorOutsideUserMng.pagination01.movePageTo(activePage);
				
				// 사용자구분
				if (items[i].userGb == null || items[i].userGb === "") {
					warningModal.show("확인", "사용자구분을 선택 하십시오.");
					supervisorOutsideUserMng.grid01.scrollRowIntoView(activeRow);
					supervisorOutsideUserMng.grid01.setActiveCell(activeRow, 1);
					return false;
				}
				// 아이디
				if (items[i].userId == null || items[i].userId.trim() === "") {
					warningModal.show("확인", "아이디를 입력 하십시오.");
					supervisorOutsideUserMng.grid01.scrollRowIntoView(activeRow);
					supervisorOutsideUserMng.grid01.setActiveCell(activeRow, 2);
					return false;
				}
				// 비밀번호는 신규인 경우만 체크
				if (items[i].stat == "C") {
					// 비밀번호
					if (items[i].bimilNo == null || items[i].bimilNo.trim() === "") {
						warningModal.show("확인", "비밀번호를 입력 하십시오.");
						supervisorOutsideUserMng.grid01.scrollRowIntoView(activeRow);
						supervisorOutsideUserMng.grid01.setActiveCell(activeRow, 3);
						return false;
					}
					// 비밀번호 형식 체크
					if (!passwordRegex.test(items[i].bimilNo)) {
						warningModal.show("확인", "비밀번호는 영문자+숫자+특수문자 조합으로 8~16자리 사용해야 합니다.");
						supervisorOutsideUserMng.grid01.scrollRowIntoView(activeRow);
						supervisorOutsideUserMng.grid01.setActiveCell(activeRow, 3);
						return false;
					}
				}
				// 성명
				if (items[i].userNm == null || items[i].userNm.trim() === "") {
					warningModal.show("확인", "성명을 입력 하십시오.");
					supervisorOutsideUserMng.grid01.scrollRowIntoView(activeRow);
					supervisorOutsideUserMng.grid01.setActiveCell(activeRow, 4);
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},

	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (supervisorOutsideUserMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("외부사용자리스트", supervisorOutsideUserMng.grid01.getColumns(), supervisorOutsideUserMng.dataView01.getItems(), supervisorOutsideUserMng.menuInfo);
		}
	},
	
	//---------------------------------------------------
	// 그리드01 : 소속 검색
	//---------------------------------------------------
	searchOrganization01 : function(item, all) {
		// 소속 입력값 있으면 부서검색창 조회조건 설정
		if (item.buseoCd && all != "all") {
			$("#searchOrganizationModal").find("#s_buseoNm").val(item.buseoCd);
		}

		// 부서검색 모달 열기
		openModalPopup("searchOrganizationModal");
		
		$("#searchOrganizationModal").find(".confirm").off("click").on("click", function() {
			if (!searchOrganizationModal.setReturnItem()) return;
			
			// 현재 페이지 변수
			var activePage = supervisorOutsideUserMng.pagination01._currentPage;
			
			item.buseoCd = searchOrganizationModal.returnItem.buseoCd;
			item.buseoNm = searchOrganizationModal.returnItem.buseoNm;
			if (item.stat == "R") item.stat = "U";
			supervisorOutsideUserMng.dataView01.updateItem(item.id, item);
			
			// 현재 페이지로 이동
			supervisorOutsideUserMng.pagination01.movePageTo(activePage);
			
			closeModalPopup("searchOrganizationModal");
		});
	},
	
};
</script>
