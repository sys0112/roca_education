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
<jsp:include page="./popup/searchMunhangPopup.jsp" />

<div class="page-content" id="reserveQuestionMng" style="padding: 0.25rem 3px 3px 3px">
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
				<div class="col-sm-auto d-flex flex-wrap gap-2">
				    <select class="form-control form-control-sm" style="width:150px !important;" name="s_gwajeongGb" id="s_gwajeongGb" title="세부과정 입력"></select>
				    <select class="form-control form-control-sm" style="width:150px !important;" name="s_pyeonggaGb" id="s_pyeonggaGb" title="세부과정 입력"></select>
				    <select class="form-control form-control-sm" style="width:150px !important;" name="s_gwamokGb" id="s_gwamokGb" title="세부과정 입력"></select>
				    <select class="form-control form-control-sm" style="width:150px !important;" name="s_munhangType" id="s_munhangType" title="세부과정 입력"></select>
				    <input type="text" class="form-control form-control-sm" style="width:200px !important;" placeholder="문항명 입력..." name="s_name" id="s_name" title="문항명 입력" />
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>									
					<!-- <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button> -->									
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
							<div class="ms-1">부서 리스트</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="reserveQuestionMng-myContainer01">
							<div id="reserveQuestionMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-9">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">문항 리스트</div>
						</div>
						<div class="col-sm-5 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd02"><i class="bx bx-book-add"></i>신규</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-eraser"></i>삭제</button>									
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="row">
							<div class="col-sm-12" id="reserveQuestionMng-myContainer02">
								<div id="reserveQuestionMng-myGrid02" class="slick-container alpine-theme"></div>
							</div>
						</div>
					</div>
					<div class="row align-items-center mb-2" id="detailArea">
						<div class="row mb-2">
							<div class="col-sm-6 d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">답안리스트</div>
							</div>
						</div>
						<div class="row">
							<div class="col-sm-12" id="reserveQuestionMng-myContainer03">
								<div id="reserveQuestionMng-myGrid03" class="slick-container alpine-theme"></div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>		
</div>

<style>
	#reserveQuestionMng-myGrid01 div div div  .slick-cell.l0.r0,
	#reserveQuestionMng-myGrid02 div div div  .slick-cell.l0.r0 {
		display: flex;
	}
</style>

<!-- 메인 JSP: 서버 값 주입 -->
<script id="chkYuhyeongData" type="application/json">
<c:out value="${chkYuhyeong}" escapeXml="false"/>
</script>
<script id="chkDapanData" type="application/json">
<c:out value="${chkDapan}" escapeXml="false"/>
</script>
<script id="chkNanidoData" type="application/json">
<c:out value="${chkNanido}" escapeXml="false"/>
</script>

<script>
// 메인에서 전역으로 파싱해 둠 (모달에서 그대로 사용)
(function initReserveGlobals(){
  function pick(id){ 
    const el = document.getElementById(id);
    try { return JSON.parse((el?.textContent || '[]').trim()); } catch(e){ return []; }
  }
  window.reserveGlobals = {
    chkYuhyeong: pick('chkYuhyeongData'),
    chkDapan   : pick('chkDapanData'),
    chkNanido  : pick('chkNanidoData'),
  };
})();
</script>

<script>
/* jshint esversion : 6 */
//==================================================
// DOMContentLoaded
//==================================================
$(document).ready(function() {
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	reserveQuestionMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	// 부서구분
/*     $('#reserveQuestionMng').find('#detailForm').find('#buseoGb').setCommonCodeList({
         codeLvl     : '4'
        ,daeCd       : 'CS300'
        ,sayongYn    : 'Y'
      	,optionLabel : '부서구분 선택'
	});
	// 교정구분
    $('#reserveQuestionMng').find('#detailForm').find('#gyojeongGb').setCommonCodeList({
         codeLvl     : '4'
        ,daeCd       : 'CS290'
        ,sayongYn    : 'Y'
      	,optionLabel : '교정구분 선택'
	}); */
	
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분 
	$('#reserveQuestionMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'MA030'
	    ,sayongYn 	 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#reserveQuestionMng').find('#s_pyeonggaGb').setCommonCodeList({
		    	 daeCd  	 : 'MA050'
		    	,sayongYn 	 : "Y"
			});
   		}
	});
	// 훈련구분
