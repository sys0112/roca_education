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

<!-- 교관/훈육관 권한 부여 모달 -->
<jsp:include page="./popup/grantInstructorPopup.jsp" />

<div class="page-content" id="cadetCreateTrainingSchedule" style="padding: 0.25rem 3px 3px 3px">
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
				<div class="col-sm-1">
					<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="소속 선택"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnGrant">권한부여</button>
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
					<div class="ms-1">훈련일정 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="cadetCreateTrainingSchedule-myContainer01">
					<div id="cadetCreateTrainingSchedule-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="cadetCreateTrainingSchedule-pagination01" class="tui-pagination"></div>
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
	cadetCreateTrainingSchedule.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#cadetCreateTrainingSchedule').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
 	    ,item02	 	 : 'Y'
	});
	// 소속
    $('#cadetCreateTrainingSchedule').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "소속 선택"
	});

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	cadetCreateTrainingSchedule.hunryeonGbList = ${hunryeonGbList};				// 훈련구분
	cadetCreateTrainingSchedule.joGbList = ${joGbList};							// 조구분
	cadetCreateTrainingSchedule.haknyeonList = ${haknyeonList};					// 학년
	cadetCreateTrainingSchedule.hunryeonGwajeongList = ${hunryeonGwajeongList};	// 훈련과정

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	cadetCreateTrainingSchedule.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#cadetCreateTrainingSchedule").find("#btnSelect01").on("click", function() {
		cadetCreateTrainingSchedule.selectList01();
	});
	// 권한부여
	$("#cadetCreateTrainingSchedule").find("#btnGrant").on("click", function() {
		cadetCreateTrainingSchedule.grant();
	});
	// 신규
	$("#cadetCreateTrainingSchedule").find("#btnAdd01").on("click", function() {
		cadetCreateTrainingSchedule.rowAdd01();
	});
	// 저장
	$("#cadetCreateTrainingSchedule").find("#btnSave01").on("click", function() {
		cadetCreateTrainingSchedule.dataSave01();
	});
	// 삭제
	$("#cadetCreateTrainingSchedule").find("#btnDelete01").on("click", function() {
		cadetCreateTrainingSchedule.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//cadetCreateTrainingSchedule.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var cadetCreateTrainingSchedule = {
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
		headerHeight: headerHeight * 2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 그리드 SelectBox 목록 저장할 변수
	hunryeonGbList : [],
	joGbList : [],
	haknyeonList : [],
	hunryeonGwajeongList : [],
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = cadetCreateTrainingSchedule.grid01.getHeader();
	    var headerColumnWidthDiff = cadetCreateTrainingSchedule.grid01.getHeaderColumnWidthDiff();
	    const columns = cadetCreateTrainingSchedule.grid01.getColumns();

		var preHeaderPanelElm = cadetCreateTrainingSchedule.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${cadetCreateTrainingSchedule.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#cadetCreateTrainingSchedule").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#cadetCreateTrainingSchedule").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ cadetCreateTrainingSchedule.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ cadetCreateTrainingSchedule.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ cadetCreateTrainingSchedule.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		cadetCreateTrainingSchedule.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (cadetCreateTrainingSchedule.dataView01) cadetCreateTrainingSchedule.dataView01.destroy();
		if (cadetCreateTrainingSchedule.grid01) cadetCreateTrainingSchedule.grid01.destroy();

		cadetCreateTrainingSchedule.columns01 = [
		  	{id: "no"				,name: "No."									,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "hunryeonGb"		,name: "*소속"									,field: "hunryeonGb"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: cadetCreateTrainingSchedule.hunryeonGbList	},
		  	{id: "gisu"				,name: "*기수"									,field: "gisu"				,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	//{id: "joGb"				,name: "*조구분"									,field: "joGb"				,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: cadetCreateTrainingSchedule.joGbList	},
		  	//{id: "haknyeon"			,name: "학년"										,field: "haknyeon"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: cadetCreateTrainingSchedule.haknyeonList	},
		  	//{id: "hunryeonNm"		,name: "훈련일정명"								,field: "hunryeonNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "startDt"			,name: "*시작일자"									,field: "startDt"			,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr,columnGroup: "훈련기간"	,columnGroupText: "훈련기간"		,headerColspan: true},
		  	{id: "endDt"			,name: "*종료일자"									,field: "endDt"				,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr,columnGroup: "훈련기간"	,columnGroupText: "훈련기간"		,headerColspan: true},
		  	//{id: "inputStartDt"		,name: "*시작일자"									,field: "inputStartDt"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr,columnGroup: "입력기간"	,columnGroupText: "대상자 입력기간"	,headerColspan: true},
		  	//{id: "inputEndDt"		,name: "*종료일자"									,field: "inputEndDt"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr,columnGroup: "입력기간"	,columnGroupText: "대상자 입력기간"	,headerColspan: true},
		  	{id: "jusu"				,name: "<center>훈련기간<br>(주)</center>"			,field: "jusu"				,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	//{id: "hunryeonGwajeong"	,name: "*훈련과정"									,field: "hunryeonGwajeong"	,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: cadetCreateTrainingSchedule.hunryeonGwajeongList	},
		  	//{id: "chongInputYn"		,name: "입력가능"									,field: "chongInputYn"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox	,columnGroup: "총기번호"	,columnGroupText: "총기번호 입력설정 및 기간"		,headerColspan: true},
		  	//{id: "chongStartDt"		,name: "시작일자"									,field: "chongStartDt"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr										,columnGroup: "총기번호"	,columnGroupText: "총기번호 입력설정 및 기간"		,headerColspan: true},
		  	//{id: "chongEndDt"		,name: "종료일자"									,field: "chongEndDt"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr										,columnGroup: "총기번호"	,columnGroupText: "총기번호 입력설정 및 기간"		,headerColspan: true},
		  	//{id: "wDaedaeYn"		,name: "<center>여후보생<br>대대<br>편성여부</center>",field: "wDaedaeYn"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "firstHapgyeokDt"	,name: "최초합격"									,field: "firstHapgyeokDt"	,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr},
		  	{id: "firstIpgyoDt"		,name: "최초입교"									,field: "firstIpgyoDt"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr},
		  	{id: "bigo"				,name: "특이사항"									,field: "bigo"				,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		cadetCreateTrainingSchedule.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		cadetCreateTrainingSchedule.grid01 = new Slick.Grid("#cadetCreateTrainingSchedule-myGrid01", cadetCreateTrainingSchedule.dataView01, cadetCreateTrainingSchedule.columns01, cadetCreateTrainingSchedule.options01);
		cadetCreateTrainingSchedule.grid01.setSelectionModel(new Slick.RowSelectionModel());

		cadetCreateTrainingSchedule.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#cadetCreateTrainingSchedule-myContainer01', // DOM element selector, can be an ID or a class name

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
		cadetCreateTrainingSchedule.grid01.registerPlugin(cadetCreateTrainingSchedule.resizer01);
	  	
	  	// 페이징 처리
	    cadetCreateTrainingSchedule.pagination01 = new tui.Pagination('#cadetCreateTrainingSchedule-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    cadetCreateTrainingSchedule.dataView01.setPagingOptions({ pageSize: 20 });
	    cadetCreateTrainingSchedule.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			cadetCreateTrainingSchedule.grid01.getEditController().commitCurrentEdit();
			cadetCreateTrainingSchedule.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#cadetCreateTrainingSchedule').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetCreateTrainingSchedule.createHeaderRow01) cadetCreateTrainingSchedule.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetCreateTrainingSchedule.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetCreateTrainingSchedule.grid01.updateRowCount();
			cadetCreateTrainingSchedule.grid01.render();
			
			// 총 건수 표시
			$('#cadetCreateTrainingSchedule').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			cadetCreateTrainingSchedule.pagination01.reset(args.itemCount);
		});
		
		cadetCreateTrainingSchedule.dataView01.onRowsChanged.subscribe(function (e, args) {
			cadetCreateTrainingSchedule.grid01.invalidateRows(args.rows);
			cadetCreateTrainingSchedule.grid01.render();
		});
		
		cadetCreateTrainingSchedule.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetCreateTrainingSchedule.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			cadetCreateTrainingSchedule.pagination01.movePageTo(1);
		});

		cadetCreateTrainingSchedule.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = cadetCreateTrainingSchedule.pagination01.getCurrentPage();
			var activeRow = cadetCreateTrainingSchedule.grid01.activeRow + (cadetCreateTrainingSchedule.pagination01._options.itemsPerPage * (cadetCreateTrainingSchedule.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") cadetCreateTrainingSchedule.dataView01.items[activeRow].stat = "U";
		
			// 훈련기간 종료일자 변경된 경우 훈련기간(주) 계산하여 할당
			if (args.cell == 4) {
				var startDt = args.item.startDt;
				var endDt = args.item.endDt;
				args.item.jusu = Math.abs(Math.ceil(getDaysDifference(startDt, endDt) / 7, 0));				
				cadetCreateTrainingSchedule.dataView01.updateItem(args.item.id, args.item);
			}
		});
		
		// 헤더 grouping 관련 다시 그리기
		cadetCreateTrainingSchedule.grid01.onRendered.subscribe(function (e, args) {
			cadetCreateTrainingSchedule.createHeaderRow01();
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do",
			data : {
				s_year		: $("#cadetCreateTrainingSchedule").find("#s_year").val(),
				s_gwajeongGb: $("#cadetCreateTrainingSchedule").find("#s_gwajeongGb").val(),
				s_hunryeonGb: $("#cadetCreateTrainingSchedule").find("#s_hunryeonGb").val(),
			},
			success : cadetCreateTrainingSchedule.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		cadetCreateTrainingSchedule.initGrid01();
		
		cadetCreateTrainingSchedule.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetCreateTrainingSchedule.data01.length; i++){
			cadetCreateTrainingSchedule.data01[i].stat 	= "R";
			cadetCreateTrainingSchedule.data01[i].id 		= "id_" + i;
			cadetCreateTrainingSchedule.data01[i].no 		= i + 1;
			cadetCreateTrainingSchedule.data01[i].sort 	= (cadetCreateTrainingSchedule.data01[i].sort) ? cadetCreateTrainingSchedule.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		cadetCreateTrainingSchedule.dataView01.beginUpdate();
		cadetCreateTrainingSchedule.dataView01.setItems(cadetCreateTrainingSchedule.data01);
		cadetCreateTrainingSchedule.dataView01.endUpdate();
		
		cadetCreateTrainingSchedule.grid01.setFocus();
		cadetCreateTrainingSchedule.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		cadetCreateTrainingSchedule.grid01.getEditController().commitCurrentEdit();

		var item = {
				stat		: "C",
				id			: "id_" + (new Date()).getTime(),
				sayongYn	: "Y",
				nyeondo		: $("#cadetCreateTrainingSchedule").find("#s_year").val(),
				gwajeongGb	: $("#cadetCreateTrainingSchedule").find("#s_gwajeongGb").val(),
				hunryeonGb	: $("#cadetCreateTrainingSchedule").find("#s_hunryeonGb").val(),
				};
		cadetCreateTrainingSchedule.dataView01.beginUpdate();
		cadetCreateTrainingSchedule.dataView01.addItem(item);
		cadetCreateTrainingSchedule.dataView01.endUpdate();
		
		cadetCreateTrainingSchedule.grid01.setFocus();
		cadetCreateTrainingSchedule.grid01.invalidate();
		
		// 마지막 페이지로 이동
		cadetCreateTrainingSchedule.pagination01.reset(cadetCreateTrainingSchedule.dataView01.items.length);
		cadetCreateTrainingSchedule.dataView01.setPagingOptions({ pageNum: cadetCreateTrainingSchedule.pagination01._getLastPage() - 1 });
		cadetCreateTrainingSchedule.pagination01.movePageTo(cadetCreateTrainingSchedule.pagination01._getLastPage());
		cadetCreateTrainingSchedule.grid01.scrollRowIntoView((cadetCreateTrainingSchedule.dataView01.items.length - (cadetCreateTrainingSchedule.pagination01._options.itemsPerPage * (cadetCreateTrainingSchedule.pagination01._getLastPage() - 1))) - 1);
		cadetCreateTrainingSchedule.grid01.setActiveCell((cadetCreateTrainingSchedule.dataView01.items.length - (cadetCreateTrainingSchedule.pagination01._options.itemsPerPage * (cadetCreateTrainingSchedule.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (cadetCreateTrainingSchedule.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (cadetCreateTrainingSchedule.grid01.activeRow === undefined || cadetCreateTrainingSchedule.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			cadetCreateTrainingSchedule.grid01.getEditController().commitCurrentEdit();
			
			var activePage = cadetCreateTrainingSchedule.pagination01.getCurrentPage();
			var activeRow = cadetCreateTrainingSchedule.grid01.activeRow + (cadetCreateTrainingSchedule.pagination01._options.itemsPerPage * (cadetCreateTrainingSchedule.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (cadetCreateTrainingSchedule.grid01.data.items[activeRow].stat == "C") {
				cadetCreateTrainingSchedule.dataView01.deleteItem(cadetCreateTrainingSchedule.grid01.data.items[activeRow].id);
				cadetCreateTrainingSchedule.grid01.invalidate();
				cadetCreateTrainingSchedule.pagination01.reset(cadetCreateTrainingSchedule.grid01.data.items.length);
				cadetCreateTrainingSchedule.pagination01.movePageTo(activePage);
				return;
			}
			
			// 사용중 코드 확인
			if (cadetCreateTrainingSchedule.grid01.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 훈련코드는 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + cadetCreateTrainingSchedule.grid01.data.items[activeRow].hunryeonNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/deleteTrainingSchedule.do",
					data : cadetCreateTrainingSchedule.grid01.data.items[activeRow],
					success : cadetCreateTrainingSchedule.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			cadetCreateTrainingSchedule.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		cadetCreateTrainingSchedule.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!cadetCreateTrainingSchedule.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		
		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/saveTrainingSchedule.do",
				data : {"dataList": JSON.stringify(data)},
				success : cadetCreateTrainingSchedule.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			cadetCreateTrainingSchedule.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = cadetCreateTrainingSchedule.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			cadetCreateTrainingSchedule.grid01.scrollRowIntoView((items.length - (cadetCreateTrainingSchedule.pagination01._options.itemsPerPage * (cadetCreateTrainingSchedule.pagination01._getLastPage() - 1))) - 1);
			cadetCreateTrainingSchedule.grid01.setActiveCell((cadetCreateTrainingSchedule.dataView01.items.length - (cadetCreateTrainingSchedule.pagination01._options.itemsPerPage * (cadetCreateTrainingSchedule.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / cadetCreateTrainingSchedule.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % cadetCreateTrainingSchedule.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				cadetCreateTrainingSchedule.pagination01.movePageTo(activePage);
				
				// 소속
				if (items[i].hunryeonGb == null || items[i].hunryeonGb === "") {
					warningModal.show("확인", "소속을 선택 하십시오.");
					cadetCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
					cadetCreateTrainingSchedule.grid01.setActiveCell(activeRow, 1);
					return false;
				}
				/*
				// 조구분
				if (items[i].joGb == null || items[i].joGb === "") {
					warningModal.show("확인", "조구분을 선택 하십시오.");
					cadetCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
					cadetCreateTrainingSchedule.grid01.setActiveCell(activeRow, 2);
					return false;
				}
				// 훈련과정
				if (items[i].hunryeonGwajeong == null || items[i].hunryeonGwajeong === "") {
					warningModal.show("확인", "훈련과정을 선택 하십시오.");
					cadetCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
					cadetCreateTrainingSchedule.grid01.setActiveCell(activeRow, 10);
					return false;
				}
				*/
				// 기수
				if (items[i].gisu == null || items[i].gisu === "") {
					warningModal.show("확인", "기수를 입력하십시오.");
					cadetCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
					cadetCreateTrainingSchedule.grid01.setActiveCell(activeRow, 2);
					return false;
				}
				// 시작일자
				if (items[i].startDt == null || items[i].startDt.trim() === "") {
					warningModal.show("확인", "시작일자를 입력 하십시오.");
					cadetCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
					cadetCreateTrainingSchedule.grid01.setActiveCell(activeRow, 4);
					return false;
				}
				// 종료일자
				if (items[i].endDt == null || items[i].endDt.trim() === "") {
					warningModal.show("확인", "종료일자를 입력 하십시오.");
					cadetCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
					cadetCreateTrainingSchedule.grid01.setActiveCell(activeRow, 5);
					return false;
				}
				// 시작일자 > 종료일자 체크
				if (items[i].startDt.replace(/-/g, "") > items[i].endDt.replace(/-/g, "")) {
					warningModal.show("확인", "시작일자가 종료일자보다 클 수 없습니다.");
					cadetCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
					cadetCreateTrainingSchedule.grid01.setActiveCell(activeRow, 5);
					return false;
				}
				
				/*
				// 훈련대상자 입력기간 시작일자
				if (items[i].inputStartDt == null || items[i].inputStartDt.trim() === "") {
					warningModal.show("확인", "시작일자를 입력 하십시오.");
					cadetCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
					cadetCreateTrainingSchedule.grid01.setActiveCell(activeRow, 6);
					return false;
				}
				// 훈련대상자 입력기간 종료일자
				if (items[i].inputEndDt == null || items[i].inputEndDt.trim() === "") {
					warningModal.show("확인", "종료일자를 입력 하십시오.");
					cadetCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
					cadetCreateTrainingSchedule.grid01.setActiveCell(activeRow, 7);
					return false;
				}
				// 훈련대상자 입력기간 시작일자 > 종료일자 체크
				if (items[i].inputStartDt.replace(/-/g, "") > items[i].inputEndDt.replace(/-/g, "")) {
					warningModal.show("확인", "시작일자가 종료일자보다 클 수 없습니다.");
					cadetCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
					cadetCreateTrainingSchedule.grid01.setActiveCell(activeRow, 7);
					return false;
				}
				*/

				/*
				// 총기번호 입력가능 'Y'인 경우
				if (items[i].chongInputYn == "Y") {
					// 총번 입력 시작일자
					if (items[i].chongStartDt == null || items[i].chongStartDt.trim() === "") {
						warningModal.show("확인", "총번 입력 시작일자를 입력 하십시오.");
						cadetCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
						cadetCreateTrainingSchedule.grid01.setActiveCell(activeRow, 12);
						return false;
					}
					// 총번 입력 종료일자
					if (items[i].chongEndDt == null || items[i].chongEndDt.trim() === "") {
						warningModal.show("확인", "총번 입력 종료일자를 입력 하십시오.");
						cadetCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
						cadetCreateTrainingSchedule.grid01.setActiveCell(activeRow, 13);
						return false;
					}
					// 총번 입력 시작일자 > 종료일자 체크
					if (items[i].chongStartDt.replace(/-/g, "") > items[i].chongEndDt.replace(/-/g, "")) {
						warningModal.show("확인", "총번 입력 시작일자가 종료일자보다 클 수 없습니다.");
						cadetCreateTrainingSchedule.grid01.scrollRowIntoView(activeRow);
						cadetCreateTrainingSchedule.grid01.setActiveCell(activeRow, 13);
						return false;
					}
				}
				*/
				
				data.push(items[i]);
			}
		}
		
		return true;
	},

	//---------------------------------------------------
	// 권한부여
	//---------------------------------------------------
	grant : function() {
		if (cadetCreateTrainingSchedule.grid01.data.items.length == 0) {
			warningModal.show("확인", "훈련일정을 선택하십시오.");
			return;
		} else if (cadetCreateTrainingSchedule.grid01.activeRow === undefined || cadetCreateTrainingSchedule.grid01.activeRow === null) {
			warningModal.show("확인", "훈련일정을 선택하십시오.");
			return;
		}
		
		var activePage = cadetCreateTrainingSchedule.pagination01.getCurrentPage();
		var activeRow = cadetCreateTrainingSchedule.grid01.activeRow + (cadetCreateTrainingSchedule.pagination01._options.itemsPerPage * (cadetCreateTrainingSchedule.pagination01.getCurrentPage() - 1));

		// 파라미터 설정
		grantInstructorModal.setParamItem(cadetCreateTrainingSchedule.grid01.data.items[activeRow]);
		
		// 교관/훈육관 권한 부여 모달 열기
		openModalPopup("grantInstructorModal");
	},
};
</script>
