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

<div class="page-content" id="educationRegisterCadet" style="padding: 0.25rem 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_chasu" id="s_chasu" title="훈련명 선택"></select>
				</div>
				<div class="col-sm-3">
					<div class="input-group input-group-sm d-flex">
						<input type="text" class="form-control form-control-sm text-center" placeholder="후보생 입력..." name="s_sagwanNo" id="s_sagwanNo" title="후보생 입력" />
						<button type="button" class="font-14 btn btn-sm btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="s_btnSearchCadet" id="s_btnSearchCadet">검색</button>
						<input type="text" class="form-control form-control-sm text-center" name="s_kname" id="s_kname" disabled />
					</div>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_ipgyoSangtae" id="s_ipgyoSangtae" title="입교상태 선택"></select>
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
				<div class="col-sm-6 justify-content-between d-flex">
					<div class="align-items-center d-flex">
						<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
						<div class="ms-1">과정별 대상자 관리</div>
					</div>
				</div>
				<div class="col-sm-5 d-flex justify-content-end gap-1">
					<div class="align-items-center text-end d-flex gap-2">
						<div>
							분리학군단
						</div>
						<div>
							<select class="form-select form-select-sm" name="s_value" id="s_value" title="훈련명 선택"></select>
						</div>
					</div>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnBatch"><i class="bx bx-layer-plus"></i>일괄적용</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="educationRegisterCadet-myContainer01">
					<div id="educationRegisterCadet-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="educationRegisterCadet-pagination01" class="tui-pagination"></div>
			</div>
		</div>
	</div>	
	
	<!-- 양식다운로드용 그리드 -->
	<div id="educationRegisterCadet-downloadFormGrid" class="d-none"></div>
	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".xls,.xlsx," onchange="educationRegisterCadet.uploadExcel();" />		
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
	educationRegisterCadet.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#educationRegisterCadet').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#educationRegisterCadet').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,callbackFunc : function() {
	    	// 훈련기간인 경우
	    	if ("${trainingSchedule.curYn}" == "Y") $('#educationRegisterCadet').find('#s_gwajeongGb').val("${trainingSchedule.curGwajeong}");
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#educationRegisterCadet').find('#s_gwajeongGb').val("111");
	    		$('#educationRegisterCadet').find('#s_gwajeongGb').attr("disabled", true);	// 비활성화
	    	}
	    	
	    	// 훈련명 설정
	        $('#educationRegisterCadet').find('#s_chasu').setCommonCodeList({
	            url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	            ,valueField  : 'chasu'
	            ,labelField  : 'hunryeonNm'
	            ,s_year		 : $('#educationRegisterCadet').find("#s_year").val()
	            ,s_gwajeongGb: $('#educationRegisterCadet').find("#s_gwajeongGb").val()
	    	    ,callbackFunc : function() {
	    	    	// 훈련기간인 경우
	    	    	if ("${trainingSchedule.curYn}" == "Y") $('#educationRegisterCadet').find('#s_chasu').val("${trainingSchedule.curChasu}");
	    	    }
	    	});
	    }
	});
	// 학군단
    $('#educationRegisterCadet').find('#s_hakgundanCd').setCommonCodeList({
        url  	     : contextRoot + "/common/selectRntcList.do"
        ,valueField  : 'hakgundanCd'
        ,labelField  : 'hakgundanNm'
        //,s_gwonyeokGb: $('#educationRegisterCadet').find("#s_gwonyeokGb").val()
        ,sayongYn	 : "Y"
	    ,optionLabel : "학군단 선택"
	    ,callbackFunc : function() {
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#educationRegisterCadet').find('#s_hakgundanCd').val("${LoginUserVO.buseoCd.substring(2)}");
	    		$('#educationRegisterCadet').find('#s_hakgundanCd').attr("disabled", true);	// 비활성화
	    	}

			// 분리학군단 설정
			var item = $('#educationRegisterCadet').find('#searchForm').serializeFormData();
			var params = {
	           	url  	      : contextRoot + "/common/selectRntcSubList.do"
	           	,valueField   : 'hakgundanCdSub'
	           	,labelField   : 'hakgundanNmSub'
	           	,s_hakgundanCd: item.s_hakgundanCd
		   	    ,optionLabel  : "분리학군단 선택"
	   		    ,callbackFunc : function() {
	   				// 분리학군단 데이터 그디르 SelectBox 변수에 할당
	   				educationRegisterCadet.hakgundanCdSubList = params.dataList;
	   				
	   				// 분리학군단 Json 객체의 코드, 명 키 명칭 code, name으로 변경
	   				educationRegisterCadet.hakgundanCdSubList.forEach(function(item) {
	   					delete Object.assign(item, {code: item.hakgundanCdSub})['hakgundanCdSub'];
	   					delete Object.assign(item, {name: item.hakgundanNmSub})['hakgundanNmSub'];
	   				});
	   		    }
			};
			$('#educationRegisterCadet').find('#s_value').setCommonCodeList(params);
	    }
	});
	// 입교상태
    $('#educationRegisterCadet').find('#s_ipgyoSangtae').setCommonCodeList({
	     daeCd       : 'EE050'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "입교상태 선택"
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	educationRegisterCadet.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 후보생 input 엔터키
	$('#educationRegisterCadet').find("#s_sagwanNo").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) educationRegisterCadet.searchCadet();
	});
	// 검색조건: 후보생 검색 버튼
	$('#educationRegisterCadet').find("#s_btnSearchCadet").on("click", function(e) {
		// 소속 검색 실행
		educationRegisterCadet.searchCadet("all");
	});

	// 검색조건: 연도 변경
	$('#educationRegisterCadet').find('#s_year').on("change", function(e) {
    	// 훈련명 설정
        $('#educationRegisterCadet').find('#s_chasu').setCommonCodeList({
            url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
            ,valueField  : 'chasu'
            ,labelField  : 'hunryeonNm'
            ,s_year		 : $('#educationRegisterCadet').find("#s_year").val()
            ,s_gwajeongGb: $('#educationRegisterCadet').find("#s_gwajeongGb").val()
    	    ,callbackFunc : function() {
    	    	// 훈련기간인 경우
    	    	if ("${trainingSchedule.curYn}" == "Y") $('#educationRegisterCadet').find('#s_chasu').val("${trainingSchedule.curChasu}");
    	    }
    	});
	});
	// 검색조건: 과정구분 변경
	$('#educationRegisterCadet').find('#s_gwajeongGb').on("change", function(e) {
    	// 훈련명 설정
        $('#educationRegisterCadet').find('#s_chasu').setCommonCodeList({
            url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
            ,valueField  : 'chasu'
            ,labelField  : 'hunryeonNm'
            ,s_year		 : $('#educationRegisterCadet').find("#s_year").val()
            ,s_gwajeongGb: $('#educationRegisterCadet').find("#s_gwajeongGb").val()
    	    ,callbackFunc : function() {
    	    	// 훈련기간인 경우
    	    	if ("${trainingSchedule.curYn}" == "Y") $('#educationRegisterCadet').find('#s_chasu').val("${trainingSchedule.curChasu}");
    	    }
    	});
		
		// 학군사관(111) 여부에 따라 disabled 처리
		if ($('#educationRegisterCadet').find('#s_gwajeongGb').val() == "111") {
			$('#educationRegisterCadet').find('#s_hakgundanCd').attr("disabled", false);
		} else {
			$('#educationRegisterCadet').find('#s_hakgundanCd').val("");
			$('#educationRegisterCadet').find('#s_hakgundanCd').attr("disabled", true);
		}
	});
	// 검색조건: 학군단 변경
	$('#educationRegisterCadet').find('#s_hakgundanCd').on("change", function(e) {
		// 전체 그리드 초기화
		educationRegisterCadet.initGridAll();
		
		// 분리학군단 설정
		var item = $('#educationRegisterCadet').find('#searchForm').serializeFormData();
		var params = {
           	url  	      : contextRoot + "/common/selectRntcSubList.do"
           	,valueField   : 'hakgundanCdSub'
           	,labelField   : 'hakgundanNmSub'
           	,s_hakgundanCd: item.s_hakgundanCd
	   	    ,optionLabel  : "분리학군단 선택"
   		    ,callbackFunc : function() {
   				// 분리학군단 데이터 그디르 SelectBox 변수에 할당
   				educationRegisterCadet.hakgundanCdSubList = params.dataList;
   				
   				// 분리학군단 Json 객체의 코드, 명 키 명칭 code, name으로 변경
   				educationRegisterCadet.hakgundanCdSubList.forEach(function(item) {
   					delete Object.assign(item, {code: item.hakgundanCdSub})['hakgundanCdSub'];
   					delete Object.assign(item, {name: item.hakgundanNmSub})['hakgundanNmSub'];
   				});
   		    }
		};
		$('#educationRegisterCadet').find('#s_value').setCommonCodeList(params);
	});

	// 조회
	$('#educationRegisterCadet').find("#btnSelect01").on("click", function() {
		educationRegisterCadet.selectList01();
	});
	// 일괄적용
	$('#educationRegisterCadet').find("#btnBatch").on("click", function() {
		educationRegisterCadet.batch();
	});
	// 저장
	$('#educationRegisterCadet').find("#btnSave01").on("click", function() {
		educationRegisterCadet.dataSave01();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//educationRegisterCadet.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var educationRegisterCadet = {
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
	// 체크박스 행 선택기 할당 변수
	checkboxSelector01 : null,
	// 그리드 SelectBox 목록 저장할 변수
	hakgundanCdSubList : [],

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		educationRegisterCadet.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (educationRegisterCadet.dataView01) educationRegisterCadet.dataView01.destroy();
		if (educationRegisterCadet.grid01) educationRegisterCadet.grid01.destroy();

		// checkboxSelector 생성
		educationRegisterCadet.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		educationRegisterCadet.columns01 = [
			educationRegisterCadet.checkboxSelector01.getColumnDefinition(),
		  	{id: "no"				,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gisu"				,name: "기수"			,field: "gisu"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sagwanNo"			,name: "후보생번호"	,field: "sagwanNo"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "kname"			,name: "성명"			,field: "kname"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hakgwaNm"			,name: "학과(전공)"	,field: "hakgwaNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "haknyeon"			,name: "학년"			,field: "haknyeon"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "birthDt"			,name: "생년월일"		,field: "birthDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sexNm"			,name: "성별"			,field: "sexNm"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "ipgyoSangtaeNm"	,name: "입교상태"		,field: "ipgyoSangtaeNm",minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hakgundanNm"		,name: "학군단"		,field: "hakgundanNm"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "hakgundanCdSub"	,name: "분리학군단"	,field: "hakgundanCdSub",minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: educationRegisterCadet.hakgundanCdSubList},
		];

		// instantiate SlickGrid and SlickDataView
		educationRegisterCadet.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		educationRegisterCadet.grid01 = new Slick.Grid("#educationRegisterCadet-myGrid01", educationRegisterCadet.dataView01, educationRegisterCadet.columns01, educationRegisterCadet.options01);
		educationRegisterCadet.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		educationRegisterCadet.grid01.registerPlugin(educationRegisterCadet.checkboxSelector01);

		educationRegisterCadet.resizer01 = new Slick.Plugins.Resizer({
		 	container: '#educationRegisterCadet-myContainer01', // DOM element selector, can be an ID or a class name
		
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
		educationRegisterCadet.grid01.registerPlugin(educationRegisterCadet.resizer01);
		
	  	// 페이징 처리
	    educationRegisterCadet.pagination01 = new tui.Pagination('#educationRegisterCadet-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10,
	    });
	    educationRegisterCadet.dataView01.setPagingOptions({ pageSize: 20 });
	    educationRegisterCadet.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			educationRegisterCadet.grid01.getEditController().commitCurrentEdit();
			educationRegisterCadet.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

			// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
			educationRegisterCadet.grid01.setSelectedRows([]);
	    });
		
		// 총 건수 초기화
	    $('#educationRegisterCadet').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationRegisterCadet.createHeaderRow01) educationRegisterCadet.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationRegisterCadet.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			educationRegisterCadet.grid01.updateRowCount();
			educationRegisterCadet.grid01.render();
			
			// 총 건수 표시
			$('#educationRegisterCadet').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			educationRegisterCadet.pagination01.reset(args.itemCount);
		});
		
		educationRegisterCadet.dataView01.onRowsChanged.subscribe(function (e, args) {
			educationRegisterCadet.grid01.invalidateRows(args.rows);
			educationRegisterCadet.grid01.render();
		});
		
		educationRegisterCadet.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationRegisterCadet.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			educationRegisterCadet.pagination01.movePageTo(1);
		});

		educationRegisterCadet.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = educationRegisterCadet.pagination01.getCurrentPage();
			var activeRow = educationRegisterCadet.grid01.activeRow + (educationRegisterCadet.pagination01._options.itemsPerPage * (educationRegisterCadet.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") educationRegisterCadet.dataView01.items[activeRow].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		educationRegisterCadet.grid01.onRendered.subscribe(function (e, args) {
		});

		// KeyDown 이벤트 처리
		educationRegisterCadet.grid01.onKeyDown.subscribe(function (e, args) {
		});
		
		// 클릭 이벤트 처리
		educationRegisterCadet.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			educationRegisterCadet.grid01.getEditController().commitCurrentEdit();			
			var item = educationRegisterCadet.dataView01.getItem(args.row);
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var item = $('#educationRegisterCadet').find('#searchForm').serializeFormData()

		// 검색조건: 훈련명
		if (item.s_chasu == null || item.s_chasu == "") {
			warningModal.show("확인", "훈련명을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("#educationRegisterCadet").find("#s_chasu").focus();
			});
			return;
		}

		// 검색조건: 학군사관(111)인 경우 학군단 확인
		if (item.s_gwajeongGb == "111" && item.s_hakgundanCd == "") {
			warningModal.show("확인", "학군단을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#educationRegisterCadet').find('#s_hakgundanCd').focus();
			});
			return;
		}

		var ajaxOption = {
			url : contextRoot + "/education/education/training/registerCadet/selectCadetList.do",
			data : item,
			success : educationRegisterCadet.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		educationRegisterCadet.initGrid01();
		
		educationRegisterCadet.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationRegisterCadet.data01.length; i++){
			educationRegisterCadet.data01[i].stat = "R";
			educationRegisterCadet.data01[i].id = "id_" + i;
			educationRegisterCadet.data01[i].no = i + 1;
			educationRegisterCadet.data01[i].sort = (educationRegisterCadet.data01[i].sort) ? educationRegisterCadet.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationRegisterCadet.dataView01.beginUpdate();
		educationRegisterCadet.dataView01.setItems(educationRegisterCadet.data01);
		educationRegisterCadet.dataView01.endUpdate();
		
		educationRegisterCadet.grid01.setFocus();
		educationRegisterCadet.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		educationRegisterCadet.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!educationRegisterCadet.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "대상자별 학군단 정보를 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/training/registerCadet/saveCadet.do",
				data : {"dataList": JSON.stringify(data)},
				success : educationRegisterCadet.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			
			// 저장 성공이므로 재조회
			educationRegisterCadet.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = educationRegisterCadet.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			educationRegisterCadet.grid01.scrollRowIntoView((items.length - (educationRegisterCadet.pagination01._options.itemsPerPage * (educationRegisterCadet.pagination01._getLastPage() - 1))) - 1);
			educationRegisterCadet.grid01.setActiveCell((educationRegisterCadet.dataView01.items.length - (educationRegisterCadet.pagination01._options.itemsPerPage * (educationRegisterCadet.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / educationRegisterCadet.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % educationRegisterCadet.pagination01._options.itemsPerPage;

			if (items[i].stat == "C" || items[i].stat == "U") {
				educationRegisterCadet.pagination01.movePageTo(activePage);

				// 분리학군단
				if (items[i].hakgundanCdSub == null || items[i].hakgundanCdSub.trim() === "") {
					warningModal.show("확인", "분리학군단을 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationRegisterCadet.grid01.scrollRowIntoView(activeRow);
						educationRegisterCadet.grid01.setActiveCell(activeRow, 11);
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
		var items = educationRegisterCadet.grid01.data.rows;
		
		var selctedIdx = educationRegisterCadet.grid01.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			data.push(items[selctedIdx[i]]);
		}

		if (data.length == 0) {
			warningModal.show("확인", "일괄적용할 데이터가 없습니다.");
			return;
		}		
		
		// 조회조건: 분리학군단 확인
		if ($("#educationRegisterCadet").find("#s_value").val() == "") {
			warningModal.show("확인", "분리학군단을 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#educationRegisterCadet').find('#s_value').focus();
			});
			return;
		}

		confirmModal.show("일괄적용확인", "선택한 " + data.length + "건을 일괄 적용하시겠습니까?\n(일괄변경 후 반드시 저장버튼을 클릭하여야합니다.)");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			// 검색조건: 선택한 훈련명
			var code = $("#educationRegisterCadet").find("#s_value").val();

			for (var i = 0; i < data.length; i++) {
				data[i].stat = "U";
				data[i].hakgundanCdSub = code;
				educationRegisterCadet.dataView01.updateItem(data[i].id, data[i]);
			}
		});
	},

	//---------------------------------------------------
	// 검색조건 : 후보생 검색
	//---------------------------------------------------
	searchCadet : function(all) {
		// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
		if ($('#educationRegisterCadet').find('#s_sagwanNo').val().trim() != "" && all != "all") {
			$("#searchCadetModal").find("#s_sagwanNo").val($('#educationRegisterCadet').find('#s_sagwanNo').val().trim());
		}

		// 후보생 검색 모달 열기
		openModalPopup("searchCadetModal");
		
		$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
			if (!searchCadetModal.setReturnItem()) return;
			
			$('#educationRegisterCadet').find('#s_sagwanNo').val(searchCadetModal.returnItem.sagwanNo);
			$('#educationRegisterCadet').find('#s_kname').val(searchCadetModal.returnItem.kname);
			
			closeModalPopup("searchCadetModal");
		});
	},

};
</script>
