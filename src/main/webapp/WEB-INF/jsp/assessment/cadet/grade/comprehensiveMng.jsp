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

<!-- 공개 모달 -->
<jsp:include page="./popup/makeGunsa.jsp" />

<div class="page-content" id="assessmentComprehensiveMng" style="padding: 0.25rem 3px 3px 3px">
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
	    <div class="row align-items-center g-2 flex-wrap">
	      <!-- 연도 -->
	      <div class="col-auto">
	        <input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}"
	          class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
	      </div>
	
	      <!-- 과정구분 -->
	      <div class="col-auto">
	        <select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
	      </div>
	
	      <!-- 훈련명 -->
	      <div class="col-auto">
	        <select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명 선택"></select>
	      </div>
	
	      <div class="col-auto">
	        <select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
	      </div>
	      
	       <div class="col-auto">
	        <select class="form-select form-select-sm" name="s_psJungdae" id="s_psJungdae" title="중대 선택"></select>
	      </div>
	
	
	
	      <!-- 조회/엑셀 버튼 -->
	      <div class="col-auto ms-auto d-flex gap-2">
	        <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01">
	          <i class="bx bx-search"></i>조회
	        </button>
	        <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01">
	          <i class="bx bx-spreadsheet"></i>엑셀
	        </button>
	      </div>
	    </div>
	  </div>
	</div>
	
	<div class="card mb-1">
	  <div class="card-body" style="padding: 8px;">
	    <div class="row">
	      <!-- 왼쪽: 임관종합평가 과목 -->
	      <div class="col-sm-5">
	        <!-- 제목 -->
	        <div class="row align-items-center mb-2">
	          <div class="col-sm-3 d-flex">
	            <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
	            <div class="ms-1">임관종합평가 과목</div>
	          </div>
	        </div>
	        <!-- 그리드 01 -->
	        <div class="row align-items-center mb-2">
	          <div class="col-sm d-flex" id="assessmentComprehensiveMng-myContainer01">
	            <div id="assessmentComprehensiveMng-myGrid01" class="slick-container alpine-theme"></div>
	          </div>
	        </div>
	
	        <!-- 대대별 평가대상 -->
	        <div id="detailArea">
	          <!-- 제목 -->
				<div class="row align-items-center mb-2">
				  <div class="col-sm-12 d-flex justify-content-between align-items-center">
				    <div class="d-flex align-items-center">
				      <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
				      <div class="ms-1">대대별 평가대상</div>
				    </div>
				    <div class="d-flex gap-1">
				      <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01">
				        <i class="bx bx-book-add"></i> 대상자생성
				      </button>
				      <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01">
				        <i class="bx bx-save"></i> 확정
				      </button>
				      <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01">
				        <i class="bx bx-eraser"></i> 확정취소
				      </button>
				    </div>
				  </div>
				</div>
	          <!-- 그리드 03 -->
	          <!-- 그리드 01 -->
		        <div class="row align-items-center mb-2">
		          <div class="col-sm d-flex" id="assessmentComprehensiveMng-myContainer03">
		            <div id="assessmentComprehensiveMng-myGrid03" class="slick-container alpine-theme"></div>
		          </div>
		        </div>
	        </div>
	      </div>
	
	      <!-- 오른쪽: 과정별 평가대상자 -->
	      <div class="col-sm-7">
	        <!-- 제목 + 버튼 -->
	        <div class="row align-items-center mb-2">
	          <div class="col-sm-6 d-flex">
	            <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
	            <div class="ms-1">과정별 평가대상자</div>
	          </div>
	          <div class="col-sm-5 text-end">
	            <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd02"><i class="bx bx-book-add"></i>신규</button>
	            <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>
	            <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-eraser"></i>삭제</button>
	          </div>
	          <div class="col-sm-1 text-end" id="rowCnt02">총 0 건</div>
	        </div>
	        <!-- 그리드 02 -->
	        <div class="row flex-grow-1">
	          <div class="col-sm d-flex" id="assessmentComprehensiveMng-myContainer02">
	            <div id="assessmentComprehensiveMng-myGrid02" class="slick-container alpine-theme"></div>
	          </div>
	        </div>
	      </div>
	      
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
	assessmentComprehensiveMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 select 설정
	//---------------------------------------------------
	// 업무구분
	assessmentComprehensiveMng.setSysGb();

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentComprehensiveMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	
	// 과정구분
	$('#assessmentComprehensiveMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentComprehensiveMng').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#assessmentComprehensiveMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentComprehensiveMng').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		},
	});
	
	// 훈련구분
    $('#assessmentComprehensiveMng').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "훈련구분 선택"
	});
	
 	// 중대구분
    $('#assessmentComprehensiveMng').find("#s_hunryeonGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentComprehensiveMng').find('#s_psJungdae').setCommonCodeList({
	    	 daeCd       : 'EE160'
	    	,sayongYn	 : 'Y'
	        ,item01      : $('#assessmentComprehensiveMng').find("#s_hunryeonGb").val()
	        ,optionLabel : "중대 선택"
		});
	});
 	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	$('#assessmentComprehensiveMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentComprehensiveMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentComprehensiveMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentComprehensiveMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentComprehensiveMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentComprehensiveMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentComprehensiveMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentComprehensiveMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
 	
	// 검색조건: 업무구분 변경
	$('#assessmentComprehensiveMng').find("#s_sysGb").on("change", function(e) {
		// 상세업무 select 설정
		assessmentComprehensiveMng.setEopmuGb();
	});
	// 검색조건: 상세업무 변경
	$('#assessmentComprehensiveMng').find("#s_eopmuGb").on("change", function(e) {
		// 대분류 리스트 조회
		assessmentComprehensiveMng.selectList01();
	});	
	
	// 조회
	$('#assessmentComprehensiveMng').find("#btnSelect01").on("click", function() {
		assessmentComprehensiveMng.selectList01();
	});
	// 신규
	$('#assessmentComprehensiveMng').find("#btnAdd01").on("click", function() {
		assessmentComprehensiveMng.rowAdd01();
	});
	$('#assessmentComprehensiveMng').find("#btnAdd02").on("click", function() {
		assessmentComprehensiveMng.rowAdd02();
	});
	// 저장
	$('#assessmentComprehensiveMng').find("#btnSave01").on("click", function() {
		assessmentComprehensiveMng.dataSave01();
	});
	$('#assessmentComprehensiveMng').find("#btnSave02").on("click", function() {
		assessmentComprehensiveMng.dataSave02();
	});
	// 삭제
	$('#assessmentComprehensiveMng').find("#btnDelete01").on("click", function() {
		assessmentComprehensiveMng.rowDelete01();
	});
	$('#assessmentComprehensiveMng').find("#btnDelete02").on("click", function() {
		assessmentComprehensiveMng.rowDelete02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentComprehensiveMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var assessmentComprehensiveMng = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	resizer02 : null,
	resizer03 : null,
	grid01 : null,
	grid02 : null,
	grid03 : null,
	dataView01 : null,
	dataView02 : null,
	dataView03 : null,
	data01 : {},
	data02 : {},
	data03 : {},
	columns01 : [],
	columns02 : [],
	columns03 : [],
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
	options03 : {
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	
	
	//---------------------------------------------------
	// Form 요소 변경사항 그리드에 반영
	//---------------------------------------------------
	formDataToGrid : function() {
		// 해당 데이터의 stat="R" 이면 "U"로 변경
		if ($('#assessmentComprehensiveMng').find('#detailForm').find('#stat').val() == "R") $('#assessmentComprehensiveMng').find('#detailForm').find('#stat').val('U');

		assessmentComprehensiveMng.dataView01.updateItem($('#assessmentComprehensiveMng').find('#detailForm').find('#id').val() , $('#assessmentComprehensiveMng').find('#detailForm').serializeFormData());
		assessmentComprehensiveMng.grid01.render();
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		assessmentComprehensiveMng.initGrid01();
		assessmentComprehensiveMng.initGrid02();
		assessmentComprehensiveMng.initGrid03();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (assessmentComprehensiveMng.dataView01) assessmentComprehensiveMng.dataView01.destroy();
		if (assessmentComprehensiveMng.grid01) assessmentComprehensiveMng.grid01.destroy();

		assessmentComprehensiveMng.columns01 = [
		  	{id: "pgHangmokNm"	,name: "과목명"	,field: "pgHangmokNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "gibonYn"		,name: "기본과목"	,field: "gibonYn"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox,formatter: Slick.Formatters.Checkbox},
		  	{id: "daesangInwon"	,name: "대상인원"	,field: "daesangInwon"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "hwakjeongYn"	,name: "확정"		,field: "hwakjeongYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox,formatter: Slick.Formatters.Checkbox},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentComprehensiveMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentComprehensiveMng.grid01 = new Slick.Grid("#assessmentComprehensiveMng-myGrid01", assessmentComprehensiveMng.dataView01, assessmentComprehensiveMng.columns01, assessmentComprehensiveMng.options01);
		assessmentComprehensiveMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#assessmentComprehensiveMng').find('#detailArea').height();
		assessmentComprehensiveMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#assessmentComprehensiveMng-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 23 + detailAreaHeight,  // defaults to 20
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
		assessmentComprehensiveMng.grid01.registerPlugin(assessmentComprehensiveMng.resizer01);
	  	
		// 총 건수 초기화
	    $('#assessmentComprehensiveMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentComprehensiveMng.createHeaderRow01) assessmentComprehensiveMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentComprehensiveMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentComprehensiveMng.grid01.updateRowCount();
			assessmentComprehensiveMng.grid01.render();
			
			// 총 건수 표시
			$('#assessmentComprehensiveMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		assessmentComprehensiveMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			assessmentComprehensiveMng.grid01.invalidateRows(args.rows);
			assessmentComprehensiveMng.grid01.render();
		});
		
		assessmentComprehensiveMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentComprehensiveMng.dataView01.sort(comparer, args.sortAsc);
		});

		assessmentComprehensiveMng.grid01.onCellChange.subscribe(function (e, args) {
	    	// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentComprehensiveMng.dataView01.items[args.row].stat = "U";
			
			// 현재 Row의 상세정보 표출
			$('#assessmentComprehensiveMng').find('#detailForm').setDataToForm(args.item);
		});
		
		assessmentComprehensiveMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = assessmentComprehensiveMng.dataView01.getItem(args.rows[0]);
	    	
			// 현재 Row의 상세정보 표출
			$('#assessmentComprehensiveMng').find('#detailForm').setDataToForm(item);
	    	// 소분류 리스트 조회
			setTimeout(function() {
			    assessmentComprehensiveMng.selectList03(item);
			}, 100);
		});

		// 신규(C) 아닌 경우 수정불가 컬럼 처리
		assessmentComprehensiveMng.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = assessmentComprehensiveMng.dataView01.getItem(args.row);

	    	if (item.stat != "C") {
	    		if (args.column.field == "soCd") return false;	// 코드
	    	}
		});
	},
	
	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (assessmentComprehensiveMng.dataView02) assessmentComprehensiveMng.dataView02.destroy();
		if (assessmentComprehensiveMng.grid02) assessmentComprehensiveMng.grid02.destroy();

		assessmentComprehensiveMng.columns02 = [
		  	{id: "SEQ"			,name: "No."		, field: "SEQ"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "sagwanNo"		,name: "후보생번호"	, field: "sagwanNo"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "kname"		,name: "성명"			, field: "kname"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "gisu"			,name: "기수"			, field: "gisu"			,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "hakgundanNm"	,name: "학군단"		, field: "hakgundanNm"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "sexNm"		,name: "성별"			, field: "sexNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "daesangYn"	,name: "대상여부"		, field: "daesangYn"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "seonjeongSayu",name: "선정사유"		, field: "seonjeongSayu",minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "tgJeonsaYn"	,name: "특급전사"		, field: "tgJeonsaYn"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "topCadetYn"	,name: "Top Cadet"	, field: "topCadetYn"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentComprehensiveMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentComprehensiveMng.grid02 = new Slick.Grid("#assessmentComprehensiveMng-myGrid02", assessmentComprehensiveMng.dataView02, assessmentComprehensiveMng.columns02, assessmentComprehensiveMng.options02);
		assessmentComprehensiveMng.grid02.setSelectionModel(new Slick.RowSelectionModel());

		assessmentComprehensiveMng.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#assessmentComprehensiveMng-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		assessmentComprehensiveMng.grid02.registerPlugin(assessmentComprehensiveMng.resizer02);
		
		// 총 건수 초기화
	    $('#assessmentComprehensiveMng').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentComprehensiveMng.createHeaderRow02) assessmentComprehensiveMng.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentComprehensiveMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentComprehensiveMng.grid02.updateRowCount();
			assessmentComprehensiveMng.grid02.render();
			
			// 총 건수 표시
			$('#assessmentComprehensiveMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		assessmentComprehensiveMng.dataView02.onRowsChanged.subscribe(function (e, args) {
			assessmentComprehensiveMng.grid02.invalidateRows(args.rows);
			assessmentComprehensiveMng.grid02.render();
		});
		
		assessmentComprehensiveMng.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentComprehensiveMng.dataView02.sort(comparer, args.sortAsc);
		});

		assessmentComprehensiveMng.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentComprehensiveMng.dataView02.items[args.row].stat = "U";
		});
		
		assessmentComprehensiveMng.grid02.onClick.subscribe(function (e, args) {
			var item = assessmentComprehensiveMng.dataView02.getItem(args.row);
		});
	},

	//---------------------------------------------------
	// grid03, dataView03 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (assessmentComprehensiveMng.dataView03) assessmentComprehensiveMng.dataView03.destroy();
		if (assessmentComprehensiveMng.grid03) assessmentComprehensiveMng.grid03.destroy();

		assessmentComprehensiveMng.columns03 = [
		  	{id: "daedaeNm"		,name: "교육대대"	, field: "daedaeNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "allInwon"		,name: "전체인원"	, field: "allInwon"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "daesangInwon"	,name: "대상인원"	, field: "daesangInwon"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentComprehensiveMng.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentComprehensiveMng.grid03 = new Slick.Grid("#assessmentComprehensiveMng-myGrid03", assessmentComprehensiveMng.dataView03, assessmentComprehensiveMng.columns03, assessmentComprehensiveMng.options03);
		assessmentComprehensiveMng.grid03.setSelectionModel(new Slick.RowSelectionModel());

		assessmentComprehensiveMng.resizer03 = new Slick.Plugins.Resizer({
		 	container: '#assessmentComprehensiveMng-myContainer03', // DOM element selector, can be an ID or a class name
		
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
		assessmentComprehensiveMng.grid03.registerPlugin(assessmentComprehensiveMng.resizer03);
		
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentComprehensiveMng.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentComprehensiveMng.grid03.updateRowCount();
			assessmentComprehensiveMng.grid03.render();
			
			// 총 건수 표시
			//$('#assessmentComprehensiveMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		assessmentComprehensiveMng.dataView03.onRowsChanged.subscribe(function (e, args) {
			assessmentComprehensiveMng.grid03.invalidateRows(args.rows);
			assessmentComprehensiveMng.grid03.render();
		});
		
		assessmentComprehensiveMng.grid03.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentComprehensiveMng.dataView03.sort(comparer, args.sortAsc);
		});

		assessmentComprehensiveMng.grid03.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentComprehensiveMng.dataView03.items[args.row].stat = "U";
		});
		
		assessmentComprehensiveMng.grid03.onClick.subscribe(function (e, args) {
			var item = assessmentComprehensiveMng.dataView03.getItem(args.row);
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/grade/comprehensiveMng/selectCodeList1.do",
				data : {
					s_year			 : $('#assessmentComprehensiveMng').find("#s_year").val(),
					s_gwajeongGb	 : $('#assessmentComprehensiveMng').find("#s_gwajeongGb").val(),
					s_hunryeonChasu  : $('#assessmentComprehensiveMng').find("#s_hunryeonChasu").val(),
				},  
				success : assessmentComprehensiveMng.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentComprehensiveMng.initGrid01();
		
		assessmentComprehensiveMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentComprehensiveMng.data01.length; i++){
			assessmentComprehensiveMng.data01[i].stat 	= "R";
			assessmentComprehensiveMng.data01[i].id 	= "id_" + i;
			assessmentComprehensiveMng.data01[i].no 	= i + 1;
			assessmentComprehensiveMng.data01[i].sort 	= (assessmentComprehensiveMng.data01[i].sort) ? assessmentComprehensiveMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentComprehensiveMng.dataView01.beginUpdate();
		assessmentComprehensiveMng.dataView01.setItems(assessmentComprehensiveMng.data01);
		assessmentComprehensiveMng.dataView01.endUpdate();
		
		assessmentComprehensiveMng.grid01.setFocus();
		assessmentComprehensiveMng.grid01.invalidate();
		
		// 첫번째 Row 선택
		assessmentComprehensiveMng.grid01.setActiveCell(0, 1);
	},
	
	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/commonCodeMng/selectDetailCodeList.do",
				data : item,
				success : assessmentComprehensiveMng.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentComprehensiveMng.initGrid02();
		
		assessmentComprehensiveMng.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentComprehensiveMng.data02.length; i++){
			assessmentComprehensiveMng.data02[i].stat 	= "R";
			assessmentComprehensiveMng.data02[i].id 	= "id_" + i;
			assessmentComprehensiveMng.data02[i].no 	= i + 1;
			assessmentComprehensiveMng.data02[i].sort 	= (assessmentComprehensiveMng.data02[i].sort) ? assessmentComprehensiveMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentComprehensiveMng.dataView02.beginUpdate();
		assessmentComprehensiveMng.dataView02.setItems(assessmentComprehensiveMng.data02);
		assessmentComprehensiveMng.dataView02.endUpdate();
		
		assessmentComprehensiveMng.grid02.setFocus();
		assessmentComprehensiveMng.grid02.invalidate();
	},
	
	selectList03 : function(item) {
				
		console.log(item, "ss");
		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/grade/comprehensiveMng/selectCodeList3.do",
				data : item,
				success : assessmentComprehensiveMng.selectListCallback03
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback03 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentComprehensiveMng.initGrid03();
		
		assessmentComprehensiveMng.data03 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentComprehensiveMng.data03.length; i++){
			assessmentComprehensiveMng.data03[i].stat 	= "R";
			assessmentComprehensiveMng.data03[i].id 	= "id_" + i;
			assessmentComprehensiveMng.data03[i].no 	= i + 1;
			assessmentComprehensiveMng.data03[i].sort 	= (assessmentComprehensiveMng.data03[i].sort) ? assessmentComprehensiveMng.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentComprehensiveMng.dataView03.beginUpdate();
		assessmentComprehensiveMng.dataView03.setItems(assessmentComprehensiveMng.data03);
		assessmentComprehensiveMng.dataView03.endUpdate();
		
		assessmentComprehensiveMng.grid03.setFocus();
		assessmentComprehensiveMng.grid03.invalidate();
	},

	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		 
			 var activeRow = assessmentComprehensiveMng.grid01.activeRow;
			 console.log("대상자 추가 버튼 클릭", assessmentComprehensiveMng.grid01.data.items[activeRow]);
			 var pgHangmokCd = assessmentComprehensiveMng.grid01.data.items[activeRow].pgHangmokCd;
			 var pgHangmokNm = assessmentComprehensiveMng.grid01.data.items[activeRow].pgHangmokNm;
			 var gibonYn = assessmentComprehensiveMng.grid01.data.items[activeRow].gibonYn;
			 if (assessmentComprehensiveMng.grid01.data.items[activeRow].hwakjeongYn == "Y") {
				warningModal.show("확인", "이미 대상자가 확정되었습니다.");
				return;
			} else if (assessmentComprehensiveMng.grid01.activeRow === undefined || assessmentComprehensiveMng.grid01.activeRow === null) {
				warningModal.show("확인", "임관종합평가 과목을 선택하세요.");
			} else {
				
				 var item = {
						    s_year:         $('#assessmentComprehensiveMng').find("#s_year").val(),
						    s_gwajeongGb:   $('#assessmentComprehensiveMng').find("#s_gwajeongGb").val(),
						    s_hunryeonChasu:$('#assessmentComprehensiveMng').find("#s_hunryeonChasu").val(),
						    s_jungdaeGb:    $('#assessmentComprehensiveMng').find("#s_jungdaeGb").val(),
						    pgHangmokCd:    pgHangmokCd,
						    pgHangmokNm:    pgHangmokNm,
						    gibonYn:        gibonYn,
					}; 
				    //console.log(item, "성적공개 아이템 클릭12");
				 
				    // 모달 열기
				    openModalPopup("makeGunsaModal");
				    
				    makeGunsaModal.setParamItem(item);

				    setTimeout(() => {
				        $('#makeGunsaModal').modal('show'); // 강제 show
				    }, 100);
			}
		 
		
	},
	
	rowAdd02 : function() {
		// grid01 변경사항 반영
		assessmentComprehensiveMng.grid01.getEditController().commitCurrentEdit();

		var activeRow = assessmentComprehensiveMng.grid01.activeRow;
		
		// 대분류코드 저장했는지 확인
		if (assessmentComprehensiveMng.grid01.data.items[activeRow].stat == "C") {
			warningModal.show("확인", "대분류를 먼저 저장 후 처리하십시오.");
			return;
		}
		
		var item = {
				stat: "C",
				id: "id_" + (new Date()).getTime(),
				sayongYn: "Y",
				daeCd: assessmentComprehensiveMng.dataView01.items[activeRow].soCd,	// 대분류코드 리스트의 코드
				};
		assessmentComprehensiveMng.dataView02.beginUpdate();
		assessmentComprehensiveMng.dataView02.addItem(item);
		assessmentComprehensiveMng.dataView02.endUpdate();

		assessmentComprehensiveMng.grid02.setFocus();
		assessmentComprehensiveMng.grid02.invalidate();
		
		// 마지막 Row로 이동
		assessmentComprehensiveMng.grid02.scrollRowIntoView(assessmentComprehensiveMng.dataView02.items.length - 1);
		assessmentComprehensiveMng.grid02.setActiveCell(assessmentComprehensiveMng.dataView02.items.length - 1, 0);
	},

	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (assessmentComprehensiveMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (assessmentComprehensiveMng.grid01.activeRow === undefined || assessmentComprehensiveMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			assessmentComprehensiveMng.grid01.getEditController().commitCurrentEdit();
			
			var activeRow = assessmentComprehensiveMng.grid01.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (assessmentComprehensiveMng.grid01.data.items[activeRow].stat == "C") {
				assessmentComprehensiveMng.dataView01.deleteItem(assessmentComprehensiveMng.grid01.data.items[activeRow].id);
				assessmentComprehensiveMng.grid01.invalidate();

				// 활성 Row 데이터 detailForm에 값 표출
				if (activeRow == assessmentComprehensiveMng.dataView01.items.length) activeRow--;
				assessmentComprehensiveMng.grid01.scrollRowIntoView(activeRow);
				assessmentComprehensiveMng.grid01.setActiveCell(activeRow, 0);
				$('#assessmentComprehensiveMng').find('#detailForm').setDataToForm(assessmentComprehensiveMng.dataView01.items[activeRow]);
				return;
			}
			
			// 사용중 코드 확인
			if (assessmentComprehensiveMng.grid01.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 업무코드는 삭제할 수 없습니다.");
				return;
			}
			
			// 하위코드 있는지 확인
			if (assessmentComprehensiveMng.grid02.data.items.length != 0) {
				warningModal.show("확인", "하위코드를 먼저 삭제한 후 처리하십시오.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + assessmentComprehensiveMng.grid01.data.items[activeRow].codeNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/basicinfo/commonCodeMng/deleteCode.do",
					data : assessmentComprehensiveMng.grid01.data.items[activeRow],
					success : assessmentComprehensiveMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			assessmentComprehensiveMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	rowDelete02 : function() {
		if (assessmentComprehensiveMng.grid02.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (assessmentComprehensiveMng.grid02.activeRow === undefined || assessmentComprehensiveMng.grid02.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			assessmentComprehensiveMng.grid02.getEditController().commitCurrentEdit();
			
			var activeRow = assessmentComprehensiveMng.grid02.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (assessmentComprehensiveMng.grid02.data.items[activeRow].stat == "C") {
				assessmentComprehensiveMng.dataView02.deleteItem(assessmentComprehensiveMng.grid02.data.items[activeRow].id);
				assessmentComprehensiveMng.grid02.invalidate();
				return;
			}
			
			// 사용중 코드 확인
			if (assessmentComprehensiveMng.grid02.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 업무코드는 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + assessmentComprehensiveMng.grid02.data.items[activeRow].codeNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/basicinfo/commonCodeMng/deleteDetailCode.do",
					data : assessmentComprehensiveMng.grid02.data.items[activeRow],
					success : assessmentComprehensiveMng.deleteCallback02
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			assessmentComprehensiveMng.selectList02();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		assessmentComprehensiveMng.grid01.getEditController().commitCurrentEdit();
		
		 var activeRow = assessmentComprehensiveMng.grid01.activeRow;
		 console.log("대상자 추가 버튼 클릭", assessmentComprehensiveMng.grid01.data.items[activeRow]);
		 var item = assessmentComprehensiveMng.grid01.data.items[activeRow];

		confirmModal.show("저장확인", "임관종합평가 대상자를 확정하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/assessment/cadet/grade/comprehensiveMng/addHwakJeong1.do",
				data : item,
				success : assessmentComprehensiveMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			assessmentComprehensiveMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	dataSave02 : function() {
		// 변경사항 반영
		assessmentComprehensiveMng.grid02.getEditController().commitCurrentEdit();

		var data = [];
		if (!assessmentComprehensiveMng.checkValid02(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "공통코드(소분류) 변경내역을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/commonCodeMng/saveDetailCode.do",
				data : {"dataList": JSON.stringify(data)},
				success : assessmentComprehensiveMng.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			assessmentComprehensiveMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = assessmentComprehensiveMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			assessmentComprehensiveMng.grid01.scrollRowIntoView(items.length - 1);
			assessmentComprehensiveMng.grid01.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 대분류 코드
				if (items[i].soCd == null || items[i].soCd.trim() === "") {
					warningModal.show("확인", "대분류 코드를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						assessmentComprehensiveMng.grid01.scrollRowIntoView(i);
						assessmentComprehensiveMng.grid01.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#assessmentComprehensiveMng').find('#detailForm').setDataToForm(items[i]);
					});
					return false;
				}
				if (items[i].soCd.trim().length != 5) {
					warningModal.show("확인", "대분류 코드를 5자리로 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						assessmentComprehensiveMng.grid01.scrollRowIntoView(i);
						assessmentComprehensiveMng.grid01.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#assessmentComprehensiveMng').find('#detailForm').setDataToForm(items[i]);
					});
					return false;
				}
				if (items[i].soCd.trim().substring(0, 2) != $('#assessmentComprehensiveMng').find("#s_eopmuGb").val()) {
					warningModal.show("확인", "상세업무코드와 대분류코드가 맞지 않습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						assessmentComprehensiveMng.grid01.scrollRowIntoView(i);
						assessmentComprehensiveMng.grid01.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#assessmentComprehensiveMng').find('#detailForm').setDataToForm(items[i]);
					});
					return false;
				}
				// 입력한 대분류코드가 리스트에 존재하는지 확인
				var count = items.reduce((acc, curr) => {
					if (curr["soCd"] == items[i].soCd) {
						return (acc + 1);
					}
					return acc;
				}, 0);
				if (count > 1) {
					warningModal.show("확인", "이미 사용중인 코드입니다.");
					return false;
				}				
				// 대분류 코드명
				if (items[i].codeNm == null || items[i].codeNm.trim() === "") {
					warningModal.show("확인", "대분류 코드명을 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						assessmentComprehensiveMng.grid01.scrollRowIntoView(i);
						assessmentComprehensiveMng.grid01.setActiveCell(i, 1);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#assessmentComprehensiveMng').find('#detailForm').setDataToForm(items[i]);
					});
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},
	checkValid02 : function(data) {
		var items = assessmentComprehensiveMng.grid02.data.items;
		for (var i = 0; i < items.length; i++) {
			assessmentComprehensiveMng.grid02.scrollRowIntoView(items.length - 1);
			assessmentComprehensiveMng.grid02.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 대분류 코드
				if (items[i].soCd == null || items[i].soCd.trim() === "") {
					warningModal.show("확인", "소분류 코드를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						assessmentComprehensiveMng.grid02.scrollRowIntoView(i);
						assessmentComprehensiveMng.grid02.setActiveCell(i, 0);
					});
					return false;
				}
				// 입력한 소분류코드가 리스트에 존재하는지 확인
				var count = items.reduce((acc, curr) => {
					if (curr["soCd"] == items[i].soCd) {
						return (acc + 1);
					}
					return acc;
				}, 0);
				if (count > 1) {
					warningModal.show("확인", "이미 사용중인 코드입니다.");
					return false;
				}				
				// 소분류 코드명
				if (items[i].codeNm == null || items[i].codeNm.trim() === "") {
					warningModal.show("확인", "소분류 코드명을 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						assessmentComprehensiveMng.grid02.scrollRowIntoView(i);
						assessmentComprehensiveMng.grid02.setActiveCell(i, 1);
					});
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// 검색조건: 업무구분 select 설정
	//---------------------------------------------------
	setSysGb : function() {
	    $('#assessmentComprehensiveMng').find('#s_sysGb').setCommonCodeList({
	         codeLvl     : '1'
			,callbackFunc: assessmentComprehensiveMng.setSysGbCallback
	    });
	},
	setSysGbCallback : function() {
		// 첫번째 선택
		$('#assessmentComprehensiveMng').find('#s_sysGb').prop("selectedIndex", 0).trigger("change");
	},

	//---------------------------------------------------
	// 검색조건: 상세업무 select 설정
	//---------------------------------------------------
	setEopmuGb : function() {
	    $('#assessmentComprehensiveMng').find('#s_eopmuGb').setCommonCodeList({
	         codeLvl     : '2'
	        ,daeCd       : $('#assessmentComprehensiveMng').find("#s_sysGb").val()
			,callbackFunc: assessmentComprehensiveMng.setEopmuGbCallback
		});
	},
	setEopmuGbCallback : function() {
		// 첫번째 선택
		$('#assessmentComprehensiveMng').find('#s_eopmuGb').prop("selectedIndex", 0).trigger("change");
	},
};
</script>