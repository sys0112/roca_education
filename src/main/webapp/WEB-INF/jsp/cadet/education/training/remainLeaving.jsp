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

<div class="page-content" id="cadetRemainLeaving" style="padding: 0.25rem 3px 3px 3px">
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
	<form name="searchForm" id="searchForm">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center">
				<div class="col-sm-1">
					<input type="number" size="4" maxlength="4" value="${TrainingSchedule.curYear}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_yugeupToegyoGb" id="s_yugeupToegyoGb" title="유급/퇴교 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_type" id="s_type" title="세부항목 선택">
						<option value="">세부항목 선택</option>
					</select>
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="후보생명 입력..." name="s_userNm" id="s_userNm" title="후보생명 입력" />
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
				</div>
			</div>
		</div>
	</form>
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
				<div class="col-sm d-flex" id="cadetRemainLeaving-myContainer01">
					<div id="cadetRemainLeaving-myGrid01" class="slick-container alpine-theme"></div>
				</div>
			</div>
			<div class="row align-items-center mb-1">
				<div class="col-sm-7 justify-content-between d-flex">
					<div class="align-items-center d-flex">
						<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
						<div class="ms-1">후보생 리스트</div>
					</div>
					<div class="align-items-center text-end d-flex gap-2" id="searchSub">
					</div>
				</div>
				<div class="col-sm-4 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="cadetRemainLeaving-myContainer02">
					<div id="cadetRemainLeaving-myGrid02" class="slick-container alpine-theme"></div>
				</div>
			</div>
		</div>
	</div>	
	
	<!-- 양식다운로드용 그리드 -->
	<div id="cadetRemainLeaving-downloadFormGrid" class="d-none"></div>
	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".xls,.xlsx," onchange="cadetRemainLeaving.uploadExcel();" />		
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
	cadetRemainLeaving.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#cadetRemainLeaving').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#cadetRemainLeaving').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,callbackFunc : function() {
	    }
	});
	// 훈련구분
    $('#cadetRemainLeaving').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
	});
	// 유급/퇴교구분
    $('#cadetRemainLeaving').find('#s_yugeupToegyoGb').setCommonCodeList({
	     daeCd       : 'EE130'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "전체"
	});

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	cadetRemainLeaving.yugeupToegyoGbList 	= ${yugeupToegyoGbList};	// 유급/퇴교 구분
	cadetRemainLeaving.yugeupTypeList 		= ${yugeupTypeList};		// 유급항목
	cadetRemainLeaving.toegyoTypeList 		= ${toegyoTypeList};		// 퇴교항목

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	cadetRemainLeaving.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#cadetRemainLeaving').find('#s_year').on("change", function(e) {
		// 전체 그리드 초기화
		cadetRemainLeaving.initGridAll();
	});
	// 검색조건: 과정구분 변경
	$('#cadetRemainLeaving').find('#s_gwajeongGb').on("change", function(e) {
		// 전체 그리드 초기화
		cadetRemainLeaving.initGridAll();
	});
	// 검색조건: 유급/퇴교 변경
	$('#cadetRemainLeaving').find('#s_yugeupToegyoGb').on("change", function(e) {
		// 상세항목 select 설정
		s_yugeupToegyoGb = $('#cadetRemainLeaving').find("#s_yugeupToegyoGb").val();
	    $('#cadetRemainLeaving').find('#s_type').setCommonCodeList({
		     daeCd       : (s_yugeupToegyoGb == "10") ? "EE140" : ( (s_yugeupToegyoGb == "20") ? "EE150" : "none" )
	 	    ,sayongYn	 : 'Y'
	 	    ,optionLabel : "세부항목 선택"
		});
	});

	// 조회
	$('#cadetRemainLeaving').find("#btnSelect01").on("click", function() {
		cadetRemainLeaving.selectList01();
	});
	// 저장
	$('#cadetRemainLeaving').find("#btnSave02").on("click", function() {
		cadetRemainLeaving.dataSave02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//cadetRemainLeaving.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var cadetRemainLeaving = {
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
		//forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 체크박스 행 선택기 할당 변수
	checkboxSelector02 : null,
	yugeupToegyoGbList : [],
	yugeupTypeList : [],
	toegyoTypeList : [],

	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow02 : function() {
		var header = cadetRemainLeaving.grid02.getHeader();
	    var headerColumnWidthDiff = cadetRemainLeaving.grid02.getHeaderColumnWidthDiff();
	    const columns = cadetRemainLeaving.grid02.getColumns();

		var preHeaderPanelElm = cadetRemainLeaving.grid02.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${cadetRemainLeaving.grid02.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#cadetRemainLeaving").find("#cadetRemainLeaving-myGrid02").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#cadetRemainLeaving").find("#cadetRemainLeaving-myGrid02").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ cadetRemainLeaving.grid02.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ cadetRemainLeaving.grid02.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ cadetRemainLeaving.grid02.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		cadetRemainLeaving.initGrid01();
		cadetRemainLeaving.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (cadetRemainLeaving.dataView01) cadetRemainLeaving.dataView01.destroy();
		if (cadetRemainLeaving.grid01) cadetRemainLeaving.grid01.destroy();

		cadetRemainLeaving.columns01 = [
		  	{id: "no"					,name: "No."		,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "hunryeonGbNm"			,name: "교육대"		,field: "hunryeonGbNm"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gisu"					,name: "기수"			,field: "gisu"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "startDt"				,name: "훈련시작일자"	,field: "startDt"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "endDt"				,name: "훈련종료일자"	,field: "endDt"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jusu"					,name: "훈련기간(주)"	,field: "jusu"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "bigo"					,name: "비고"			,field: "bigo"				,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		cadetRemainLeaving.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		cadetRemainLeaving.grid01 = new Slick.Grid("#cadetRemainLeaving-myGrid01", cadetRemainLeaving.dataView01, cadetRemainLeaving.columns01, cadetRemainLeaving.options01);
		cadetRemainLeaving.grid01.setSelectionModel(new Slick.RowSelectionModel());

		cadetRemainLeaving.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#cadetRemainLeaving-myContainer01', // DOM element selector, can be an ID or a class name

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
		cadetRemainLeaving.grid01.registerPlugin(cadetRemainLeaving.resizer01);
	  	
		// 총 건수 초기화
	    $('#cadetRemainLeaving').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetRemainLeaving.createHeaderRow01) cadetRemainLeaving.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetRemainLeaving.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetRemainLeaving.grid01.updateRowCount();
			cadetRemainLeaving.grid01.render();
			
			// 총 건수 표시
			$('#cadetRemainLeaving').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		cadetRemainLeaving.dataView01.onRowsChanged.subscribe(function (e, args) {
			cadetRemainLeaving.grid01.invalidateRows(args.rows);
			cadetRemainLeaving.grid01.render();
		});
		
		cadetRemainLeaving.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetRemainLeaving.dataView01.sort(comparer, args.sortAsc);
		});

		cadetRemainLeaving.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") cadetRemainLeaving.dataView01.items[args.row].stat = "U";
		});

		cadetRemainLeaving.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = cadetRemainLeaving.dataView01.getItem(args.rows[0]);
			
			// 학군단코드 추가
			item.s_hakgundanCd = $("#cadetRemainLeaving").find("#s_hakgundanCd").val();
			// 과정별 대상자 조회
			setTimeout(function() {
				cadetRemainLeaving.selectList02(item);
			}, 100);
		});

		// 더블클릭 이벤트 처리
		cadetRemainLeaving.grid01.onDblClick.subscribe(function (e, args) {
			var item = cadetRemainLeaving.dataView01.getItem(args.row);
		});

		// 클릭 이벤트 처리
		cadetRemainLeaving.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			cadetRemainLeaving.grid01.getEditController().commitCurrentEdit();
			var item = cadetRemainLeaving.dataView01.getItem(args.row);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (cadetRemainLeaving.dataView02) cadetRemainLeaving.dataView02.destroy();
		if (cadetRemainLeaving.grid02) cadetRemainLeaving.grid02.destroy();

		// checkboxSelector 생성
		cadetRemainLeaving.checkboxSelector02 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		cadetRemainLeaving.columns02 = [
			//cadetRemainLeaving.checkboxSelector02.getColumnDefinition(),
		  	{id: "yeonbeon"				,name: "연번"				,field: "yeonbeon"			,minWidth: 60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "seonbalGisu"			,name: "선발기수"			,field: "seonbalGisu"		,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "kname"				,name: "성명"				,field: "kname"				,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyoyukdae"			,name: "교육대"			,field: "gyoyukdae"			,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jungdae"				,name: "중대"				,field: "jungdae"			,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sodae"				,name: "소대"				,field: "sodae"				,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyobeon"				,name: "교번"				,field: "gyobeon"			,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yugeupToegyoGb"		,name: "유급/퇴교"			,field: "yugeupToegyoGb"	,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: cadetRemainLeaving.yugeupToegyoGbList},
		  	{id: "toegyoDt"				,name: "퇴교일자"			,field: "toegyoDt"			,minWidth:100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Flatpickr},
		  	{id: "toegyoType"			,name: "퇴교항목"			,field: "toegyoType"		,minWidth:130	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: cadetRemainLeaving.toegyoTypeList},
		  	{id: "toegyoSayu"			,name: "퇴교사유"			,field: "toegyoSayu"		,minWidth:150	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "toegyoGeungeo"		,name: "퇴교근거"			,field: "toegyoGeungeo"		,minWidth:150	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "yugeupDt"				,name: "유급일자"			,field: "yugeupDt"			,minWidth:100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Flatpickr},
		  	{id: "yugeupType"			,name: "유급항목"			,field: "yugeupType"		,minWidth:130	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: cadetRemainLeaving.yugeupTypeList},
		  	{id: "yugeupSayu"			,name: "유급사유"			,field: "yugeupSayu"		,minWidth:150	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "yugeupGeungeo"		,name: "유급근거"			,field: "yugeupGeungeo"		,minWidth:150	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "suryo"				,name: "교육수료현황"		,field: "suryo"				,minWidth:150	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "myeondam"				,name: "면담(클릭하여 확인)"	,field: "myeondam"			,minWidth:600	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.LongText},
		];

		// instantiate SlickGrid and SlickDataView
		cadetRemainLeaving.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		cadetRemainLeaving.grid02 = new Slick.Grid("#cadetRemainLeaving-myGrid02", cadetRemainLeaving.dataView02, cadetRemainLeaving.columns02, cadetRemainLeaving.options02);
		cadetRemainLeaving.grid02.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		cadetRemainLeaving.grid02.registerPlugin(cadetRemainLeaving.checkboxSelector02);

		cadetRemainLeaving.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#cadetRemainLeaving-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		cadetRemainLeaving.grid02.registerPlugin(cadetRemainLeaving.resizer02);
		
		// 총 건수 초기화
	    $('#cadetRemainLeaving').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetRemainLeaving.createHeaderRow02) cadetRemainLeaving.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetRemainLeaving.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetRemainLeaving.grid02.updateRowCount();
			cadetRemainLeaving.grid02.render();
			
			// 총 건수 표시
			$('#cadetRemainLeaving').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		cadetRemainLeaving.dataView02.onRowsChanged.subscribe(function (e, args) {
			cadetRemainLeaving.grid02.invalidateRows(args.rows);
			cadetRemainLeaving.grid02.render();
		});
		
		cadetRemainLeaving.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetRemainLeaving.dataView02.sort(comparer, args.sortAsc);
		});

		cadetRemainLeaving.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") cadetRemainLeaving.dataView02.items[args.row].stat = "U";
			
			// 유급/퇴교 구분 변경
			if (args.column.id =="yugeupToegyoGb") {
				if (args.item.yugeupToegyoGb == "10") {
					// 유급
					cadetRemainLeaving.dataView02.items[args.row].toegyoDt = "";
					cadetRemainLeaving.dataView02.items[args.row].toegyoType = "";
					cadetRemainLeaving.dataView02.items[args.row].toegyoSayu = "";
					cadetRemainLeaving.dataView02.items[args.row].toegyoGeungeo = "";
				} else if (args.item.yugeupToegyoGb == "20") {
					// 퇴교
					cadetRemainLeaving.dataView02.items[args.row].yugeupDt = "";
					cadetRemainLeaving.dataView02.items[args.row].yugeupType = "";
					cadetRemainLeaving.dataView02.items[args.row].yugeupSayu = "";
					cadetRemainLeaving.dataView02.items[args.row].yugeupGeungeo = "";
				} else {
					cadetRemainLeaving.dataView02.items[args.row].toegyoDt = "";
					cadetRemainLeaving.dataView02.items[args.row].toegyoType = "";
					cadetRemainLeaving.dataView02.items[args.row].toegyoSayu = "";
					cadetRemainLeaving.dataView02.items[args.row].toegyoGeungeo = "";
					cadetRemainLeaving.dataView02.items[args.row].yugeupDt = "";
					cadetRemainLeaving.dataView02.items[args.row].yugeupType = "";
					cadetRemainLeaving.dataView02.items[args.row].yugeupSayu = "";
					cadetRemainLeaving.dataView02.items[args.row].yugeupGeungeo = "";
				}
			}
			
			// 변경 데이터 반영
			cadetRemainLeaving.grid02.updateColumns();			
		});
		
		// 유급/퇴교 구분에 따라 수정불가 컬럼 처리
		cadetRemainLeaving.grid02.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = cadetRemainLeaving.dataView02.getItem(args.row);

	    	if (item.yugeupToegyoGb == "10") {
	    		// 유급인 경우
	    		if (args.column.field == "toegyoDt") return false;		// 퇴교일자
	    		if (args.column.field == "toegyoType") return false;	// 퇴교항목
	    		if (args.column.field == "toegyoSayu") return false;	// 퇴교사유
	    		if (args.column.field == "toegyoGeungeo") return false;	// 퇴교근거
	    	}
	    	if (item.yugeupToegyoGb == "20") {
	    		// 퇴교인 경우
	    		if (args.column.field == "yugeupDt") return false;		// 유급일자
	    		if (args.column.field == "yugeupType") return false;	// 유급항목
	    		if (args.column.field == "yugeupSayu") return false;	// 유급사유
	    		if (args.column.field == "yugeupGeungeo") return false;	// 유급근거
	    	}
	    	if (item.yugeupToegyoGb == "99") {
	    		// 해당없음
	    		if (args.column.field == "yugeupDt") return false;		// 유급일자
	    		if (args.column.field == "yugeupType") return false;	// 유급항목
	    		if (args.column.field == "yugeupSayu") return false;	// 유급사유
	    		if (args.column.field == "yugeupGeungeo") return false;	// 유급근거
	    		if (args.column.field == "toegyoDt") return false;		// 퇴교일자
	    		if (args.column.field == "toegyoType") return false;	// 퇴교항목
	    		if (args.column.field == "toegyoSayu") return false;	// 퇴교사유
	    		if (args.column.field == "toegyoGeungeo") return false;	// 퇴교근거
	    	}
		});

		// 헤더 grouping 관련 다시 그리기
		cadetRemainLeaving.grid02.onRendered.subscribe(function (e, args) {
			cadetRemainLeaving.createHeaderRow02();
		});

		// KeyDown 이벤트 처리
		cadetRemainLeaving.grid02.onKeyDown.subscribe(function (e, args) {
		});
		
		// 클릭 이벤트 처리
		cadetRemainLeaving.grid02.onClick.subscribe(function (e, args) {
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		// 전체 그리드 초기화
		cadetRemainLeaving.initGridAll();
		
		var ajaxOption = {
			url : contextRoot + "/cadet/education/training/remainLeaving/selectTrainingList.do",
			data : {
				s_year				: $("#cadetRemainLeaving").find("#s_year").val(),
				s_gwajeongGb		: $("#cadetRemainLeaving").find("#s_gwajeongGb").val(),
				s_hunryeonGb		: $("#cadetRemainLeaving").find("#s_hunryeonGb").val(),
			},
			success : cadetRemainLeaving.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 전체 그리드 초기화
		cadetRemainLeaving.initGridAll();
		
		cadetRemainLeaving.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetRemainLeaving.data01.length; i++){
			cadetRemainLeaving.data01[i].stat 	= "R";
			cadetRemainLeaving.data01[i].id 		= "id_" + i;
			cadetRemainLeaving.data01[i].no 		= i + 1;
			cadetRemainLeaving.data01[i].sort 	= (cadetRemainLeaving.data01[i].sort) ? cadetRemainLeaving.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		cadetRemainLeaving.dataView01.beginUpdate();
		cadetRemainLeaving.dataView01.setItems(cadetRemainLeaving.data01);
		cadetRemainLeaving.dataView01.endUpdate();
		
		cadetRemainLeaving.grid01.setFocus();
		cadetRemainLeaving.grid01.invalidate();
		
		// 첫번째 Row 선택
		cadetRemainLeaving.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		// 조회조건 값 합치기
		item = Object.assign(item, $('#cadetRemainLeaving').find('#searchForm').serializeFormData());
		
		var ajaxOption = {
				url : contextRoot + "/cadet/education/training/remainLeaving/selectPersonList.do",
				data : item,
				success : cadetRemainLeaving.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		cadetRemainLeaving.initGrid02();
		
		cadetRemainLeaving.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetRemainLeaving.data02.length; i++){
			cadetRemainLeaving.data02[i].stat = "R";
			cadetRemainLeaving.data02[i].id = "id_" + i;
			cadetRemainLeaving.data02[i].no = i + 1;
			cadetRemainLeaving.data02[i].sort = (cadetRemainLeaving.data02[i].sort) ? cadetRemainLeaving.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			cadetRemainLeaving.data02[i].btnSearch= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		cadetRemainLeaving.dataView02.beginUpdate();
		cadetRemainLeaving.dataView02.setItems(cadetRemainLeaving.data02);
		cadetRemainLeaving.dataView02.endUpdate();
		
		cadetRemainLeaving.grid02.setFocus();
		cadetRemainLeaving.grid02.invalidate();
	},

	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : function() {
		// 변경사항 반영
		cadetRemainLeaving.grid02.getEditController().commitCurrentEdit();

		var data = [];
		if (!cadetRemainLeaving.checkValid02(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/cadet/education/training/remainLeaving/savePerson.do",
				data : {"dataList": JSON.stringify(data)},
				success : cadetRemainLeaving.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			
			// 저장 성공이므로 재조회
			var activeRow = cadetRemainLeaving.grid01.activeRow;		// 그리드01 현재 Row
			var item = cadetRemainLeaving.grid01.data.items[activeRow];
			cadetRemainLeaving.selectList02(item);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid02 : function(data) {
		var items = cadetRemainLeaving.grid02.data.items;
		for (var i = 0; i < items.length; i++) {
			cadetRemainLeaving.grid02.scrollRowIntoView(items.length - 1);
			cadetRemainLeaving.grid02.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 유급/퇴교 구분 확인
				if (items[i].yugeupToegyoGb == null || items[i].yugeupToegyoGb.trim() === "") {
					warningModal.show("확인", "유급/퇴교 구분을 입력해 주십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetRemainLeaving.grid02.scrollRowIntoView(i);
						cadetRemainLeaving.grid02.setActiveCell(i, 7);
					});
					return false;
				}
				
				// 유급인 경우
				if (items[i].yugeupToegyoGb == "10") {
					// 유급일자
					if (items[i].yugeupDt == null || items[i].yugeupDt.trim() === "") {
						warningModal.show("확인", "유급일자를 입력해 주십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							cadetRemainLeaving.grid02.scrollRowIntoView(i);
							cadetRemainLeaving.grid02.setActiveCell(i, 12);
						});
						return false;
					}
					// 유급항목
					if (items[i].yugeupType == null || items[i].yugeupType.trim() === "") {
						warningModal.show("확인", "유급항목을 선택해 주십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							cadetRemainLeaving.grid02.scrollRowIntoView(i);
							cadetRemainLeaving.grid02.setActiveCell(i, 13);
						});
						return false;
					}
					// 유급사유
					if (items[i].yugeupSayu == null || items[i].yugeupSayu.trim() === "") {
						warningModal.show("확인", "유급사유를 입력해 주십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							cadetRemainLeaving.grid02.scrollRowIntoView(i);
							cadetRemainLeaving.grid02.setActiveCell(i, 14);
						});
						return false;
					}
					// 유급근거
					if (items[i].yugeupGeungeo == null || items[i].yugeupGeungeo.trim() === "") {
						warningModal.show("확인", "유급근거를 입력해 주십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							cadetRemainLeaving.grid02.scrollRowIntoView(i);
							cadetRemainLeaving.grid02.setActiveCell(i, 15);
						});
						return false;
					}
				}

				// 퇴교인 경우
				if (items[i].yugeupToegyoGb == "20") {
					// 퇴교일자
					if (items[i].toegyoDt == null || items[i].toegyoDt.trim() === "") {
						warningModal.show("확인", "퇴교일자를 입력해 주십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							cadetRemainLeaving.grid02.scrollRowIntoView(i);
							cadetRemainLeaving.grid02.setActiveCell(i, 8);
						});
						return false;
					}
					// 퇴교항목
					if (items[i].toegyoType == null || items[i].toegyoType.trim() === "") {
						warningModal.show("확인", "퇴교항목을 선택해 주십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							cadetRemainLeaving.grid02.scrollRowIntoView(i);
							cadetRemainLeaving.grid02.setActiveCell(i, 9);
						});
						return false;
					}
					// 퇴교사유
					if (items[i].toegyoSayu == null || items[i].toegyoSayu.trim() === "") {
						warningModal.show("확인", "퇴교사유를 입력해 주십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							cadetRemainLeaving.grid02.scrollRowIntoView(i);
							cadetRemainLeaving.grid02.setActiveCell(i, 10);
						});
						return false;
					}
					// 퇴교근거
					if (items[i].toegyoGeungeo == null || items[i].toegyoGeungeo.trim() === "") {
						warningModal.show("확인", "퇴교근거를 입력해 주십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							cadetRemainLeaving.grid02.scrollRowIntoView(i);
							cadetRemainLeaving.grid02.setActiveCell(i, 11);
						});
						return false;
					}
				}

				
				// 연번
				if (items[i].yeonbeon == null || items[i].yeonbeon.trim() === "") {
					warningModal.show("확인", "연번을 입력해 주십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetRemainLeaving.grid02.scrollRowIntoView(i);
						cadetRemainLeaving.grid02.setActiveCell(i, 1);
					});
					return false;
				}
				// 선발기수
				if (items[i].seonbalGisu == null || items[i].seonbalGisu.trim() === "") {
					warningModal.show("확인", "선발기수를 입력해 주십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetRemainLeaving.grid02.scrollRowIntoView(i);
						cadetRemainLeaving.grid02.setActiveCell(i, 4);
					});
					return false;
				}
				// 성명
				if (items[i].kname == null || items[i].kname.trim() === "") {
					warningModal.show("확인", "성명을 입력해 주십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetRemainLeaving.grid02.scrollRowIntoView(i);
						cadetRemainLeaving.grid02.setActiveCell(i, 8);
					});
					return false;
				}
				
				data.push(items[i]);
			}
		}
		
		return true;
	},
	
};
</script>
