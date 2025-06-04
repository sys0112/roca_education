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

<div class="page-content" id="assessmentSubmit" style="padding: 0.25rem 3px 3px 3px">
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
	
	      <!-- 훈련구분 -->
	      <div class="col-auto">
	        <select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="훈련구분 선택"></select>
	      </div>
	
	      <!-- 과목코드 + 검색버튼 + 과목명 -->
	      <div class="col-auto d-flex align-items-center gap-2">
	        <input type="text" class="form-control form-control-sm text-center" name="s_gwamokCd" id="s_gwamokCd" title="과목코드" style="width: 200px;" placeholder="과목코드 입력">
	        <button type="button" class="btn btn-sm btn-outline-primary" id="btnGwamokSelect">
	          <i class="bx bx-search"></i>
	        </button>
	        <input type="text" class="form-control form-control-sm text-center" name="s_gwamokNm" id="s_gwamokNm" style="width: 200px;" placeholder="과목명 입력">
	      </div>
	
	      <!-- 교육대 -->
	      <div class="col-auto">
	        <select class="form-select form-select-sm" name="s_psDaedae" id="s_psDaedae" title="교육대"></select>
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

	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-3">
					<div class="row align-items-center mb-2" style="height: 32px;">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">평가과목</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="assessmentSubmit-myContainer01">
							<div id="assessmentSubmit-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-9">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">편성대대 성적집계현황</div>
						</div>
						<div class="col-sm-5 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd02"><i class="bx bx-book-add"></i>평가집계</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>최종제출</button>																	
						</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="row">
							<div class="col-sm-12" id="assessmentSubmit-myContainer02">
								<div id="assessmentSubmit-myGrid02" class="slick-container alpine-theme"></div>
							</div>
						</div>
					</div>
					<!-- 그리드와 동기화할 폼 영역 -->
					<div class="row align-items-center" id="detailArea">
							<div class="row align-items-center mb-2">
								<div class="col-sm-6 d-flex">
									<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
									<div class="ms-1">편성대대 성적집게현황</div>
								</div>
								<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
							</div>
							<div class="row align-items-center mb-2">
								<div class="row">
									<div class="col-sm-12" id="assessmentSubmit-myContainer03">
										<div id="assessmentSubmit-myGrid03" class="slick-container alpine-theme"></div>
									</div>
								</div>
							</div>
					</div>
					
					
				</div>
			</div>
		</div>
	</div>		
</div>

<style>
	#assessmentSubmit-myGrid01 div div div  .slick-cell.l0.r0,
	#assessmentSubmit-myGrid02 div div div  .slick-cell.l0.r0 {
		display: flex;
	}
</style>