/*     $('#reserveQuestionMng').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#reserveQuestionMng').find('#s_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#reserveQuestionMng').find("#s_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
			});
   		}
	}); */
 	// 편성반 셀렉트 박스 설정
 	var adminYn	 = "${LoginUserVO.assessmentAdminYn}"
	var userId	 = "${LoginUserVO.userId}"
		
 	console.log(adminYn, userId, "idYNn");
	
    $('#reserveQuestionMng').find('#s_gwamokGb').setCommonCodeList({
        url 		 : contextRoot + "/reserve/supervisor/prepareassessment/questionMng/selectGwamokList.do"
        ,adminYn	 : adminYn
		,userId		 : userId
		,valueField  : 'gwamokCd'
		,labelField  : 'gwamokNm'
   	   	,optionLabel  : "전체"
   	});
 
 	// 건물코드 셀렉트 박스 설정
    $('#reserveQuestionMng').find('#s_munhangType').setCommonCodeList({
        daeCd  	 	 : 'MA120'
   	   ,optionLabel  : "전체"
   	});
 	
 	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	reserveQuestionMng.initGridAll();
	
	reserveQuestionMng.chkDapan = ${chkDapan};
	reserveQuestionMng.chkYuhyeong = ${chkYuhyeong};
	reserveQuestionMng.chkNanido = ${chkNanido};
	console.log("답안 👉 ", reserveQuestionMng.chkDapan);
	console.log("유형 👉 ", reserveQuestionMng.chkYuhyeong);
	console.log("난이도 👉 ", reserveQuestionMng.chkNanido);
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 사용자 검색 버튼
/* 	$('#reserveQuestionMng').find("#s_btnSearchUser").on("click", function(e) {
		// 사용자검색 실행
		reserveQuestionMng.searchUser();
	});
	$('#reserveQuestionMng').find("#s_btnSearchGwamok").on("click", function(e) {
		// 사용자검색 실행
		console.log("dasu");
		reserveQuestionMng.searchSubject();
	}); */
	$('#reserveQuestionMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#reserveQuestionMng').find('#s_pyeonggaGb').setCommonCodeList({
	    	 daeCd  	 : 'MA050'
	    	,sayongYn 	 : "Y"
		});
	});
	// 검색조건: 과정구분 변경
	$('#reserveQuestionMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#reserveQuestionMng').find('#s_hunryeonChasu').setCommonCodeList({
	    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#reserveQuestionMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#reserveQuestionMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 연도 변경
	$('#reserveQuestionMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#reserveQuestionMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/reserve/supervisor/assessment/sumMng/selectHunryeonList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#reserveQuestionMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#reserveQuestionMng').find("#s_gwajeongGb").val()
	        ,callbackFunc : function() {
		    	// 훈련명 조회
	        	$('#reserveQuestionMng').find('#s_psBan').setCommonCodeList({
	    	        url  : contextRoot + "/reserve/supervisor/assessment/sumMng/selectPsBanList.do"
	    	        ,valueField : 'banCd'
    	            ,labelField : 'banNm'
	        	   ,s_year      : $('#reserveQuestionMng').find("#s_year").val()
	    	       ,s_gwajeongGb: $('#reserveQuestionMng').find("#s_gwajeongGb").val()
	    	       ,s_chasu: $('#reserveQuestionMng').find("#s_hunryeonChasu").val()
	    	   	   ,optionLabel : "전체"
	    	   });
	    	}
		});
	    
	});
	
	// 검색조건: 과정구분 변경
	$('#reserveQuestionMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#reserveQuestionMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/reserve/supervisor/assessment/sumMng/selectHunryeonList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#reserveQuestionMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#reserveQuestionMng').find("#s_gwajeongGb").val()
	        ,callbackFunc : function() {
		    	// 훈련명 조회
	        	$('#reserveQuestionMng').find('#s_psBan').setCommonCodeList({
	    	        url  : contextRoot + "/reserve/supervisor/assessment/sumMng/selectPsBanList.do"
	    	        ,valueField : 'banCd'
    	            ,labelField : 'banNm'
	        	   ,s_year      : $('#reserveQuestionMng').find("#s_year").val()
	    	       ,s_gwajeongGb: $('#reserveQuestionMng').find("#s_gwajeongGb").val()
	    	       ,s_chasu: $('#reserveQuestionMng').find("#s_hunryeonChasu").val()
	    	   	   ,optionLabel : "전체"
	    	   });
	    	}
		});

	});
	
	//---------------------------------------------------
	// Form flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#reserveQuestionMng').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	reserveQuestionMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$('#reserveQuestionMng').find("#btnSelect01").on("click", function() {
		reserveQuestionMng.selectList01();
	});
	// 엑셀
	$('#reserveQuestionMng').find("#btnExcel01").on("click", function() {
		reserveQuestionMng.excel01();
	});
	// 신규
	$('#reserveQuestionMng').find("#btnAdd02").on("click", function() {
		reserveQuestionMng.searchOrganization();
	});
	// 저장
	$('#reserveQuestionMng').find("#btnSave02").on("click", function() {
		reserveQuestionMng.dataSave02();
	});
	// 삭제
	$('#reserveQuestionMng').find("#btnDelete02").on("click", function() {
		reserveQuestionMng.rowDelete02();
	});
	// 부서검색
