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

<!-- 일괄생성(전국) 모달 -->
<jsp:include page="./popup/batchFormTrainingBattalionPopup.jsp" />

<!-- 일괄생성(권역/학군단) 모달 -->
<jsp:include page="./popup/batchFormTrainingBattalionPopup2.jsp" />

<div class="page-content" id="cadetFormTrainingBattalion" style="padding: 10px 3px 3px 3px">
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
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_haknyeon" id="s_haknyeon" title="학년 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwonyeokGb" id="s_gwonyeokGb" title="권역구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 선택"></select>
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm text-center" placeholder="성명 입력..." name="s_kname" id="s_kname" title="성명 입력" />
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
			<div class="row">
				<div class="col-sm-3">
					<div class="row align-items-center mb-1" style="height: 30px;">
						<div class="col-sm-8 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">대대/중대 편성현황</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm d-flex" id="cadetFormTrainingBattalion-myContainer01">
							<div id="cadetFormTrainingBattalion-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-9">
					<div class="row align-items-center mb-1">
						<div class="col-sm-3 d-flex">
							<div class="align-items-center d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">사관후보생 편성현황</div>
							</div>
						</div>
						<div class="col-sm d-flex align-items-center justify-content-end gap-1">
							<div class="align-items-center text-end d-flex gap-2">
								<div>생성방법</div>
								<div>
									<select class="form-select form-select-sm" name="s_type" id="s_type" title="생성방법 선택">
										<option value="">선택</option>
										<option value="1">전국</option>
										<option value="2">권역별</option>
										<option value="3">학군단별</option>
									</select>
								</div>
							</div>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnBatchCreate"><i class="bx bx-layer-plus"></i>일괄생성</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnGrantGyobeon"><i class="bx bx-layer-plus"></i>교번부여</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>
							<span class="ms-3" id="rowCnt02">총 0 건</span>
						</div>
					</div>
					<div class="row form-control form-control-sm mb-1" id="searchSub" style="margin-left: 0px;">
						<div class="col-sm-12 d-flex justify-content-end gap-1">
							<div class="align-items-center text-end d-flex gap-2">
								<div>대대일괄변경</div>
								<div>
									<select class="form-select form-select-sm" name="s_psDaedae" id="s_psDaedae" title="대대 선택"></select>
								</div>
							</div>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnBatch"><i class="bx bx-layer-plus"></i>일괄적용</button>
						</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm d-flex" id="cadetFormTrainingBattalion-myContainer02">
							<div id="cadetFormTrainingBattalion-myGrid02" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>	
	
	<!-- 엑셀다운로드용 그리드 -->
	<div id="cadetFormTrainingBattalion-downloadExcelGrid" class="d-none"></div>
	<!-- 양식다운로드용 그리드 -->
	<div id="cadetFormTrainingBattalion-downloadFormGrid" class="d-none"></div>
	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".xls,.xlsx," onchange="cadetFormTrainingBattalion.uploadExcel();" />		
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
	cadetFormTrainingBattalion.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#cadetFormTrainingBattalion').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 최고관리자 아닌 경우 searchSub 영역 숨기기
	//---------------------------------------------------
	if ("${LoginUserVO.adminYn}" != "Y") $('#cadetFormTrainingBattalion').find('#searchSub').addClass("d-none");
    
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#cadetFormTrainingBattalion').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,callbackFunc : function() {
	    	// 훈련기간인 경우
	    	if ("${trainingSchedule.curYn}" == "Y") $('#cadetFormTrainingBattalion').find('#s_gwajeongGb').val("${trainingSchedule.curGwajeong}");
	    	
	    	// 훈련명 설정
	        $('#cadetFormTrainingBattalion').find('#s_chasu').setCommonCodeList({
	            url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	            ,valueField  : 'chasu'
	            ,labelField  : 'hunryeonNm'
	            ,s_year		 : $('#cadetFormTrainingBattalion').find("#s_year").val()
	            ,s_gwajeongGb: $('#cadetFormTrainingBattalion').find("#s_gwajeongGb").val()
	    	    ,callbackFunc : function() {
	    	    	// 훈련기간인 경우
	    	    	if ("${trainingSchedule.curYn}" == "Y") $('#cadetFormTrainingBattalion').find('#s_chasu').val("${trainingSchedule.curChasu}");
	    	    	$('#cadetFormTrainingBattalion').find('#s_chasu').trigger("change");
	    	    }
	    	});
	    }
	});
	// 학년
    $('#cadetFormTrainingBattalion').find('#s_haknyeon').setCommonCodeList({
	     daeCd       : 'DC040'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "학년 선택"
	    ,callbackFunc : function() {
	    }
	});
	// 권역구분
    $('#cadetFormTrainingBattalion').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
	    ,optionLabel : "권역 선택"
	    ,callbackFunc : function() {
	    }
	});
	// 학군단
    $('#cadetFormTrainingBattalion').find('#s_hakgundanCd').setCommonCodeList({
        url  	     : contextRoot + "/common/selectRntcList.do"
        ,valueField  : 'hakgundanCd'
        ,labelField  : 'hakgundanNm'
        ,s_gwonyeokGb: $('#cadetFormTrainingBattalion').find("#s_gwonyeokGb").val()
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "학군단 선택"
	    ,callbackFunc : function() {
	    }
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	cadetFormTrainingBattalion.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#cadetFormTrainingBattalion').find('#s_year').on("change", function(e) {
		// 전체 그리드 초기화
		cadetFormTrainingBattalion.initGridAll();

		// 검색조건: 훈련명 설정
		var item = $('#cadetFormTrainingBattalion').find('#searchForm').serializeFormData()
		var params = {
           	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
           	,valueField  : 'chasu'
           	,labelField  : 'hunryeonNm'
           	,s_year		 : item.s_year
           	,s_gwajeongGb: item.s_gwajeongGb
   		    ,callbackFunc : function() {
    	    	$('#cadetFormTrainingBattalion').find('#s_chasu').trigger("change");
   		    }
		};
		$('#cadetFormTrainingBattalion').find('#s_chasu').setCommonCodeList(params);
	});
	// 검색조건: 과정구분 변경
	$('#cadetFormTrainingBattalion').find('#s_gwajeongGb').on("change", function(e) {
		// 전체 그리드 초기화
		cadetFormTrainingBattalion.initGridAll();

		// 검색조건: 훈련명 설정
		var item = $('#cadetFormTrainingBattalion').find('#searchForm').serializeFormData()
		var params = {
           	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
           	,valueField  : 'chasu'
           	,labelField  : 'hunryeonNm'
           	,s_year		 : item.s_year
           	,s_gwajeongGb: item.s_gwajeongGb
   		    ,callbackFunc : function() {
    	    	$('#cadetFormTrainingBattalion').find('#s_chasu').trigger("change");
   		    }
		};
		$('#cadetFormTrainingBattalion').find('#s_chasu').setCommonCodeList(params);
	});
	// 검색조건: 훈련명 변경
	$('#cadetFormTrainingBattalion').find('#s_chasu').on("change", function(e) {
		// 전체 그리드 초기화
		cadetFormTrainingBattalion.initGridAll();
		
		// 대대 설정
	    $('#cadetFormTrainingBattalion').find('#s_psDaedae').setCommonCodeList({
       		 url  	     : contextRoot + "/common/selectDaedaeList.do"
           	,valueField  : 'daedaeCd'
            ,s_year		 : $('#cadetFormTrainingBattalion').find("#s_year").val()
            ,s_gwajeongGb: $('#cadetFormTrainingBattalion').find("#s_gwajeongGb").val()
            ,s_chasu	 : $('#cadetFormTrainingBattalion').find("#s_chasu").val()
	 	    ,optionLabel : "대대 선택"
		});
	});
	// 검색조건: 권역구분 변경
	$('#cadetFormTrainingBattalion').find('#s_gwonyeokGb').on("change", function(e) {
		// 학군단 select 설정
	    $('#cadetFormTrainingBattalion').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/common/selectRntcList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,sayongYn	 : "Y"
	        ,s_gwonyeokGb: $('#cadetFormTrainingBattalion').find("#s_gwonyeokGb").val()
		    ,optionLabel : "학군단 선택"
		});
	});
	// 검색조건: 학군단 변경
	$('#cadetFormTrainingBattalion').find('#s_hakgundanCd').on("change", function(e) {
		// 전체 그리드 초기화
		cadetFormTrainingBattalion.initGridAll();
	});

	// 조회
	$('#cadetFormTrainingBattalion').find("#btnSelect01").on("click", function() {
		// 전체 그리드 초기화
		cadetFormTrainingBattalion.initGridAll();

		cadetFormTrainingBattalion.selectList01();
	});
	// 일괄생성
	$("#cadetFormTrainingBattalion").find("#btnBatchCreate").on("click", function() {
		cadetFormTrainingBattalion.batchCreate();
	});
	// 교번부여
	$("#cadetFormTrainingBattalion").find("#btnGrantGyobeon").on("click", function() {
		cadetFormTrainingBattalion.grantGyobeon();
	});
	// 저장
	$("#cadetFormTrainingBattalion").find("#btnSave02").on("click", function() {
		cadetFormTrainingBattalion.dataSave02();
	});
	// 일괄적용(관리자용)
	$("#cadetFormTrainingBattalion").find("#btnBatch").on("click", function() {
		cadetFormTrainingBattalion.batch();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//cadetFormTrainingBattalion.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var cadetFormTrainingBattalion = {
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
		headerHeight: headerHeight*2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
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

	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = cadetFormTrainingBattalion.grid01.getHeader();
	    var headerColumnWidthDiff = cadetFormTrainingBattalion.grid01.getHeaderColumnWidthDiff();
	    const columns = cadetFormTrainingBattalion.grid01.getColumns();

		var preHeaderPanelElm = cadetFormTrainingBattalion.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${cadetFormTrainingBattalion.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#cadetFormTrainingBattalion").find("#cadetFormTrainingBattalion-myGrid01").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#cadetFormTrainingBattalion").find("#cadetFormTrainingBattalion-myGrid01").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ cadetFormTrainingBattalion.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ cadetFormTrainingBattalion.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ cadetFormTrainingBattalion.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	createHeaderRow02 : function() {
		var header = cadetFormTrainingBattalion.grid02.getHeader();
	    var headerColumnWidthDiff = cadetFormTrainingBattalion.grid02.getHeaderColumnWidthDiff();
	    const columns = cadetFormTrainingBattalion.grid02.getColumns();

		var preHeaderPanelElm = cadetFormTrainingBattalion.grid02.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${cadetFormTrainingBattalion.grid02.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#cadetFormTrainingBattalion").find("#cadetFormTrainingBattalion-myGrid02").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#cadetFormTrainingBattalion").find("#cadetFormTrainingBattalion-myGrid02").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ cadetFormTrainingBattalion.grid02.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ cadetFormTrainingBattalion.grid02.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ cadetFormTrainingBattalion.grid02.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},

	//---------------------------------------------------
	// Formatter 함수
	//---------------------------------------------------
	TaskNameFormatter01 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

	  	var spacer = "";

	  	if (columnDef.field == "daedaeNm") {
	  		spacer = `<span style='display:inline-block;height:1px;width:\${15 * (parseInt(dataContext["daedaeGb"].substr(1,1)) - 1)}px'></span>`;
	  	} 

	  	return spacer + value;
	},

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		cadetFormTrainingBattalion.initGrid01();
		cadetFormTrainingBattalion.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (cadetFormTrainingBattalion.dataView01) cadetFormTrainingBattalion.dataView01.destroy();
		if (cadetFormTrainingBattalion.grid01) cadetFormTrainingBattalion.grid01.destroy();
		
		cadetFormTrainingBattalion.columns01 = [
		  	{id: "no"		,name: "No."		,field: "no"		,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "daedaeNm"	,name: "대대/중대명"	,field: "daedaeNm"	,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false	,formatter: cadetFormTrainingBattalion.TaskNameFormatter01},
		  	{id: "aInwon"	,name: "계"			,field: "aInwon"	,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "편성인원"	,columnGroupText: "편성인원"	,headerColspan: true},
		  	{id: "mInwon"	,name: "남"			,field: "mInwon"	,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "편성인원"	,columnGroupText: "편성인원"	,headerColspan: true},
		  	{id: "wInwon"	,name: "여"			,field: "wInwon"	,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "편성인원"	,columnGroupText: "편성인원"	,headerColspan: true},
		];

		// instantiate SlickGrid and SlickDataView
		cadetFormTrainingBattalion.dataView01 = new Slick.Data.DataView({
			groupItemMetadataProvider: cadetFormTrainingBattalion.groupItemMetadataProvider01,
			inlineFilters: true,
		});
		cadetFormTrainingBattalion.grid01 = new Slick.Grid("#cadetFormTrainingBattalion-myGrid01", cadetFormTrainingBattalion.dataView01, cadetFormTrainingBattalion.columns01, cadetFormTrainingBattalion.options01);
		cadetFormTrainingBattalion.grid01.setSelectionModel(new Slick.RowSelectionModel());

		cadetFormTrainingBattalion.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#cadetFormTrainingBattalion-myContainer01', // DOM element selector, can be an ID or a class name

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
		cadetFormTrainingBattalion.grid01.registerPlugin(cadetFormTrainingBattalion.resizer01);
	  	
		// 총 건수 초기화
	    $('#cadetFormTrainingBattalion').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetFormTrainingBattalion.createHeaderRow01) cadetFormTrainingBattalion.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetFormTrainingBattalion.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetFormTrainingBattalion.grid01.updateRowCount();
			cadetFormTrainingBattalion.grid01.render();
			
			// 총 건수 표시
			$('#cadetFormTrainingBattalion').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		cadetFormTrainingBattalion.dataView01.onRowsChanged.subscribe(function (e, args) {
			cadetFormTrainingBattalion.grid01.invalidateRows(args.rows);
			cadetFormTrainingBattalion.grid01.render();
		});
		
		cadetFormTrainingBattalion.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetFormTrainingBattalion.dataView01.sort(comparer, args.sortAsc);
		});

		cadetFormTrainingBattalion.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") cadetFormTrainingBattalion.dataView01.items[args.row].stat = "U";
		});

		cadetFormTrainingBattalion.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = cadetFormTrainingBattalion.dataView01.getItem(args.rows[0]);

			setTimeout(function() {
				cadetFormTrainingBattalion.selectList02(item);
			}, 100);
		});

		// 헤더 grouping 관련 다시 그리기
		cadetFormTrainingBattalion.grid01.onRendered.subscribe(function (e, args) {
			cadetFormTrainingBattalion.createHeaderRow01();
		});

		// 더블클릭 이벤트 처리
		cadetFormTrainingBattalion.grid01.onDblClick.subscribe(function (e, args) {
			var item = cadetFormTrainingBattalion.dataView01.getItem(args.row);
		});

		// 클릭 이벤트 처리
		cadetFormTrainingBattalion.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			cadetFormTrainingBattalion.grid01.getEditController().commitCurrentEdit();
			var item = cadetFormTrainingBattalion.dataView01.getItem(args.row);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (cadetFormTrainingBattalion.dataView02) cadetFormTrainingBattalion.dataView02.destroy();
		if (cadetFormTrainingBattalion.grid02) cadetFormTrainingBattalion.grid02.destroy();

		// checkboxSelector 생성
		cadetFormTrainingBattalion.checkboxSelector02 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		cadetFormTrainingBattalion.columns02 = [
			cadetFormTrainingBattalion.checkboxSelector02.getColumnDefinition(),
		  	{id: "no"			,name: "No."	,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gyobeon"		,name: "교번"		,field: "gyobeon"		,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "sagwanNo"		,name: "후보생번호",field: "sagwanNo"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "kname"		,name: "성명"		,field: "kname"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hakgundanNm"	,name: "학군단"	,field: "hakgundanNm"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "haknyeon"		,name: "학년"		,field: "haknyeon"		,minWidth: 	40	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sexCd"		,name: "성별"		,field: "sexCd"			,minWidth: 	40	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "ipgyoSangtae"	,name: "입교상태"	,field: "ipgyoSangtae"	,minWidth: 	80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "daedaeNm"		,name: "교육대대"	,field: "daedaeNm"		,minWidth: 180	,cssClass: ""			,resizable: true	,sortable: false													,columnGroup: "*교육대대"	,columnGroupText: "*교육대대"	,headerColspan: true},
		  	{id: "btnSearch"	,name: "검색"		,field: "btnSearch"		,maxWidth: 	44	,cssClass: "text-center",resizable: false	,sortable: false	,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "*교육대대"	,columnGroupText: "*교육대대"	,headerColspan: true},
		  	{id: "psBundae"		,name: "*분대"	,field: "psBundae"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditorForRow	,formatter: SelectFormatterForRow	,dsColName: "datasource"},
		];

		// instantiate SlickGrid and SlickDataView
		cadetFormTrainingBattalion.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		cadetFormTrainingBattalion.grid02 = new Slick.Grid("#cadetFormTrainingBattalion-myGrid02", cadetFormTrainingBattalion.dataView02, cadetFormTrainingBattalion.columns02, cadetFormTrainingBattalion.options02);
		cadetFormTrainingBattalion.grid02.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		cadetFormTrainingBattalion.grid02.registerPlugin(cadetFormTrainingBattalion.checkboxSelector02);

		cadetFormTrainingBattalion.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#cadetFormTrainingBattalion-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		cadetFormTrainingBattalion.grid02.registerPlugin(cadetFormTrainingBattalion.resizer02);
		
		// 총 건수 초기화
	    $('#cadetFormTrainingBattalion').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetFormTrainingBattalion.createHeaderRow02) cadetFormTrainingBattalion.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetFormTrainingBattalion.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetFormTrainingBattalion.grid02.updateRowCount();
			cadetFormTrainingBattalion.grid02.render();
			
			// 총 건수 표시
			$('#cadetFormTrainingBattalion').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		cadetFormTrainingBattalion.dataView02.onRowsChanged.subscribe(function (e, args) {
			cadetFormTrainingBattalion.grid02.invalidateRows(args.rows);
			cadetFormTrainingBattalion.grid02.render();
		});
		
		cadetFormTrainingBattalion.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetFormTrainingBattalion.dataView02.sort(comparer, args.sortAsc);
		});

		cadetFormTrainingBattalion.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") cadetFormTrainingBattalion.dataView02.items[args.row].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		cadetFormTrainingBattalion.grid02.onRendered.subscribe(function (e, args) {
			cadetFormTrainingBattalion.createHeaderRow02();
		});

		// KeyDown 이벤트 처리
		cadetFormTrainingBattalion.grid02.onKeyDown.subscribe(function (e, args) {
		});
		
		// 클릭 이벤트 처리
		cadetFormTrainingBattalion.grid02.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			cadetFormTrainingBattalion.grid02.getEditController().commitCurrentEdit();			
			var item = cadetFormTrainingBattalion.dataView02.getItem(args.row);

			// 교육대대 검색 버튼
			if (args.cell == 10) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		cadetFormTrainingBattalion.searchBattalion02(item, "all");
			  	}
			}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var item = $('#cadetFormTrainingBattalion').find('#searchForm').serializeFormData()
		
		// 검색조건: 훈련명
		if (item.s_chasu == null || item.s_chasu == "") {
			warningModal.show("확인", "훈련명을 선택해 주십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("#cadetFormTrainingBattalion").find("#s_chasu").focus();
			});
			return;
		}
		
		var ajaxOption = {
			url : contextRoot + "/cadet/education/training/formTrainingBattalion/selectSituationList.do",
			data : item,
			success : cadetFormTrainingBattalion.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		cadetFormTrainingBattalion.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetFormTrainingBattalion.data01.length; i++){
			cadetFormTrainingBattalion.data01[i].stat 	= "R";
			cadetFormTrainingBattalion.data01[i].id 	= "id_" + i;
			cadetFormTrainingBattalion.data01[i].no 	= i + 1;
			cadetFormTrainingBattalion.data01[i].sort 	= (cadetFormTrainingBattalion.data01[i].sort) ? cadetFormTrainingBattalion.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		cadetFormTrainingBattalion.dataView01.beginUpdate();
		cadetFormTrainingBattalion.dataView01.setItems(cadetFormTrainingBattalion.data01);
		cadetFormTrainingBattalion.dataView01.endUpdate();
		
		cadetFormTrainingBattalion.grid01.setFocus();
		cadetFormTrainingBattalion.grid01.invalidate();
		
		// 첫번째 Row 선택
		cadetFormTrainingBattalion.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		// 그리드01 데이터와 조회조건 데이터 합하여 paramItem 설정
		var paramItem = Object.assign(item, $('#cadetFormTrainingBattalion').find('#searchForm').serializeFormData());
		
		var ajaxOption = {
				url : contextRoot + "/cadet/education/training/formTrainingBattalion/selectCadetList.do",
				data : paramItem,
				success : cadetFormTrainingBattalion.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		cadetFormTrainingBattalion.initGrid02();

		cadetFormTrainingBattalion.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetFormTrainingBattalion.data02.length; i++){
			cadetFormTrainingBattalion.data02[i].stat = "R";
			cadetFormTrainingBattalion.data02[i].id   = "id_" + i;
			cadetFormTrainingBattalion.data02[i].no   = i + 1;
			cadetFormTrainingBattalion.data02[i].sort = (cadetFormTrainingBattalion.data02[i].sort) ? cadetFormTrainingBattalion.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			cadetFormTrainingBattalion.data02[i].btnSearch= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		cadetFormTrainingBattalion.dataView02.beginUpdate();
		cadetFormTrainingBattalion.dataView02.setItems(cadetFormTrainingBattalion.data02);
		cadetFormTrainingBattalion.dataView02.endUpdate();
		
		cadetFormTrainingBattalion.grid02.setFocus();
		cadetFormTrainingBattalion.grid02.invalidate();
	},

	//---------------------------------------------------
	// 저장
	//---------------------------------------------------
	dataSave02 : function() {
		// 그리드02 변경사항 반영
		cadetFormTrainingBattalion.grid02.getEditController().commitCurrentEdit();

		var data = [];
		if (!cadetFormTrainingBattalion.checkValid02(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		
		confirmModal.show("저장확인", "사관후보생 편성을 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/cadet/education/training/formTrainingBattalion/saveCadet.do",
				data : {"dataList": JSON.stringify(data)},
				success : cadetFormTrainingBattalion.dataSave02Callback
			};
			ajaxRequest(ajaxOption);
		});
	},
	dataSave02Callback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 리스트 재조회
			cadetFormTrainingBattalion.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid02 : function(data) {
		var items = cadetFormTrainingBattalion.grid02.data.items;
		for (var i = 0; i < items.length; i++) {
			cadetFormTrainingBattalion.grid02.scrollRowIntoView(items.length - 1);
			cadetFormTrainingBattalion.grid02.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 대대/중대명
				if (items[i].daedaeNm == null || items[i].daedaeNm.trim() === "") {
					warningModal.show("확인", "교육대대를 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetFormTrainingBattalion.grid02.scrollRowIntoView(i);
						cadetFormTrainingBattalion.grid02.setActiveCell(i, 10);
					});
					return false;
				}
				// 분대
				if (items[i].psBundae == null || items[i].psBundae.trim() === "") {
					warningModal.show("확인", "분대를 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetFormTrainingBattalion.grid02.scrollRowIntoView(i);
						cadetFormTrainingBattalion.grid02.setActiveCell(i, 11);
					});
					return false;
				}

				data.push(items[i]);
			}
		}
		
		return true;
	},

	//---------------------------------------------------
	// 교번부여
	//---------------------------------------------------
	grantGyobeon : async function() {
		var item = $('#cadetFormTrainingBattalion').find('#searchForm').serializeFormData()	// 검색조건 데이터
		
		// 후보생 교번 부여여부 가져오기
		var result = await $.ajax({
			url : contextRoot + "/cadet/education/training/formTrainingBattalion/checkGrant.do",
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
		
		if (result.resultDetail.grantYn == "Y") {
			confirmModal.show("확인", "이미 후보생 교번이 부여되었습니다.\n재부여하시겠습니까?");
		} else {
			confirmModal.show("확인", "후보생 교번을 부여하시겠습니까?");
		}
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {					
				url : contextRoot + "/cadet/education/training/formTrainingBattalion/batchGyobeon.do",
				data : item,
				success : cadetFormTrainingBattalion.grantGyobeonCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	grantGyobeonCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 리스트 재조회
			cadetFormTrainingBattalion.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// 일괄적용(관리자용)
	//---------------------------------------------------
	batch : function() {
		var data = [];
		var items = cadetFormTrainingBattalion.grid02.data.rows;
		
		var selctedIdx = cadetFormTrainingBattalion.grid02.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			// 대대 추가
			items[selctedIdx[i]].s_psDaedae = $("#cadetFormTrainingBattalion").find("#s_psDaedae").val();
			data.push(items[selctedIdx[i]]);
		}

		if (data.length == 0) {
			warningModal.show("확인", "일괄적용할 데이터가 없습니다.");
			return;
		}		
		
		// 조회조건: 대대 확인
		if ($("#cadetFormTrainingBattalion").find("#s_psDaedae").val() == "") {
			warningModal.show("확인", "일괄변경하고자 하는 교육대대를 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#cadetFormTrainingBattalion').find('#s_psDaedae').focus();
			});
			return;
		}

		confirmModal.show("일괄적용확인", "선택한 " + data.length + "명 사관후보생의 교육대대를 일괄변경하시겠습니까?\n(선택된 사관후보생의 교육중대, 소대, 분대, 생활관, 교번 정보는 초기화됩니다.)");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {					
				url : contextRoot + "/cadet/education/training/formTrainingBattalion/batchDaedae.do",
				data : {"dataList": JSON.stringify(data)},
				success : cadetFormTrainingBattalion.batchCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	batchCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 리스트 재조회
			cadetFormTrainingBattalion.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// 일괄생성
	//---------------------------------------------------
	batchCreate : function() {
		// 파라미터 설정
		var item = $('#cadetFormTrainingBattalion').find('#searchForm').serializeFormData()				// 검색조건 데이터
		item.s_type = $("#cadetFormTrainingBattalion").find("#s_type").val();							// 생성방법 추가
		item.gwajeongGbNm = $("#cadetFormTrainingBattalion").find("#s_gwajeongGb :selected").text();	// 과정구분명 추가
		item.hunryeonNm = $("#cadetFormTrainingBattalion").find("#s_chasu :selected").text();			// 훈련명 추가
		item.s_inwon = "9";																					// 분대별 기본인원 추가
		
		// 생성방법 확인
		if (item.s_type == "") {
			warningModal.show("확인", "일괄 생성방법을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('cadetFormTrainingBattalion').find('#s_type').focus();
			});
			return;
		}
		
		if (item.s_type == "1") {
			batchFormTrainingBattalionModal.paramItem = item;
			
			// 일괄생성 모달 열기(전국)
			openModalPopup("batchFormTrainingBattalionModal");
		} else {
			batchFormTrainingBattalionModal2.paramItem = item;
			
			// 일괄생성 모달 열기(권역/학군단)
			openModalPopup("batchFormTrainingBattalionModal2");
		}
	},

	//---------------------------------------------------
	// 그리드01 : 교육대대 검색
	//---------------------------------------------------
	searchBattalion02 : function(item, all) {
		// 파라미터 설정
		searchBattalionModal.paramItem.s_nyeondo = item.nyeondo;
		searchBattalionModal.paramItem.s_gwajeongGb = item.gwajeongGb;
		searchBattalionModal.paramItem.s_chasu = item.chasu;
		searchBattalionModal.paramItem.s_daedaeCd = item.psDaedae;
		
		// 교육대대 검색 모달 열기
		openModalPopup("searchBattalionModal");
		
		$("#searchBattalionModal").find(".confirm").off("click").on("click", function() {
			if (!searchBattalionModal.setReturnItem()) return;
			
			item.psSodae = searchBattalionModal.returnItem.daedaeCd;
			item.daedaeNm = searchBattalionModal.returnItem.daedaeNmF;
			item.datasource = searchBattalionModal.returnItem.datasource;
			if (item.stat == "R") item.stat = "U";
			cadetFormTrainingBattalion.dataView02.updateItem(item.id, item);
			
			var activeRow = cadetFormTrainingBattalion.grid02.activeRow;
			cadetFormTrainingBattalion.grid02.scrollRowIntoView(activeRow);
			cadetFormTrainingBattalion.grid02.setActiveCell(activeRow,11);	// 분대
			
			closeModalPopup("searchBattalionModal");
		});
	},
};
</script>
