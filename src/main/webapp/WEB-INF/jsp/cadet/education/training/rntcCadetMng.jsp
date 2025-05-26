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

<div class="page-content" id="cadetRntcCadetMng" style="padding: 0.25rem 3px 3px 3px">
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
					<input type="text" class="form-control form-control-sm text-center" placeholder="성명 입력..." name="s_name" id="s_name" title="성명 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_ipgyoSangtae" id="s_ipgyoSangtae" title="입교상태 선택"></select>
				</div>
				<div class="col-sm-auto d-flex gap-4" id="searchSub">
					<div>
						<select class="form-select form-select-sm" name="s_gwonyeokGb" id="s_gwonyeokGb" title="권역구분 선택"></select>
					</div>
					<div>
						<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 선택"></select>
					</div>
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
				<div class="col-sm-4 d-flex">
					<div class="align-items-center d-flex">
						<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
						<div class="ms-1">과정별 대상자 관리</div>
					</div>
				</div>
				<div class="col-sm-7 d-flex justify-content-end gap-1">
					<div class="align-items-center text-end d-flex gap-2">
						<div class="w-25">
							학군단선택
						</div>
						<div class="input-group input-group-sm d-flex">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="s_btnSearchRntcSub" id="s_btnSearchRntcSub">검색</button>
							<input type="text" class="form-control form-control-sm text-center" name="s_valueNm01" id="s_valueNm01" disabled />
							<input type="text" class="form-control form-control-sm text-center" name="s_valueNm02" id="s_valueNm02" disabled />
							<input type="hidden" name="s_value01" id="s_value01" />
							<input type="hidden" name="s_value02" id="s_value02" />
						</div>
					</div>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnBatch"><i class="bx bx-layer-plus"></i>일괄적용</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="cadetRntcCadetMng-myContainer01">
					<div id="cadetRntcCadetMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="cadetRntcCadetMng-pagination01" class="tui-pagination"></div>
			</div>
		</div>
	</div>	
	
	<!-- 양식다운로드용 그리드 -->
	<div id="cadetRntcCadetMng-downloadFormGrid" class="d-none"></div>
	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".xls,.xlsx," onchange="cadetRntcCadetMng.uploadExcel();" />		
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
	cadetRntcCadetMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#cadetRntcCadetMng').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#cadetRntcCadetMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,callbackFunc : function() {
	    	// 훈련기간인 경우
	    	if ("${trainingSchedule.curYn}" == "Y") $('#cadetRntcCadetMng').find('#s_gwajeongGb').val("${trainingSchedule.curGwajeong}");
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#cadetRntcCadetMng').find('#s_gwajeongGb').val("111");
	    		$('#cadetRntcCadetMng').find('#s_gwajeongGb').attr("disabled", true);	// 비활성화
	    	}
	    	
	    	// 훈련명 설정
	        $('#cadetRntcCadetMng').find('#s_chasu').setCommonCodeList({
	            url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	            ,valueField  : 'chasu'
	            ,labelField  : 'hunryeonNm'
	            ,s_year		 : $('#cadetRntcCadetMng').find("#s_year").val()
	            ,s_gwajeongGb: $('#cadetRntcCadetMng').find("#s_gwajeongGb").val()
	    	    ,callbackFunc : function() {
	    	    	// 훈련기간인 경우
	    	    	if ("${trainingSchedule.curYn}" == "Y") $('#cadetRntcCadetMng').find('#s_chasu').val("${trainingSchedule.curChasu}");
	    	    }
	    	});
	    }
	});
	// 권역구분
    $('#cadetRntcCadetMng').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
	    ,optionLabel : "권역 선택"
	    ,callbackFunc : function() {
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#cadetRntcCadetMng').find('#s_gwonyeokGb').val("");
	    		$('#cadetRntcCadetMng').find('#s_gwonyeokGb').attr("disabled", true);	// 비활성화
	    	}
	    }
	});
	// 학군단
    $('#cadetRntcCadetMng').find('#s_hakgundanCd').setCommonCodeList({
        url  	     : contextRoot + "/common/selectRntcList.do"
        ,valueField  : 'hakgundanCd'
        ,labelField  : 'hakgundanNm'
        //,s_gwonyeokGb: $('#cadetRntcCadetMng').find("#s_gwonyeokGb").val()
        ,sayongYn	 : "Y"
	    ,optionLabel : "학군단 선택"
	    ,callbackFunc : function() {
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#cadetRntcCadetMng').find('#s_hakgundanCd').val("${LoginUserVO.buseoCd.substring(2)}");
	    		$('#cadetRntcCadetMng').find('#s_hakgundanCd').attr("disabled", true);	// 비활성화
	    	}

			// 분리학군단 설정
			var item = $('#cadetRntcCadetMng').find('#searchForm').serializeFormData();
			var params = {
	           	url  	      : contextRoot + "/common/selectRntcSubList.do"
	           	,valueField   : 'hakgundanCdSub'
	           	,labelField   : 'hakgundanNmSub'
	           	,s_hakgundanCd: item.s_hakgundanCd
		   	    ,optionLabel  : "분리학군단 선택"
	   		    ,callbackFunc : function() {
	   				// 분리학군단 데이터 그디르 SelectBox 변수에 할당
	   				cadetRntcCadetMng.hakgundanCdSubList = params.dataList;
	   				
	   				// 분리학군단 Json 객체의 코드, 명 키 명칭 code, name으로 변경
	   				cadetRntcCadetMng.hakgundanCdSubList.forEach(function(item) {
	   					delete Object.assign(item, {code: item.hakgundanCdSub})['hakgundanCdSub'];
	   					delete Object.assign(item, {name: item.hakgundanNmSub})['hakgundanNmSub'];
	   				});
	   		    }
			};
			$('#cadetRntcCadetMng').find('#s_value').setCommonCodeList(params);
	    }
	});
	// 입교상태
    $('#cadetRntcCadetMng').find('#s_ipgyoSangtae').setCommonCodeList({
	     daeCd       : 'EE050'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "입교상태 선택"
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	cadetRntcCadetMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 학군단 검색 버튼
	$('#cadetRntcCadetMng').find("#s_btnSearchRntcSub").on("click", function(e) {
		// 소속 검색 실행
		cadetRntcCadetMng.searchRntcSub();
	});

	// 검색조건: 연도 변경
	$('#cadetRntcCadetMng').find('#s_year').on("change", function(e) {
    	// 훈련명 설정
        $('#cadetRntcCadetMng').find('#s_chasu').setCommonCodeList({
            url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
            ,valueField  : 'chasu'
            ,labelField  : 'hunryeonNm'
            ,s_year		 : $('#cadetRntcCadetMng').find("#s_year").val()
            ,s_gwajeongGb: $('#cadetRntcCadetMng').find("#s_gwajeongGb").val()
    	    ,callbackFunc : function() {
    	    	// 훈련기간인 경우
    	    	if ("${trainingSchedule.curYn}" == "Y") $('#cadetRntcCadetMng').find('#s_chasu').val("${trainingSchedule.curChasu}");
    	    }
    	});
	});
	// 검색조건: 과정구분 변경
	$('#cadetRntcCadetMng').find('#s_gwajeongGb').on("change", function(e) {
    	// 훈련명 설정
        $('#cadetRntcCadetMng').find('#s_chasu').setCommonCodeList({
            url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
            ,valueField  : 'chasu'
            ,labelField  : 'hunryeonNm'
            ,s_year		 : $('#cadetRntcCadetMng').find("#s_year").val()
            ,s_gwajeongGb: $('#cadetRntcCadetMng').find("#s_gwajeongGb").val()
    	    ,callbackFunc : function() {
    	    	// 훈련기간인 경우
    	    	if ("${trainingSchedule.curYn}" == "Y") $('#cadetRntcCadetMng').find('#s_chasu').val("${trainingSchedule.curChasu}");
    	    }
    	});
		
		// 학군사관(111) 여부에 따라 disabled 처리
		if ($('#cadetRntcCadetMng').find('#s_gwajeongGb').val() == "111") {
			$('#cadetRntcCadetMng').find('#s_gwonyeokGb').attr("disabled", false);
			$('#cadetRntcCadetMng').find('#s_hakgundanCd').attr("disabled", false);
		} else {
			$('#cadetRntcCadetMng').find('#s_gwonyeokGb').val("");
			$('#cadetRntcCadetMng').find('#s_hakgundanCd').val("");
			$('#cadetRntcCadetMng').find('#s_gwonyeokGb').attr("disabled", true);
			$('#cadetRntcCadetMng').find('#s_hakgundanCd').attr("disabled", true);
		}
	});
	// 검색조건: 권역구분 변경
	$('#cadetRntcCadetMng').find('#s_gwonyeokGb').on("change", function(e) {
		// 학군단 select 설정
	    $('#cadetRntcCadetMng').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/common/selectRntcList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,sayongYn	 : "Y"
	        ,s_gwonyeokGb: $('#cadetRntcCadetMng').find("#s_gwonyeokGb").val()
		    ,optionLabel : "학군단 선택"
		});
	});
	// 검색조건: 학군단 변경
	$('#cadetRntcCadetMng').find('#s_hakgundanCd').on("change", function(e) {
		// 전체 그리드 초기화
		cadetRntcCadetMng.initGridAll();
	});

	// 조회
	$('#cadetRntcCadetMng').find("#btnSelect01").on("click", function() {
		cadetRntcCadetMng.selectList01();
	});
	// 일괄적용
	$('#cadetRntcCadetMng').find("#btnBatch").on("click", function() {
		cadetRntcCadetMng.batch();
	});
	// 저장
	$('#cadetRntcCadetMng').find("#btnSave01").on("click", function() {
		cadetRntcCadetMng.dataSave01();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//cadetRntcCadetMng.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var cadetRntcCadetMng = {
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

	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = cadetRntcCadetMng.grid01.getHeader();
	    var headerColumnWidthDiff = cadetRntcCadetMng.grid01.getHeaderColumnWidthDiff();
	    const columns = cadetRntcCadetMng.grid01.getColumns();

		var preHeaderPanelElm = cadetRntcCadetMng.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${cadetRntcCadetMng.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#cadetRntcCadetMng").find("#cadetRntcCadetMng-myGrid01").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#cadetRntcCadetMng").find("#cadetRntcCadetMng-myGrid01").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ cadetRntcCadetMng.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ cadetRntcCadetMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ cadetRntcCadetMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		cadetRntcCadetMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (cadetRntcCadetMng.dataView01) cadetRntcCadetMng.dataView01.destroy();
		if (cadetRntcCadetMng.grid01) cadetRntcCadetMng.grid01.destroy();

		// checkboxSelector 생성
		cadetRntcCadetMng.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		cadetRntcCadetMng.columns01 = [
			cadetRntcCadetMng.checkboxSelector01.getColumnDefinition(),
		  	{id: "no"				,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gisu"				,name: "기수"			,field: "gisu"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sagwanNo"			,name: "후보생번호"	,field: "sagwanNo"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "kname"			,name: "성명"			,field: "kname"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hakgwaNm"			,name: "학과(전공)"	,field: "hakgwaNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "haknyeon"			,name: "학년"			,field: "haknyeon"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "birthDt"			,name: "생년월일"		,field: "birthDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sexNm"			,name: "성별"			,field: "sexNm"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "ipgyoSangtaeNm"	,name: "입교상태"		,field: "ipgyoSangtaeNm",minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "btnSearch"		,name: "검색"			,field: "btnSearch"		,maxWidth: 	44	,cssClass: "text-center",resizable: false	,sortable: false	,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "학군단"	,columnGroupText: "학군단"	,headerColspan: true},
		  	{id: "hakgundanNm"		,name: "학군단"		,field: "hakgundanNm"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false													,columnGroup: "학군단"	,columnGroupText: "학군단"	,headerColspan: true},
		  	{id: "hakgundanNmSub"	,name: "분리학군단"	,field: "hakgundanNmSub",minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		cadetRntcCadetMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		cadetRntcCadetMng.grid01 = new Slick.Grid("#cadetRntcCadetMng-myGrid01", cadetRntcCadetMng.dataView01, cadetRntcCadetMng.columns01, cadetRntcCadetMng.options01);
		cadetRntcCadetMng.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		cadetRntcCadetMng.grid01.registerPlugin(cadetRntcCadetMng.checkboxSelector01);

		cadetRntcCadetMng.resizer01 = new Slick.Plugins.Resizer({
		 	container: '#cadetRntcCadetMng-myContainer01', // DOM element selector, can be an ID or a class name
		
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
		cadetRntcCadetMng.grid01.registerPlugin(cadetRntcCadetMng.resizer01);
		
	  	// 페이징 처리
	    cadetRntcCadetMng.pagination01 = new tui.Pagination('#cadetRntcCadetMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10,
	    });
	    cadetRntcCadetMng.dataView01.setPagingOptions({ pageSize: 20 });
	    cadetRntcCadetMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			cadetRntcCadetMng.grid01.getEditController().commitCurrentEdit();
			cadetRntcCadetMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

			// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
			cadetRntcCadetMng.grid01.setSelectedRows([]);
	    });
		
		// 총 건수 초기화
	    $('#cadetRntcCadetMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetRntcCadetMng.createHeaderRow01) cadetRntcCadetMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetRntcCadetMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetRntcCadetMng.grid01.updateRowCount();
			cadetRntcCadetMng.grid01.render();
			
			// 총 건수 표시
			$('#cadetRntcCadetMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			cadetRntcCadetMng.pagination01.reset(args.itemCount);
		});
		
		cadetRntcCadetMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			cadetRntcCadetMng.grid01.invalidateRows(args.rows);
			cadetRntcCadetMng.grid01.render();
		});
		
		cadetRntcCadetMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetRntcCadetMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			cadetRntcCadetMng.pagination01.movePageTo(1);
		});

		cadetRntcCadetMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = cadetRntcCadetMng.pagination01.getCurrentPage();
			var activeRow = cadetRntcCadetMng.grid01.activeRow + (cadetRntcCadetMng.pagination01._options.itemsPerPage * (cadetRntcCadetMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") cadetRntcCadetMng.dataView01.items[activeRow].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		cadetRntcCadetMng.grid01.onRendered.subscribe(function (e, args) {
			cadetRntcCadetMng.createHeaderRow01();
		});

		// KeyDown 이벤트 처리
		cadetRntcCadetMng.grid01.onKeyDown.subscribe(function (e, args) {
		});
		
		// 클릭 이벤트 처리
		cadetRntcCadetMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			cadetRntcCadetMng.grid01.getEditController().commitCurrentEdit();			
			var item = cadetRntcCadetMng.dataView01.getItem(args.row);

			// 학군단 검색 버튼
			if (args.cell == 10) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		cadetRntcCadetMng.searchRntcSub01(item);
			  	}
			}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var item = $('#cadetRntcCadetMng').find('#searchForm').serializeFormData()

		// 검색조건: 훈련명
		if (item.s_chasu == null || item.s_chasu == "") {
			warningModal.show("확인", "훈련명을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("#cadetRntcCadetMng").find("#s_chasu").focus();
			});
			return;
		}

		// 검색조건: 학군사관(111)인 경우 학군단 확인
		if (item.s_gwajeongGb == "111" && item.s_hakgundanCd == "") {
			warningModal.show("확인", "학군단을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#cadetRntcCadetMng').find('#s_hakgundanCd').focus();
			});
			return;
		}

		var ajaxOption = {
			url : contextRoot + "/cadet/education/training/rntcCadetMng/selectCadetList.do",
			data : item,
			success : cadetRntcCadetMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		cadetRntcCadetMng.initGrid01();
		
		cadetRntcCadetMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetRntcCadetMng.data01.length; i++){
			cadetRntcCadetMng.data01[i].stat = "R";
			cadetRntcCadetMng.data01[i].id = "id_" + i;
			cadetRntcCadetMng.data01[i].no = i + 1;
			cadetRntcCadetMng.data01[i].sort = (cadetRntcCadetMng.data01[i].sort) ? cadetRntcCadetMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			cadetRntcCadetMng.data01[i].btnSearch= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		cadetRntcCadetMng.dataView01.beginUpdate();
		cadetRntcCadetMng.dataView01.setItems(cadetRntcCadetMng.data01);
		cadetRntcCadetMng.dataView01.endUpdate();
		
		cadetRntcCadetMng.grid01.setFocus();
		cadetRntcCadetMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		cadetRntcCadetMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!cadetRntcCadetMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "대상자별 학군단 정보를 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/cadet/education/training/rntcCadetMng/saveCadet.do",
				data : {"dataList": JSON.stringify(data)},
				success : cadetRntcCadetMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			
			// 저장 성공이므로 재조회
			cadetRntcCadetMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = cadetRntcCadetMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			cadetRntcCadetMng.grid01.scrollRowIntoView((items.length - (cadetRntcCadetMng.pagination01._options.itemsPerPage * (cadetRntcCadetMng.pagination01._getLastPage() - 1))) - 1);
			cadetRntcCadetMng.grid01.setActiveCell((cadetRntcCadetMng.dataView01.items.length - (cadetRntcCadetMng.pagination01._options.itemsPerPage * (cadetRntcCadetMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / cadetRntcCadetMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % cadetRntcCadetMng.pagination01._options.itemsPerPage;

			if (items[i].stat == "C" || items[i].stat == "U") {
				cadetRntcCadetMng.pagination01.movePageTo(activePage);

				// 학군단
				if (items[i].hakgundanCd == null || items[i].hakgundanCd.trim() === "") {
					warningModal.show("확인", "학군단을 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						cadetRntcCadetMng.grid01.scrollRowIntoView(activeRow);
						cadetRntcCadetMng.grid01.setActiveCell(activeRow, 10);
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
		var items = cadetRntcCadetMng.grid01.data.rows;
		
		var selctedIdx = cadetRntcCadetMng.grid01.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			data.push(items[selctedIdx[i]]);
		}

		if (data.length == 0) {
			warningModal.show("확인", "일괄적용할 데이터가 없습니다.");
			return;
		}		
		
		// 조회조건: 학군단 확인
		if ($("#cadetRntcCadetMng").find("#s_valueNm01").val() == "") {
			warningModal.show("확인", "학군단을 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#cadetRntcCadetMng').find('#btnSearchRntcSub').focus();
			});
			return;
		}

		confirmModal.show("일괄적용확인", "선택한 " + data.length + "건을 일괄 적용하시겠습니까?\n(일괄변경 후 반드시 저장버튼을 클릭하여야합니다.)");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			// 검색조건: 선택한 학군단
			var hakgundanCd = $("#cadetRntcCadetMng").find("#s_value01").val();
			var hakgundanCdSub = $("#cadetRntcCadetMng").find("#s_value02").val();
			var hakgundanNm = $("#cadetRntcCadetMng").find("#s_valueNm01").val();
			var hakgundanNmSub = $("#cadetRntcCadetMng").find("#s_valueNm02").val();

			for (var i = 0; i < data.length; i++) {
				data[i].stat = "U";
				data[i].hakgundanCd = hakgundanCd;
				data[i].hakgundanCdSub = hakgundanCdSub;
				data[i].hakgundanNm = hakgundanNm;
				data[i].hakgundanNmSub = hakgundanNmSub;
				cadetRntcCadetMng.dataView01.updateItem(data[i].id, data[i]);
			}
		});
	},

	//---------------------------------------------------
	// 검색조건 : 분리학군단 검색
	//---------------------------------------------------
	searchRntcSub : function(all) {
		// 분리학군단 검색 모달 열기
		openModalPopup("searchRntcSubModal");
		
		$("#searchRntcSubModal").find(".confirm").off("click").on("click", function() {
			if (!searchRntcSubModal.setReturnItem()) return;
			
			$('#cadetRntcCadetMng').find('#s_value01').val(searchRntcSubModal.returnItem.hakgundanCd);
			$('#cadetRntcCadetMng').find('#s_value02').val(searchRntcSubModal.returnItem.hakgundanCdSub);
			$('#cadetRntcCadetMng').find('#s_valueNm01').val(searchRntcSubModal.returnItem.hakgundanNm);
			$('#cadetRntcCadetMng').find('#s_valueNm02').val(searchRntcSubModal.returnItem.hakgundanNmSub);
			
			closeModalPopup("searchRntcSubModal");
		});
	},

	//---------------------------------------------------
	// 그리드01 : 분리학군단 검색
	//---------------------------------------------------
	searchRntcSub01 : function(item) {
		// 분리학군단 검색 모달 열기
		openModalPopup("searchRntcSubModal");
		
		$("#searchRntcSubModal").find(".confirm").off("click").on("click", function() {
			if (!searchRntcSubModal.setReturnItem()) return;
			
			item.hakgundanCd = searchRntcSubModal.returnItem.hakgundanCd;
			item.hakgundanCdSub = searchRntcSubModal.returnItem.hakgundanCdSub;
			item.hakgundanNm = searchRntcSubModal.returnItem.hakgundanNm;
			item.hakgundanNmSub = searchRntcSubModal.returnItem.hakgundanNmSub;
			if (item.stat == "R") item.stat = "U";
			cadetRntcCadetMng.dataView01.updateItem(item.id, item);
			
			closeModalPopup("searchRntcSubModal");
		});
	},

};
</script>