<script>
/* jshint esversion : 6 */
//==================================================
// DOMContentLoaded
//==================================================
$(document).ready(function() {
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	assessmentSubmit.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	// 부서구분
	$('#assessmentSubmit').find('#s_psDaedae').setNdaeCodeList({
		 daedae_gb     : '01'
	    ,s_year 	   : $('#assessmentSubmit').find("#s_year").val()
	    ,s_gwajeongGb  : $('#assessmentSubmit').find("#s_gwajeongGb").val()
	    ,s_chasu       : $('#assessmentSubmit').find("#s_hunryeonChasu").val()
	    ,optionLabel   : "전체"	
	});  
	
	// 과정구분
	$('#assessmentSubmit').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentSubmit').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#assessmentSubmit').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentSubmit').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		},
	});
	
	// 훈련구분
    $('#assessmentSubmit').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "훈련구분 선택"
	});
	
  //---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	$('#assessmentSubmit').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentSubmit').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentSubmit').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentSubmit').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentSubmit').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentSubmit').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentSubmit').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentSubmit').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	
	
	//---------------------------------------------------
	// Form flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#assessmentSubmit').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentSubmit.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$('#assessmentSubmit').find("#btnSelect01").on("click", function() {
		
		assessmentSubmit.selectList01();
	});
	// 엑셀
	$('#assessmentSubmit').find("#btnExcel01").on("click", function() {
		assessmentSubmit.excel01();
	});
	// 신규
	$('#assessmentSubmit').find("#btnAdd02").on("click", function() {
		assessmentSubmit.rowAdd02();
	});
	// 저장
	$('#assessmentSubmit').find("#btnSave02").on("click", function() {
		assessmentSubmit.dataSave02();
	});
	// 과목명
	$('#assessmentSubmit').find("#btnGwamokSelect").on("click", function() {
		assessmentSubmit.selectList03();
	});
	// vChk
	$('#assessmentSubmit').find('#s_hunryeonChasu').off("change").on("change", function () {
		assessmentSubmit.vChkFunction();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	assessmentSubmit.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var assessmentSubmit = {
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
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},

	
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		assessmentSubmit.initGrid01();
		assessmentSubmit.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (assessmentSubmit.dataView01) assessmentSubmit.dataView01.destroy();
		if (assessmentSubmit.grid01) assessmentSubmit.grid01.destroy();

		assessmentSubmit.columns01 = [
		  	{id: "gwamokCd"	,name: "과목코드"	,field: "gwamokCd"	,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text		,formatter: assessmentSubmit.TaskNameFormatter01},
		  	{id: "gwamokNm"	,name: "과목명"	,field: "gwamokNm"	,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentSubmit.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentSubmit.grid01 = new Slick.Grid("#assessmentSubmit-myGrid01", assessmentSubmit.dataView01, assessmentSubmit.columns01, assessmentSubmit.options01);
		assessmentSubmit.grid01.setSelectionModel(new Slick.RowSelectionModel());

		assessmentSubmit.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#assessmentSubmit-myContainer01', // DOM element selector, can be an ID or a class name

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
		assessmentSubmit.grid01.registerPlugin(assessmentSubmit.resizer01);
	  	
		// 총 건수 초기화
	    $('#assessmentSubmit').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentSubmit.createHeaderRow01) assessmentSubmit.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentSubmit.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentSubmit.grid01.updateRowCount();
			assessmentSubmit.grid01.render();
			
			// 총 건수 표시
			$('#assessmentSubmit').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		assessmentSubmit.dataView01.onRowsChanged.subscribe(function (e, args) {
			assessmentSubmit.grid01.invalidateRows(args.rows);
			assessmentSubmit.grid01.render();
		});
		
		assessmentSubmit.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentSubmit.dataView01.sort(comparer, args.sortAsc);
		});

		assessmentSubmit.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentSubmit.dataView01.items[args.row].stat = "U";
		});
		
		assessmentSubmit.grid01.onClick.subscribe(function (e, args) {
	    	var item = assessmentSubmit.dataView01.getItem(args.row);
		  	if (e.getNativeEvent().target.classList.contains("toggleMenu")) {
		    	if (item) {
		      		if (!item._collapsed) {
		        		item._collapsed = true;
		      		} else {
		        		item._collapsed = false;
		      		}

		      		assessmentSubmit.dataView01.updateItem(item.id, item);
		    	}
		    	e.stopImmediatePropagation();
		  	} else {
		  	}
		});
		
		assessmentSubmit.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = assessmentSubmit.dataView01.getItem(args.rows[0]);
			
	    	// 부서 하위리스트 조회
			setTimeout(function() {
				assessmentSubmit.selectList02(item);
			}, 100);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (assessmentSubmit.dataView02) assessmentSubmit.dataView02.destroy();
		if (assessmentSubmit.grid02) assessmentSubmit.grid02.destroy();

		assessmentSubmit.columns02 = [
		  	{id: "buseoNm"		,name: "부서명"	,field: "buseoNm"		,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text		,formatter: assessmentSubmit.TaskNameFormatter02	},
		  	{id: "buseoYakeoNm"	,name: "한글약어명",field: "buseoYakeoNm"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "buseoEnm"		,name: "영문부서명",field: "buseoEnm"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "buseoYakeoEnm",name: "영문약어명",field: "buseoYakeoEnm"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "sangwiBuseo"	,name: "상위부서"	,field: "sangwiBuseo"	,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "buseoCd"		,name: "부서코드"	,field: "buseoCd"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "sort"			,name: "정렬순서"	,field: "sort"			,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "sayongYn"		,name: "사용여부"	,field: "sayongYn"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox	},
		  	{id: "seolchiDt"	,name: "설치일자"	,field: "seolchiDt"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr	},
		  	{id: "pyejiDt"		,name: "폐지일자"	,field: "pyejiDt"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr	},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentSubmit.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentSubmit.grid02 = new Slick.Grid("#assessmentSubmit-myGrid02", assessmentSubmit.dataView02, assessmentSubmit.columns02, assessmentSubmit.options02);
		assessmentSubmit.grid02.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#assessmentSubmit').find('#detailArea').height();
		assessmentSubmit.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#assessmentSubmit-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		assessmentSubmit.grid02.registerPlugin(assessmentSubmit.resizer02);
		
		// 총 건수 초기화
	    $('#assessmentSubmit').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentSubmit.createHeaderRow02) assessmentSubmit.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentSubmit.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentSubmit.grid02.updateRowCount();
			assessmentSubmit.grid02.render();
			
			// 총 건수 표시
			$('#assessmentSubmit').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		assessmentSubmit.dataView02.onRowsChanged.subscribe(function (e, args) {
			assessmentSubmit.grid02.invalidateRows(args.rows);
			assessmentSubmit.grid02.render();
		});
		
		assessmentSubmit.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentSubmit.dataView02.sort(comparer, args.sortAsc);
		});

		assessmentSubmit.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentSubmit.dataView02.items[args.row].stat = "U";
		});
		
		assessmentSubmit.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = assessmentSubmit.dataView02.getItem(args.rows[0]);
			
	    	// 부서 하위리스트 조회
			// 현재 Row의 상세정보 표출
			$('#assessmentSubmit').find('#detailForm').setDataToForm(item);
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var s_year = $('#assessmentSubmit').find("#s_year").val(),
	 	 s_gwajeongGb = $('#assessmentSubmit').find("#s_gwajeongGb").val(),
		 s_hunryeonChasu = $('#assessmentSubmit').find("#s_hunryeonChasu").val();
		
		console.log("/.//./", s_year, s_gwajeongGb, s_hunryeonChasu);
		
		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/grade/submit/selectSubmitList.do",
				data : {
					s_psDaedae: $('#assessmentSubmit').find("#s_psDaedae").val(),
					s_year: $('#assessmentSubmit').find("#s_year").val(),
					s_gwajeongGb: $('#assessmentSubmit').find("#s_gwajeongGb").val(),
					s_hunryeonChasu: $('#assessmentSubmit').find("#s_hunryeonChasu").val(),
				},
				success : assessmentSubmit.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentSubmit.initGrid01();
		
		assessmentSubmit.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentSubmit.data01.length; i++){
			assessmentSubmit.data01[i].stat 	= "R";
			assessmentSubmit.data01[i].id 		= "id_" + i;
			assessmentSubmit.data01[i].no 		= i + 1;
			assessmentSubmit.data01[i].sort 	= (assessmentSubmit.data01[i].sort) ? assessmentSubmit.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentSubmit.dataView01.beginUpdate();
		assessmentSubmit.dataView01.setItems(assessmentSubmit.data01);
		assessmentSubmit.dataView01.endUpdate();
		
		assessmentSubmit.grid01.setFocus();
		assessmentSubmit.grid01.invalidate();
		
		// 첫번째 Row 선택
		assessmentSubmit.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/grade/submit/selectSubmitList2.do",
				data : item,
				success : assessmentSubmit.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentSubmit.initGrid02();
		
		assessmentSubmit.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentSubmit.data02.length; i++){
			assessmentSubmit.data02[i].stat 	= "R";
			assessmentSubmit.data02[i].id 		= "id_" + i;
			assessmentSubmit.data02[i].no 		= i + 1;
			assessmentSubmit.data02[i].sort 	= (assessmentSubmit.data02[i].sort) ? assessmentSubmit.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentSubmit.dataView02.beginUpdate();
		assessmentSubmit.dataView02.setItems(assessmentSubmit.data02);
		// 필터 설정된 dataView는 addItem 등 오류 발생함 (조회 그리드에만 사용해야 함)
		//supervisorOrganizationMng.dataView02.setFilter(supervisorOrganizationMng.myFilter02);
		assessmentSubmit.dataView02.endUpdate();
		
		assessmentSubmit.grid02.setFocus();
		assessmentSubmit.grid02.invalidate();
		
		// 첫번째 Row 선택
		assessmentSubmit.grid02.setActiveCell(0, 0);
	},
	
	vChkFunction : function() {
		
		console.log("vChkFunction ///");
		
		var s_year = $('#assessmentSubmit').find("#s_year").val(),
	 	 	s_gwajeongGb = $('#assessmentSubmit').find("#s_gwajeongGb").val(),
			s_hunryeonChasu = $('#assessmentSubmit').find("#s_hunryeonChasu").val();
		
		console.log("vChkFunction ///", s_year, s_gwajeongGb, s_hunryeonChasu);
		
		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/grade/submit/selectVChk.do",
				data : {
					s_year: $('#assessmentSubmit').find("#s_year").val(),
					s_gwajeongGb: $('#assessmentSubmit').find("#s_gwajeongGb").val(),
					s_hunryeonChasu: $('#assessmentSubmit').find("#s_hunryeonChasu").val(),
				},
				success : assessmentSubmit.vChkCallback
			};
			ajaxRequest(ajaxOption);
	},
	
	vChkCallback : function(responseData, resultList) {
		// 그리드 초기화
		console.log(" resultList vChkFunction ///" , resultList);
		
		let V_CHK = "";
		let SEL_CHK = "";

		// resultList가 배열이고, 0번째 요소가 있고, 거기에 someField가 있을 때만 처리
		if (Array.isArray(resultList) && resultList.length > 0) {
			V_CHK = resultList[0];
			console.log(V_CHK , "ddssdd")
			

			if (String(V_CHK.hunryeonGwajeong).substring(0, 1) === '2') {
				SEL_CHK = 'H';
			} else {
				SEL_CHK = 'D';
			}
			//assessmentSubmit.myFollowUpFunction(SEL_CHK);
		} else {
			console.warn("resultList가 비어있거나 someField가 없습니다.");
		}

		console.log("▶ V_CHK:", V_CHK);
		console.log("▶ SEL_CHK:", SEL_CHK);

	},
	
	myFollowUpFunction : function(selValue) {
		console.log("SEL_CHK 받아옴:", selValue);
		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/grade/submit/procD.do",
				data : {
					selValue,
					s_year: $('#assessmentSubmit').find("#s_year").val(),
					s_gwajeongGb: $('#assessmentSubmit').find("#s_gwajeongGb").val(),
					s_hunryeonChasu: $('#assessmentSubmit').find("#s_hunryeonChasu").val(),
				},
				//success : assessmentSubmit.procDCallback
			};
			ajaxRequest(ajaxOption);
		
	},
	
	
	procDCallback : function(responseData, resultList) {
		// 그리드 초기화
		console.log(" resultList procDCallback ///" , resultList);
		
		

	},
		
	
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (assessmentSubmit.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("평가리스트", assessmentSubmit.grid01.getColumns(), assessmentSubmit.dataView01.getItems(), assessmentSubmit.menuInfo);
		}
	},
	
	//---------------------------------------------------
	// 과목명
	//---------------------------------------------------
	selectList03 : function() {
		openModalPopup('searchSubjectModal');
		$("#searchSubjectModal").find(".confirm").on("click", function(e) {
			if (searchSubjectModal.setReturnItem()) {
				var returnItem = searchSubjectModal.returnItem;
				
				// 과목 코드와 과목명 설정
				$('#assessmentSubmit').find("#s_gwamokCd").val(returnItem.gwamokCd);
				$('#assessmentSubmit').find("#s_gwamokNm").val(returnItem.gwamokNm);
				closeModalPopup('searchSubjectModal');
			}
		});
	},
		
};
</script>
