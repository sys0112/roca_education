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

<div class="page-content" id="cadetInterviewMng" style="padding: 0.25rem 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="훈련구분 선택"></select>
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
				<div class="col-sm d-flex" id="cadetInterviewMng-myContainer01">
					<div id="cadetInterviewMng-myGrid01" class="slick-container alpine-theme"></div>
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
				<div class="col-sm d-flex" id="cadetInterviewMng-myContainer02">
					<div id="cadetInterviewMng-myGrid02" class="slick-container alpine-theme"></div>
				</div>
			</div>
		</div>
	</div>	
	
	<!-- 양식다운로드용 그리드 -->
	<div id="cadetInterviewMng-downloadFormGrid" class="d-none"></div>
	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".xls,.xlsx," onchange="cadetInterviewMng.uploadExcel();" />		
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
	cadetInterviewMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#cadetInterviewMng').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#cadetInterviewMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,callbackFunc : function() {
	    }
	});
	// 훈련구분
    $('#cadetInterviewMng').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "훈련구분 선택"
	});

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	//cadetInterviewMng.yugeupToegyoGbList 	= ${yugeupToegyoGbList};	// 유급/퇴교 구분
	//cadetInterviewMng.yugeupTypeList 		= ${yugeupTypeList};		// 유급항목
	//cadetInterviewMng.toegyoTypeList 		= ${toegyoTypeList};		// 퇴교항목

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	cadetInterviewMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#cadetInterviewMng').find('#s_year').on("change", function(e) {
		// 전체 그리드 초기화
		cadetInterviewMng.initGridAll();
	});
	// 검색조건: 과정구분 변경
	$('#cadetInterviewMng').find('#s_gwajeongGb').on("change", function(e) {
		// 전체 그리드 초기화
		cadetInterviewMng.initGridAll();
	});

	// 조회
	$('#cadetInterviewMng').find("#btnSelect01").on("click", function() {
		cadetInterviewMng.selectList01();
	});
	// 저장
	$('#cadetInterviewMng').find("#btnSave02").on("click", function() {
		cadetInterviewMng.dataSave02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//cadetInterviewMng.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var cadetInterviewMng = {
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
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		cadetInterviewMng.initGrid01();
		cadetInterviewMng.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (cadetInterviewMng.dataView01) cadetInterviewMng.dataView01.destroy();
		if (cadetInterviewMng.grid01) cadetInterviewMng.grid01.destroy();

		cadetInterviewMng.columns01 = [
		  	{id: "no"					,name: "No."		,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gisu"					,name: "기수"			,field: "gisu"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "startDt"				,name: "훈련시작일자"	,field: "startDt"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "endDt"				,name: "훈련종료일자"	,field: "endDt"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jusu"					,name: "훈련기간(주)"	,field: "jusu"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "bigo"					,name: "비고"			,field: "bigo"				,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		cadetInterviewMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		cadetInterviewMng.grid01 = new Slick.Grid("#cadetInterviewMng-myGrid01", cadetInterviewMng.dataView01, cadetInterviewMng.columns01, cadetInterviewMng.options01);
		cadetInterviewMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		cadetInterviewMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#cadetInterviewMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		cadetInterviewMng.grid01.registerPlugin(cadetInterviewMng.resizer01);
	  	
		// 총 건수 초기화
	    $('#cadetInterviewMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetInterviewMng.createHeaderRow01) cadetInterviewMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetInterviewMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetInterviewMng.grid01.updateRowCount();
			cadetInterviewMng.grid01.render();
			
			// 총 건수 표시
			$('#cadetInterviewMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		cadetInterviewMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			cadetInterviewMng.grid01.invalidateRows(args.rows);
			cadetInterviewMng.grid01.render();
		});
		
		cadetInterviewMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetInterviewMng.dataView01.sort(comparer, args.sortAsc);
		});

		cadetInterviewMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") cadetInterviewMng.dataView01.items[args.row].stat = "U";
		});

		cadetInterviewMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = cadetInterviewMng.dataView01.getItem(args.rows[0]);
			
			// 학군단코드 추가
			item.s_hakgundanCd = $("#cadetInterviewMng").find("#s_hakgundanCd").val();
			// 과정별 대상자 조회
			setTimeout(function() {
				cadetInterviewMng.selectList02(item);
			}, 100);
		});

		// 더블클릭 이벤트 처리
		cadetInterviewMng.grid01.onDblClick.subscribe(function (e, args) {
			var item = cadetInterviewMng.dataView01.getItem(args.row);
		});

		// 클릭 이벤트 처리
		cadetInterviewMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			cadetInterviewMng.grid01.getEditController().commitCurrentEdit();
			var item = cadetInterviewMng.dataView01.getItem(args.row);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (cadetInterviewMng.dataView02) cadetInterviewMng.dataView02.destroy();
		if (cadetInterviewMng.grid02) cadetInterviewMng.grid02.destroy();

		// checkboxSelector 생성
		cadetInterviewMng.checkboxSelector02 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		cadetInterviewMng.columns02 = [
			//cadetInterviewMng.checkboxSelector02.getColumnDefinition(),
		  	{id: "yeonbeon"				,name: "연번"			,field: "yeonbeon"			,minWidth: 60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "seonbalGisu"			,name: "선발기수"		,field: "seonbalGisu"		,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "kname"				,name: "성명"			,field: "kname"				,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		cadetInterviewMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		cadetInterviewMng.grid02 = new Slick.Grid("#cadetInterviewMng-myGrid02", cadetInterviewMng.dataView02, cadetInterviewMng.columns02, cadetInterviewMng.options02);
		cadetInterviewMng.grid02.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		cadetInterviewMng.grid02.registerPlugin(cadetInterviewMng.checkboxSelector02);

		cadetInterviewMng.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#cadetInterviewMng-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		cadetInterviewMng.grid02.registerPlugin(cadetInterviewMng.resizer02);
		
		// 총 건수 초기화
	    $('#cadetInterviewMng').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetInterviewMng.createHeaderRow02) cadetInterviewMng.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetInterviewMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetInterviewMng.grid02.updateRowCount();
			cadetInterviewMng.grid02.render();
			
			// 총 건수 표시
			$('#cadetInterviewMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		cadetInterviewMng.dataView02.onRowsChanged.subscribe(function (e, args) {
			cadetInterviewMng.grid02.invalidateRows(args.rows);
			cadetInterviewMng.grid02.render();
		});
		
		cadetInterviewMng.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetInterviewMng.dataView02.sort(comparer, args.sortAsc);
		});

		cadetInterviewMng.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") cadetInterviewMng.dataView02.items[args.row].stat = "U";
			
		});
		
		// 헤더 grouping 관련 다시 그리기
		cadetInterviewMng.grid02.onRendered.subscribe(function (e, args) {
			if (cadetInterviewMng.createHeaderRow02) cadetInterviewMng.createHeaderRow02();
		});

		// KeyDown 이벤트 처리
		cadetInterviewMng.grid02.onKeyDown.subscribe(function (e, args) {
		});
		
		// 클릭 이벤트 처리
		cadetInterviewMng.grid02.onClick.subscribe(function (e, args) {
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		// 전체 그리드 초기화
		cadetInterviewMng.initGridAll();
		
		var ajaxOption = {
			url : contextRoot + "/cadet/education/training/interviewMng/selectTrainingList.do",
			data : {
				s_year				: $("#cadetInterviewMng").find("#s_year").val(),
				s_gwajeongGb		: $("#cadetInterviewMng").find("#s_gwajeongGb").val(),
				s_hunryeonGb		: $("#cadetInterviewMng").find("#s_hunryeonGb").val(),
			},
			success : cadetInterviewMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 전체 그리드 초기화
		cadetInterviewMng.initGridAll();
		
		cadetInterviewMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetInterviewMng.data01.length; i++){
			cadetInterviewMng.data01[i].stat 	= "R";
			cadetInterviewMng.data01[i].id 		= "id_" + i;
			cadetInterviewMng.data01[i].no 		= i + 1;
			cadetInterviewMng.data01[i].sort 	= (cadetInterviewMng.data01[i].sort) ? cadetInterviewMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		cadetInterviewMng.dataView01.beginUpdate();
		cadetInterviewMng.dataView01.setItems(cadetInterviewMng.data01);
		cadetInterviewMng.dataView01.endUpdate();
		
		cadetInterviewMng.grid01.setFocus();
		cadetInterviewMng.grid01.invalidate();
		
		// 첫번째 Row 선택
		cadetInterviewMng.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		// 조회조건 값 합치기
		item = Object.assign(item, $('#cadetInterviewMng').find('#searchForm').serializeFormData());
		
		var ajaxOption = {
				url : contextRoot + "/cadet/education/training/interviewMng/selectPersonList.do",
				data : item,
				success : cadetInterviewMng.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		cadetInterviewMng.initGrid02();
		
		cadetInterviewMng.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetInterviewMng.data02.length; i++){
			cadetInterviewMng.data02[i].stat = "R";
			cadetInterviewMng.data02[i].id = "id_" + i;
			cadetInterviewMng.data02[i].no = i + 1;
			cadetInterviewMng.data02[i].sort = (cadetInterviewMng.data02[i].sort) ? cadetInterviewMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			cadetInterviewMng.data02[i].btnSearch= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		cadetInterviewMng.dataView02.beginUpdate();
		cadetInterviewMng.dataView02.setItems(cadetInterviewMng.data02);
		cadetInterviewMng.dataView02.endUpdate();
		
		cadetInterviewMng.grid02.setFocus();
		cadetInterviewMng.grid02.invalidate();
	},

	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : function() {
		// 변경사항 반영
		cadetInterviewMng.grid02.getEditController().commitCurrentEdit();

		var data = [];
		if (!cadetInterviewMng.checkValid02(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/cadet/education/training/interviewMng/savePerson.do",
				data : {"dataList": JSON.stringify(data)},
				success : cadetInterviewMng.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			
			// 저장 성공이므로 재조회
			var activeRow = cadetInterviewMng.grid01.activeRow;		// 그리드01 현재 Row
			var item = cadetInterviewMng.grid01.data.items[activeRow];
			cadetInterviewMng.selectList02(item);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid02 : function(data) {
		var items = cadetInterviewMng.grid02.data.items;
		for (var i = 0; i < items.length; i++) {
			cadetInterviewMng.grid02.scrollRowIntoView(items.length - 1);
			cadetInterviewMng.grid02.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 유급/퇴교 구분 확인
				if (items[i].yugeupToegyoGb == null || items[i].yugeupToegyoGb.trim() === "") {
					warningModal.show("확인", "유급/퇴교 구분을 입력해 주십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetInterviewMng.grid02.scrollRowIntoView(i);
						cadetInterviewMng.grid02.setActiveCell(i, 7);
					});
					return false;
				}
				
				// 유급인 경우
				if (items[i].yugeupToegyoGb == "10") {
					// 유급일자
					if (items[i].yugeupDt == null || items[i].yugeupDt.trim() === "") {
						warningModal.show("확인", "유급일자를 입력해 주십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							cadetInterviewMng.grid02.scrollRowIntoView(i);
							cadetInterviewMng.grid02.setActiveCell(i, 12);
						});
						return false;
					}
					// 유급항목
					if (items[i].yugeupType == null || items[i].yugeupType.trim() === "") {
						warningModal.show("확인", "유급항목을 선택해 주십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							cadetInterviewMng.grid02.scrollRowIntoView(i);
							cadetInterviewMng.grid02.setActiveCell(i, 13);
						});
						return false;
					}
					// 유급사유
					if (items[i].yugeupSayu == null || items[i].yugeupSayu.trim() === "") {
						warningModal.show("확인", "유급사유를 입력해 주십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							cadetInterviewMng.grid02.scrollRowIntoView(i);
							cadetInterviewMng.grid02.setActiveCell(i, 14);
						});
						return false;
					}
					// 유급근거
					if (items[i].yugeupGeungeo == null || items[i].yugeupGeungeo.trim() === "") {
						warningModal.show("확인", "유급근거를 입력해 주십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							cadetInterviewMng.grid02.scrollRowIntoView(i);
							cadetInterviewMng.grid02.setActiveCell(i, 15);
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
							cadetInterviewMng.grid02.scrollRowIntoView(i);
							cadetInterviewMng.grid02.setActiveCell(i, 8);
						});
						return false;
					}
					// 퇴교항목
					if (items[i].toegyoType == null || items[i].toegyoType.trim() === "") {
						warningModal.show("확인", "퇴교항목을 선택해 주십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							cadetInterviewMng.grid02.scrollRowIntoView(i);
							cadetInterviewMng.grid02.setActiveCell(i, 9);
						});
						return false;
					}
					// 퇴교사유
					if (items[i].toegyoSayu == null || items[i].toegyoSayu.trim() === "") {
						warningModal.show("확인", "퇴교사유를 입력해 주십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							cadetInterviewMng.grid02.scrollRowIntoView(i);
							cadetInterviewMng.grid02.setActiveCell(i, 10);
						});
						return false;
					}
					// 퇴교근거
					if (items[i].toegyoGeungeo == null || items[i].toegyoGeungeo.trim() === "") {
						warningModal.show("확인", "퇴교근거를 입력해 주십시오.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							cadetInterviewMng.grid02.scrollRowIntoView(i);
							cadetInterviewMng.grid02.setActiveCell(i, 11);
						});
						return false;
					}
				}

				
				// 연번
				if (items[i].yeonbeon == null || items[i].yeonbeon.trim() === "") {
					warningModal.show("확인", "연번을 입력해 주십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetInterviewMng.grid02.scrollRowIntoView(i);
						cadetInterviewMng.grid02.setActiveCell(i, 1);
					});
					return false;
				}
				// 선발기수
				if (items[i].seonbalGisu == null || items[i].seonbalGisu.trim() === "") {
					warningModal.show("확인", "선발기수를 입력해 주십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetInterviewMng.grid02.scrollRowIntoView(i);
						cadetInterviewMng.grid02.setActiveCell(i, 4);
					});
					return false;
				}
				// 성명
				if (items[i].kname == null || items[i].kname.trim() === "") {
					warningModal.show("확인", "성명을 입력해 주십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetInterviewMng.grid02.scrollRowIntoView(i);
						cadetInterviewMng.grid02.setActiveCell(i, 8);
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
