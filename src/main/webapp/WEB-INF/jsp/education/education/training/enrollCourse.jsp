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

<!-- 일괄생성 모달 -->
<jsp:include page="./popup/batchEnrollCoursePopup.jsp" />

<div class="page-content" id="educationEnrollCourse" style="padding: 10px 3px 3px 3px">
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
					<input type="number" size="4" maxlength="4" value="${TrainingSchedule.curYear}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="훈련구분 선택"></select>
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
				<div class="col-sm-auto d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">훈련일정</div>
				</div>
				<!--  
				<div class="col-sm-auto">
					<div>(대상자 조회 : 더블클릭)</div>
				</div>
				-->
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center mb-2">
				<div class="col-sm d-flex" id="educationEnrollCourse-myContainer01">
					<div id="educationEnrollCourse-myGrid01" class="slick-container alpine-theme"></div>
				</div>
			</div>
			<div class="row align-items-center mb-1">
				<div class="col-sm-6 justify-content-between d-flex">
					<div class="align-items-center d-flex">
						<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
						<div class="ms-1">과정별 대상자 등록</div>
					</div>
					<div class="align-items-center text-end d-flex gap-2" id="searchSub">
						<div>
							권역구분
						</div>
						<div>
							<select class="form-select form-select-sm" name="s_gwonyeokGb" id="s_gwonyeokGb" title="권역구분 선택"></select>
						</div>
						<div>
							학군단
						</div>
						<div>
							<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 선택"></select>
						</div>
					</div>
				</div>
				<div class="col-sm-auto text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnBatch"><i class="bx bx-layer-plus"></i>일괄생성</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd02"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDownloadForm"><i class="bx bx-download"></i>양식다운로드</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnUploadExcel"><i class="bx bx-upload"></i>엑셀업로드</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="educationEnrollCourse-myContainer02">
					<div id="educationEnrollCourse-myGrid02" class="slick-container alpine-theme"></div>
				</div>
			</div>
		</div>
	</div>	
	
	<!-- 양식다운로드용 그리드 -->
	<div id="educationEnrollCourse-downloadFormGrid" class="d-none"></div>
	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".xls,.xlsx," onchange="educationEnrollCourse.uploadExcel();" />		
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
	educationEnrollCourse.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#educationEnrollCourse').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#educationEnrollCourse').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,callbackFunc : function() {
	    	// 훈련기간인 경우
	    	if ("${trainingSchedule.curYn}" == "Y") $('#educationEnrollCourse').find('#s_gwajeongGb').val("${trainingSchedule.curGwajeong}");
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#educationEnrollCourse').find('#s_gwajeongGb').val("111");
	    		$('#educationEnrollCourse').find('#s_gwajeongGb').attr("disabled", true);	// 비활성화
	    	}
	    }
	});
	// 훈련구분
    $('#educationEnrollCourse').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "전체"
	});
	// 권역구분
    $('#educationEnrollCourse').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
	    ,optionLabel : "전체"
	    ,callbackFunc : function() {
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#educationEnrollCourse').find('#s_gwonyeokGb').val("");
	    		$('#educationEnrollCourse').find('#s_gwonyeokGb').attr("disabled", true);	// 비활성화
	    	}
	    }
	});
	// 학군단
    $('#educationEnrollCourse').find('#s_hakgundanCd').setCommonCodeList({
        url  	     : contextRoot + "/rntc/rntc/mng/rntcMng/selectRntcList.do"
        ,valueField  : 'hakgundanCd'
        ,labelField  : 'hakgundanNm'
        ,s_gwonyeokGb: $('#educationEnrollCourse').find("#s_gwonyeokGb").val()
	    ,optionLabel : "전체"
	    ,callbackFunc : function() {
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#educationEnrollCourse').find('#s_hakgundanCd').val("${LoginUserVO.buseoCd.substring(2)}");
	    		$('#educationEnrollCourse').find('#s_hakgundanCd').attr("disabled", true);	// 비활성화
	    	}
	    }
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	educationEnrollCourse.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 과정구분 변경
	$('#educationEnrollCourse').find('#s_gwajeongGb').on("change", function(e) {
		// 전체 그리드 초기화
		educationEnrollCourse.initGridAll();
		
		// 학군사관(111) 여부에 따라 서브 조회조건 Visible 처리
		if ($('#educationEnrollCourse').find('#s_gwajeongGb').val() == "111") {
			$('#educationEnrollCourse').find('#searchSub').removeClass("d-none");
		} else {
			$('#educationEnrollCourse').find('#searchSub').addClass("d-none");
			$('#educationEnrollCourse').find('#s_hakgundanCd').val("");
		}
	});
	// 검색조건: 권역구분 변경
	$('#educationEnrollCourse').find('#s_gwonyeokGb').on("change", function(e) {
		// 학군단 select 설정
	    $('#educationEnrollCourse').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/rntc/rntc/mng/rntcMng/selectRntcList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,s_gwonyeokGb: $('#educationEnrollCourse').find("#s_gwonyeokGb").val()
		    ,optionLabel : "전체"
		});
	});
	// 검색조건: 학군단 변경
	$('#educationEnrollCourse').find('#s_hakgundanCd').on("change", function(e) {
		// 전체 그리드 초기화
		educationEnrollCourse.initGridAll();
	});

	// 조회
	$('#educationEnrollCourse').find("#btnSelect01").on("click", function() {
		educationEnrollCourse.selectList01();
	});
	// 양식다운로드
	$('#educationEnrollCourse').find("#btnDownloadForm").on("click", function() {
		educationEnrollCourse.downloadForm();
	});
	// 엑셀업로드
	$('#educationEnrollCourse').find("#btnUploadExcel").on("click", function() {
		// 입력기간 확인 및 함수실행
		educationEnrollCourse.allowInputYn(educationEnrollCourse.uploadFile);
	});
	// 신규
	$('#educationEnrollCourse').find("#btnAdd02").on("click", function() {
		// 입력기간 확인 및 함수실행
		educationEnrollCourse.allowInputYn(educationEnrollCourse.rowAdd02);
	});
	// 저장
	$('#educationEnrollCourse').find("#btnSave02").on("click", function() {
		// 입력기간 확인 및 함수실행
		educationEnrollCourse.allowInputYn(educationEnrollCourse.dataSave02);
	});
	// 삭제
	$('#educationEnrollCourse').find("#btnDelete02").on("click", function() {
		// 입력기간 확인 및 함수실행
		educationEnrollCourse.allowInputYn(educationEnrollCourse.rowDelete02);
	});
	// 일괄생성
	$('#educationEnrollCourse').find("#btnBatch").on("click", function() {
		// 입력기간 확인 및 함수실행
		educationEnrollCourse.allowInputYn(educationEnrollCourse.batch);
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//educationEnrollCourse.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var educationEnrollCourse = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	resizer02 : null,
	grid01 : null,
	grid02 : null,
	dataView01 : null,
	dataView02 : null,
	data01 : {},
	data02 : {},
	columns01 : [],
	columns02 : [],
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
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 체크박스 행 선택기 할당 변수
	checkboxSelector02 : null,
	// 그리드 SelectBox 목록 저장할 변수
	dsIpgyoYnList : [
		{"code": "Y", "name": "입교"},
		{"code": "N", "name": "미입교"},
	],
	bigoList : [
		{"code": "", "name": ""},
		{"code": "1", "name": "임관유예자"},
		{"code": "2", "name": "유급자"},
		{"code": "3", "name": "4-2휴학자"},
	],

	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow02 : function() {
		var header = educationEnrollCourse.grid02.getHeader();
	    var headerColumnWidthDiff = educationEnrollCourse.grid02.getHeaderColumnWidthDiff();
	    const columns = educationEnrollCourse.grid02.getColumns();

		var preHeaderPanelElm = educationEnrollCourse.grid02.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${educationEnrollCourse.grid02.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#educationEnrollCourse").find("#educationEnrollCourse-myGrid02").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#educationEnrollCourse").find("#educationEnrollCourse-myGrid02").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ educationEnrollCourse.grid02.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ educationEnrollCourse.grid02.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ educationEnrollCourse.grid02.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		educationEnrollCourse.initGrid01();
		educationEnrollCourse.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (educationEnrollCourse.dataView01) educationEnrollCourse.dataView01.destroy();
		if (educationEnrollCourse.grid01) educationEnrollCourse.grid01.destroy();

		educationEnrollCourse.columns01 = [
		  	{id: "no"					,name: "No."		,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "joGbNm"				,name: "조구분"		,field: "joGbNm"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hunryeonNm"			,name: "훈련명"		,field: "hunryeonNm"		,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "startDt"				,name: "훈련시작일자"	,field: "startDt"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "endDt"				,name: "훈련종료일자"	,field: "endDt"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jusu"					,name: "훈련기간(주)"	,field: "jusu"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hunryeonGwajeongNm"	,name: "훈련과정"		,field: "hunryeonGwajeongNm",minWidth: 150	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "bigo"					,name: "비고"			,field: "bigo"				,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		educationEnrollCourse.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		educationEnrollCourse.grid01 = new Slick.Grid("#educationEnrollCourse-myGrid01", educationEnrollCourse.dataView01, educationEnrollCourse.columns01, educationEnrollCourse.options01);
		educationEnrollCourse.grid01.setSelectionModel(new Slick.RowSelectionModel());

		educationEnrollCourse.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#educationEnrollCourse-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 350,  // defaults to 20
	        minHeight: 124,     // defaults to 180
	        minWidth: 300,      // defaults to 300

	        // you can also add some max values (none by default)
	        maxHeight: 124,
	        // maxWidth: 2000
	    }
	    // the 2nd argument is an object and is optional
	    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
	    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
	    // { height: 300 }
	  	);
		educationEnrollCourse.grid01.registerPlugin(educationEnrollCourse.resizer01);
	  	
		// 총 건수 초기화
	    $('#educationEnrollCourse').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationEnrollCourse.createHeaderRow01) educationEnrollCourse.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationEnrollCourse.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			educationEnrollCourse.grid01.updateRowCount();
			educationEnrollCourse.grid01.render();
			
			// 총 건수 표시
			$('#educationEnrollCourse').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		educationEnrollCourse.dataView01.onRowsChanged.subscribe(function (e, args) {
			educationEnrollCourse.grid01.invalidateRows(args.rows);
			educationEnrollCourse.grid01.render();
		});
		
		educationEnrollCourse.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationEnrollCourse.dataView01.sort(comparer, args.sortAsc);
		});

		educationEnrollCourse.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") educationEnrollCourse.dataView01.items[args.row].stat = "U";
		});

		educationEnrollCourse.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = educationEnrollCourse.dataView01.getItem(args.rows[0]);
			
			// 학군단코드 추가
			item.s_hakgundanCd = $("#educationEnrollCourse").find("#s_hakgundanCd").val();
			// 과정별 대상자 조회
			setTimeout(function() {
				educationEnrollCourse.selectList02(item);
			}, 100);
		});

		// 더블클릭 이벤트 처리
		educationEnrollCourse.grid01.onDblClick.subscribe(function (e, args) {
			var item = educationEnrollCourse.dataView01.getItem(args.row);
		});

		// 클릭 이벤트 처리
		educationEnrollCourse.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			educationEnrollCourse.grid01.getEditController().commitCurrentEdit();
			var item = educationEnrollCourse.dataView01.getItem(args.row);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (educationEnrollCourse.dataView02) educationEnrollCourse.dataView02.destroy();
		if (educationEnrollCourse.grid02) educationEnrollCourse.grid02.destroy();

		// checkboxSelector 생성
		educationEnrollCourse.checkboxSelector02 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		educationEnrollCourse.columns02 = [
			educationEnrollCourse.checkboxSelector02.getColumnDefinition(),
		  	{id: "no"			,name: "No."							,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gisu"			,name: "기수"								,field: "gisu"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sagwanNo"		,name: "후보생번호"						,field: "sagwanNo"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text						,columnGroup: "*후보생번호"	,columnGroupText: "*후보생번호"	,headerColspan: true	},
		  	{id: "btnSearch"	,name: "검색"								,field: "btnSearch"		,maxWidth: 	50	,cssClass: "text-center",resizable: false	,sortable: false	,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "*후보생번호"	,columnGroupText: "*후보생번호"	,headerColspan: true	},
		  	{id: "kname"		,name: "성명"								,field: "kname"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hakgwaNm"		,name: "학과(전공)"						,field: "hakgwaNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "haknyeon"		,name: "학년"								,field: "haknyeon"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "birthDt"		,name: "생년월일"							,field: "birthDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sexNm"		,name: "성별"								,field: "sexNm"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "dsIpgyoYn"	,name: "*입교여부"							,field: "dsIpgyoYn"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: educationEnrollCourse.dsIpgyoYnList},
		  	{id: "dsSayu"		,name: "미입교사유"						,field: "dsSayu"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "bigo"			,name: "비고"								,field: "bigo"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: educationEnrollCourse.bigoList},
		  	{id: "witakYn"		,name: "<center>해외<br>교환학생</center>"	,field: "witakYn"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "gwamokIsuYn"	,name: "<center>과목<br>미이수자</center>"	,field: "gwamokIsuYn"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		];

		// instantiate SlickGrid and SlickDataView
		educationEnrollCourse.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		educationEnrollCourse.grid02 = new Slick.Grid("#educationEnrollCourse-myGrid02", educationEnrollCourse.dataView02, educationEnrollCourse.columns02, educationEnrollCourse.options02);
		educationEnrollCourse.grid02.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		educationEnrollCourse.grid02.registerPlugin(educationEnrollCourse.checkboxSelector02);

		educationEnrollCourse.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#educationEnrollCourse-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		educationEnrollCourse.grid02.registerPlugin(educationEnrollCourse.resizer02);
		
		// 총 건수 초기화
	    $('#educationEnrollCourse').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationEnrollCourse.createHeaderRow02) educationEnrollCourse.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationEnrollCourse.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			educationEnrollCourse.grid02.updateRowCount();
			educationEnrollCourse.grid02.render();
			
			// 총 건수 표시
			$('#educationEnrollCourse').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		educationEnrollCourse.dataView02.onRowsChanged.subscribe(function (e, args) {
			educationEnrollCourse.grid02.invalidateRows(args.rows);
			educationEnrollCourse.grid02.render();
		});
		
		educationEnrollCourse.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationEnrollCourse.dataView02.sort(comparer, args.sortAsc);
		});

		educationEnrollCourse.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") educationEnrollCourse.dataView02.items[args.row].stat = "U";
			
			// 입교여부 변경
			if (args.column.id =="dsIpgyoYn") {
				if (args.item.dsIpgyoYn == "Y") {
					// 입교
					educationEnrollCourse.dataView02.items[args.row].dsSayu = "";
				} else {
					// 미입교
					educationEnrollCourse.dataView02.items[args.row].dsSayu = "";
					educationEnrollCourse.dataView02.items[args.row].gwamokIsuYn = "";
					educationEnrollCourse.dataView02.items[args.row].bigo = "";
				}
			}
			// 비고 변경
			if (args.column.id =="bigo") {
				if (args.item.bigo != "") educationEnrollCourse.dataView02.items[args.row].gwamokIsuYn = "N";
			}
		});
		
		// 헤더 grouping 관련 다시 그리기
		educationEnrollCourse.grid02.onRendered.subscribe(function (e, args) {
			educationEnrollCourse.createHeaderRow02();
		});

		// KeyDown 이벤트 처리
		educationEnrollCourse.grid02.onKeyDown.subscribe(function (e, args) {
			if (e.keyCode == 13) {
				// 변경사항 반영
				educationEnrollCourse.grid02.getEditController().commitCurrentEdit();
				var item = educationEnrollCourse.dataView02.getItem(args.row);
				
				// 후보생 검색 실행
				if (args.cell == 3) educationEnrollCourse.searchCadet02(item);
			}
		});
		
		// 클릭 이벤트 처리
		educationEnrollCourse.grid02.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			educationEnrollCourse.grid02.getEditController().commitCurrentEdit();			
			var item = educationEnrollCourse.dataView02.getItem(args.row);

			// 후보생 검색 버튼
			if (args.cell == 4) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		educationEnrollCourse.searchCadet02(item, "all");
			  	}
			}
			
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		// 전체 그리드 초기화
		educationEnrollCourse.initGridAll();
		
		// 학군사관(111)인 경우 학군단 확인
		if ($("#educationEnrollCourse").find("#s_gwajeongGb").val() == "111" && $("#educationEnrollCourse").find("#s_hakgundanCd").val() == "") {
			warningModal.show("확인", "학군단을 반드시 선택해 주십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#educationEnrollCourse').find('#s_hakgundanCd').focus();
			});
			return;
		}
		
		var ajaxOption = {
			url : contextRoot + "/education/education/training/enrollCourse/selectTrainingList.do",
			data : {
				s_year				: $("#educationEnrollCourse").find("#s_year").val(),
				s_gwajeongGb		: $("#educationEnrollCourse").find("#s_gwajeongGb").val(),
				s_hunryeonGb		: $("#educationEnrollCourse").find("#s_hunryeonGb").val(),
			},
			success : educationEnrollCourse.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 전체 그리드 초기화
		educationEnrollCourse.initGridAll();
		
		educationEnrollCourse.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationEnrollCourse.data01.length; i++){
			educationEnrollCourse.data01[i].stat 	= "R";
			educationEnrollCourse.data01[i].id 		= "id_" + i;
			educationEnrollCourse.data01[i].no 		= i + 1;
			educationEnrollCourse.data01[i].sort 	= (educationEnrollCourse.data01[i].sort) ? educationEnrollCourse.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationEnrollCourse.dataView01.beginUpdate();
		educationEnrollCourse.dataView01.setItems(educationEnrollCourse.data01);
		educationEnrollCourse.dataView01.endUpdate();
		
		educationEnrollCourse.grid01.setFocus();
		educationEnrollCourse.grid01.invalidate();
		
		// 첫번째 Row 선택
		educationEnrollCourse.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/education/education/training/enrollCourse/selectPersonList.do",
				data : item,
				success : educationEnrollCourse.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		educationEnrollCourse.initGrid02();
		
		educationEnrollCourse.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationEnrollCourse.data02.length; i++){
			educationEnrollCourse.data02[i].stat = "R";
			educationEnrollCourse.data02[i].id = "id_" + i;
			educationEnrollCourse.data02[i].no = i + 1;
			educationEnrollCourse.data02[i].sort = (educationEnrollCourse.data02[i].sort) ? educationEnrollCourse.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			educationEnrollCourse.data02[i].btnSearch= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		educationEnrollCourse.dataView02.beginUpdate();
		educationEnrollCourse.dataView02.setItems(educationEnrollCourse.data02);
		educationEnrollCourse.dataView02.endUpdate();
		
		educationEnrollCourse.grid02.setFocus();
		educationEnrollCourse.grid02.invalidate();
	},

	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd02 : function() {
		var activeRow = educationEnrollCourse.grid01.activeRow;		// 그리드01 현재 Row
		var item01 = educationEnrollCourse.grid01.data.items[activeRow];
		
		if(!item01) {
			warningModal.show("확인", "훈련일정을 선택해 주십시오.");
			return;
		};

		var item = {
				stat		: "C",
				id			: "id_" + (new Date()).getTime(),
				nyeondo		: item01.nyeondo,
				gwajeongGb	: item01.gwajeongGb,
				chasu		: item01.chasu,
				dsIpgyoYn	: "Y",
				btnSearch	: "검색",		// 버튼의 텍스트로 사용할 문구 설정
				};
		educationEnrollCourse.dataView02.beginUpdate();
		educationEnrollCourse.dataView02.addItem(item);
		educationEnrollCourse.dataView02.endUpdate();

		educationEnrollCourse.grid02.setFocus();
		educationEnrollCourse.grid02.invalidate();
		
		// 마지막 Row로 이동
		educationEnrollCourse.grid02.scrollRowIntoView(educationEnrollCourse.dataView02.items.length - 1);
		educationEnrollCourse.grid02.setActiveCell(educationEnrollCourse.dataView02.items.length - 1, 3);	// 후보생번호
	},

	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete02 : function() {
		var data = [];
		var items = educationEnrollCourse.grid02.data.rows;
		
		var selctedIdx = educationEnrollCourse.grid02.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			data.push(items[selctedIdx[i]]);
		}

		if (data.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "선택한 " + data.length + "명의 후보생을 훈련대상자에서 삭제하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/training/enrollCourse/deletePerson.do",
				data : {"dataList": JSON.stringify(data)},
				success : educationEnrollCourse.deleteCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	deleteCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);

			// 삭제 성공이므로 재조회
			var activeRow = educationEnrollCourse.grid01.activeRow;		// 그리드01 현재 Row
			var item = educationEnrollCourse.grid01.data.items[activeRow];
			educationEnrollCourse.selectList02(item);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
		
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : function() {
		// 변경사항 반영
		educationEnrollCourse.grid02.getEditController().commitCurrentEdit();

		var data = [];
		if (!educationEnrollCourse.checkValid02(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "입영훈련대상자를 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/training/enrollCourse/savePerson.do",
				data : {"dataList": JSON.stringify(data)},
				success : educationEnrollCourse.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			
			// 저장 성공이므로 재조회
			var activeRow = educationEnrollCourse.grid01.activeRow;		// 그리드01 현재 Row
			var item = educationEnrollCourse.grid01.data.items[activeRow];
			educationEnrollCourse.selectList02(item);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid02 : function(data) {
		var items = educationEnrollCourse.grid02.data.items;
		for (var i = 0; i < items.length; i++) {
			educationEnrollCourse.grid02.scrollRowIntoView(items.length - 1);
			educationEnrollCourse.grid02.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 한글명
				if (items[i].kname == null || items[i].kname.trim() === "") {
					warningModal.show("확인", "후보생을 검색해 주십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationEnrollCourse.grid02.scrollRowIntoView(i);
						educationEnrollCourse.grid02.setActiveCell(i, 3);	// 후보생번호
					});
					return false;
				}
				// 입교여부
				if (items[i].dsIpgyoYn == null || items[i].dsIpgyoYn.trim() === "") {
					warningModal.show("확인", "입교여부를 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationEnrollCourse.grid02.scrollRowIntoView(i);
						educationEnrollCourse.grid02.setActiveCell(i, 10);
					});
					return false;
				}
				// 미입교인 경우 미입교사유 확인
				if (items[i].dsIpgyoYn == "N" && (items[i].dsSayu == null || items[i].dsSayu.trim() === "")) {
					warningModal.show("확인", "미입교사유를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationEnrollCourse.grid02.scrollRowIntoView(i);
						educationEnrollCourse.grid02.setActiveCell(i, 11);
					});
					return false;
				}
				// 기타사항 등록시 과목이수자여부 확인
				if (!(items[i].bigo == null || items[i].bigo.trim() === "") && items[i].gwamokIsuYn == "Y") {
					warningModal.show("확인", "기타사항이 등록되었을 경우 과목미이수자로 선택할 수 없습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationEnrollCourse.grid02.scrollRowIntoView(i);
						educationEnrollCourse.grid02.setActiveCell(i, 11);
					});
					return false;
				}
				
				// 학군단 코드/명 추가
				items[i].s_hakgundanCd = $("#educationEnrollCourse").find("#s_hakgundanCd").val();
				items[i].s_hakgundanNm = $("#educationEnrollCourse").find("#s_hakgundanCd :selected").text();
				
				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// 일괄생성
	//---------------------------------------------------
	batch : function() {
		// 학군사관(111)인 경우 학군단 확인
		if ($("#educationEnrollCourse").find("#s_gwajeongGb").val() == "111" && $("#educationEnrollCourse").find("#s_hakgundanCd").val() == "") {
			warningModal.show("확인", "일괄생성하고자 하는 학군단을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#educationEnrollCourse').find('#s_hakgundanCd').focus();
			});
			return;
		}
		
		// 그리드01 확인
		if (educationEnrollCourse.grid01.data.items.length == 0) {
			warningModal.show("확인", "대상자를 생성할 훈련일정이 없습니다.");
			return;
		}
				
		// 파라미터 설정
		var activeRow = educationEnrollCourse.grid01.activeRow;		// 그리드01 현재 Row
		var item = educationEnrollCourse.grid01.data.items[activeRow];
		item.s_hakgundanCd = $("#educationEnrollCourse").find("#s_hakgundanCd").val();	// 학군단코드 추가
		batchEnrollCourseModal.paramItem = item;
		
		// 일괄생성 모달 열기
		openModalPopup("batchEnrollCourseModal");
	},

	//---------------------------------------------------
	// 그리드02 : 후보생 검색
	//---------------------------------------------------
	searchCadet02 : function(item, all) {
		item.gwonyeokGb = $("#educationEnrollCourse").find("#s_gwonyeokGb").val()		// 권역 추가
		item.hakgundanCd = $("#educationEnrollCourse").find("#s_hakgundanCd").val()		// 학군단 추가
		
		// 파라미터 설정
		searchCadetModal.paramItem = item;
		
		// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
		if (item.sagwanNo && all != "all") {
			$("#searchCadetModal").find("#s_sagwanNo").val(item.sagwanNo);
		}

		// 후보생 검색 모달 열기
		openModalPopup("searchCadetModal");
		
		$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
			if (!searchCadetModal.setReturnItem()) return;
			
			item.sagwanNo = searchCadetModal.returnItem.sagwanNo;
			item.kname = searchCadetModal.returnItem.kname;
			item.hakbeon = searchCadetModal.returnItem.hakbeon;
			item.gisu = searchCadetModal.returnItem.gisu;
			item.hakgwaNm = searchCadetModal.returnItem.hakgwaNm;
			item.haknyeon = searchCadetModal.returnItem.haknyeon;
			item.birthDt = searchCadetModal.returnItem.birthDt;
			item.sexNm = searchCadetModal.returnItem.sexNm;
			if (item.stat == "R") item.stat = "U";
			educationEnrollCourse.dataView02.updateItem(item.id, item);
			
			var activeRow = educationEnrollCourse.grid02.activeRow;
			educationEnrollCourse.grid02.scrollRowIntoView(activeRow);
			educationEnrollCourse.grid02.setActiveCell(activeRow, 10);	// 입교여부
			
			closeModalPopup("searchCadetModal");
		});
	},

	//---------------------------------------------------
	// 양식다운로드
	//---------------------------------------------------
	downloadForm : function() {
		// 양식다운로드용 그리드 관련 변수
		var downloadFormGrid = null;
		var downloadFormDataView = null;
		var downloadFormOptions = [];
		var downloadFormData = {id: "1", col01: "", col02: "", col03: ""};	// 빈 데이터 한 건 추가
		var downloadFormColumns = [
		  	{id: "col01"	,name: "후보생번호"				,field: "col01"},
		  	{id: "col02"	,name: "입교여부(입교:Y/미입교:N)"	,field: "col02"},
		  	{id: "col03"	,name: "미입교사유"				,field: "col03"},
		];
		
		// 그리드 설정
		downloadFormDataView = new Slick.Data.DataView({ inlineFilters: true });
		downloadFormDataView.addItem(downloadFormData);
		downloadFormGrid = new Slick.Grid("#educationEnrollCourse-downloadFormGrid", downloadFormDataView, downloadFormColumns, downloadFormOptions);
		
		var responseData = {
			resultCode: "0",
			paramData: {
				fileName: "과정별대상자리스트",
				columns: downloadFormGrid.getColumns(),
				datas: downloadFormDataView.getItems(),
			},
		};
		exportExcelForGridCallback(responseData);
	},
	
	//---------------------------------------------------
	// 파일선택버튼 실행
	//---------------------------------------------------
	uploadFile : function() {
		$("#educationEnrollCourse").find("#uploadFile").trigger("click");
	},
	
	//---------------------------------------------------
	// 엑셀업로드
	//---------------------------------------------------
	uploadExcel : function() {
		var activeRow = educationEnrollCourse.grid01.activeRow;		// 그리드01 현재 Row
		var item = educationEnrollCourse.grid01.data.items[activeRow];
		
		var regexp = new RegExp("(.*?)\.(xls|xlsx$)");
		var maxSize = 1048576*10; // 10MB
		
		var formData = new FormData();
		var jsonData = item;
		var inputFile = $("#educationEnrollCourse").find("#uploadFile");
		var files = inputFile[0].files;
		
		if (files.length == 0) return;
		
		// 확장자, 사이즈 검사
		if(!regexp.test(files[0].name)){
			warningModal.show("확인", "해당 종류의 파일은 업로드할 수 없습니다.");
			return;
		}
		if(files[0].size > maxSize){
			warningModal.show("확인", "파일 용량이 10MB를 초과하였습니다.");
			return;
		}
		
		formData.append("file", files[0]);
		formData.append("jsonData", new Blob([JSON.stringify(jsonData)], {type: "application/json"}));
		
		$.ajax({
			url : contextRoot + "/education/education/training/enrollCourse/uploadExcel.do",
			processData : false,
			contentType : false,
			data : formData,
			type : 'POST',
			success : function(responseData){
				//----------------------------------------
				// 세션 종료 체크
				//----------------------------------------
				if (responseData.resultCode == '-9999') {
					dangerModal.show("시스템 알림", responseData.resultMsg);
					$("#dangerModal").find(".confirm").off("click").on("click", function() {
						location.href= contextRoot + "/";
					});	
					return;
				}

				// 결과 메시지 처리
				if (responseData.resultCode == "0") {
					alertModal.show("확인", responseData.resultMsg);
					// 저장 성공이므로 대상자 재조회
					educationEnrollCourse.selectList02();
				} else {
					dangerModal.show("확인", responseData.resultMsg);
				}
				
				// 파일 초기화
				$("#educationEnrollCourse").find("#uploadFile").val("");
			}
		});
	},
	
	//---------------------------------------------------
	// 양식다운로드
	//---------------------------------------------------
	allowInputYn : async function(func, param) {
		var activeRow = educationEnrollCourse.grid01.activeRow;		// 그리드01 현재 Row
		var item = educationEnrollCourse.grid01.data.items[activeRow];
		
		// 훈련대상자 입력기간 여부 가져오기
		var result = await $.ajax({
			url : contextRoot + "/education/education/training/enrollCourse/selectAllowInput.do",
			data : item,
			type : "post",
			dataType : "json"
		});

		//----------------------------------------
		// 세션 종료 체크
		//----------------------------------------
		if (result.resultCode == '-9999') {
			dangerModal.show("시스템 알림", responseData.resultMsg);
			$("#dangerModal").find(".confirm").off("click").on("click", function() {
				location.href= contextRoot + "/";
			});	
			return;
		}
		
		// 최고관리자인 경우 입력가능
		if ("${LoginUserVO.adminYn}" == "Y") {
			func();
			return true;
		}

		if (result.resultDetail.allowYn == "Y") {
			func();
			return true;
		} else {
			dangerModal.show("시스템 알림", "대상자 입력기간이 아닙니다.");
			return false;
		}
	}
};
</script>
