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

<div class="page-content" id="educationRegisterEnlistTraining" style="padding: 0.25rem 3px 3px 3px">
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
		<form name="searchForm" id="searchForm">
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
				<div class="col-sm-1" >
					<input type="number" size="3" maxlength="3" value="" class="form-control form-control-sm text-center" name="s_gisu" id="s_gisu" placeholder="기수 입력" title="기수 입력" />
				</div>
				<div class="col-sm-auto" id="searchSub">
					<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 선택"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
				</div>
			</div>
		</form>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">후보생별 훈련일정 등록</div>
				</div>
				<div class="col-sm-5 d-flex justify-content-end gap-1">
					<div class="align-items-center text-end d-flex gap-2">
						<div>
							훈련명
						</div>
						<div>
							<select class="form-select form-select-sm" name="s_value" id="s_value" title="훈련명 선택"></select>
						</div>
					</div>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnBatch"><i class="bx bx-layer-plus"></i>일괄적용</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center mb-2">
				<div class="col-sm d-flex" id="educationRegisterEnlistTraining-myContainer01">
					<div id="educationRegisterEnlistTraining-myGrid01" class="slick-container alpine-theme"></div>
				</div>
			</div>
			<div class="row align-items-center mb-1">
				<div class="col-sm-6 justify-content-between d-flex">
					<div class="align-items-center d-flex">
						<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
						<div class="ms-1">훈련일정별 인원 집계</div>
					</div>
				</div>
				<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="educationRegisterEnlistTraining-myContainer02">
					<div id="educationRegisterEnlistTraining-myGrid02" class="slick-container alpine-theme"></div>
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
	educationRegisterEnlistTraining.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#educationRegisterEnlistTraining').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#educationRegisterEnlistTraining').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,callbackFunc : function() {
	    	// 훈련기간인 경우
	    	if ("${trainingSchedule.curYn}" == "Y") $('#educationRegisterEnlistTraining').find('#s_gwajeongGb').val("${trainingSchedule.curGwajeong}");
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#educationRegisterEnlistTraining').find('#s_gwajeongGb').val("111");
	    		$('#educationRegisterEnlistTraining').find('#s_gwajeongGb').attr("disabled", true);	// 비활성화
	    	}
	    }
	});
	// 훈련구분
    $('#educationRegisterEnlistTraining').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "훈련구분 선택"
	    ,callbackFunc : function() {
	    	// '10', '20' 제거
	    	$('#educationRegisterEnlistTraining').find('#s_hunryeonGb option[value=10]').remove();
	    	$('#educationRegisterEnlistTraining').find('#s_hunryeonGb option[value=20]').remove();
	    }
	});
	// 학군단
    $('#educationRegisterEnlistTraining').find('#s_hakgundanCd').setCommonCodeList({
        url  	     : contextRoot + "/common/selectRntcList.do"
        ,valueField  : 'hakgundanCd'
        ,labelField  : 'hakgundanNm'
        ,s_gwonyeokGb: $('#educationRegisterEnlistTraining').find("#s_gwonyeokGb").val()
	    ,optionLabel : "학군단 선택"
	    ,callbackFunc : function() {
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#educationRegisterEnlistTraining').find('#s_hakgundanCd').val("${LoginUserVO.buseoCd.substring(2)}");
	    		$('#educationRegisterEnlistTraining').find('#s_hakgundanCd').attr("disabled", true);	// 비활성화
	    	}
	    }
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	educationRegisterEnlistTraining.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 과정구분 변경
	$('#educationRegisterEnlistTraining').find('#s_gwajeongGb').on("change", function(e) {
		// 전체 그리드 초기화
		educationRegisterEnlistTraining.initGridAll();
		
		// 학군사관(111) 여부에 따라 서브 조회조건 Visible 처리
		if ($('#educationRegisterEnlistTraining').find('#s_gwajeongGb').val() == "111") {
			$('#educationRegisterEnlistTraining').find('#searchSub').removeClass("d-none");
		} else {
			$('#educationRegisterEnlistTraining').find('#searchSub').addClass("d-none");
			$('#educationRegisterEnlistTraining').find('#s_hakgundanCd').val("");
		}
	});
	// 검색조건: 훈련구분 변경
	$('#educationRegisterEnlistTraining').find('#s_hunryeonGb').on("change", function(e) {
		// 전체 그리드 초기화
		educationRegisterEnlistTraining.initGridAll();

		// 검색조건: 훈련명 설정
		var item = $('#educationRegisterEnlistTraining').find('#searchForm').serializeFormData();
		// disabled input 수동 설정
		item.s_gwajeongGb = $('#educationRegisterEnlistTraining').find('#s_gwajeongGb').val();
		item.s_hakgundanCd = $('#educationRegisterEnlistTraining').find('#s_hakgundanCd').val();
		var params = {
           	url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
           	,valueField  : 'sValue'
           	,labelField  : 'hunryeonNm'
           	,s_year		 : item.s_year
           	,s_gwajeongGb: item.s_gwajeongGb
           	,s_hunryeonGb: item.s_hunryeonGb
	   	    ,optionLabel : "훈련명 선택"
   		    ,callbackFunc : function() {
   				// 훈련명 데이터 그디르 SelectBox 변수에 할당
   				educationRegisterEnlistTraining.hunryeonValueList = params.dataList;
   				
   				// 훈련명 Json 객체의 코드, 명 키 명칭 code, name으로 변경
   				educationRegisterEnlistTraining.hunryeonValueList.forEach(function(item) {
   					delete Object.assign(item, {code: item.sValue})['sValue'];
   					delete Object.assign(item, {name: item.hunryeonNm})['hunryeonNm'];
   				});
   		    }
		};
		$('#educationRegisterEnlistTraining').find('#s_value').setCommonCodeList(params);
	});
	// 검색조건: 학군단 변경
	$('#educationRegisterEnlistTraining').find('#s_hakgundanCd').on("change", function(e) {
		// 전체 그리드 초기화
		educationRegisterEnlistTraining.initGridAll();
	});

	// 조회
	$('#educationRegisterEnlistTraining').find("#btnSelect01").on("click", function() {
		// 전체 그리드 초기화
		educationRegisterEnlistTraining.initGridAll();
		
		educationRegisterEnlistTraining.selectList01();
	});
	// 일괄적용
	$('#educationRegisterEnlistTraining').find("#btnBatch").on("click", function() {
		// 입력기간 확인 및 함수실행
		educationRegisterEnlistTraining.allowInputYn(educationRegisterEnlistTraining.batch);
	});
	// 저장
	$('#educationRegisterEnlistTraining').find("#btnSave02").on("click", function() {
		// 입력기간 확인 및 함수실행
		educationRegisterEnlistTraining.allowInputYn(educationRegisterEnlistTraining.dataSave01);
	});
	// 삭제
	$('#educationRegisterEnlistTraining').find("#btnDelete02").on("click", function() {
		// 입력기간 확인 및 함수실행
		educationRegisterEnlistTraining.allowInputYn(educationRegisterEnlistTraining.rowDelete01);
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//educationRegisterEnlistTraining.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var educationRegisterEnlistTraining = {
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
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 체크박스 행 선택기 할당 변수
	checkboxSelector01 : null,
	// 그리드 SelectBox 목록 저장할 변수
	bigoList : [
		{"code": "", "name": ""},
		{"code": "1", "name": "임관유예자"},
		{"code": "2", "name": "유급자"},
		{"code": "3", "name": "4-2휴학자"},
	],
	hunryeonValueList : [],

	//---------------------------------------------------
	// Formatter 함수
	//---------------------------------------------------
	TaskNameFormatter01 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }
		
		var rtn = { text: value, removeClasses: 'text-danger' };
		
		// dup_yn > 0 이면 컬럼 텍스트 빨간색
		if (dataContext.dupYn > 0) rtn.addClasses = "text-danger";
		
		return rtn;
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		educationRegisterEnlistTraining.initGrid01();
		educationRegisterEnlistTraining.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (educationRegisterEnlistTraining.dataView01) educationRegisterEnlistTraining.dataView01.destroy();
		if (educationRegisterEnlistTraining.grid01) educationRegisterEnlistTraining.grid01.destroy();

		// checkboxSelector 생성
		educationRegisterEnlistTraining.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center",
			// 입교여부(ipgyoYn) = 'Y'인 경우 행 선택 컬럼 숨기기
			selectableOverride: function(row, dataContext, grid) {
				return (dataContext.ipgyoYn != "Y") ? true : false;
		    },
		});
		educationRegisterEnlistTraining.columns01 = [
			educationRegisterEnlistTraining.checkboxSelector01.getColumnDefinition(),
		  	{id: "no"				,name: "No."										,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false	,formatter: educationRegisterEnlistTraining.TaskNameFormatter01},
		  	{id: "sagwanNo"			,name: "후보생번호"									,field: "sagwanNo"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: educationRegisterEnlistTraining.TaskNameFormatter01},
		  	{id: "kname"			,name: "성명"											,field: "kname"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: educationRegisterEnlistTraining.TaskNameFormatter01},
		  	{id: "seonbalGisu"		,name: "선발기수"										,field: "seonbalGisu"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: educationRegisterEnlistTraining.TaskNameFormatter01},
		  	{id: "hakgundanNmSub"	,name: "대상학군단"									,field: "hakgundanNmSub",minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,formatter: educationRegisterEnlistTraining.TaskNameFormatter01},
		  	{id: "sexNm"			,name: "성별"											,field: "sexNm"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: educationRegisterEnlistTraining.TaskNameFormatter01},
		  	{id: "birthDt"			,name: "생년월일"										,field: "birthDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: educationRegisterEnlistTraining.TaskNameFormatter01},
		  	{id: "hunryeonValue"	,name: "훈련명"										,field: "hunryeonValue"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: educationRegisterEnlistTraining.hunryeonValueList},
		  	{id: "gitaSayu"			,name: "기타사유"										,field: "gitaSayu"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	,formatter: educationRegisterEnlistTraining.TaskNameFormatter01},
		  	{id: "dsSayu"			,name: "미입교사유"									,field: "dsSayu"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	,formatter: educationRegisterEnlistTraining.TaskNameFormatter01},
		  	{id: "bigo"				,name: "<center>기타사항<br>(임관유예,유급,휴학)</center>"	,field: "bigo"			,minWidth: 200	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: educationRegisterEnlistTraining.bigoList},
		  	{id: "gwamokIsuYn"		,name: "<center>과목<br>미이수자</center>"				,field: "gwamokIsuYn"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		];

		// instantiate SlickGrid and SlickDataView
		educationRegisterEnlistTraining.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		educationRegisterEnlistTraining.grid01 = new Slick.Grid("#educationRegisterEnlistTraining-myGrid01", educationRegisterEnlistTraining.dataView01, educationRegisterEnlistTraining.columns01, educationRegisterEnlistTraining.options01);
		educationRegisterEnlistTraining.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		educationRegisterEnlistTraining.grid01.registerPlugin(educationRegisterEnlistTraining.checkboxSelector01);

		educationRegisterEnlistTraining.resizer01 = new Slick.Plugins.Resizer({
		 	container: '#educationRegisterEnlistTraining-myContainer01', // DOM element selector, can be an ID or a class name
		
		     // optionally define some padding and dimensions
		     rightPadding: 0,    // defaults to 0
		     bottomPadding: 300,  // defaults to 20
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
		educationRegisterEnlistTraining.grid01.registerPlugin(educationRegisterEnlistTraining.resizer01);
		
		// 총 건수 초기화
	    $('#educationRegisterEnlistTraining').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationRegisterEnlistTraining.createHeaderRow01) educationRegisterEnlistTraining.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationRegisterEnlistTraining.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			educationRegisterEnlistTraining.grid01.updateRowCount();
			educationRegisterEnlistTraining.grid01.render();
			
			// 총 건수 표시
			$('#educationRegisterEnlistTraining').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		educationRegisterEnlistTraining.dataView01.onRowsChanged.subscribe(function (e, args) {
			educationRegisterEnlistTraining.grid01.invalidateRows(args.rows);
			educationRegisterEnlistTraining.grid01.render();
		});
		
		educationRegisterEnlistTraining.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationRegisterEnlistTraining.dataView01.sort(comparer, args.sortAsc);
		});

		educationRegisterEnlistTraining.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") educationRegisterEnlistTraining.dataView01.items[args.row].stat = "U";
			
			// 훈련명 변경
			if (args.column.id =="hunryeonValue") {
				if (args.item.hunryeonValue == "") {
					educationRegisterEnlistTraining.dataView01.items[args.row].dsIpgyoYn = "";
					educationRegisterEnlistTraining.dataView01.items[args.row].dsSayu = "";
					educationRegisterEnlistTraining.dataView01.items[args.row].gwamokIsuYn = "";
					educationRegisterEnlistTraining.dataView01.items[args.row].bigo = "";
				} else {
					// 코드에 해당하는 명칭 가져오기
					var name = SelectFormatter(0, 0, args.item.hunryeonValue, args.column, "");
					if (name.includes("미입")) {
						educationRegisterEnlistTraining.dataView01.items[args.row].dsIpgyoYn = "N";
						educationRegisterEnlistTraining.dataView01.items[args.row].dsSayu = "";
						educationRegisterEnlistTraining.dataView01.items[args.row].bigo = "";
					} else {
						educationRegisterEnlistTraining.dataView01.items[args.row].dsIpgyoYn = "Y";
						educationRegisterEnlistTraining.dataView01.items[args.row].dsSayu = "";
					}
				}
			}
			// 비고 변경
			if (args.column.id =="bigo") {
				if (args.item.bigo != "") educationRegisterEnlistTraining.dataView01.items[args.row].gwamokIsuYn = "N";
			}
		});
		
		// 헤더 grouping 관련 다시 그리기
		educationRegisterEnlistTraining.grid01.onRendered.subscribe(function (e, args) {
		});

		// KeyDown 이벤트 처리
		educationRegisterEnlistTraining.grid01.onKeyDown.subscribe(function (e, args) {
		});
		
		// 클릭 이벤트 처리
		educationRegisterEnlistTraining.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			educationRegisterEnlistTraining.grid01.getEditController().commitCurrentEdit();			
			var item = educationRegisterEnlistTraining.dataView01.getItem(args.row);
		});

		// 입교여부(ipgyoYn) = 'Y'인 경우 수정불가 컬럼 처리
		educationRegisterEnlistTraining.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = educationRegisterEnlistTraining.dataView01.getItem(args.row);

	    	if (item.ipgyoYn == "Y") {
	    		// 기타사유 컬럼 이외 수정불가
	    		if (args.column.field != "gitaSayu") return false;
	    	}
		});

	},
	
	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (educationRegisterEnlistTraining.dataView02) educationRegisterEnlistTraining.dataView02.destroy();
		if (educationRegisterEnlistTraining.grid02) educationRegisterEnlistTraining.grid02.destroy();

		educationRegisterEnlistTraining.columns02 = [
		  	{id: "no"					,name: "No."		,field: "no"				,maxWidth:  40	,cssClass: "text-center"			,resizable: false	,sortable: false},
		  	{id: "hunryeonNm"			,name: "훈련명"		,field: "hunryeonNm"		,minWidth: 300	,cssClass: ""						,resizable: true	,sortable: false},
		  	{id: "startDt"				,name: "훈련시작일"	,field: "startDt"			,minWidth: 100	,cssClass: "text-center"			,resizable: true	,sortable: false},
		  	{id: "endDt"				,name: "훈련종료일"	,field: "endDt"				,minWidth: 100	,cssClass: "text-center"			,resizable: true	,sortable: false},
		  	{id: "jusu"					,name: "훈련주수"		,field: "jusu"				,minWidth: 100	,cssClass: "text-center"			,resizable: true	,sortable: false},
		  	{id: "hunryeonGwajeongNm"	,name: "훈련과정"		,field: "hunryeonGwajeongNm",minWidth: 150	,cssClass: "text-center"			,resizable: true	,sortable: false},
		  	{id: "allInwon"				,name: "등록인원"		,field: "allInwon"			,minWidth:  60	,cssClass: "text-center"			,resizable: true	,sortable: false},
		  	{id: "inInwon"				,name: "입교인원"		,field: "inInwon"			,minWidth:  60	,cssClass: "text-center"			,resizable: true	,sortable: false},
		  	{id: "noInwon"				,name: "미입교인원"	,field: "noInwon"			,minWidth:  60	,cssClass: "text-center"			,resizable: true	,sortable: false},
		  	{id: "dupInwon"				,name: "중복인원"		,field: "dupInwon"			,minWidth:  60	,cssClass: "text-center text-danger",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		educationRegisterEnlistTraining.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		educationRegisterEnlistTraining.grid02 = new Slick.Grid("#educationRegisterEnlistTraining-myGrid02", educationRegisterEnlistTraining.dataView02, educationRegisterEnlistTraining.columns02, educationRegisterEnlistTraining.options02);
		educationRegisterEnlistTraining.grid02.setSelectionModel(new Slick.RowSelectionModel());

		educationRegisterEnlistTraining.resizer02 = new Slick.Plugins.Resizer({
	    	container: '#educationRegisterEnlistTraining-myContainer02', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 30,  // defaults to 20
	        minHeight: 124,     // defaults to 180
	        minWidth: 300,      // defaults to 300

	        // you can also add some max values (none by default)
	        //maxHeight: 124,
	        // maxWidth: 2000
	    }
	    // the 2nd argument is an object and is optional
	    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
	    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
	    // { height: 300 }
	  	);
		educationRegisterEnlistTraining.grid02.registerPlugin(educationRegisterEnlistTraining.resizer02);
	  	
		// 총 건수 초기화
	    $('#educationRegisterEnlistTraining').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationRegisterEnlistTraining.createHeaderRow02) educationRegisterEnlistTraining.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationRegisterEnlistTraining.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			educationRegisterEnlistTraining.grid02.updateRowCount();
			educationRegisterEnlistTraining.grid02.render();
			
			// 총 건수 표시
			$('#educationRegisterEnlistTraining').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		educationRegisterEnlistTraining.dataView02.onRowsChanged.subscribe(function (e, args) {
			educationRegisterEnlistTraining.grid02.invalidateRows(args.rows);
			educationRegisterEnlistTraining.grid02.render();
		});
		
		educationRegisterEnlistTraining.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationRegisterEnlistTraining.dataView02.sort(comparer, args.sortAsc);
		});

		educationRegisterEnlistTraining.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") educationRegisterEnlistTraining.dataView02.items[args.row].stat = "U";
		});

		educationRegisterEnlistTraining.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = educationRegisterEnlistTraining.dataView02.getItem(args.rows[0]);
		});

		// 더블클릭 이벤트 처리
		educationRegisterEnlistTraining.grid02.onDblClick.subscribe(function (e, args) {
			var item = educationRegisterEnlistTraining.dataView02.getItem(args.row);
		});

		// 클릭 이벤트 처리
		educationRegisterEnlistTraining.grid02.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			educationRegisterEnlistTraining.grid02.getEditController().commitCurrentEdit();
			var item = educationRegisterEnlistTraining.dataView02.getItem(args.row);
		});
	},

	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var item = $('#educationRegisterEnlistTraining').find('#searchForm').serializeFormData();
		
		// disabled input 수동 설정
		item.s_gwajeongGb = $('#educationRegisterEnlistTraining').find('#s_gwajeongGb').val();
		item.s_hakgundanCd = $('#educationRegisterEnlistTraining').find('#s_hakgundanCd').val();
		
		// 검색조건: 훈련구분
		if (item.s_hunryeonGb == "") {
			warningModal.show("확인", "훈련구분을 반드시 선택해 주십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("#educationRegisterEnlistTraining").find("#s_hunryeonGb").focus();
			});
			return;
		}
		// 검색조건: 학군사관(111)인 경우 학군단 확인
		if (item.s_gwajeongGb == "111" && item.s_hakgundanCd == "") {
			warningModal.show("확인", "학군단을 반드시 선택해 주십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#educationRegisterEnlistTraining').find('#s_hakgundanCd').focus();
			});
			return;
		}
		
		// 전체 그리드 초기화
		educationRegisterEnlistTraining.initGridAll();

		var ajaxOption = {
			url : contextRoot + "/education/education/training/registerEnlistTraining/selectTrainingList.do",
			data : item,
			success : educationRegisterEnlistTraining.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		educationRegisterEnlistTraining.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationRegisterEnlistTraining.data01.length; i++){
			educationRegisterEnlistTraining.data01[i].stat 	= "R";
			educationRegisterEnlistTraining.data01[i].id 	= "id_" + i;
			educationRegisterEnlistTraining.data01[i].no 	= i + 1;
			educationRegisterEnlistTraining.data01[i].sort 	= (educationRegisterEnlistTraining.data01[i].sort) ? educationRegisterEnlistTraining.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationRegisterEnlistTraining.dataView01.beginUpdate();
		educationRegisterEnlistTraining.dataView01.setItems(educationRegisterEnlistTraining.data01);
		educationRegisterEnlistTraining.dataView01.endUpdate();
		
		educationRegisterEnlistTraining.grid01.setFocus();
		educationRegisterEnlistTraining.grid01.invalidate();

		// 그리드02 조회
		educationRegisterEnlistTraining.selectList02();
	},

	selectList02 : function() {
		var item = $('#educationRegisterEnlistTraining').find('#searchForm').serializeFormData();
		
		// disabled input 수동 설정
		item.s_gwajeongGb = $('#educationRegisterEnlistTraining').find('#s_gwajeongGb').val();
		item.s_hakgundanCd = $('#educationRegisterEnlistTraining').find('#s_hakgundanCd').val();

		var ajaxOption = {
				url : contextRoot + "/education/education/training/registerEnlistTraining/selectTotalList.do",
				data : item,
				success : educationRegisterEnlistTraining.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		educationRegisterEnlistTraining.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationRegisterEnlistTraining.data02.length; i++){
			educationRegisterEnlistTraining.data02[i].stat = "R";
			educationRegisterEnlistTraining.data02[i].id = "id_" + i;
			educationRegisterEnlistTraining.data02[i].no = i + 1;
			educationRegisterEnlistTraining.data02[i].sort = (educationRegisterEnlistTraining.data02[i].sort) ? educationRegisterEnlistTraining.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationRegisterEnlistTraining.dataView02.beginUpdate();
		educationRegisterEnlistTraining.dataView02.setItems(educationRegisterEnlistTraining.data02);
		educationRegisterEnlistTraining.dataView02.endUpdate();
		
		educationRegisterEnlistTraining.grid02.setFocus();
		educationRegisterEnlistTraining.grid02.invalidate();
	},

	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		var data = [];
		var items = educationRegisterEnlistTraining.grid01.data.rows;
		
		var selctedIdx = educationRegisterEnlistTraining.grid01.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			data.push(items[selctedIdx[i]]);
		}

		if (data.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("삭제확인", "선택한 " + data.length + "명의 후보생을 훈련대상자에서 삭제하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/training/registerEnlistTraining/deletePerson.do",
				data : {"dataList": JSON.stringify(data)},
				success : educationRegisterEnlistTraining.deleteCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);

			// 삭제 성공이므로 재조회
			educationRegisterEnlistTraining.selectList01();
			//educationRegisterEnlistTraining.selectList02();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
		
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		educationRegisterEnlistTraining.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!educationRegisterEnlistTraining.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "입영훈련대상자를 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/training/registerEnlistTraining/savePerson.do",
				data : {"dataList": JSON.stringify(data)},
				success : educationRegisterEnlistTraining.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			$("#alertModal").find(".confirm").off("click").on("click", function() {
				// 저장 성공이므로 재조회
				educationRegisterEnlistTraining.selectList01();
				//educationRegisterEnlistTraining.selectList02();
			});
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = educationRegisterEnlistTraining.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			educationRegisterEnlistTraining.grid01.scrollRowIntoView(items.length - 1);
			educationRegisterEnlistTraining.grid01.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 훈련명
				if (items[i].hunryeonValue == null || items[i].hunryeonValue.trim() === "") {
					warningModal.show("확인", "훈련명을 선택해 주십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationRegisterEnlistTraining.grid01.scrollRowIntoView(i);
						educationRegisterEnlistTraining.grid01.setActiveCell(i, 8);
					});
					return false;
				}
				// 입교여부
				if (items[i].dsIpgyoYn == null || items[i].dsIpgyoYn.trim() === "") {
					warningModal.show("확인", "입교여부를 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationRegisterEnlistTraining.grid01.scrollRowIntoView(i);
						educationRegisterEnlistTraining.grid01.setActiveCell(i, 8);
					});
					return false;
				}
				// 미입교인 경우 미입교사유 확인
				if (items[i].dsIpgyoYn == "N" && (items[i].dsSayu == null || items[i].dsSayu.trim() === "")) {
					warningModal.show("확인", "미입교사유를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationRegisterEnlistTraining.grid01.scrollRowIntoView(i);
						educationRegisterEnlistTraining.grid01.setActiveCell(i, 10);
					});
					return false;
				}
				// 기타사항 등록시 과목이수자여부 확인
				if (!(items[i].bigo == null || items[i].bigo.trim() === "") && items[i].gwamokIsuYn == "Y") {
					warningModal.show("확인", "기타사항이 등록되었을 경우 과목미이수자로 선택할 수 없습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationRegisterEnlistTraining.grid01.scrollRowIntoView(i);
						educationRegisterEnlistTraining.grid01.setActiveCell(i, 11);
					});
					return false;
				}
				
				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// 일괄적용
	//---------------------------------------------------
	batch : function() {
		var data = [];
		var items = educationRegisterEnlistTraining.grid01.data.rows;
		
		var selctedIdx = educationRegisterEnlistTraining.grid01.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			data.push(items[selctedIdx[i]]);
		}

		if (data.length == 0) {
			warningModal.show("확인", "일괄적용할 데이터가 없습니다.");
			return;
		}		
		
		// 조회조건: 훈련명 확인
		if ($("#educationRegisterEnlistTraining").find("#s_value").val() == "") {
			warningModal.show("확인", "일괄생성하고자 하는 훈련명을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#educationRegisterEnlistTraining').find('#s_value').focus();
			});
			return;
		}

		confirmModal.show("일괄적용확인", "선택한 " + data.length + "건을 일괄 적용하시겠습니까?\n(일괄변경 후 반드시 저장버튼을 클릭하여야합니다.)");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			// 검색조건: 선택한 훈련명
			var code = $("#educationRegisterEnlistTraining").find("#s_value").val();
			var name = $('#educationRegisterEnlistTraining').find('#s_value :selected').text();
			var dsIpgyoYn = (name.includes("미입")) ? "N" : "Y";

			for (var i = 0; i < data.length; i++) {
				data[i].stat = "U";
				data[i].hunryeonValue = code;
				data[i].dsIpgyoYn = dsIpgyoYn;
				educationRegisterEnlistTraining.dataView01.updateItem(data[i].id, data[i]);
			}
		});
	},
	
	//---------------------------------------------------
	// 입력기간 체크
	//---------------------------------------------------
	allowInputYn : async function(func, param) {
		var activeRow = educationRegisterEnlistTraining.grid01.activeRow;		// 그리드01 현재 Row
		var item = educationRegisterEnlistTraining.grid01.data.items[activeRow];
		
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
			dangerModal.show("시스템 알림", result.resultMsg);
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
