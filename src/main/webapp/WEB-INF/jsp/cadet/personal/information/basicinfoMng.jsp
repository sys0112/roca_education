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

<div class="page-content" id="cadetBasicinfoMng" style="padding: 0.25rem 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="교육과정 선택"></select> 
				</div>
				<div class="col-sm-3">
					<div class="input-group input-group-sm d-flex">
						<input type="text" class="form-control form-control-sm text-center" placeholder="학군단 입력..." name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 입력" />
						<button type="button" class="font-14 btn btn-sm btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="s_btnSearchRntc" id="s_btnSearchRntc">검색</button>
						<input type="text" class="form-control form-control-sm text-center" name="s_hakgundanNm" id="s_hakgundanNm" disabled />
					</div>
				</div>
				<div class="col-sm-1">
					<input type="number" size="3" maxlength="3" value="" class="form-control form-control-sm text-center" name="s_gisu" id="s_gisu" title="기수 입력" />
				</div>
				<div class="col-sm-1">
					<select class="form-select form-select-sm" name="s_sexCd" id="s_sexCd" title="성별 선택"></select> 
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hakjeoksangtae" id="s_hakjeoksangtae" title="학적상태 선택"></select> 
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="성명 입력..." name="s_kname" id="s_kname" title="성명 입력" />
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
					<div class="ms-1">후보생 정보</div>
				</div>
				<div class="col-sm-5 text-end" id="btnCUD">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="cadetBasicinfoMng-myContainer01">
					<div id="cadetBasicinfoMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="cadetBasicinfoMng-pagination01" class="tui-pagination"></div>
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
	cadetBasicinfoMng.menuInfo = ${menuInfo};

	// 최고관리자인 경우 신규/저장/삭제 가능
	if ("${LoginUserVO.adminYn}" == "Y") {
		$('#cadetBasicinfoMng').find('#btnCUD').removeClass("d-none");
	} else {
		$('#cadetBasicinfoMng').find('#btnCUD').addClass("d-none");
	}

	//---------------------------------------------------
	// 검색조건 Select 설정
	//---------------------------------------------------
	// 교육과정
    $('#cadetBasicinfoMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,optionLabel : "교육과정 선택"
	    ,callbackFunc : function() {
	    }
	});
	// 성별
    $('#cadetBasicinfoMng').find('#s_sexCd').setCommonCodeList({
	     daeCd  	 : 'CS180'
	    ,sayongYn 	 : "Y"
	    ,optionLabel : "성별 선택"
	    ,callbackFunc : function() {
    	}
	});
	// 학적상태
    $('#cadetBasicinfoMng').find('#s_hakjeoksangtae').setCommonCodeList({
	     daeCd  	 : 'DC060'
	    ,sayongYn 	 : "Y"
	});

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	cadetBasicinfoMng.seonbalGbList = ${seonbalGbList};				// 선발구분
	cadetBasicinfoMng.sexCdList = ${sexCdList};						// 성별
	cadetBasicinfoMng.hakjeoksangtaeList = ${hakjeoksangtaeList};	// 학적상태
	cadetBasicinfoMng.gwajeongGbList = ${gwajeongGbList};			// 교육과정

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	cadetBasicinfoMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 학군단 input 엔터키
	$('#cadetBasicinfoMng').find("#s_hakgundanCd").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) cadetBasicinfoMng.searchRntc();
	});
	// 검색조건: 학군단 검색 버튼
	$('#cadetBasicinfoMng').find("#s_btnSearchRntc").on("click", function(e) {
		// 소속 검색 실행
		cadetBasicinfoMng.searchRntc("all");
	});

	// 조회
	$("#cadetBasicinfoMng").find("#btnSelect01").on("click", function() {
		cadetBasicinfoMng.selectList01();
	});
	// 엑셀
	$("#cadetBasicinfoMng").find("#btnExcel01").on("click", function() {
		cadetBasicinfoMng.excel01();
	});
	// 신규
	$("#cadetBasicinfoMng").find("#btnAdd01").on("click", function() {
		cadetBasicinfoMng.rowAdd01();
	});
	// 저장
	$("#cadetBasicinfoMng").find("#btnSave01").on("click", function() {
		cadetBasicinfoMng.dataSave01();
	});
	// 삭제
	$("#cadetBasicinfoMng").find("#btnDelete01").on("click", function() {
		cadetBasicinfoMng.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//cadetBasicinfoMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var cadetBasicinfoMng = {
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
	seonbalGbList : [],
	sexCdList : [],
	hakjeoksangtaeList : [],
	gwajeongGbList : [],
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = cadetBasicinfoMng.grid01.getHeader();
	    var headerColumnWidthDiff = cadetBasicinfoMng.grid01.getHeaderColumnWidthDiff();
	    const columns = cadetBasicinfoMng.grid01.getColumns();

		var preHeaderPanelElm = cadetBasicinfoMng.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${cadetBasicinfoMng.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#cadetBasicinfoMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#cadetBasicinfoMng").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ cadetBasicinfoMng.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ cadetBasicinfoMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ cadetBasicinfoMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		cadetBasicinfoMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (cadetBasicinfoMng.dataView01) cadetBasicinfoMng.dataView01.destroy();
		if (cadetBasicinfoMng.grid01) cadetBasicinfoMng.grid01.destroy();

		cadetBasicinfoMng.columns01 = [
		  	{id: "no"				,name: "No."		,field: "no"			,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gwajeongGb"		,name: "*과정구분"		,field: "gwajeongGb"	,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: cadetBasicinfoMng.gwajeongGbList	},
		  	{id: "hakgundanCd"		,name: "한군단코드"	,field: "hakgundanCd"	,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text														,columnGroup: "*학군단"	,columnGroupText: "*학군단"	,headerColspan: true	},
		  	{id: "btnSearchRntc"	,name: "검색"			,field: "btnSearchRntc"	,maxWidth: 	50	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "*학군단"	,columnGroupText: "*학군단"	,headerColspan: true	},
		  	{id: "hakgundanNm"		,name: "학군단명"		,field: "hakgundanNm"	,minWidth: 150	,cssClass: "text-center",resizable: false	,sortable: false																					,columnGroup: "*학군단"	,columnGroupText: "*학군단"	,headerColspan: true	},
		  	{id: "gisu"				,name: "*기수"		,field: "gisu"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text	,inputFormat: "only-num"},
		  	{id: "seonbalGisu"		,name: "선발기수"		,field: "seonbalGisu"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text	,inputFormat: "only-num"},
		  	{id: "sagwanNo"			,name: "*후보생번호"	,field: "sagwanNo"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "kname"			,name: "*성명"		,field: "kname"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "juminNo"			,name: "*주민번호"		,field: "juminNo"		,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text	,inputFormat: "ssn"	,maxLength: 14},
		  	{id: "sexCd"			,name: "*성별"		,field: "sexCd"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: cadetBasicinfoMng.sexCdList	},
		  	{id: "hakjeoksangtae"	,name: "학적상태"		,field: "hakjeoksangtae",minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gunbeon"			,name: "군번"			,field: "gunbeon"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "sinjang"			,name: "신장(키)"		,field: "sinjang"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text	,inputFormat: "num-dot"},
		  	{id: "iphakDt"			,name: "최초입교일"	,field: "iphakDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Flatpickr},
		  	{id: "seonbalGb"		,name: "선발구분"		,field: "seonbalGb"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: cadetBasicinfoMng.seonbalGbList	},
		  	{id: "daehakNm"			,name: "대학명"		,field: "daehakNm"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "hakgwaNm"			,name: "학과(전공)"	,field: "hakgwaNm"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "gunJanghakYn"		,name: "군장학생여부"	,field: "gunJanghakYn"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "bigo"				,name: "비고"			,field: "bigo"			,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		cadetBasicinfoMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		cadetBasicinfoMng.grid01 = new Slick.Grid("#cadetBasicinfoMng-myGrid01", cadetBasicinfoMng.dataView01, cadetBasicinfoMng.columns01, cadetBasicinfoMng.options01);
		cadetBasicinfoMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		cadetBasicinfoMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#cadetBasicinfoMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		cadetBasicinfoMng.grid01.registerPlugin(cadetBasicinfoMng.resizer01);
	  	
	  	// 페이징 처리
	    cadetBasicinfoMng.pagination01 = new tui.Pagination('#cadetBasicinfoMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    cadetBasicinfoMng.dataView01.setPagingOptions({ pageSize: 20 });
	    cadetBasicinfoMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			cadetBasicinfoMng.grid01.getEditController().commitCurrentEdit();
			cadetBasicinfoMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#cadetBasicinfoMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetBasicinfoMng.createHeaderRow01) cadetBasicinfoMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetBasicinfoMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetBasicinfoMng.grid01.updateRowCount();
			cadetBasicinfoMng.grid01.render();
			
			// 총 건수 표시
			$('#cadetBasicinfoMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			cadetBasicinfoMng.pagination01.reset(args.itemCount);
		});
		
		cadetBasicinfoMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			cadetBasicinfoMng.grid01.invalidateRows(args.rows);
			cadetBasicinfoMng.grid01.render();
		});
		
		cadetBasicinfoMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetBasicinfoMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			cadetBasicinfoMng.pagination01.movePageTo(1);
		});

		cadetBasicinfoMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = cadetBasicinfoMng.pagination01.getCurrentPage();
			var activeRow = cadetBasicinfoMng.grid01.activeRow + (cadetBasicinfoMng.pagination01._options.itemsPerPage * (cadetBasicinfoMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") cadetBasicinfoMng.dataView01.items[activeRow].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		cadetBasicinfoMng.grid01.onRendered.subscribe(function (e, args) {
			cadetBasicinfoMng.createHeaderRow01();
		});

		// KeyDown 이벤트 처리
		cadetBasicinfoMng.grid01.onKeyDown.subscribe(function (e, args) {
			if (e.keyCode == 13) {
				// 변경사항 반영
				cadetBasicinfoMng.grid01.getEditController().commitCurrentEdit();
				var item = cadetBasicinfoMng.dataView01.getItem(args.row);
				
				// 학군단 검색 실행
				if (args.cell == 2) cadetBasicinfoMng.searchRntc01(item);
			}
		});
		
		// 클릭 이벤트 처리
		cadetBasicinfoMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			cadetBasicinfoMng.grid01.getEditController().commitCurrentEdit();

			var item = cadetBasicinfoMng.dataView01.getItem(args.row);
	    	    	
			// 학군단 검색 버튼
	    	if (args.cell == 3) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		cadetBasicinfoMng.searchRntc01(item, "all");
			  	}
	    	}
		});
		
		// 상태에 따른 수정불가 컬럼 처리
		cadetBasicinfoMng.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = cadetBasicinfoMng.dataView01.getItem(args.row);

	    	if (args.column.field == "gwajeongGb") return false;	// 과정구분
	    	
	    	if (item.stat == "C") {
	    		if (args.column.field == "sagwanNo") return false;	// 후보생번호
	    	} else {
	    		if (args.column.field == "kname") 			return false;	// 성명
	    		if (args.column.field == "juminNo") 		return false;	// 주민번호
	    		if (args.column.field == "hakjeokSangtae") 	return false;	// 학적상태
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/cadet/personal/information/basicinfoMng/selectCadetList.do",
			data : {
				s_gwajeongGb	: $("#cadetBasicinfoMng").find("#s_gwajeongGb").val(),
				s_hakgundanCd	: $("#cadetBasicinfoMng").find("#s_hakgundanCd").val(),
				s_gisu			: $("#cadetBasicinfoMng").find("#s_gisu").val(),
				s_sexCd			: $("#cadetBasicinfoMng").find("#s_sexCd").val(),
				s_hakjeoksangtae: $("#cadetBasicinfoMng").find("#s_hakjeoksangtae").val(),
				s_kname			: $("#cadetBasicinfoMng").find("#s_kname").val(),
			},
			success : cadetBasicinfoMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		cadetBasicinfoMng.initGrid01();
		
		cadetBasicinfoMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetBasicinfoMng.data01.length; i++){
			cadetBasicinfoMng.data01[i].stat 			= "R";
			cadetBasicinfoMng.data01[i].id 				= "id_" + i;
			cadetBasicinfoMng.data01[i].no 				= i + 1;
			cadetBasicinfoMng.data01[i].sort 			= (cadetBasicinfoMng.data01[i].sort) ? cadetBasicinfoMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			cadetBasicinfoMng.data01[i].btnSearchRntc	= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		cadetBasicinfoMng.dataView01.beginUpdate();
		cadetBasicinfoMng.dataView01.setItems(cadetBasicinfoMng.data01);
		cadetBasicinfoMng.dataView01.endUpdate();
		
		cadetBasicinfoMng.grid01.setFocus();
		cadetBasicinfoMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 검색조건: 과정구분
		if ($("#cadetBasicinfoMng").find("#s_gwajeongGb").val() == "") {
			warningModal.show("확인", "과정구분을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("#cadetBasicinfoMng").find("#s_gwajeongGb").focus();
			});
			return;
		}
		// 검색조건: 학군사관(111)이고, 학군단 없는 경우
		if ($("#cadetBasicinfoMng").find("#s_gwajeongGb").val() == "111" && $("#cadetBasicinfoMng").find("#s_hakgundanCd").val() == "") {
			warningModal.show("확인", "조회조건에 학군단을 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("#cadetBasicinfoMng").find("#s_hakgundanCd").focus();
			});
			return;
		}
		
		// 변경사항 반영
		cadetBasicinfoMng.grid01.getEditController().commitCurrentEdit();

		var item = {
			stat			: "C",
			id				: "id_" + (new Date()).getTime(),
			sayongYn		: "Y",
			gwajeongGb		: $("#cadetBasicinfoMng").find("#s_gwajeongGb").val(),	// 검색조건의 교육과정
			hakgundanCd		: $("#cadetBasicinfoMng").find("#s_hakgundanCd").val(),	// 검색조건의 학군단코드
			hakgundanNm		: $("#cadetBasicinfoMng").find("#s_hakgundanNm").val(),	// 검색조건의 학군단명
			gisu			: $("#cadetBasicinfoMng").find("#s_gisu").val(),		// 검색조건의 기수
			hakjeoksangtae	: "재학",
			hakbeon			: "자동생성",
			sagwanNo		: "자동생성",
			btnSearchRntc	: "검색",		// 버튼의 텍스트로 사용할 문구 설정
		};
		cadetBasicinfoMng.dataView01.beginUpdate();
		cadetBasicinfoMng.dataView01.addItem(item);
		cadetBasicinfoMng.dataView01.endUpdate();
		
		cadetBasicinfoMng.grid01.setFocus();
		cadetBasicinfoMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		cadetBasicinfoMng.pagination01.reset(cadetBasicinfoMng.dataView01.items.length);
		cadetBasicinfoMng.dataView01.setPagingOptions({ pageNum: cadetBasicinfoMng.pagination01._getLastPage() - 1 });
		cadetBasicinfoMng.pagination01.movePageTo(cadetBasicinfoMng.pagination01._getLastPage());
		cadetBasicinfoMng.grid01.scrollRowIntoView((cadetBasicinfoMng.dataView01.items.length - (cadetBasicinfoMng.pagination01._options.itemsPerPage * (cadetBasicinfoMng.pagination01._getLastPage() - 1))) - 1);
		cadetBasicinfoMng.grid01.setActiveCell((cadetBasicinfoMng.dataView01.items.length - (cadetBasicinfoMng.pagination01._options.itemsPerPage * (cadetBasicinfoMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		// 최고관리자(CS997) 아니면 삭제 불가
		if ("${LoginUserVO.adminYn}" != "Y") {
			warningModal.show("확인", "삭제 권한이 없습니다.");
			return;
		}
		
		// 학군사관 정보는 삭제 불가
		if ($("#cadetBasicinfoMng").find("#s_gwajeongGb").val() == "111") {
			warningModal.show("확인", "학군사관정보는 삭제 할 수 없습니다.");
			return;
		}
		
		if (cadetBasicinfoMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (cadetBasicinfoMng.grid01.activeRow === undefined || cadetBasicinfoMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			cadetBasicinfoMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = cadetBasicinfoMng.pagination01.getCurrentPage();
			var activeRow = cadetBasicinfoMng.grid01.activeRow + (cadetBasicinfoMng.pagination01._options.itemsPerPage * (cadetBasicinfoMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (cadetBasicinfoMng.grid01.data.items[activeRow].stat == "C") {
				cadetBasicinfoMng.dataView01.deleteItem(cadetBasicinfoMng.grid01.data.items[activeRow].id);
				cadetBasicinfoMng.grid01.invalidate();
				cadetBasicinfoMng.pagination01.reset(cadetBasicinfoMng.grid01.data.items.length);
				cadetBasicinfoMng.pagination01.movePageTo(activePage);
				return;
			}
			
			confirmModal.show("삭제확인", "[" + cadetBasicinfoMng.grid01.data.items[activeRow].kname + "(" + cadetBasicinfoMng.grid01.data.items[activeRow].sagwanNo + ")" + "] 삭제 하시겠습니까?\n삭제 후 복구 할 수 없습니다.");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/cadet/personal/information/basicinfoMng/deleteCadet.do",
					data : cadetBasicinfoMng.grid01.data.items[activeRow],
					success : cadetBasicinfoMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			cadetBasicinfoMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		cadetBasicinfoMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!cadetBasicinfoMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/cadet/personal/information/basicinfoMng/saveCadet.do",
				data : {"dataList": JSON.stringify(data)},
				success : cadetBasicinfoMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			cadetBasicinfoMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = cadetBasicinfoMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			cadetBasicinfoMng.grid01.scrollRowIntoView((items.length - (cadetBasicinfoMng.pagination01._options.itemsPerPage * (cadetBasicinfoMng.pagination01._getLastPage() - 1))) - 1);
			cadetBasicinfoMng.grid01.setActiveCell((cadetBasicinfoMng.dataView01.items.length - (cadetBasicinfoMng.pagination01._options.itemsPerPage * (cadetBasicinfoMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / cadetBasicinfoMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % cadetBasicinfoMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				cadetBasicinfoMng.pagination01.movePageTo(activePage);
				
				// 과정구부
				if (items[i].gwajeongGb == null || items[i].gwajeongGb === "") {
					warningModal.show("확인", "과정구분이 미입력된 정보가 있습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetBasicinfoMng.grid01.scrollRowIntoView(activeRow);
						cadetBasicinfoMng.grid01.setActiveCell(activeRow, 1);
					});
					return false;
				}
				// 학군사관(111)인 경우 학군단
				if (items[i].gwajeongGb == "111" && items[i].hakgundanCd.trim() === "") {
					warningModal.show("확인", "학군단이 미입력된 정보가 있습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetBasicinfoMng.grid01.scrollRowIntoView(activeRow);
						cadetBasicinfoMng.grid01.setActiveCell(activeRow, 2);
					});
					return false;
				}
				// 기수
				if (items[i].gisu == null || items[i].gisu.trim() === "") {
					warningModal.show("확인", "기수가 미입력된 정보가 있습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetBasicinfoMng.grid01.scrollRowIntoView(activeRow);
						cadetBasicinfoMng.grid01.setActiveCell(activeRow, 5);
					});
					return false;
				}
				// 성명
				if (items[i].kname == null || items[i].kname.trim() === "") {
					warningModal.show("확인", "성명이 미입력된 정보가 있습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetBasicinfoMng.grid01.scrollRowIntoView(activeRow);
						cadetBasicinfoMng.grid01.setActiveCell(activeRow, 8);
					});
					return false;
				}
				// 주민번호
				if (items[i].juminNo == null || items[i].juminNo.trim() === "") {
					warningModal.show("확인", "주민번호가 미입력된 정보가 있습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetBasicinfoMng.grid01.scrollRowIntoView(activeRow);
						cadetBasicinfoMng.grid01.setActiveCell(activeRow, 9);
					});
					return false;
				}
				// 성별
				if (items[i].sexCd == null || items[i].sexCd === "") {
					warningModal.show("확인", "성별이 미입력된 정보가 있습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetBasicinfoMng.grid01.scrollRowIntoView(activeRow);
						cadetBasicinfoMng.grid01.setActiveCell(activeRow, 10);
					});
					return false;
				}

				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// 검색조건 : 학군단 검색
	//---------------------------------------------------
	searchRntc : function(all) {
		// 소속 입력값 있으면 부서검색창 조회조건 설정
		if ($('#cadetBasicinfoMng').find('#s_hakgundanCd').val().trim() != "" && all != "all") {
			$("#searchRntcModal").find("#s_hakgundanNm").val($('#cadetBasicinfoMng').find('#s_hakgundanCd').val().trim());
		}

		// 학군단 검색 모달 열기
		openModalPopup("searchRntcModal");
		
		$("#searchRntcModal").find(".confirm").off("click").on("click", function() {
			if (!searchRntcModal.setReturnItem()) return;
			
			$('#cadetBasicinfoMng').find('#s_hakgundanCd').val(searchRntcModal.returnItem.hakgundanCd);
			$('#cadetBasicinfoMng').find('#s_hakgundanNm').val(searchRntcModal.returnItem.hakgundanNm);
			
			closeModalPopup("searchRntcModal");
		});
	},

	//---------------------------------------------------
	// 그리드01 : 학군단 검색
	//---------------------------------------------------
	searchRntc01 : function(item, all) {
		// 코드 입력값 있으면 부서검색창 조회조건 설정
		if (item.hakgundanCd && all != "all") {
			$("#searchRntcModal").find("#s_hakgundanNm").val(item.hakgundanCd);
		}

		// 학군단 검색 모달 열기
		openModalPopup("searchRntcModal");
		
		$("#searchRntcModal").find(".confirm").off("click").on("click", function() {
			if (!searchRntcModal.setReturnItem()) return;
			
			// 현재 페이지 변수
			var activePage = cadetBasicinfoMng.pagination01._currentPage;
			
			item.hakgundanCd = searchRntcModal.returnItem.hakgundanCd;
			item.hakgundanNm = searchRntcModal.returnItem.hakgundanNm;
			if (item.stat == "R") item.stat = "U";
			cadetBasicinfoMng.dataView01.updateItem(item.id, item);
			
			// 현재 페이지로 이동
			cadetBasicinfoMng.pagination01.movePageTo(activePage);
			
			closeModalPopup("searchRntcModal");
		});
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (cadetBasicinfoMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("후보생리스트", cadetBasicinfoMng.grid01.getColumns(), cadetBasicinfoMng.dataView01.getItems(), cadetBasicinfoMng.menuInfo);
		}
	},
};
</script>