/* 	$('#reserveQuestionMng').find("#btnSearchOrganization").on("click", function() {
		reserveQuestionMng.searchOrganization();
	});
 */
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//reserveQuestionMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var reserveQuestionMng = {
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
	options03 : {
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
	// Formatter 함수
	//---------------------------------------------------
	TaskNameFormatter01 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

	  	value = value.replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;");
	  	var spacer = "<span style='display:inline-block;height:1px;width:" + (15 * (dataContext["codeLvl"])) + "px'></span>";
	  	var idx = reserveQuestionMng.dataView01.getIdxById(dataContext.id);
	  	if (reserveQuestionMng.data01[idx + 1] && reserveQuestionMng.data01[idx + 1].codeLvl > reserveQuestionMng.data01[idx].codeLvl) {
	    	if (dataContext._collapsed) {
	      		return spacer + " <span class='toggleMenu sgi sgi-plus-box-outline'></span>&nbsp;" + value;
	    	} else {
	      		return spacer + " <span class='toggleMenu sgi sgi-minus-box-outline'></span>&nbsp;" + value;
	    	}
	  	} else {
	    	return spacer + " <span class='toggleMenu'></span>&nbsp;" + value;
	  	}
	},
	TaskNameFormatter02 : function (row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

		value = value.replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;");
	  	var spacer = "<span style='display:inline-block;height:1px;width:" + (15 * (dataContext["codeLvl"])) + "px'></span>";
	  	var idx = reserveQuestionMng.dataView02.getIdxById(dataContext.id);
	  	if (reserveQuestionMng.data02[idx + 1] && reserveQuestionMng.data02[idx + 1].codeLvl > reserveQuestionMng.data02[idx].codeLvl) {
	    	if (dataContext._collapsed) {
	      		return spacer + " <span class='toggleMenu sgi sgi-plus-box-outline'></span>&nbsp;" + value;
	    	} else {
	      		return spacer + " <span class='toggleMenu sgi sgi-minus-box-outline'></span>&nbsp;" + value;
	    	}
	  	} else {
	    	return spacer + " <span class='toggleMenu'></span>&nbsp;" + value;
	  	}
	},
	
	//---------------------------------------------------
	// Filter 함수
	//---------------------------------------------------
	myFilter01 : function(item) {
	  	if (typeof item.sangwiBuseo != -1 && item.sangwiBuseo != "") {
	    	var parent = reserveQuestionMng.data01[parentIdx(reserveQuestionMng.data01, "buseoCd", item.sangwiBuseo)];

	    	while (parent) {
	      		if (parent._collapsed) {
	       			return false;
	      		}

	      		parent = reserveQuestionMng.data01[parentIdx(reserveQuestionMng.data01, "buseoCd", parent.sangwiBuseo)];
	    	}
	  	}

	  	return true;
	},
	myFilter02 : function(item) {
	  	if (typeof item.sangwiBuseo != -1 && item.sangwiBuseo != "") {
	    	var parent = reserveQuestionMng.data02[parentIdx(reserveQuestionMng.data02, "buseoCd", item.sangwiBuseo)];

	    	while (parent) {
	      		if (parent._collapsed) {
	       			return false;
	      		}

	      		parent = reserveQuestionMng.data02[parentIdx(reserveQuestionMng.data02, "buseoCd", parent.sangwiBuseo)];
	    	}
	  	}

	  	return true;
	},
	
	//---------------------------------------------------
	// Form 요소 변경사항 그리드에 반영
	//---------------------------------------------------
	formDataToGrid : function() {
		// 해당 데이터의 stat="R" 이면 "U"로 변경
		if ($('#reserveQuestionMng').find('#detailForm').find('#stat').val() == "R") $('#reserveQuestionMng').find('#detailForm').find('#stat').val('U');

		reserveQuestionMng.dataView02.updateItem($('#reserveQuestionMng').find('#detailForm').find('#id').val() , $('#reserveQuestionMng').find('#detailForm').serializeFormData());
		reserveQuestionMng.grid02.render();
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		reserveQuestionMng.initGrid01();
		reserveQuestionMng.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (reserveQuestionMng.dataView01) reserveQuestionMng.dataView01.destroy();
		if (reserveQuestionMng.grid01) reserveQuestionMng.grid01.destroy();

		reserveQuestionMng.columns01 = [
			//{id: "no"		,name: "No"		,field: "no"		,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text		,formatter: reserveQuestionMng.TaskNameFormatter01},
			{id: "no"			,name: "No"		,field: "no"		,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false },
		  	{id: "gwamokGbNm"	,name: "평가과목"	,field: "gwamokGbNm",minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false },
		  	{id: "munhangCnt"	,name: "문제수"	,field: "munhangCnt",minWidth:  80	,cssClass: ""			,resizable: false	,sortable: false },
		  	//{id: "munhangCnt"	,name: "문제수"	,field: "munhangCnt",minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false },
		];

		// instantiate SlickGrid and SlickDataView
		reserveQuestionMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		reserveQuestionMng.grid01 = new Slick.Grid("#reserveQuestionMng-myGrid01", reserveQuestionMng.dataView01, reserveQuestionMng.columns01, reserveQuestionMng.options01);
		reserveQuestionMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		reserveQuestionMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#reserveQuestionMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		reserveQuestionMng.grid01.registerPlugin(reserveQuestionMng.resizer01);
	  	
		// 총 건수 초기화
	    $('#reserveQuestionMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (reserveQuestionMng.createHeaderRow01) reserveQuestionMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		reserveQuestionMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			reserveQuestionMng.grid01.updateRowCount();
			reserveQuestionMng.grid01.render();
			
			// 총 건수 표시
			$('#reserveQuestionMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		reserveQuestionMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			reserveQuestionMng.grid01.invalidateRows(args.rows);
			reserveQuestionMng.grid01.render();
		});
		
		reserveQuestionMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    reserveQuestionMng.dataView01.sort(comparer, args.sortAsc);
		});

		reserveQuestionMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") reserveQuestionMng.dataView01.items[args.row].stat = "U";
		});
		
		reserveQuestionMng.grid01.onClick.subscribe(function (e, args) {
	    	var item = reserveQuestionMng.dataView01.getItem(args.row);
		  	if (e.getNativeEvent().target.classList.contains("toggleMenu")) {
		    	if (item) {
		      		if (!item._collapsed) {
		        		item._collapsed = true;
		      		} else {
		        		item._collapsed = false;
		      		}

		      		reserveQuestionMng.dataView01.updateItem(item.id, item);
		    	}
		    	e.stopImmediatePropagation();
		  	} else {
		  	}
		});
		
		reserveQuestionMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = reserveQuestionMng.dataView01.getItem(args.rows[0]);
			
			// ✅ 추가 파라미터 주입
		    item.s_gwajeongGb = $('#reserveQuestionMng').find("#s_gwajeongGb").val();
		    item.s_pyeonggaGb = $('#reserveQuestionMng').find("#s_pyeonggaGb").val();
		    item.s_gwamokGb   = $('#reserveQuestionMng').find("#s_gwamokGb").val();
		    item.s_munhangType= $('#reserveQuestionMng').find("#s_munhangType").val();
		    item.s_name		  = $('#reserveQuestionMng').find("#s_name").val();
		    
	    	// 부서 하위리스트 조회
			setTimeout(function() {
		    	reserveQuestionMng.selectList02(item);
			}, 100);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (reserveQuestionMng.dataView02) reserveQuestionMng.dataView02.destroy();
		if (reserveQuestionMng.grid02) reserveQuestionMng.grid02.destroy();

		reserveQuestionMng.columns02 = [
		  	//{id: "buseoNm"		,name: "부서명"	,field: "buseoNm"		,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text		,formatter: reserveQuestionMng.TaskNameFormatter02	},
		  	{id: "no"			,name: "No" 	,field: "no"			,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false		},
		  	{id: "munhangNm"	,name: "문항명 "	,field: "munhangNm"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	    },
		  	{id: "munhangType"	,name: "문항명2"	,field: "munhangType"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false		},
		  	{id: "munhangNaeyong",name: "문항내용"	,field: "munhangNaeyong",minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false		},
		  	{id: "dapanGb"		,name: "답안구분"	,field: "dapanGb"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false		},
		  	{id: "dapanCnt"		,name: "보기"		,field: "dapanCnt"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false		},
		  	{id: "baejeom"		,name: "배점"		,field: "baejeom"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false		},
		  	{id: "sayongYn"		,name: "사용"		,field: "sayongYn"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,editor: Slick.Editors.Checkbox,formatter: Slick.Formatters.Checkbox},
		];

		// instantiate SlickGrid and SlickDataView
		reserveQuestionMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		reserveQuestionMng.grid02 = new Slick.Grid("#reserveQuestionMng-myGrid02", reserveQuestionMng.dataView02, reserveQuestionMng.columns02, reserveQuestionMng.options02);
		reserveQuestionMng.grid02.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#reserveQuestionMng').find('#detailArea').height();
		reserveQuestionMng.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#reserveQuestionMng-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		reserveQuestionMng.grid02.registerPlugin(reserveQuestionMng.resizer02);
		
		// 총 건수 초기화
	    $('#reserveQuestionMng').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (reserveQuestionMng.createHeaderRow02) reserveQuestionMng.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		reserveQuestionMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			reserveQuestionMng.grid02.updateRowCount();
			reserveQuestionMng.grid02.render();
			
			// 총 건수 표시
			$('#reserveQuestionMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		reserveQuestionMng.dataView02.onRowsChanged.subscribe(function (e, args) {
			reserveQuestionMng.grid02.invalidateRows(args.rows);
			reserveQuestionMng.grid02.render();
		});
		
		reserveQuestionMng.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    reserveQuestionMng.dataView02.sort(comparer, args.sortAsc);
		});

		reserveQuestionMng.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") reserveQuestionMng.dataView02.items[args.row].stat = "U";
		});
		
		reserveQuestionMng.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = reserveQuestionMng.dataView02.getItem(args.rows[0]);
			
			setTimeout(function() {
		    	reserveQuestionMng.selectList03(item);
			}, 100);
			
	    	// 부서 하위리스트 조회
			// 현재 Row의 상세정보 표출
			$('#reserveQuestionMng').find('#detailForm').setDataToForm(item);
		});
	},
	
	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (reserveQuestionMng.dataView03) reserveQuestionMng.dataView03.destroy();
		if (reserveQuestionMng.grid03) reserveQuestionMng.grid03.destroy();

		reserveQuestionMng.columns03 = [
		  	//{id: "buseoNm"		,name: "부서명"	,field: "buseoNm"		,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text		,formatter: reserveQuestionMng.TaskNameFormatter02	},
		  	{id: "no"			,name: "No" 	,field: "no"			,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false		},
		  	{id: "dapanNm"		,name: "답안내용 "	,field: "dapanNm"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	    },
		  	{id: "jeongdapYnNm"	,name: "정답"		,field: "jeongdapYnNm"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false		},
		  	{id: "bigo"			,name: "비고"		,field: "bigo"			,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false		},
		  	//{id: "sayongYn"		,name: "사용"		,field: "sayongYn"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,editor: Slick.Editors.Checkbox,formatter: Slick.Formatters.Checkbox},
		];

		// instantiate SlickGrid and SlickDataView
		reserveQuestionMng.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
		reserveQuestionMng.grid03 = new Slick.Grid("#reserveQuestionMng-myGrid03", reserveQuestionMng.dataView03, reserveQuestionMng.columns03, reserveQuestionMng.options03);
		reserveQuestionMng.grid03.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#reserveQuestionMng').find('#detailArea').height();
		reserveQuestionMng.resizer03 = new Slick.Plugins.Resizer({
		 	container: '#reserveQuestionMng-myContainer03', // DOM element selector, can be an ID or a class name
		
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
		reserveQuestionMng.grid03.registerPlugin(reserveQuestionMng.resizer03);
		
		// 총 건수 초기화
	    //$('#reserveQuestionMng').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    //if (reserveQuestionMng.createHeaderRow02) reserveQuestionMng.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		reserveQuestionMng.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			reserveQuestionMng.grid03.updateRowCount();
			reserveQuestionMng.grid03.render();
			
			// 총 건수 표시
			//$('#reserveQuestionMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		reserveQuestionMng.dataView03.onRowsChanged.subscribe(function (e, args) {
			reserveQuestionMng.grid03.invalidateRows(args.rows);
			reserveQuestionMng.grid03.render();
		});
		
		reserveQuestionMng.grid03.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    reserveQuestionMng.dataView03.sort(comparer, args.sortAsc);
		});

		reserveQuestionMng.grid03.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") reserveQuestionMng.dataView03.items[args.row].stat = "U";
		});
		
		reserveQuestionMng.grid03.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = reserveQuestionMng.dataView03.getItem(args.rows[0]);
			
	    	// 부서 하위리스트 조회

	    	// 부서 하위리스트 조회
			// 현재 Row의 상세정보 표출
			//$('#reserveQuestionMng').find('#detailForm').setDataToForm(item);
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
				url : contextRoot + "/reserve/supervisor/prepareassessment/questionMng/selectList1.do",
				data : {
					s_gwajeongGb	: $('#reserveQuestionMng').find("#s_gwajeongGb").val(),
					s_pyeonggaGb	: $('#reserveQuestionMng').find("#s_pyeonggaGb").val(),
					s_gwamokGb		: $('#reserveQuestionMng').find("#s_gwamokGb").val(),
					s_munhangType	: $('#reserveQuestionMng').find("#s_munhangType").val(),
				},
				success : reserveQuestionMng.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		reserveQuestionMng.initGrid01();
		
		reserveQuestionMng.data01 = resultList;
		
		console.log("zzzz", reserveQuestionMng.data01);
		
		// stat, id, No. 설정
		for (var i = 0; i < reserveQuestionMng.data01.length; i++){
			reserveQuestionMng.data01[i].stat 	= "R";
			reserveQuestionMng.data01[i].id 		= "id_" + i;
			reserveQuestionMng.data01[i].no 		= i + 1;
			reserveQuestionMng.data01[i].sort 	= (reserveQuestionMng.data01[i].sort) ? reserveQuestionMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		reserveQuestionMng.dataView01.beginUpdate();
		reserveQuestionMng.dataView01.setItems(reserveQuestionMng.data01);
		//reserveQuestionMng.dataView01.setFilter(reserveQuestionMng.myFilter01);
		reserveQuestionMng.dataView01.endUpdate();
		
		reserveQuestionMng.grid01.setFocus();
		reserveQuestionMng.grid01.invalidate();
		
		// 첫번째 Row 선택
		reserveQuestionMng.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/reserve/supervisor/prepareassessment/questionMng/selectList2.do",
				data : item,
				success : reserveQuestionMng.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		
		console.log("zzzㅂㅂㅂ", resultList);
		// 그리드 초기화
		reserveQuestionMng.initGrid02();
		
		reserveQuestionMng.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < reserveQuestionMng.data02.length; i++){
			reserveQuestionMng.data02[i].stat 	= "R";
			reserveQuestionMng.data02[i].id 		= "id_" + i;
			reserveQuestionMng.data02[i].no 		= i + 1;
			reserveQuestionMng.data02[i].sort 	= (reserveQuestionMng.data02[i].sort) ? reserveQuestionMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		reserveQuestionMng.dataView02.beginUpdate();
		reserveQuestionMng.dataView02.setItems(reserveQuestionMng.data02);
		// 필터 설정된 dataView는 addItem 등 오류 발생함 (조회 그리드에만 사용해야 함)
		//reserveQuestionMng.dataView02.setFilter(reserveQuestionMng.myFilter02);
		reserveQuestionMng.dataView02.endUpdate();
		
		reserveQuestionMng.grid02.setFocus();
		reserveQuestionMng.grid02.invalidate();
		
		// 첫번째 Row 선택
		reserveQuestionMng.grid02.setActiveCell(0, 0);
	},
	
	selectList03 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/reserve/supervisor/prepareassessment/questionMng/selectList3.do",
				data : item,
				success : reserveQuestionMng.selectListCallback03
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback03 : function(responseData, resultList) {
		// 그리드 초기화
		reserveQuestionMng.initGrid03();
		
		reserveQuestionMng.data03 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < reserveQuestionMng.data03.length; i++){
			reserveQuestionMng.data03[i].stat 	= "R";
			reserveQuestionMng.data03[i].id 		= "id_" + i;
			reserveQuestionMng.data03[i].no 		= i + 1;
			reserveQuestionMng.data03[i].sort 	= (reserveQuestionMng.data03[i].sort) ? reserveQuestionMng.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		reserveQuestionMng.dataView03.beginUpdate();
		reserveQuestionMng.dataView03.setItems(reserveQuestionMng.data03);
		// 필터 설정된 dataView는 addItem 등 오류 발생함 (조회 그리드에만 사용해야 함)
		//reserveQuestionMng.dataView02.setFilter(reserveQuestionMng.myFilter02);
		reserveQuestionMng.dataView03.endUpdate();
		
		reserveQuestionMng.grid03.setFocus();
		reserveQuestionMng.grid03.invalidate();
		
		// 첫번째 Row 선택
		reserveQuestionMng.grid03.setActiveCell(0, 0);
	},
	
	//---------------------------------------------------
	// 배정인원 선택
	//---------------------------------------------------
	searchOrganization : function() {
		var activeRow = reserveQuestionMng.grid01.activeRow;
		
		// 신규  Row이면 바로 삭제
		var item = reserveQuestionMng.grid01.data.items[activeRow];
		item.g_stat = '+';
		item.g_pyeonggaGb = '1';
		item.g_pyeonggaGbNm = '';
		item.g_munhangCd = '';
		
		console.log(item, "ㅋㅋ");
		// 부서검색 모달 열기
		openModalPopup("searchMunhangModal");
		
		searchMunhangModal.setParamItem(item);

	    setTimeout(() => {
	        $('#searchMunhangModal').modal('show'); // 강제 show
	    }, 100);
		console.log("itemitem", item);
		
		$("#searchMunhangModal").find(".confirm").off("click").on("click", function() {
			if (!searchMunhangModal.setReturnItem()) return;
			
			// 현재 페이지 변수
			//var activePage = reserveQuestionMng.pagination01._currentPage;
			
			item.buseoCd = searchMunhangModal.returnItem.buseoCd;
			item.buseoNm = searchMunhangModal.returnItem.buseoNm;
			if (item.stat == "R") item.stat = "U";
			reserveQuestionMng.dataView01.updateItem(item.id, item);
			
			// 현재 페이지로 이동
			//reserveQuestionMng.pagination01.movePageTo(activePage);
			
			closeModalPopup("searchMunhangModal");
		});
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd02 : function() {
		var item = {
				stat			: "C",
				id				: "id_" + (new Date()).getTime(),
				sayongYn		: "Y",
				seolchiDt		: "${SYSDATE}",										// 오늘날짜
				sangwiBuseo		: reserveQuestionMng.data02[0].buseoCd,		// 상위부서코드(첫번째 Row의 부서코드)
				sangwiBuseoNm	: reserveQuestionMng.data02[0].buseoNm,		// 상위부서명(첫번째 Row의 부서명)
				codeLvl			: reserveQuestionMng.data02[0].codeLvl + 1,	// 코드레벨(첫번째 Row의 코드레벨+1)
				};
		reserveQuestionMng.dataView02.beginUpdate();
		reserveQuestionMng.dataView02.addItem(item);
		reserveQuestionMng.dataView02.endUpdate();

		reserveQuestionMng.grid02.setFocus();
		reserveQuestionMng.grid02.invalidate();
		
		// 마지막 Row로 이동
		reserveQuestionMng.grid02.scrollRowIntoView(reserveQuestionMng.dataView02.items.length - 1);
		reserveQuestionMng.grid02.setActiveCell(reserveQuestionMng.dataView02.items.length - 1, 0);
		
		// detailForm에 값 표출
		$('#reserveQuestionMng').find('#detailForm').setDataToForm(reserveQuestionMng.dataView02.items[reserveQuestionMng.dataView02.items.length - 1]);
		$('#reserveQuestionMng').find('#detailForm').find('#buseoCd').focus();
	},

	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete02 : function() {
		if (reserveQuestionMng.grid02.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (reserveQuestionMng.grid02.activeRow === undefined || reserveQuestionMng.grid02.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			reserveQuestionMng.grid02.getEditController().commitCurrentEdit();
			
			var activeRow = reserveQuestionMng.grid02.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (reserveQuestionMng.grid02.data.items[activeRow].stat == "C") {
				reserveQuestionMng.dataView02.deleteItem(reserveQuestionMng.grid02.data.items[activeRow].id);
				reserveQuestionMng.grid02.invalidate();

				// 활성 Row 데이터 detailForm에 값 표출
				if (activeRow == reserveQuestionMng.dataView02.items.length) activeRow--;
				reserveQuestionMng.grid02.scrollRowIntoView(activeRow);
				reserveQuestionMng.grid02.setActiveCell(activeRow, 0);
				$('#reserveQuestionMng').find('#detailForm').setDataToForm(reserveQuestionMng.dataView02.items[activeRow]);
				return;
			}
			
			// 사용중 코드 확인
			if (reserveQuestionMng.grid02.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 업무코드는 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + reserveQuestionMng.grid02.data.items[activeRow].buseoNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/basicinfo/organizationMng/deleteOrganization.do",
					data : reserveQuestionMng.grid02.data.items[activeRow],
					success : reserveQuestionMng.deleteCallback02
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			reserveQuestionMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
		
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : function() {
		// 변경사항 반영
		reserveQuestionMng.grid02.getEditController().commitCurrentEdit();

		var data = [];
		if (!reserveQuestionMng.checkValid02(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/organizationMng/saveOrganization.do",
				data : {"dataList": JSON.stringify(data)},
				success : reserveQuestionMng.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			reserveQuestionMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid02 : function(data) {
		var items = reserveQuestionMng.grid02.data.items;
		for (var i = 0; i < items.length; i++) {
			reserveQuestionMng.grid02.scrollRowIntoView(items.length - 1);
			reserveQuestionMng.grid02.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 부서코드
				if (items[i].buseoCd == null || items[i].buseoCd.trim() === "") {
					warningModal.show("확인", "부서코드를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						reserveQuestionMng.grid02.scrollRowIntoView(i);
						reserveQuestionMng.grid02.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#reserveQuestionMng').find('#detailForm').setDataToForm(items[i]);
						$('#reserveQuestionMng').find('#detailForm').find('#buseoCd').focus();
					});
					return false;
				}
				// 한글부서명
				if (items[i].buseoNm == null || items[i].buseoNm.trim() === "") {
					warningModal.show("확인", "한글부서명을 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						reserveQuestionMng.grid02.scrollRowIntoView(i);
						reserveQuestionMng.grid02.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#reserveQuestionMng').find('#detailForm').setDataToForm(items[i]);
						$('#reserveQuestionMng').find('#detailForm').find('#buseoNm').focus();
					});
					return false;
				}
				// 코드레벨
				if (items[i].codeLvl == null || items[i].codeLvl === "") {
					warningModal.show("확인", "코드레벨을 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						reserveQuestionMng.grid02.scrollRowIntoView(i);
						reserveQuestionMng.grid02.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#reserveQuestionMng').find('#detailForm').setDataToForm(items[i]);
						$('#reserveQuestionMng').find('#detailForm').find('#codeLvl').focus();
					});
					return false;
				}
				// 신규이고, 코드레벨 '0' 선택인지 확인
				if (items[i].stat == "C" && items[i].codeLvl == "0") {
					warningModal.show("확인", "코드레벨 [0]은 선택할 수 없습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						reserveQuestionMng.grid02.scrollRowIntoView(i);
						reserveQuestionMng.grid02.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#reserveQuestionMng').find('#detailForm').setDataToForm(items[i]);
						$('#reserveQuestionMng').find('#detailForm').find('#codeLvl').focus();
					});
					return false;
				}
				// 코드레벨 '0'이고, 상위부서 입력했는지 확인
				if (items[i].codeLvl == "0" && (items[i].sangwiBuseo == null || items[i].sangwiBuseo === "")) {
					warningModal.show("확인", "상위부서를 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						reserveQuestionMng.grid02.scrollRowIntoView(i);
						reserveQuestionMng.grid02.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#reserveQuestionMng').find('#detailForm').setDataToForm(items[i]);
						$('#reserveQuestionMng').find('#detailForm').find('#sangwiBuseo').focus();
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
		if (reserveQuestionMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("부서리스트", reserveQuestionMng.grid01.getColumns(), reserveQuestionMng.dataView01.getItems(), reserveQuestionMng.menuInfo);
		}
	},
		
	//---------------------------------------------------
	// 부서검색
	//---------------------------------------------------
/* 	searchOrganization : function() {
		// 부서검색 모달 열기
		openModalPopup("searchOrganizationModal");
		
		$("#searchOrganizationModal").find(".confirm").off("click").on("click", function() {
			if (!searchOrganizationModal.setReturnItem()) return;
			
			$('#reserveQuestionMng').find("#sangwiBuseo").val(searchOrganizationModal.returnItem.buseoCd);
			$('#reserveQuestionMng').find("#sangwiBuseoNm").val(searchOrganizationModal.returnItem.buseoNm);
			$('#reserveQuestionMng').find("#sangwiBuseoNm").trigger("change");
			
			closeModalPopup("searchOrganizationModal");
		});
	}, */
};
</script>
