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

<div class="page-content" id="assessmentInqueryChecklist" style="padding: 0.25rem 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="기수 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_jungdaeCd" id="s_jungdaeCd" title="중대 선택"></select>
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
			<div class="row">
				<div class="col-sm-3">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">평가과목</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="assessmentInqueryChecklist-myContainer01">
							<div id="assessmentInqueryChecklist-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-9">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">과제 목록</div>
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="row">
							<div class="col-sm-12" id="assessmentInqueryChecklist-myContainer02">
								<div id="assessmentInqueryChecklist-myGrid02" class="slick-container alpine-theme"></div>
							</div>
						</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">세부과제 상세내역</div>
						</div>
					</div>
					<!-- 그리드와 동기화할 폼 영역 -->
					<div class="row align-items-center" id="detailArea">
						<form class="col-sm-12" name="detailForm" id="detailForm">
							<input type="hidden" name="id" id="id" />
							<input type="hidden" name="stat" id="stat" />
							<!-- SQL 모든 컬럼 존재해야 함 (조회전용 폼은 보여주는 컬럼만 있어도 됨)-->
							<table class="table table-bordered border-secondary-subtle text-center align-middle">
								<tr>
									<td class="table-primary">과제특성</td>
									<td colspan="3" class="text-start">
										<c:forEach var="item" items="${gwajeTeukseongList}">
										<input type="checkbox" class="form-check-input" name="gwajeTeukseong" id="gwajeTeukseong${item.code}" value="${item.code}" />
										<label class="form-check-label" for="gwajeTeukseong${item.code}">${item.name}&nbsp;&nbsp;</label>
										</c:forEach>
									</td>
									<td class="table-primary">평가구분</td>
									<td>
										<select class="form-select form-select-sm" name="pyeonggaGb" id="pyeonggaGb"></select>
									</td>
									<td class="table-primary">교육시간</td>
									<td>
										<input type="text" class="form-control form-control-sm num-only text-center" name="gyoyukTime" id="gyoyukTime" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">입력방법</td>
									<td>
										<select class="form-select form-select-sm" name="inputMethod" id="inputMethod"></select>
									</td>
									<td class="table-primary">평가방법</td>
									<td class="text-start">
										<c:forEach var="item" items="${pyeonggaMethodList}">
										<input type="radio" class="form-check-input" name="pyeonggaMethod" id="pyeonggaMethod${item.code}" value="${item.code}" />
										<label class="form-check-label" for="pyeonggaMethod${item.code}">${item.name}&nbsp;&nbsp;</label>
										</c:forEach>
									</td>
									<td class="table-primary">가감점사용</td>
									<td>
										<select class="form-select form-select-sm" name="gamjeomYn2" id="gamjeomYn2">
											<option value="Y">사용</option>
											<option value="N">미사용</option>
										</select>
									</td>
									<td class="table-primary">평가배점</td>
									<td>
										<input type="text" class="form-control form-control-sm only-num text-center" name="baejeom" id="baejeom" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">평가내용</td>
									<td colspan="7">
										<textarea class="form-control form-control-sm" name="pyeonggaNaeyong" id="pyeonggaNaeyong" rows="4"></textarea>
									</td>
								</tr>
							</table>
						</form>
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
	assessmentInqueryChecklist.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#assessmentInqueryChecklist').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentInqueryChecklist').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#assessmentInqueryChecklist').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentInqueryChecklist').find("#s_gwajeongGb").val()
			});
    	}
	});
	// 교육대
    $('#assessmentInqueryChecklist').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
	});

	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	// 입력방법
    $('#assessmentInqueryChecklist').find('#detailForm').find('#inputMethod').setCommonCodeList({
         daeCd       : 'AA030'
        ,sayongYn    : 'Y'
    	,callbackFunc : function() {
    		// 읽기전용 설정
    		$('#assessmentInqueryChecklist').find('#detailForm').find('#inputMethod').find('option').attr('disabled', true);
    	}
	});
	// 평가구분
    $('#assessmentInqueryChecklist').find('#detailForm').find('#pyeonggaGb').setCommonCodeList({
         daeCd       : 'AA050'
        ,sayongYn    : 'Y'
       	,callbackFunc : function() {
       		// 읽기전용 설정
       		$('#assessmentInqueryChecklist').find('#detailForm').find('#pyeonggaGb').find('option').attr('disabled', true);
       	}
	});
	
	
	//---------------------------------------------------
	// Detail Form 읽기전용 설정
	//---------------------------------------------------
    $('#assessmentInqueryChecklist').find('#detailForm').find('input').prop('readonly', true);
    $('#assessmentInqueryChecklist').find('#detailForm').find('textarea').prop('readonly', true);
    $('#assessmentInqueryChecklist').find('#detailForm').find('input[type=checkbox]').attr('onClick', 'return false;');
    $('#assessmentInqueryChecklist').find('#detailForm').find('input[type=radio]').attr('onClick', 'return false;');
	$('#assessmentInqueryChecklist').find('#detailForm').find('option').attr('disabled', true);
    
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentInqueryChecklist.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#assessmentInqueryChecklist').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentInqueryChecklist').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentInqueryChecklist').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentInqueryChecklist').find("#s_gwajeongGb").val()
		});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentInqueryChecklist').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentInqueryChecklist').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentInqueryChecklist').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentInqueryChecklist').find("#s_gwajeongGb").val()
		});
	});
 	// 검색조건: 교육대 변경
    $('#assessmentInqueryChecklist').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#assessmentInqueryChecklist').find('#s_jungdaeCd').setCommonCodeList({
	    	 daeCd       : 'EE160'
	    	,sayongYn	 : 'Y'
	        ,item01      : $('#assessmentInqueryChecklist').find("#s_hunryeonGb").val()
	        ,optionLabel : "중대 선택"
		});
	});

	// 조회
	$('#assessmentInqueryChecklist').find("#btnSelect01").on("click", function() {
		assessmentInqueryChecklist.selectList01();
	});
	// 엑셀
	$('#assessmentInqueryChecklist').find("#btnExcel01").on("click", function() {
		assessmentInqueryChecklist.excel01();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentInqueryChecklist.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var assessmentInqueryChecklist = {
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
	columns03 : [],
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
		showHeaderRow: true,
		headerRowHeight: headerHeight,
	},

	//---------------------------------------------------
	// Formatter 함수
	//---------------------------------------------------
	TaskNameFormatter02 : function (row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

	  	var spacer = "";

	  	if (columnDef.field == "gwajeNoNm") {
	  		spacer = `<span style='display:inline-block;height:1px;width:\${15 * (dataContext["gb"] == 2 ? 1 : 0)}px'></span>`;
	  	} 
	  	if (dataContext["gb"] == 1) {
	  		return "<b>" + spacer + value + "</b>";
	  	}
    	return spacer + value;
	},

	//---------------------------------------------------
	// 그리드02 HeaderRow 합계 행 설정
	//---------------------------------------------------
	updateTotalHeader02 : function() {
		var data = assessmentInqueryChecklist.dataView02.items;
	    var total = 0;
	    var i = data.length;
	    while (i--) {
	    	if (data[i]["gb"] == "1") {
	  	      	total += (parseInt(data[i].baejeom));
	    	}
	    }
	    $(assessmentInqueryChecklist.grid02.getHeaderRowColumn("gwajeNoNm")).html(`<center><b>계</b></center>`);			// 계
	    $(assessmentInqueryChecklist.grid02.getHeaderRowColumn("baejeom")).html(`<center><b>\${total}</b></center>`);	// 평가배점
	},

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		assessmentInqueryChecklist.initGrid01();
		assessmentInqueryChecklist.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (assessmentInqueryChecklist.dataView01) assessmentInqueryChecklist.dataView01.destroy();
		if (assessmentInqueryChecklist.grid01) assessmentInqueryChecklist.grid01.destroy();

		assessmentInqueryChecklist.columns01 = [
		  	{id: "no"		,name: "No."	,field: "no"		,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gwamokCd"	,name: "과목코드"	,field: "gwamokCd"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gwamokNm"	,name: "과목명"	,field: "gwamokNm"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentInqueryChecklist.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentInqueryChecklist.grid01 = new Slick.Grid("#assessmentInqueryChecklist-myGrid01", assessmentInqueryChecklist.dataView01, assessmentInqueryChecklist.columns01, assessmentInqueryChecklist.options01);
		assessmentInqueryChecklist.grid01.setSelectionModel(new Slick.RowSelectionModel());

		assessmentInqueryChecklist.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#assessmentInqueryChecklist-myContainer01', // DOM element selector, can be an ID or a class name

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
		assessmentInqueryChecklist.grid01.registerPlugin(assessmentInqueryChecklist.resizer01);
	  	
		// 총 건수 초기화
	    $('#assessmentInqueryChecklist').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentInqueryChecklist.createHeaderRow01) assessmentInqueryChecklist.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentInqueryChecklist.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentInqueryChecklist.grid01.updateRowCount();
			assessmentInqueryChecklist.grid01.render();
			
			// 총 건수 표시
			$('#assessmentInqueryChecklist').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		assessmentInqueryChecklist.dataView01.onRowsChanged.subscribe(function (e, args) {
			assessmentInqueryChecklist.grid01.invalidateRows(args.rows);
			assessmentInqueryChecklist.grid01.render();
		});
		
		assessmentInqueryChecklist.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentInqueryChecklist.dataView01.sort(comparer, args.sortAsc);
		});

		assessmentInqueryChecklist.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentInqueryChecklist.dataView01.items[args.row].stat = "U";
		});
		
		assessmentInqueryChecklist.grid01.onClick.subscribe(function (e, args) {
		});
		
		assessmentInqueryChecklist.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = assessmentInqueryChecklist.dataView01.getItem(args.rows[0]);
			
			// Detail Form 초기화
			$('#assessmentInqueryChecklist').find('#detailForm').clearForm();
			
	    	// 세부과제목록 조회
			setTimeout(function() {
		    	assessmentInqueryChecklist.selectList02(item);
			}, 100);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (assessmentInqueryChecklist.dataView02) assessmentInqueryChecklist.dataView02.destroy();
		if (assessmentInqueryChecklist.grid02) assessmentInqueryChecklist.grid02.destroy();

		assessmentInqueryChecklist.columns02 = [
		  	{id: "no"				,name: "No."	,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gwajeNoNm"		,name: "과제내용"	,field: "gwajeNoNm"			,minWidth: 500	,cssClass: ""			,resizable: true	,sortable: false	,formatter: assessmentInqueryChecklist.TaskNameFormatter02},
		  	{id: "baejeom"			,name: "배점"		,field: "baejeom"			,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,formatter: assessmentInqueryChecklist.TaskNameFormatter02},
		  	{id: "pyeonggaMethodNm"	,name: "평가방법"	,field: "pyeonggaMethodNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gwajeTeukseongNm"	,name: "과제특성"	,field: "gwajeTeukseongNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gamjeomYn"		,name: "가감점"	,field: "gamjeomYn"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentInqueryChecklist.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentInqueryChecklist.grid02 = new Slick.Grid("#assessmentInqueryChecklist-myGrid02", assessmentInqueryChecklist.dataView02, assessmentInqueryChecklist.columns02, assessmentInqueryChecklist.options02);
		assessmentInqueryChecklist.grid02.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#assessmentInqueryChecklist').find('#detailArea').height();
		assessmentInqueryChecklist.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#assessmentInqueryChecklist-myContainer02', // DOM element selector, can be an ID or a class name
		
		     // optionally define some padding and dimensions
		     rightPadding: 0,    // defaults to 0
		     bottomPadding: 23 + detailAreaHeight + 30,  // defaults to 20
		     minHeight: 100,     // defaults to 180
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
		assessmentInqueryChecklist.grid02.registerPlugin(assessmentInqueryChecklist.resizer02);
		
		// 총 건수 초기화
	    $('#assessmentInqueryChecklist').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentInqueryChecklist.createHeaderRow02) assessmentInqueryChecklist.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentInqueryChecklist.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentInqueryChecklist.grid02.updateRowCount();
			assessmentInqueryChecklist.grid02.render();
			
			// 총 건수 표시
			$('#assessmentInqueryChecklist').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		assessmentInqueryChecklist.dataView02.onRowsChanged.subscribe(function (e, args) {
			assessmentInqueryChecklist.grid02.invalidateRows(args.rows);
			assessmentInqueryChecklist.grid02.render();
		});
		
		assessmentInqueryChecklist.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentInqueryChecklist.dataView02.sort(comparer, args.sortAsc);
		});

		assessmentInqueryChecklist.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentInqueryChecklist.dataView02.items[args.row].stat = "U";
		});
		
		assessmentInqueryChecklist.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = assessmentInqueryChecklist.dataView02.getItem(args.rows[0]);
			
			// 현재 Row의 상세정보 표출
			$('#assessmentInqueryChecklist').find('#detailForm').setDataToForm(item);
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		// 교육대 확인
		if ($("#assessmentInqueryChecklist").find("#s_hunryeonGb").val() ==  "") {
			warningModal.show("확인", "교육대를 선택해 주십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#assessmentInqueryChecklist').find('#s_hunryeonGb').focus();
			});
			return;
		}
		// 중대 확인
		if ($("#assessmentInqueryChecklist").find("#s_jungdaeCd").val() ==  "") {
			warningModal.show("확인", "중대를 선택해 주십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#assessmentInqueryChecklist').find('#s_jungdaeCd').focus();
			});
			return;
		}

		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/standard/inqueryChecklist/selectSubjectList.do",
				data : {
					s_year			: $('#assessmentInqueryChecklist').find("#s_year").val(),
					s_gwajeongGb	: $('#assessmentInqueryChecklist').find("#s_gwajeongGb").val(),
					s_hunryeonChasu	: $('#assessmentInqueryChecklist').find("#s_hunryeonChasu").val(),
					s_jungdaeCd		: $('#assessmentInqueryChecklist').find("#s_jungdaeCd").val(),
				},
				success : assessmentInqueryChecklist.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentInqueryChecklist.initGrid01();
		
		assessmentInqueryChecklist.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentInqueryChecklist.data01.length; i++){
			assessmentInqueryChecklist.data01[i].stat 	= "R";
			assessmentInqueryChecklist.data01[i].id 	= "id_" + i;
			assessmentInqueryChecklist.data01[i].no 	= i + 1;
			assessmentInqueryChecklist.data01[i].sort 	= (assessmentInqueryChecklist.data01[i].sort) ? assessmentInqueryChecklist.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentInqueryChecklist.dataView01.beginUpdate();
		assessmentInqueryChecklist.dataView01.setItems(assessmentInqueryChecklist.data01);
		assessmentInqueryChecklist.dataView01.endUpdate();
		
		assessmentInqueryChecklist.grid01.setFocus();
		assessmentInqueryChecklist.grid01.invalidate();
		
		// 첫번째 Row 선택
		assessmentInqueryChecklist.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/standard/inqueryChecklist/selectSubjectDetailList.do",
				data : item,
				success : assessmentInqueryChecklist.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentInqueryChecklist.initGrid02();
		
		assessmentInqueryChecklist.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentInqueryChecklist.data02.length; i++){
			assessmentInqueryChecklist.data02[i].stat 	= "R";
			assessmentInqueryChecklist.data02[i].id 		= "id_" + i;
			assessmentInqueryChecklist.data02[i].no 		= i + 1;
			assessmentInqueryChecklist.data02[i].sort 	= (assessmentInqueryChecklist.data02[i].sort) ? assessmentInqueryChecklist.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentInqueryChecklist.dataView02.beginUpdate();
		assessmentInqueryChecklist.dataView02.setItems(assessmentInqueryChecklist.data02);
		assessmentInqueryChecklist.dataView02.endUpdate();
		
		assessmentInqueryChecklist.grid02.setFocus();
		assessmentInqueryChecklist.grid02.invalidate();
		
		// 첫번째 Row 선택
		assessmentInqueryChecklist.grid02.setActiveCell(0, 0);
		
		// HeaderRow 합계 행 설정
		assessmentInqueryChecklist.updateTotalHeader02();
	},

	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (assessmentInqueryChecklist.grid02.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("평가점검표", assessmentInqueryChecklist.grid02.getColumns(), assessmentInqueryChecklist.dataView02.getItems(), assessmentInqueryChecklist.menuInfo);
		}
	},
};
</script>
