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

<!-- 과정별 시간 편성 및 배점 복사 모달 -->
<jsp:include page="./popup/copyCurriculumPopup.jsp" />

<div class="page-content" id="cadetCurriculumMng" style="padding: 0.25rem 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select> 
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm text-center only-num" placeholder="기수 입력..." name="s_gisu" id="s_gisu" title="기수 입력" />
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnCopy01"><i class="bx bx-copy"></i>복사</button>									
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
					<div class="ms-1">과정별 교육과목 및 배점 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="cadetCurriculumMng-myContainer01">
					<div id="cadetCurriculumMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="cadetCurriculumMng-pagination01" class="tui-pagination"></div>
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
	cadetCurriculumMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// 검색조건 Select 설정
	//---------------------------------------------------
	// 과정구분
    $('#cadetCurriculumMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,item02 	 : "Y"
	    ,optionLabel : "과정구분 선택"
	});

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	cadetCurriculumMng.gwajeongGbList = ${gwajeongGbList};				// 과정구분
	cadetCurriculumMng.hunryeonGwajeongList = ${hunryeonGwajeongList};	// 훈련과정
	cadetCurriculumMng.hunryeonGbList = ${hunryeonGbList};				// 훈련구분

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	cadetCurriculumMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#cadetCurriculumMng").find("#btnSelect01").on("click", function() {
		cadetCurriculumMng.selectList01();
	});
	// 복사
	$("#cadetCurriculumMng").find("#btnCopy01").on("click", function() {
		cadetCurriculumMng.copy01();
	});
	// 엑셀
	$("#cadetCurriculumMng").find("#btnExcel01").on("click", function() {
		cadetCurriculumMng.excel01();
	});
	// 신규
	$("#cadetCurriculumMng").find("#btnAdd01").on("click", function() {
		cadetCurriculumMng.rowAdd01();
	});
	// 저장
	$("#cadetCurriculumMng").find("#btnSave01").on("click", function() {
		cadetCurriculumMng.dataSave01();
	});
	// 삭제
	$("#cadetCurriculumMng").find("#btnDelete01").on("click", function() {
		cadetCurriculumMng.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//cadetCurriculumMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var cadetCurriculumMng = {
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
	gwajeongGbList : [],
	hunryeonGwajeongList : [],
	hunryeonGbList : [],
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = cadetCurriculumMng.grid01.getHeader();
	    var headerColumnWidthDiff = cadetCurriculumMng.grid01.getHeaderColumnWidthDiff();
	    const columns = cadetCurriculumMng.grid01.getColumns();

		var preHeaderPanelElm = cadetCurriculumMng.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${cadetCurriculumMng.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#cadetCurriculumMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#cadetCurriculumMng").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ cadetCurriculumMng.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ cadetCurriculumMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ cadetCurriculumMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		cadetCurriculumMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (cadetCurriculumMng.dataView01) cadetCurriculumMng.dataView01.destroy();
		if (cadetCurriculumMng.grid01) cadetCurriculumMng.grid01.destroy();

		cadetCurriculumMng.columns01 = [
		  	{id: "no"				,name: "No."		,field: "no"				,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gwajeongGb"		,name: "*과정구분"		,field: "gwajeongGb"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: cadetCurriculumMng.gwajeongGbList	},
		  	{id: "hunryeonGb"		,name: "*훈련구분"		,field: "hunryeonGb"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: cadetCurriculumMng.hunryeonGbList	},
		  	{id: "gisu"				,name: "*기수"		,field: "gisu"				,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	//{id: "hunryeonGwajeong"	,name: "*훈련과정"		,field: "hunryeonGwajeong"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: cadetCurriculumMng.hunryeonGwajeongList	},
		  	{id: "gwamokCd"			,name: "과목코드"		,field: "gwamokCd"			,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text														,columnGroup: "과목"	,columnGroupText: "*과목코드 / 과목명"	,headerColspan: true	},
		  	{id: "btnSearchGwamok"	,name: "검색"			,field: "btnSearchGwamok"	,maxWidth: 	50	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "과목"	,columnGroupText: "*과목코드 / 과목명"	,headerColspan: true	},
		  	{id: "gwamokNm"			,name: "과목명"		,field: "gwamokNm"			,minWidth: 200	,cssClass: ""			,resizable: false	,sortable: false																					,columnGroup: "과목"	,columnGroupText: "*과목코드 / 과목명"	,headerColspan: true	},
		  	{id: "isuTime"			,name: "시간"			,field: "isuTime"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "isuJeomsu"		,name: "점수"			,field: "isuJeomsu"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "bigo"				,name: "비고"			,field: "bigo"				,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		];

		// instantiate SlickGrid and SlickDataView
		cadetCurriculumMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		cadetCurriculumMng.grid01 = new Slick.Grid("#cadetCurriculumMng-myGrid01", cadetCurriculumMng.dataView01, cadetCurriculumMng.columns01, cadetCurriculumMng.options01);
		cadetCurriculumMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		cadetCurriculumMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#cadetCurriculumMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		cadetCurriculumMng.grid01.registerPlugin(cadetCurriculumMng.resizer01);
	  	
	  	// 페이징 처리
	    cadetCurriculumMng.pagination01 = new tui.Pagination('#cadetCurriculumMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    cadetCurriculumMng.dataView01.setPagingOptions({ pageSize: 20 });
	    cadetCurriculumMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			cadetCurriculumMng.grid01.getEditController().commitCurrentEdit();
			cadetCurriculumMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#cadetCurriculumMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetCurriculumMng.createHeaderRow01) cadetCurriculumMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetCurriculumMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetCurriculumMng.grid01.updateRowCount();
			cadetCurriculumMng.grid01.render();
			
			// 총 건수 표시
			$('#cadetCurriculumMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			cadetCurriculumMng.pagination01.reset(args.itemCount);
		});
		
		cadetCurriculumMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			cadetCurriculumMng.grid01.invalidateRows(args.rows);
			cadetCurriculumMng.grid01.render();
		});
		
		cadetCurriculumMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetCurriculumMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			cadetCurriculumMng.pagination01.movePageTo(1);
		});

		cadetCurriculumMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = cadetCurriculumMng.pagination01.getCurrentPage();
			var activeRow = cadetCurriculumMng.grid01.activeRow + (cadetCurriculumMng.pagination01._options.itemsPerPage * (cadetCurriculumMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") cadetCurriculumMng.dataView01.items[activeRow].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		cadetCurriculumMng.grid01.onRendered.subscribe(function (e, args) {
			cadetCurriculumMng.createHeaderRow01();
		});

		// KeyDown 이벤트 처리
		cadetCurriculumMng.grid01.onKeyDown.subscribe(function (e, args) {
			if (e.keyCode == 13) {
				// 변경사항 반영
				cadetCurriculumMng.grid01.getEditController().commitCurrentEdit();
				var item = cadetCurriculumMng.dataView01.getItem(args.row);
				
				// 과목 검색 실행
				if (args.cell == 5) cadetCurriculumMng.searchSubject01(item);
			}
		});
		
		// 클릭 이벤트 처리
		cadetCurriculumMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			cadetCurriculumMng.grid01.getEditController().commitCurrentEdit();

			var item = cadetCurriculumMng.dataView01.getItem(args.row);
	    	    	
			// 신규(C) 아니면 return
			if (item.stat != "C") return;

			// 과목검색 버튼
	    	if (args.cell == 5) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		cadetCurriculumMng.searchSubject01(item, "all");
			  	}
	    	}
		});

		// 신규(C) 아닌 경우 수정불가 컬럼 처리
		cadetCurriculumMng.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = cadetCurriculumMng.dataView01.getItem(args.row);

	    	if (item.stat != "C") {
	    		if (args.column.field == "gwajeongGb") return false;		// 과정구분
	    		if (args.column.field == "gisu") return false;				// 기수
	    		if (args.column.field == "hunryeonGwajeong") return false;	// 훈련과정
	    		if (args.column.field == "hunryeonGb") return false;		// 훈련구분
	    		if (args.column.field == "gwamokCd") return false;			// 과목코드
	    		if (args.column.field == "btnSearchGwamok") return false;	// 과목찾기버튼
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/cadet/education/basicinfo/curriculumMng/selectCurriculumList.do",
			data : {
				s_gwajeongGb: $("#cadetCurriculumMng").find("#s_gwajeongGb").val(),
				s_gisu		: $("#cadetCurriculumMng").find("#s_gisu").val(),
			},
			success : cadetCurriculumMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		cadetCurriculumMng.initGrid01();
		
		cadetCurriculumMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetCurriculumMng.data01.length; i++){
			cadetCurriculumMng.data01[i].stat 			= "R";
			cadetCurriculumMng.data01[i].id 			= "id_" + i;
			cadetCurriculumMng.data01[i].no 			= i + 1;
			cadetCurriculumMng.data01[i].sort 			= (cadetCurriculumMng.data01[i].sort) ? cadetCurriculumMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			cadetCurriculumMng.data01[i].btnSearchGwamok= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		cadetCurriculumMng.dataView01.beginUpdate();
		cadetCurriculumMng.dataView01.setItems(cadetCurriculumMng.data01);
		cadetCurriculumMng.dataView01.endUpdate();
		
		cadetCurriculumMng.grid01.setFocus();
		cadetCurriculumMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		cadetCurriculumMng.grid01.getEditController().commitCurrentEdit();

		var item = {
			stat			: "C",
			id				: "id_" + (new Date()).getTime(),
			sayongYn		: "Y",
			btnSearchGwamok	: "검색",		// 버튼의 텍스트로 사용할 문구 설정
		};
		cadetCurriculumMng.dataView01.beginUpdate();
		cadetCurriculumMng.dataView01.addItem(item);
		cadetCurriculumMng.dataView01.endUpdate();
		
		cadetCurriculumMng.grid01.setFocus();
		cadetCurriculumMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		cadetCurriculumMng.pagination01.reset(cadetCurriculumMng.dataView01.items.length);
		cadetCurriculumMng.dataView01.setPagingOptions({ pageNum: cadetCurriculumMng.pagination01._getLastPage() - 1 });
		cadetCurriculumMng.pagination01.movePageTo(cadetCurriculumMng.pagination01._getLastPage());
		cadetCurriculumMng.grid01.scrollRowIntoView((cadetCurriculumMng.dataView01.items.length - (cadetCurriculumMng.pagination01._options.itemsPerPage * (cadetCurriculumMng.pagination01._getLastPage() - 1))) - 1);
		cadetCurriculumMng.grid01.setActiveCell((cadetCurriculumMng.dataView01.items.length - (cadetCurriculumMng.pagination01._options.itemsPerPage * (cadetCurriculumMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (cadetCurriculumMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (cadetCurriculumMng.grid01.activeRow === undefined || cadetCurriculumMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			cadetCurriculumMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = cadetCurriculumMng.pagination01.getCurrentPage();
			var activeRow = cadetCurriculumMng.grid01.activeRow + (cadetCurriculumMng.pagination01._options.itemsPerPage * (cadetCurriculumMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (cadetCurriculumMng.grid01.data.items[activeRow].stat == "C") {
				cadetCurriculumMng.dataView01.deleteItem(cadetCurriculumMng.grid01.data.items[activeRow].id);
				cadetCurriculumMng.grid01.invalidate();
				cadetCurriculumMng.pagination01.reset(cadetCurriculumMng.grid01.data.items.length);
				cadetCurriculumMng.pagination01.movePageTo(activePage);
				return;
			}
			
			confirmModal.show("삭제확인", "[" + cadetCurriculumMng.grid01.data.items[activeRow].gwamokNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/cadet/education/basicinfo/curriculumMng/deleteCurriculum.do",
					data : cadetCurriculumMng.grid01.data.items[activeRow],
					success : cadetCurriculumMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			cadetCurriculumMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		cadetCurriculumMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!cadetCurriculumMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/cadet/education/basicinfo/curriculumMng/saveCurriculum.do",
				data : {"dataList": JSON.stringify(data)},
				success : cadetCurriculumMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			cadetCurriculumMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = cadetCurriculumMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			cadetCurriculumMng.grid01.scrollRowIntoView((items.length - (cadetCurriculumMng.pagination01._options.itemsPerPage * (cadetCurriculumMng.pagination01._getLastPage() - 1))) - 1);
			cadetCurriculumMng.grid01.setActiveCell((cadetCurriculumMng.dataView01.items.length - (cadetCurriculumMng.pagination01._options.itemsPerPage * (cadetCurriculumMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / cadetCurriculumMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % cadetCurriculumMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				cadetCurriculumMng.pagination01.movePageTo(activePage);
				
				// 과정구분
				if (items[i].gwajeongGb == null || items[i].gwajeongGb === "") {
					warningModal.show("확인", "과정구분을 선택 하십시오.");
					cadetCurriculumMng.grid01.scrollRowIntoView(activeRow);
					cadetCurriculumMng.grid01.setActiveCell(activeRow, 1);
					return false;
				}
				// 훈련구분
				if (items[i].hunryeonGb == null || items[i].hunryeonGb === "") {
					warningModal.show("확인", "훈련구분을 선택 하십시오.");
					cadetCurriculumMng.grid01.scrollRowIntoView(activeRow);
					cadetCurriculumMng.grid01.setActiveCell(activeRow, 2);
					return false;
				}
				// 기수
				if (items[i].gisu == null || items[i].gisu == 0) {
					warningModal.show("확인", "기수를 입력 하십시오.");
					cadetCurriculumMng.grid01.scrollRowIntoView(activeRow);
					cadetCurriculumMng.grid01.setActiveCell(activeRow, 3);
					return false;
				}
				/*
				// 훈련과정
				if (items[i].hunryeonGwajeong == null || items[i].hunryeonGwajeong === "") {
					warningModal.show("확인", "훈련과정을 선택 하십시오.");
					cadetCurriculumMng.grid01.scrollRowIntoView(activeRow);
					cadetCurriculumMng.grid01.setActiveCell(activeRow, 3);
					return false;
				}
				*/
				// 과목코드
				if (items[i].gwamokCd == null || items[i].gwamokCd.trim() === "") {
					warningModal.show("확인", "과목을 선택 하십시오.");
					cadetCurriculumMng.grid01.scrollRowIntoView(activeRow);
					cadetCurriculumMng.grid01.setActiveCell(activeRow, 4);
					return false;
				}
				// 입력한 과목코드가 리스트에 존재하는지 확인
				var count = items.reduce((acc, curr) => {
					if (curr["gwajeongGb"] == items[i].gwajeongGb && curr["gisu"] == items[i].gisu &&
						curr["hunryeonGwajeong"] == items[i].hunryeonGwajeong && curr["hunryeonGb"] == items[i].hunryeonGb &&
						curr["gwamokCd"] == items[i].gwamokCd) {
						return (acc + 1);
					}
					return acc;
				}, 0);
				if (count > 1) {
					warningModal.show("확인", "이미 입력된 교육과목입니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetCurriculumMng.grid01.scrollRowIntoView(i);
						cadetCurriculumMng.grid01.setActiveCell(i, 4);
					});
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
		if (cadetCurriculumMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("과정별교육과목및배점리스트", cadetCurriculumMng.grid01.getColumns(), cadetCurriculumMng.dataView01.getItems(), cadetCurriculumMng.menuInfo);
		}
	},
	
	//---------------------------------------------------
	// 복사
	//---------------------------------------------------
	copy01 : function() {
		// 과정별 시간 편성 및 배점 복사 모달 열기
		openModalPopup("copyCurriculumModal");
	},
	
	//---------------------------------------------------
	// 그리드01 : 과목 검색
	//---------------------------------------------------
	searchSubject01 : function(item, all) {
		// 과목 입력값 있으면 과목검색창 조회조건 설정
		if (item.gwamokCd && all != "all") {
			$("#searchSubjectModal").find("#s_name").val(item.gwamokCd);
		}

		// 과목검색 모달 열기
		openModalPopup("searchSubjectModal");
		
		$("#searchSubjectModal").find(".confirm").off("click").on("click", function() {
			if (!searchSubjectModal.setReturnItem()) return;
			
			// 현재 페이지 변수
			var activePage = cadetCurriculumMng.pagination01._currentPage;
			
			item.gwamokCd = searchSubjectModal.returnItem.gwamokCd;
			item.gwamokNm = searchSubjectModal.returnItem.gwamokNm;
			if (item.stat == "R") item.stat = "U";
			cadetCurriculumMng.dataView01.updateItem(item.id, item);
			
			// 현재 페이지로 이동
			cadetCurriculumMng.pagination01.movePageTo(activePage);
			
			closeModalPopup("searchSubjectModal");
		});
	},
	
};
</script>
