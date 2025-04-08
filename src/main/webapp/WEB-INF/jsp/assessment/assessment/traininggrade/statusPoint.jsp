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


<div class="page-content" id="traininggradeStatusPoint" style="padding: 10px 3px 3px 3px">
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
	  <div class="card-body" style="padding: 12px;">
	    <form name="searchForm" id="searchForm">
	      <input type="hidden" name="s_hakbeon" id="s_hakbeon" />
	
	      <div class="row">
	        <!-- 왼쪽 열 -->
	        <div class="col-md-4">
	          <div class="mb-2 d-flex align-items-center">
	            <label class="form-label mb-0 me-2" style="width: 70px;">훈련년도</label>
	            <input type="number" name="s_year" id="s_year" class="form-control form-control-sm text-center" style="width: 100px;" value="${SYSDATE.substring(0, 4)}" />
	          </div>
	          <div class="mb-2 d-flex align-items-center">
	            <label class="form-label mb-0 me-2" style="width: 70px;">훈련명</label>
	            <select name="s_hunryeonChasu" id="s_hunryeonChasu" class="form-select form-select-sm" style="width: 150px;"></select>
	          </div>
	          <div class="mb-2 d-flex align-items-center">
	            <label class="form-label mb-0 me-2" style="width: 70px;">중도퇴소자</label>
	            <div>
	              <div class="form-check form-check-inline mb-0">
	                <input class="form-check-input" type="radio" name="s_toeso_yn" id="toesoY" value="Y">
	                <label class="form-check-label" for="toesoY">예</label>
	              </div>
	              <div class="form-check form-check-inline mb-0">
	                <input class="form-check-input" type="radio" name="s_toeso_yn" id="toesoN" value="N">
	                <label class="form-check-label" for="toesoN">아니오</label>
	              </div>
	            </div>
	          </div>
	        </div>
	
	        <!-- 가운데 열 -->
	        <div class="col-md-4">
	          <div class="mb-2 d-flex align-items-center">
	            <label class="form-label mb-0 me-2" style="width: 70px;">과정구분</label>
	            <select name="s_gwajeongGb" id="s_gwajeongGb" class="form-select form-select-sm" style="width: 150px;"></select>
	          </div>
	          <div class="mb-2 d-flex align-items-center">
	            <label class="form-label mb-0 me-2" style="width: 70px;">학군단</label>
	            <select name="s_hakgundanCd" id="s_hakgundanCd" class="form-select form-select-sm" style="width: 150px;"></select>
	          </div>
	          <div class="mb-2 d-flex align-items-center">
	            <label class="form-label mb-0 me-2" style="width: 70px;">성명/번호</label>
	            <div class="input-group input-group-sm" style="width: 220px;">
	              <input type="text" class="form-control text-center" name="s_sagwanNo" id="s_sagwanNo" placeholder="후보생" />
	              <button type="button" class="btn btn-outline-primary" id="s_btnSearchCadet">검색</button>
	              <input type="text" class="form-control text-center" name="s_kname" id="s_kname" disabled />
	            </div>
	          </div>
	        </div>
	        
	        <input type="hidden" id="s_psJungdae" name="s_psJungdae" value="">
	
	        <!-- 오른쪽 열 -->
	        <div class="col-md-4">
	          <div class="mb-2 d-flex align-items-center">
	            <label class="form-label mb-0 me-2" style="width: 70px;">권역구분</label>
	            <select name="s_gwonyeokGb" id="s_gwonyeokGb" class="form-select form-select-sm" style="width: 100px; margin-right: 10px;"></select>
	            <label class="form-label mb-0 me-2">대대</label>
	            <select name="s_psDaedae" id="s_psDaedae" class="form-select form-select-sm" style="width: 100px;"></select>
	          </div>
	          <div class="mb-2 d-flex align-items-center">
	            <label class="form-label mb-0 me-2" style="width: 70px;">상벌구분</label>
	            <select name="s_sangbeolGb" id="s_sangbeolGb" class="form-select form-select-sm" style="width: 150px;"></select>
	          </div>
	          <div class="mb-2 d-flex align-items-center justify-content-between">
	            <div class="d-flex align-items-center">
	              <label class="form-label mb-0 me-2" style="width: 70px;">성별</label>
	              <select name="s_sexCd" id="s_sexCd" class="form-select form-select-sm" style="width: 100px;"></select>
	            </div>
	            <div>
	              <button type="button" class="btn btn-sm btn-primary me-1" id="btnSelect01"><i class="bx bx-search"></i> 조회</button>
	              <button type="button" class="btn btn-sm btn-primary" id="btnDownExcel"><i class="bx bx-upload"></i> 엑셀</button>
	            </div>
	          </div>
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
						<div class="ms-1">상벌점 등록현황</div>
					</div>
				</div>
				<div class="col-sm-auto text-end">
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="traininggradeStatusPoint-myContainer01">
					<div id="traininggradeStatusPoint-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="traininggradeStatusPoint-pagination01" class="tui-pagination"></div>
			</div>
		</div>
	</div>	
	
	<!-- 양식다운로드용 그리드 -->
	<div id="traininggradeStatusPoint-downloadFormGrid" class="d-none"></div>
	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".xls,.xlsx," onchange="traininggradeStatusPoint.uploadExcel();" />		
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
	traininggradeStatusPoint.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#traininggradeStatusPoint').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------

	// 권역구분
    $('#traininggradeStatusPoint').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
	    ,optionLabel : "전체"
	    ,callbackFunc : function() {
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#traininggradeStatusPoint').find('#s_gwonyeokGb').val("");
	    		$('#traininggradeStatusPoint').find('#s_gwonyeokGb').attr("disabled", true);	// 비활성화
	    	}
	    }
	});
	// 학군단
    $('#traininggradeStatusPoint').find('#s_hakgundanCd').setCommonCodeList({
        url  	     : contextRoot + "/common/selectRntcList.do"
        ,valueField  : 'hakgundanCd'
        ,labelField  : 'hakgundanNm'
        ,s_gwonyeokGb: $('#traininggradeStatusPoint').find("#s_gwonyeokGb").val()
        ,sayongYn	 : "Y"
	    ,optionLabel : "전체"
	    ,callbackFunc : function() {
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#traininggradeStatusPoint').find('#s_hakgundanCd').val("${LoginUserVO.buseoCd.substring(2)}");
	    		$('#traininggradeStatusPoint').find('#s_hakgundanCd').attr("disabled", true);	// 비활성화
	    	}
	    }
	});
	
	// 검색조건: 연도 변경
	 $('#traininggradeStatusPoint').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#traininggradeStatusPoint').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#traininggradeStatusPoint').find("#s_year").val()
	        ,s_gwajeongGb: $('#traininggradeStatusPoint').find("#s_gwajeongGb").val()
		});
		
		$('#traininggradeStatusPoint').find('#s_psDaedae').setNdaeCodeList({
			 daedae_gb     : '01'
		    ,s_year 	   : $('#traininggradeStatusPoint').find("#s_year").val()
		    ,s_gwajeongGb  : $('#traininggradeStatusPoint').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#traininggradeStatusPoint').find("#s_hunryeonChasu").val()
		});
	});  
	
	$('#traininggradeStatusPoint').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	     ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#traininggradeStatusPoint').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#traininggradeStatusPoint').find("#s_year").val()
		        ,s_gwajeongGb: $('#traininggradeStatusPoint').find("#s_gwajeongGb").val()
			});
  		} 
	});  
	
	$('#traininggradeStatusPoint').find("#s_gwajeongGb").on("change", function(e) {
		$('#traininggradeStatusPoint').find('#s_psDaedae').setNdaeCodeList({
			 daedae_gb     : '01'
		    ,s_year 	   : $('#traininggradeStatusPoint').find("#s_year").val()
		    ,s_gwajeongGb  : $('#traininggradeStatusPoint').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#traininggradeStatusPoint').find("#s_hunryeonChasu").val()
		});  
	});		
	
	
	$('#traininggradeStatusPoint').find("#s_hunryeonChasu").on("change", function(e) {
		$('#traininggradeStatusPoint').find('#s_psDaedae').setNdaeCodeList({
			 daedae_gb     : '01'
		    ,s_year 	   : $('#traininggradeStatusPoint').find("#s_year").val()
		    ,s_gwajeongGb  : $('#traininggradeStatusPoint').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#traininggradeStatusPoint').find("#s_hunryeonChasu").val()
		});  
	});		
	
	// 대대 
	$('#traininggradeStatusPoint').find("#s_psDaedae").on("change", function(e) {
		$('#traininggradeStatusPoint').find('#s_psJungdae').setNdaeCodeList({
			 daedae_gb     : '02'
		    ,s_year 	   : $('#traininggradeStatusPoint').find("#s_year").val()
		    ,s_gwajeongGb  : $('#traininggradeStatusPoint').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#traininggradeStatusPoint').find("#s_hunryeonChasu").val()
		    ,s_psDaedae    : $('#traininggradeStatusPoint').find("#s_psDaedae").val() 	
		   
		}); 
	});		
	
	// 성별
    $('#traininggradeStatusPoint').find('#s_sexCd').setCommonCodeList({
	     daeCd  	 : 'CS180'
	    ,sayongYn 	 : "Y"
	    ,optionLabel : "전체"
	    ,callbackFunc : function() {
    	}
	});
	
	// 상벌
    $('#traininggradeStatusPoint').find('#s_sangbeolGb').setCommonCodeList({
	     daeCd  	 : 'DC030'
	    ,sayongYn 	 : "Y"
	    ,soCd		 : "1"
    	,soCd		 : "2"
	    ,optionLabel : "전체"
	    ,callbackFunc : function() {
   		}
	});	

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	traininggradeStatusPoint.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 후보생 input 엔터키
	$('#traininggradeStatusPoint').find("#s_sagwanNo").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) traininggradeStatusPoint.searchCadet();
	});
	// 검색조건: 후보생 검색 버튼
	$('#traininggradeStatusPoint').find("#s_btnSearchCadet").on("click", function(e) {
		// 소속 검색 실행
		traininggradeStatusPoint.searchCadet("all");
	});

	// 검색조건: 연도 변경
	$('#traininggradeStatusPoint').find('#s_year').on("change", function(e) {
    	// 훈련명 설정
        $('#traininggradeStatusPoint').find('#s_chasu').setCommonCodeList({
            url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
            ,valueField  : 'chasu'
            ,labelField  : 'hunryeonNm'
            ,s_year		 : $('#traininggradeStatusPoint').find("#s_year").val()
            ,s_gwajeongGb: $('#traininggradeStatusPoint').find("#s_gwajeongGb").val()
    	    ,callbackFunc : function() {
    	    	// 훈련기간인 경우
    	    	if ("${trainingSchedule.curYn}" == "Y") $('#traininggradeStatusPoint').find('#s_chasu').val("${trainingSchedule.curChasu}");
    	    }
    	});
	});
	// 검색조건: 과정구분 변경
	$('#traininggradeStatusPoint').find('#s_gwajeongGb').on("change", function(e) {
    	// 훈련명 설정
        $('#traininggradeStatusPoint').find('#s_chasu').setCommonCodeList({
            url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
            ,valueField  : 'chasu'
            ,labelField  : 'hunryeonNm'
            ,s_year		 : $('#traininggradeStatusPoint').find("#s_year").val()
            ,s_gwajeongGb: $('#traininggradeStatusPoint').find("#s_gwajeongGb").val()
    	    ,callbackFunc : function() {
    	    	// 훈련기간인 경우
    	    	if ("${trainingSchedule.curYn}" == "Y") $('#traininggradeStatusPoint').find('#s_chasu').val("${trainingSchedule.curChasu}");
    	    }
    	});
		
		// 학군사관(111) 여부에 따라 disabled 처리
		if ($('#traininggradeStatusPoint').find('#s_gwajeongGb').val() == "111") {
			$('#traininggradeStatusPoint').find('#s_gwonyeokGb').attr("disabled", false);
			$('#traininggradeStatusPoint').find('#s_hakgundanCd').attr("disabled", false);
		} else {
			$('#traininggradeStatusPoint').find('#s_gwonyeokGb').val("");
			$('#traininggradeStatusPoint').find('#s_hakgundanCd').val("");
			$('#traininggradeStatusPoint').find('#s_gwonyeokGb').attr("disabled", true);
			$('#traininggradeStatusPoint').find('#s_hakgundanCd').attr("disabled", true);
		}
	});
	// 검색조건: 권역구분 변경
	$('#traininggradeStatusPoint').find('#s_gwonyeokGb').on("change", function(e) {
		// 학군단 select 설정
	    $('#traininggradeStatusPoint').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/common/selectRntcList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,s_gwonyeokGb: $('#traininggradeStatusPoint').find("#s_gwonyeokGb").val()
		    ,optionLabel : "전체"
		});
	});
	// 검색조건: 학군단 변경
	$('#traininggradeStatusPoint').find('#s_hakgundanCd').on("change", function(e) {
		// 전체 그리드 초기화
		traininggradeStatusPoint.initGridAll();
	});

	// 조회
	$('#traininggradeStatusPoint').find("#btnSelect01").on("click", function() {
		traininggradeStatusPoint.selectList01();
	});
	// 양식다운로드
	$('#traininggradeStatusPoint').find("#btnDownloadForm").on("click", function() {
		traininggradeStatusPoint.downloadForm();
	});
	// 엑셀업로드
	$('#traininggradeStatusPoint').find("#btnUploadExcel").on("click", function() {
		// 입력기간 확인 및 함수실행
		traininggradeStatusPoint.allowInputYn(traininggradeStatusPoint.uploadFile);
	});
	// 신규
	$('#traininggradeStatusPoint').find("#btnAdd01").on("click", function() {
		// 입력기간 확인 및 함수실행
		traininggradeStatusPoint.allowInputYn(traininggradeStatusPoint.rowAdd01);
	});
	// 저장
	$('#traininggradeStatusPoint').find("#btnSave01").on("click", function() {
		// 입력기간 확인 및 함수실행
		traininggradeStatusPoint.allowInputYn(traininggradeStatusPoint.dataSave01);
	});
	// 삭제
	$('#traininggradeStatusPoint').find("#btnDelete01").on("click", function() {
		// 입력기간 확인 및 함수실행
		traininggradeStatusPoint.allowInputYn(traininggradeStatusPoint.rowDelete01);
	});
	// 일괄생성
	$('#traininggradeStatusPoint').find("#btnBatch").on("click", function() {
		// 입력기간 확인 및 함수실행
		traininggradeStatusPoint.allowInputYn(traininggradeStatusPoint.batch);
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//traininggradeStatusPoint.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var traininggradeStatusPoint = {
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
	dsIpgyoYnList : [
		{"code": "Y", "name": "입교"},
		{"code": "N", "name": "미입교"},
	],
	bigoList : [
		{"code": "", "name": ""},
		{"code": "1", "name": "임관유예자"},
		{"code": "2", "name": "유급자"},
		{"code": "3", "name": "4-2휴학자"},
	],

	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = traininggradeStatusPoint.grid01.getHeader();
	    var headerColumnWidthDiff = traininggradeStatusPoint.grid01.getHeaderColumnWidthDiff();
	    const columns = traininggradeStatusPoint.grid01.getColumns();

		var preHeaderPanelElm = traininggradeStatusPoint.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${traininggradeStatusPoint.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#traininggradeStatusPoint").find("#traininggradeStatusPoint-myGrid01").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#traininggradeStatusPoint").find("#traininggradeStatusPoint-myGrid01").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ traininggradeStatusPoint.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ traininggradeStatusPoint.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ traininggradeStatusPoint.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		traininggradeStatusPoint.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (traininggradeStatusPoint.dataView01) traininggradeStatusPoint.dataView01.destroy();
		if (traininggradeStatusPoint.grid01) traininggradeStatusPoint.grid01.destroy();

		// checkboxSelector 생성
		traininggradeStatusPoint.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		traininggradeStatusPoint.columns01 = [
			traininggradeStatusPoint.checkboxSelector01.getColumnDefinition(),
		  	{id: "no"				,name: "No."					,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sangbeolDt"		,name: "상벌일자"				,field: "sangbeolDt"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "sagwanNo"			,name: "후보생번호"				,field: "sagwanNo"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text						,columnGroup: "*후보생번호"	,columnGroupText: "*후보생번호"	,headerColspan: true	},		  	
		  	{id: "kname"			,name: "성명"					,field: "kname"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "psDaedaeNm"		,name: "교육대대"				,field: "psDaedaeNm"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyoBeon"			,name: "교번"					,field: "gyoBeon"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "hakgundanNm"		,name: "학군단"					,field: "hakgundanNm"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "dlJeomsu"			,name: "점수"					,field: "dlJeomsu"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sangbeolGb"		,name: "상/벌"					,field: "sangbeolGb"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sangbeolBunryu"	,name: "분류"					,field: "sangbeolBunryu"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: traininggradeStatusPoint.sangbeolBunryuList},
		  	{id: "sangbeolNm"		,name: "내용"					,field: "sangbeolNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		traininggradeStatusPoint.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		traininggradeStatusPoint.grid01 = new Slick.Grid("#traininggradeStatusPoint-myGrid01", traininggradeStatusPoint.dataView01, traininggradeStatusPoint.columns01, traininggradeStatusPoint.options01);
		traininggradeStatusPoint.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		traininggradeStatusPoint.grid01.registerPlugin(traininggradeStatusPoint.checkboxSelector01);

		traininggradeStatusPoint.resizer01 = new Slick.Plugins.Resizer({
		 	container: '#traininggradeStatusPoint-myContainer01', // DOM element selector, can be an ID or a class name
		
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
		traininggradeStatusPoint.grid01.registerPlugin(traininggradeStatusPoint.resizer01);
		
	  	// 페이징 처리
	    traininggradeStatusPoint.pagination01 = new tui.Pagination('#traininggradeStatusPoint-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10,
	    });
	    traininggradeStatusPoint.dataView01.setPagingOptions({ pageSize: 20 });
	    traininggradeStatusPoint.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			traininggradeStatusPoint.grid01.getEditController().commitCurrentEdit();
			traininggradeStatusPoint.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

			// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
			traininggradeStatusPoint.grid01.setSelectedRows([]);
	    });
		
		// 총 건수 초기화
	    $('#traininggradeStatusPoint').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (traininggradeStatusPoint.createHeaderRow01) traininggradeStatusPoint.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		traininggradeStatusPoint.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			traininggradeStatusPoint.grid01.updateRowCount();
			traininggradeStatusPoint.grid01.render();
			
			// 총 건수 표시
			$('#traininggradeStatusPoint').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			traininggradeStatusPoint.pagination01.reset(args.itemCount);
		});
		
		traininggradeStatusPoint.dataView01.onRowsChanged.subscribe(function (e, args) {
			traininggradeStatusPoint.grid01.invalidateRows(args.rows);
			traininggradeStatusPoint.grid01.render();
		});
		
		traininggradeStatusPoint.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    traininggradeStatusPoint.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			traininggradeStatusPoint.pagination01.movePageTo(1);
		});

		traininggradeStatusPoint.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = traininggradeStatusPoint.pagination01.getCurrentPage();
			var activeRow = traininggradeStatusPoint.grid01.activeRow + (traininggradeStatusPoint.pagination01._options.itemsPerPage * (traininggradeStatusPoint.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") traininggradeStatusPoint.dataView01.items[activeRow].stat = "U";
			
			// 입교여부 변경
			if (args.column.id =="dsIpgyoYn") {
				if (args.item.dsIpgyoYn == "Y") {
					// 입교
					traininggradeStatusPoint.dataView01.items[activeRow].dsSayu = "";
				} else {
					// 미입교
					traininggradeStatusPoint.dataView01.items[activeRow].dsSayu = "";
					traininggradeStatusPoint.dataView01.items[activeRow].gwamokIsuYn = "";
					traininggradeStatusPoint.dataView01.items[activeRow].bigo = "";
				}
			}
			// 비고 변경
			if (args.column.id =="bigo") {
				if (args.item.bigo != "") traininggradeStatusPoint.dataView01.items[activeRow].gwamokIsuYn = "N";
			}
		});
		
		// 헤더 grouping 관련 다시 그리기
		traininggradeStatusPoint.grid01.onRendered.subscribe(function (e, args) {
			traininggradeStatusPoint.createHeaderRow01();
		});

		// KeyDown 이벤트 처리
		traininggradeStatusPoint.grid01.onKeyDown.subscribe(function (e, args) {
			if (e.keyCode == 13) {
				// 변경사항 반영
				traininggradeStatusPoint.grid01.getEditController().commitCurrentEdit();
				var item = traininggradeStatusPoint.dataView01.getItem(args.row);
				
				// 후보생 검색 실행
				if (args.cell == 4) traininggradeStatusPoint.searchCadet01(item);
			}
		});
		
		// 클릭 이벤트 처리
		traininggradeStatusPoint.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			traininggradeStatusPoint.grid01.getEditController().commitCurrentEdit();			
			var item = traininggradeStatusPoint.dataView01.getItem(args.row);

			// 후보생 검색 버튼
			if (args.cell == 5) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		traininggradeStatusPoint.searchCadet01(item, "all");
			  	}
			}
			
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var item = $('#traininggradeStatusPoint').find('#searchForm').serializeFormData()

		// disabled input 수동 설정
		item.s_gwonyeokGb = $('#traininggradeStatusPoint').find('#s_gwonyeokGb').val();
		item.s_hakgundanCd = $('#traininggradeStatusPoint').find('#s_hakgundanCd').val();
		
		item.s_year = $('#traininggradeStatusPoint').find('#s_year').val();
		item.s_gwajeongGb = $('#traininggradeStatusPoint').find('#s_gwajeongGb').val();
		item.s_chasu = $('#traininggradeStatusPoint').find('#s_hunryeonChasu').val();
		item.s_hakbeon = $('#traininggradeStatusPoint').find('#s_hakbeon').val();
		item.s_gwonyeokGb = $('#traininggradeStatusPoint').find('#s_gwonyeokGb').val();
		item.s_hakgundanCd = $('#traininggradeStatusPoint').find('#s_hakgundanCd').val();
		item.s_psdaedae = $('#traininggradeStatusPoint').find('#s_psDaedae').val();
		item.s_sangbeolGb = $('#traininggradeStatusPoint').find('#s_sangbeolGb').val();
		item.s_sexCd = $('#traininggradeStatusPoint').find('#s_sexCd').val();

		// 검색조건: 훈련명
		if (item.s_chasu == "") {
			warningModal.show("확인", "훈련명을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("#traininggradeStatusPoint").find("#s_chasu").focus();
			});
			return;
		}

		var ajaxOption = {
			url : contextRoot + "/assessment/assessment/traininggrade/selectSb01List.do",
			data : item,
			success : traininggradeStatusPoint.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		traininggradeStatusPoint.initGrid01();
		
		traininggradeStatusPoint.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < traininggradeStatusPoint.data01.length; i++){
			traininggradeStatusPoint.data01[i].stat = "R";
			traininggradeStatusPoint.data01[i].id = "id_" + i;
			traininggradeStatusPoint.data01[i].no = i + 1;
			traininggradeStatusPoint.data01[i].sort = (traininggradeStatusPoint.data01[i].sort) ? traininggradeStatusPoint.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			traininggradeStatusPoint.data01[i].btnSearch= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		traininggradeStatusPoint.dataView01.beginUpdate();
		traininggradeStatusPoint.dataView01.setItems(traininggradeStatusPoint.data01);
		traininggradeStatusPoint.dataView01.endUpdate();
		
		traininggradeStatusPoint.grid01.setFocus();
		traininggradeStatusPoint.grid01.invalidate();
	},

	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		var item = $('#traininggradeStatusPoint').find('#searchForm').serializeFormData()

		// disabled input 수동 설정
		item.s_gwonyeokGb = $('#traininggradeStatusPoint').find('#s_gwonyeokGb').val();
		item.s_hakgundanCd = $('#traininggradeStatusPoint').find('#s_hakgundanCd').val();

		// 검색조건: 훈련명
		if (item.s_chasu == "") {
			warningModal.show("확인", "훈련명을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("#traininggradeStatusPoint").find("#s_chasu").focus();
			});
			return;
		}

		var item = {
				stat		: "C",
				id			: "id_" + (new Date()).getTime(),
				nyeondo		: item.s_year,
				gwajeongGb	: item.s_gwajeongGb,
				chasu		: item.s_chasu,
				btnSearch	: "검색",		// 버튼의 텍스트로 사용할 문구 설정
				};
		traininggradeStatusPoint.dataView01.beginUpdate();
		traininggradeStatusPoint.dataView01.addItem(item);
		traininggradeStatusPoint.dataView01.endUpdate();

		traininggradeStatusPoint.grid01.setFocus();
		traininggradeStatusPoint.grid01.invalidate();
		
		// 마지막 페이지로 이동
		traininggradeStatusPoint.pagination01.reset(traininggradeStatusPoint.dataView01.items.length);
		traininggradeStatusPoint.dataView01.setPagingOptions({ pageNum: traininggradeStatusPoint.pagination01._getLastPage() - 1 });
		traininggradeStatusPoint.pagination01.movePageTo(traininggradeStatusPoint.pagination01._getLastPage());
		traininggradeStatusPoint.grid01.scrollRowIntoView((traininggradeStatusPoint.dataView01.items.length - (traininggradeStatusPoint.pagination01._options.itemsPerPage * (traininggradeStatusPoint.pagination01._getLastPage() - 1))) - 1);
		traininggradeStatusPoint.grid01.setActiveCell((traininggradeStatusPoint.dataView01.items.length - (traininggradeStatusPoint.pagination01._options.itemsPerPage * (traininggradeStatusPoint.pagination01._getLastPage() - 1))) - 1, 4);
	},

	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		var data = [];
		var items = traininggradeStatusPoint.grid01.data.rows;
		
		var selctedIdx = traininggradeStatusPoint.grid01.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			data.push(items[selctedIdx[i]]);
		}

		if (data.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "선택한 " + data.length + "명의 후보생을 입영훈련대상자에서 삭제하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/training/totalCourse/deletePerson.do",
				data : {"dataList": JSON.stringify(data)},
				success : traininggradeStatusPoint.deleteCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);

			// 삭제 성공이므로 재조회
			traininggradeStatusPoint.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
		
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		traininggradeStatusPoint.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!traininggradeStatusPoint.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "입영훈련대상자를 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/training/totalCourse/savePerson.do",
				data : {"dataList": JSON.stringify(data)},
				success : traininggradeStatusPoint.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			
			// 저장 성공이므로 재조회
			traininggradeStatusPoint.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = traininggradeStatusPoint.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			traininggradeStatusPoint.grid01.scrollRowIntoView((items.length - (traininggradeStatusPoint.pagination01._options.itemsPerPage * (traininggradeStatusPoint.pagination01._getLastPage() - 1))) - 1);
			traininggradeStatusPoint.grid01.setActiveCell((traininggradeStatusPoint.dataView01.items.length - (traininggradeStatusPoint.pagination01._options.itemsPerPage * (traininggradeStatusPoint.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / traininggradeStatusPoint.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % traininggradeStatusPoint.pagination01._options.itemsPerPage;

			if (items[i].stat == "C" || items[i].stat == "U") {
				traininggradeStatusPoint.pagination01.movePageTo(activePage);

				// 한글명
				if (items[i].kname == null || items[i].kname.trim() === "") {
					warningModal.show("확인", "후보생을 검색해 주십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						traininggradeStatusPoint.grid01.scrollRowIntoView(activeRow);
						traininggradeStatusPoint.grid01.setActiveCell(activeRow, 4);	// 후보생번호
					});
					return false;
				}
				// 입교여부
				if (items[i].dsIpgyoYn == null || items[i].dsIpgyoYn.trim() === "") {
					warningModal.show("확인", "입교여부를 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						traininggradeStatusPoint.grid01.scrollRowIntoView(activeRow);
						traininggradeStatusPoint.grid01.setActiveCell(activeRow, 11);
					});
					return false;
				}
				// 미입교인 경우 미입교사유 확인
				if (items[i].dsIpgyoYn == "N" && (items[i].dsSayu == null || items[i].dsSayu.trim() === "")) {
					warningModal.show("확인", "미입교사유를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						traininggradeStatusPoint.grid01.scrollRowIntoView(activeRow);
						traininggradeStatusPoint.grid01.setActiveCell(activeRow, 12);
					});
					return false;
				}
				// 기타사항 등록시 과목이수자여부 확인
				if (!(items[i].bigo == null || items[i].bigo.trim() === "") && items[i].gwamokIsuYn == "Y") {
					warningModal.show("확인", "기타사항이 등록되었을 경우 과목미이수자로 선택할 수 없습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						traininggradeStatusPoint.grid01.scrollRowIntoView(activeRow);
						traininggradeStatusPoint.grid01.setActiveCell(activeRow, 12);
					});
					return false;
				}
				
				// 학군단 코드/명 추가
				items[i].s_hakgundanCd = $("#traininggradeStatusPoint").find("#s_hakgundanCd").val();
				items[i].s_hakgundanNm = $("#traininggradeStatusPoint").find("#s_hakgundanCd :selected").text();
				
				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// 일괄생성
	//---------------------------------------------------
	batch : function() {
		// 파라미터 설정
		var item = $('#traininggradeStatusPoint').find('#searchForm').serializeFormData();
		
		// disabled input 수동 설정
		item.s_gwonyeokGb = $('#traininggradeStatusPoint').find('#s_gwonyeokGb').val();
		item.s_hakgundanCd = $('#traininggradeStatusPoint').find('#s_hakgundanCd').val();
		
		batchTotalCourseModal.paramItem = item;
		
		// 일괄생성 모달 열기
		openModalPopup("batchTotalCourseModal");
	},

	//---------------------------------------------------
	// 검색조건 : 후보생 검색
	//---------------------------------------------------
	searchCadet : function(all) {
		// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
		if ($('#traininggradeStatusPoint').find('#s_sagwanNo').val().trim() != "" && all != "all") {
			$("#searchCadetModal").find("#s_sagwanNo").val($('#traininggradeStatusPoint').find('#s_sagwanNo').val().trim());
		}

		// 후보생 검색 모달 열기
		openModalPopup("searchCadetModal");
		
		$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
			if (!searchCadetModal.setReturnItem()) return;
			
			$('#traininggradeStatusPoint').find('#s_sagwanNo').val(searchCadetModal.returnItem.sagwanNo);
			$('#traininggradeStatusPoint').find('#s_kname').val(searchCadetModal.returnItem.kname);
			
			closeModalPopup("searchCadetModal");
		});
	},

	//---------------------------------------------------
	// 그리드01 : 후보생 검색
	//---------------------------------------------------
	searchCadet01 : function(item, all) {
		item.gwonyeokGb = $("#traininggradeStatusPoint").find("#s_gwonyeokGb").val()		// 권역 추가
		item.hakgundanCd = $("#traininggradeStatusPoint").find("#s_hakgundanCd").val()		// 학군단 추가
		
		// 파라미터 설정
		searchCadetModal.paramItem = item;
		
		// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
		if (item.sagwanNo && all != "all") {
			$("#searchCadetModal").find("#s_sagwanNo").val(item.sagwanNo);
		}

		// 후보생 검색 모달 열기
		openModalPopup("searchCadetModal");
		
		$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
			if (!searchCadetModal.setReturnItem()) return;
			
			item.sagwanNo = searchCadetModal.returnItem.sagwanNo;
			item.kname = searchCadetModal.returnItem.kname;
			item.hakbeon = searchCadetModal.returnItem.hakbeon;
			item.gisu = searchCadetModal.returnItem.gisu;
			item.hakgwaNm = searchCadetModal.returnItem.hakgwaNm;
			item.haknyeon = searchCadetModal.returnItem.haknyeon;
			item.birthDt = searchCadetModal.returnItem.birthDt;
			item.sexNm = searchCadetModal.returnItem.sexNm;
			item.hakgundanNm = searchCadetModal.returnItem.hakgundanNm;
			if (item.stat == "R") item.stat = "U";
			traininggradeStatusPoint.dataView01.updateItem(item.id, item);
			
			var activeRow = traininggradeStatusPoint.grid01.activeRow;
			traininggradeStatusPoint.grid01.scrollRowIntoView(activeRow);
			traininggradeStatusPoint.grid01.setActiveCell(activeRow, 10);	// 입교여부
			
			closeModalPopup("searchCadetModal");
		});
	},

	//---------------------------------------------------
	// 양식다운로드
	//---------------------------------------------------
	downloadForm : function() {
		// 양식다운로드용 그리드 관련 변수
		var downloadFormGrid = null;
		var downloadFormDataView = null;
		var downloadFormOptions = [];
		var downloadFormData = {id: "1", col01: "", col01: "", col03: ""};	// 빈 데이터 한 건 추가
		var downloadFormColumns = [
		  	{id: "col01"	,name: "후보생번호"				,field: "col01"},
		  	{id: "col01"	,name: "입교여부(입교:Y/미입교:N)"	,field: "col01"},
		  	{id: "col03"	,name: "미입교사유"				,field: "col03"},
		];
		
		// 그리드 설정
		downloadFormDataView = new Slick.Data.DataView({ inlineFilters: true });
		downloadFormDataView.addItem(downloadFormData);
		downloadFormGrid = new Slick.Grid("#traininggradeStatusPoint-downloadFormGrid", downloadFormDataView, downloadFormColumns, downloadFormOptions);
		
		var responseData = {
			resultCode: "0",
			paramData: {
				fileName: "과정별대상자리스트",
				columns: downloadFormGrid.getColumns(),
				datas: downloadFormDataView.getItems(),
			},
		};
		exportExcelForGridCallback(responseData);
	},
	
	//---------------------------------------------------
	// 파일선택버튼 실행
	//---------------------------------------------------
	uploadFile : function() {
		$("#traininggradeStatusPoint").find("#uploadFile").trigger("click");
	},
	
	//---------------------------------------------------
	// 엑셀업로드
	//---------------------------------------------------
	uploadExcel : function() {
		var item = $('#traininggradeStatusPoint').find('#searchForm').serializeFormData();
		
		// disabled input 수동 설정
		item.s_gwonyeokGb = $('#traininggradeStatusPoint').find('#s_gwonyeokGb').val();
		item.s_hakgundanCd = $('#traininggradeStatusPoint').find('#s_hakgundanCd').val();

		var regexp = new RegExp("(.*?)\.(xls|xlsx$)");
		var maxSize = 1048576*10; // 10MB
		
		var formData = new FormData();
		var jsonData = item;
		var inputFile = $("#traininggradeStatusPoint").find("#uploadFile");
		var files = inputFile[0].files;
		
		if (files.length == 0) return;
		
		// 확장자, 사이즈 검사
		if(!regexp.test(files[0].name)){
			warningModal.show("확인", "해당 종류의 파일은 업로드할 수 없습니다.");
			return;
		}
		if(files[0].size > maxSize){
			warningModal.show("확인", "파일 용량이 10MB를 초과하였습니다.");
			return;
		}
		
		formData.append("file", files[0]);
		formData.append("jsonData", new Blob([JSON.stringify(jsonData)], {type: "application/json"}));
		
		$.ajax({
			url : contextRoot + "/education/education/training/totalCourse/uploadExcel.do",
			processData : false,
			contentType : false,
			data : formData,
			type : 'POST',
			success : function(responseData){
				//----------------------------------------
				// 세션 종료 체크
				//----------------------------------------
				if (responseData.resultCode == '-9999') {
					dangerModal.show("시스템 알림", responseData.resultMsg);
					$("#dangerModal").find(".confirm").off("click").on("click", function() {
						location.href= contextRoot + "/";
					});	
					return;
				}

				// 결과 메시지 처리
				if (responseData.resultCode == "0") {
					alertModal.show("확인", responseData.resultMsg);
					// 저장 성공이므로 대상자 재조회
					traininggradeStatusPoint.selectList01();
				} else {
					dangerModal.show("확인", responseData.resultMsg);
				}
				
				// 파일 초기화
				$("#traininggradeStatusPoint").find("#uploadFile").val("");
			}
		});
	},
	
	//---------------------------------------------------
	// 입력기간 체크
	//---------------------------------------------------
	allowInputYn : async function(func, param) {
		var item = $('#traininggradeStatusPoint').find('#searchForm').serializeFormData();

		// disabled input 수동 설정
		item.s_gwonyeokGb = $('#traininggradeStatusPoint').find('#s_gwonyeokGb').val();
		item.s_hakgundanCd = $('#traininggradeStatusPoint').find('#s_hakgundanCd').val();

		// 훈련대상자 입력기간 여부 가져오기
		var result = await $.ajax({
			url : contextRoot + "/education/education/training/totalCourse/selectAllowInput.do",
			data : item,
			type : "post",
			dataType : "json"
		});

		//----------------------------------------
		// 세션 종료 체크
		//----------------------------------------
		if (result.resultCode == '-9999') {
			dangerModal.show("시스템 알림", responseData.resultMsg);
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
