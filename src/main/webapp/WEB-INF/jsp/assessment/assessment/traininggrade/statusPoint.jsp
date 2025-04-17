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


<div class="page-content" id="assessmentStatusPoint" style="padding: 0.25rem 3px 3px 3px">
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
	      <input type="hidden" name="s_toesoYn" id="s_toesoYn" value="N"/>
	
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
	                <input class="form-check-input" type="radio" name="s_toesoY" id="s_toesoY" value="Y">
	                <label class="form-check-label" for="s_toesoY">예</label>
	              </div>
	              <div class="form-check form-check-inline mb-0">
	                <input class="form-check-input" type="radio" name="s_toesoY" id="s_toesoN" value="N" checked>
	                <label class="form-check-label" for="s_toesoN">아니오</label>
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
	              <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i> 조회</button>
 				  <button type="button" class="font-14 btn btn-sm btn-outline-primary" id=btnDownloadForm><i class="bx bx-spreadsheet"></i>엑셀</button>	              
	              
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
				<div class="col-sm d-flex" id="assessmentStatusPoint-myContainer01">
					<div id="assessmentStatusPoint-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="assessmentStatusPoint-pagination01" class="tui-pagination"></div>
			</div>
		</div>
	</div>	
	
	<!-- 양식다운로드용 그리드 -->
	<div id="assessmentStatusPoint-downloadFormGrid" class="d-none"></div>
	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".xls,.xlsx," onchange="assessmentStatusPoint.uploadExcel();" />		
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
	assessmentStatusPoint.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#assessmentStatusPoint').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------

	// 권역구분
    $('#assessmentStatusPoint').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
	    ,optionLabel : "전체"
	    ,callbackFunc : function() {
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#assessmentStatusPoint').find('#s_gwonyeokGb').val("");
	    		$('#assessmentStatusPoint').find('#s_gwonyeokGb').attr("disabled", true);	// 비활성화
	    	}
	    }
	});
	// 학군단
    $('#assessmentStatusPoint').find('#s_hakgundanCd').setCommonCodeList({
        url  	     : contextRoot + "/common/selectRntcList.do"
        ,valueField  : 'hakgundanCd'
        ,labelField  : 'hakgundanNm'
        ,s_gwonyeokGb: $('#assessmentStatusPoint').find("#s_gwonyeokGb").val()
        ,sayongYn	 : "Y"
	    ,optionLabel : "전체"
	    ,callbackFunc : function() {
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#assessmentStatusPoint').find('#s_hakgundanCd').val("${LoginUserVO.buseoCd.substring(2)}");
	    		$('#assessmentStatusPoint').find('#s_hakgundanCd').attr("disabled", true);	// 비활성화
	    	}
	    }
	});
	
	// 검색조건: 연도 변경
	 $('#assessmentStatusPoint').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentStatusPoint').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentStatusPoint').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentStatusPoint').find("#s_gwajeongGb").val()
		});
		
		$('#assessmentStatusPoint').find('#s_psDaedae').setNdaeCodeList({
			 daedae_gb     : '01'
		    ,s_year 	   : $('#assessmentStatusPoint').find("#s_year").val()
		    ,s_gwajeongGb  : $('#assessmentStatusPoint').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#assessmentStatusPoint').find("#s_hunryeonChasu").val()
		});
	});  
	
	$('#assessmentStatusPoint').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	     ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentStatusPoint').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#assessmentStatusPoint').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentStatusPoint').find("#s_gwajeongGb").val()
			});
  		} 
	});  
	
	$('#assessmentStatusPoint').find("#s_gwajeongGb").on("change", function(e) {
		$('#assessmentStatusPoint').find('#s_psDaedae').setNdaeCodeList({
			 daedae_gb     : '01'
		    ,s_year 	   : $('#assessmentStatusPoint').find("#s_year").val()
		    ,s_gwajeongGb  : $('#assessmentStatusPoint').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#assessmentStatusPoint').find("#s_hunryeonChasu").val()
		});  
	});		
	
	
	$('#assessmentStatusPoint').find("#s_hunryeonChasu").on("change", function(e) {
		$('#assessmentStatusPoint').find('#s_psDaedae').setNdaeCodeList({
			 daedae_gb     : '01'
		    ,s_year 	   : $('#assessmentStatusPoint').find("#s_year").val()
		    ,s_gwajeongGb  : $('#assessmentStatusPoint').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#assessmentStatusPoint').find("#s_hunryeonChasu").val()
		});  
	});		
	
	// 대대 
	$('#assessmentStatusPoint').find("#s_psDaedae").on("change", function(e) {
		$('#assessmentStatusPoint').find('#s_psJungdae').setNdaeCodeList({
			 daedae_gb     : '02'
		    ,s_year 	   : $('#assessmentStatusPoint').find("#s_year").val()
		    ,s_gwajeongGb  : $('#assessmentStatusPoint').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#assessmentStatusPoint').find("#s_hunryeonChasu").val()
		    ,s_psDaedae    : $('#assessmentStatusPoint').find("#s_psDaedae").val() 	
		   
		}); 
	});		
	
	// 성별
    $('#assessmentStatusPoint').find('#s_sexCd').setCommonCodeList({
	     daeCd  	 : 'CS180'
	    ,sayongYn 	 : "Y"
	    ,optionLabel : "전체"
	    ,callbackFunc : function() {
    	}
	});
	
	// 상벌
    $('#assessmentStatusPoint').find('#s_sangbeolGb').setCommonCodeList({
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
	assessmentStatusPoint.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 후보생 input 엔터키
	$('#assessmentStatusPoint').find("#s_sagwanNo").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) assessmentStatusPoint.searchCadet();
	});
	// 검색조건: 후보생 검색 버튼
	$('#assessmentStatusPoint').find("#s_btnSearchCadet").on("click", function(e) {
		// 소속 검색 실행
		assessmentStatusPoint.searchCadet("all");
	});
	
	$('#assessmentStatusPoint').find("#s_toesoY").on("click", function(e) {
		// 퇴소자  
		$('#assessmentStatusPoint').find("#s_toesoYn").val("Y")
	});	
	
	$('#assessmentStatusPoint').find("#s_toesoN").on("click", function(e) {
		// 퇴소 아님 
		$('#assessmentStatusPoint').find("#s_toesoYn").val("N")
	});	

	// 검색조건: 연도 변경
	$('#assessmentStatusPoint').find('#s_year').on("change", function(e) {
    	// 훈련명 설정
        $('#assessmentStatusPoint').find('#s_chasu').setCommonCodeList({
            url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
            ,valueField  : 'chasu'
            ,labelField  : 'hunryeonNm'
            ,s_year		 : $('#assessmentStatusPoint').find("#s_year").val()
            ,s_gwajeongGb: $('#assessmentStatusPoint').find("#s_gwajeongGb").val()
    	    ,callbackFunc : function() {
    	    	// 훈련기간인 경우
    	    	if ("${trainingSchedule.curYn}" == "Y") $('#assessmentStatusPoint').find('#s_chasu').val("${trainingSchedule.curChasu}");
    	    }
    	});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentStatusPoint').find('#s_gwajeongGb').on("change", function(e) {
    	// 훈련명 설정
        $('#assessmentStatusPoint').find('#s_chasu').setCommonCodeList({
            url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
            ,valueField  : 'chasu'
            ,labelField  : 'hunryeonNm'
            ,s_year		 : $('#assessmentStatusPoint').find("#s_year").val()
            ,s_gwajeongGb: $('#assessmentStatusPoint').find("#s_gwajeongGb").val()
    	    ,callbackFunc : function() {
    	    	// 훈련기간인 경우
    	    	if ("${trainingSchedule.curYn}" == "Y") $('#assessmentStatusPoint').find('#s_chasu').val("${trainingSchedule.curChasu}");
    	    }
    	});
		
		// 학군사관(111) 여부에 따라 disabled 처리
		if ($('#assessmentStatusPoint').find('#s_gwajeongGb').val() == "111") {
			$('#assessmentStatusPoint').find('#s_gwonyeokGb').attr("disabled", false);
			$('#assessmentStatusPoint').find('#s_hakgundanCd').attr("disabled", false);
		} else {
			$('#assessmentStatusPoint').find('#s_gwonyeokGb').val("");
			$('#assessmentStatusPoint').find('#s_hakgundanCd').val("");
			$('#assessmentStatusPoint').find('#s_gwonyeokGb').attr("disabled", true);
			$('#assessmentStatusPoint').find('#s_hakgundanCd').attr("disabled", true);
		}
	});
	// 검색조건: 권역구분 변경
	$('#assessmentStatusPoint').find('#s_gwonyeokGb').on("change", function(e) {
		// 학군단 select 설정
	    $('#assessmentStatusPoint').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/common/selectRntcList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,s_gwonyeokGb: $('#assessmentStatusPoint').find("#s_gwonyeokGb").val()
		    ,optionLabel : "전체"
		});
	});
	// 검색조건: 학군단 변경
	$('#assessmentStatusPoint').find('#s_hakgundanCd').on("change", function(e) {
		// 전체 그리드 초기화
		assessmentStatusPoint.initGridAll();
	});

	// 조회
	$('#assessmentStatusPoint').find("#btnSelect01").on("click", function() {
		assessmentStatusPoint.selectList01();
	});
	// 엑셀 다운로드
	$('#assessmentStatusPoint').find("#btnDownloadForm").on("click", function() {
		assessmentStatusPoint.btnExcel01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentStatusPoint.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentStatusPoint = {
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
		var header = assessmentStatusPoint.grid01.getHeader();
	    var headerColumnWidthDiff = assessmentStatusPoint.grid01.getHeaderColumnWidthDiff();
	    const columns = assessmentStatusPoint.grid01.getColumns();

		var preHeaderPanelElm = assessmentStatusPoint.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${assessmentStatusPoint.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#assessmentStatusPoint").find("#assessmentStatusPoint-myGrid01").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#assessmentStatusPoint").find("#assessmentStatusPoint-myGrid01").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ assessmentStatusPoint.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ assessmentStatusPoint.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ assessmentStatusPoint.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		assessmentStatusPoint.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (assessmentStatusPoint.dataView01) assessmentStatusPoint.dataView01.destroy();
		if (assessmentStatusPoint.grid01) assessmentStatusPoint.grid01.destroy();

		// checkboxSelector 생성
		assessmentStatusPoint.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		assessmentStatusPoint.columns01 = [

		  	{id: "no"				,name: "No."			,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sangbeolDt"		,name: "상벌일자"		,field: "sangbeolDt"	,minWidth: 40	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sagwanNo"			,name: "후보생번호"		,field: "sagwanNo"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},		  	
		  	{id: "kname"			,name: "성명"			,field: "kname"			,minWidth: 30	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "psDaedaeNm"		,name: "교육대대"		,field: "psDaedaeNm"	,minWidth:  120	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyobeon"			,name: "교번"			,field: "gyobeon"		,minWidth: 10	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hakgundanNm"		,name: "학군단"			,field: "hakgundanNm"	,minWidth:  150	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sangbeolJeomsu"	,name: "점수"			,field: "sangbeolJeomsu"	,minWidth: 10	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sangbeolGb"		,name: "상/벌"			,field: "sangbeolGb"		,minWidth:  20	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sangbeolBunryuNm"	,name: "분류"			,field: "sangbeolBunryuNm"	,minWidth: 50	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sangbeolNm"		,name: "내용"			,field: "sangbeolNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentStatusPoint.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentStatusPoint.grid01 = new Slick.Grid("#assessmentStatusPoint-myGrid01", assessmentStatusPoint.dataView01, assessmentStatusPoint.columns01, assessmentStatusPoint.options01);
		assessmentStatusPoint.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		assessmentStatusPoint.grid01.registerPlugin(assessmentStatusPoint.checkboxSelector01);
		
		assessmentStatusPoint.resizer01 = new Slick.Plugins.Resizer({
		 	container: '#assessmentStatusPoint-myContainer01', // DOM element selector, can be an ID or a class name
		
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
		assessmentStatusPoint.grid01.registerPlugin(assessmentStatusPoint.resizer01);
		
	  	// 페이징 처리
	    assessmentStatusPoint.pagination01 = new tui.Pagination('#assessmentStatusPoint-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10,
	    });
	    assessmentStatusPoint.dataView01.setPagingOptions({ pageSize: 20 });
	    assessmentStatusPoint.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			assessmentStatusPoint.grid01.getEditController().commitCurrentEdit();
			assessmentStatusPoint.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

			// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
			assessmentStatusPoint.grid01.setSelectedRows([]);
	    });
		
		// 총 건수 초기화
	    $('#assessmentStatusPoint').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentStatusPoint.createHeaderRow01) assessmentStatusPoint.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentStatusPoint.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentStatusPoint.grid01.updateRowCount();
			assessmentStatusPoint.grid01.render();
			
			// 총 건수 표시
			$('#assessmentStatusPoint').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			assessmentStatusPoint.pagination01.reset(args.itemCount);
		});
		
		assessmentStatusPoint.dataView01.onRowsChanged.subscribe(function (e, args) {
			assessmentStatusPoint.grid01.invalidateRows(args.rows);
			assessmentStatusPoint.grid01.render();
		});
		
		assessmentStatusPoint.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentStatusPoint.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			assessmentStatusPoint.pagination01.movePageTo(1);
		});

		assessmentStatusPoint.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = assessmentStatusPoint.pagination01.getCurrentPage();
			var activeRow = assessmentStatusPoint.grid01.activeRow + (assessmentStatusPoint.pagination01._options.itemsPerPage * (assessmentStatusPoint.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") assessmentStatusPoint.dataView01.items[activeRow].stat = "U";
			
			// 입교여부 변경
			if (args.column.id =="dsIpgyoYn") {
				if (args.item.dsIpgyoYn == "Y") {
					// 입교
					assessmentStatusPoint.dataView01.items[activeRow].dsSayu = "";
				} else {
					// 미입교
					assessmentStatusPoint.dataView01.items[activeRow].dsSayu = "";
					assessmentStatusPoint.dataView01.items[activeRow].gwamokIsuYn = "";
					assessmentStatusPoint.dataView01.items[activeRow].bigo = "";
				}
			}
			// 비고 변경
			if (args.column.id =="bigo") {
				if (args.item.bigo != "") assessmentStatusPoint.dataView01.items[activeRow].gwamokIsuYn = "N";
			}
		});
		
		// 헤더 grouping 관련 다시 그리기
		assessmentStatusPoint.grid01.onRendered.subscribe(function (e, args) {
			assessmentStatusPoint.createHeaderRow01();
		});

		// KeyDown 이벤트 처리
		assessmentStatusPoint.grid01.onKeyDown.subscribe(function (e, args) {
			if (e.keyCode == 13) {
				// 변경사항 반영
				assessmentStatusPoint.grid01.getEditController().commitCurrentEdit();
				var item = assessmentStatusPoint.dataView01.getItem(args.row);
				
				// 후보생 검색 실행
				if (args.cell == 4) assessmentStatusPoint.searchCadet01(item);
			}
		});
		
		// 클릭 이벤트 처리
		assessmentStatusPoint.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			assessmentStatusPoint.grid01.getEditController().commitCurrentEdit();			
			var item = assessmentStatusPoint.dataView01.getItem(args.row);

			// 후보생 검색 버튼
			if (args.cell == 5) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		assessmentStatusPoint.searchCadet01(item, "all");
			  	}
			}
			
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var item = $('#assessmentStatusPoint').find('#searchForm').serializeFormData()

		// disabled input 수동 설정
		item.s_gwonyeokGb = $('#assessmentStatusPoint').find('#s_gwonyeokGb').val();
		item.s_hakgundanCd = $('#assessmentStatusPoint').find('#s_hakgundanCd').val();
		
		item.s_year = $('#assessmentStatusPoint').find('#s_year').val();
		item.s_gwajeongGb = $('#assessmentStatusPoint').find('#s_gwajeongGb').val();
		item.s_chasu = $('#assessmentStatusPoint').find('#s_hunryeonChasu').val();
		item.s_hakbeon = $('#assessmentStatusPoint').find('#s_hakbeon').val();
		item.s_gwonyeokGb = $('#assessmentStatusPoint').find('#s_gwonyeokGb').val();
		item.s_hakgundanCd = $('#assessmentStatusPoint').find('#s_hakgundanCd').val();
		item.s_psdaedae = $('#assessmentStatusPoint').find('#s_psDaedae').val();
		item.s_sangbeolGb = $('#assessmentStatusPoint').find('#s_sangbeolGb').val();
		item.s_sexCd = $('#assessmentStatusPoint').find('#s_sexCd').val();
		item.s_toesoYn = $('#assessmentStatusPoint').find('#s_toesoYn').val();
		
		//console.log("req date : ", item);
		
		// 검색조건: 훈련명
		if (item.s_chasu == "") {
			warningModal.show("확인", "훈련명을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("#assessmentStatusPoint").find("#s_chasu").focus();
			});
			return;
		}
		return new Promise((resolve, reject) => {
			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/traininggrade/selectSb01List.do",
				data : item,
				success : assessmentStatusPoint.selectListCallback01,
	            error: function(xhr, status, error) {
	                reject(error);
	            }				
			};
			ajaxRequest(ajaxOption);
		});		
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentStatusPoint.initGrid01();
		
		//console.log("resultList : ", resultList);
		
		assessmentStatusPoint.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentStatusPoint.data01.length; i++){
			assessmentStatusPoint.data01[i].stat = "R";
			assessmentStatusPoint.data01[i].id = "id_" + i;
			assessmentStatusPoint.data01[i].no = i + 1;
			assessmentStatusPoint.data01[i].sort = (assessmentStatusPoint.data01[i].sort) ? assessmentStatusPoint.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			assessmentStatusPoint.data01[i].btnSearch= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		assessmentStatusPoint.dataView01.beginUpdate();
		assessmentStatusPoint.dataView01.setItems(assessmentStatusPoint.data01);
		assessmentStatusPoint.dataView01.endUpdate();
		
		assessmentStatusPoint.grid01.setFocus();
		assessmentStatusPoint.grid01.invalidate();
	},

	
	//---------------------------------------------------
	// 검색조건 : 후보생 검색
	//---------------------------------------------------
	searchCadet : function(all) {
		// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
		if ($('#assessmentStatusPoint').find('#s_sagwanNo').val().trim() != "" && all != "all") {
			$("#searchCadetModal").find("#s_sagwanNo").val($('#assessmentStatusPoint').find('#s_sagwanNo').val().trim());
		}

		// 후보생 검색 모달 열기
		openModalPopup("searchCadetModal");
		
		$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
			if (!searchCadetModal.setReturnItem()) return;
			
			$('#assessmentStatusPoint').find('#s_sagwanNo').val(searchCadetModal.returnItem.sagwanNo);
			$('#assessmentStatusPoint').find('#s_kname').val(searchCadetModal.returnItem.kname);
			
			closeModalPopup("searchCadetModal");
		});
	},

	//---------------------------------------------------
	// 그리드01 : 후보생 검색
	//---------------------------------------------------
	searchCadet01 : function(item, all) {
		item.gwonyeokGb = $("#assessmentStatusPoint").find("#s_gwonyeokGb").val()		// 권역 추가
		item.hakgundanCd = $("#assessmentStatusPoint").find("#s_hakgundanCd").val()		// 학군단 추가
		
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
			assessmentStatusPoint.dataView01.updateItem(item.id, item);
			
			var activeRow = assessmentStatusPoint.grid01.activeRow;
			assessmentStatusPoint.grid01.scrollRowIntoView(activeRow);
			assessmentStatusPoint.grid01.setActiveCell(activeRow, 10);	// 입교여부
			
			closeModalPopup("searchCadetModal");
		});
	},

	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	btnExcel01 : function() {
		
		console.log("btnExcel01.call ");
		
		
		var item = $('#assessmentStatusPoint').find('#searchForm').serializeFormData()

		// disabled input 수동 설정
		item.s_gwonyeokGb = $('#assessmentStatusPoint').find('#s_gwonyeokGb').val();
		item.s_hakgundanCd = $('#assessmentStatusPoint').find('#s_hakgundanCd').val();
		
		item.s_year = $('#assessmentStatusPoint').find('#s_year').val();
		item.s_gwajeongGb = $('#assessmentStatusPoint').find('#s_gwajeongGb').val();
		item.s_chasu = $('#assessmentStatusPoint').find('#s_hunryeonChasu').val();
		item.s_hakbeon = $('#assessmentStatusPoint').find('#s_hakbeon').val();
		item.s_gwonyeokGb = $('#assessmentStatusPoint').find('#s_gwonyeokGb').val();
		item.s_hakgundanCd = $('#assessmentStatusPoint').find('#s_hakgundanCd').val();
		item.s_psdaedae = $('#assessmentStatusPoint').find('#s_psDaedae').val();
		item.s_sangbeolGb = $('#assessmentStatusPoint').find('#s_sangbeolGb').val();
		item.s_sexCd = $('#assessmentStatusPoint').find('#s_sexCd').val();
		item.s_toesoYn = $('#assessmentStatusPoint').find('#s_toesoYn').val();

	
		console.log("btnExcel01 item : ", item);
		
		// 엑셀다운로드용 그리드 관련 변수
		var downloadExcelGrid = null;
		var downloadExcelDataView = null;
		var downloadExcelOptions = [];
		var downloadExcelData = [];
		var downloadExcelColumns = [
		  	{id: "no"				,name: "No."			,field: "no"	        },
		  	{id: "sangbeolDt"		,name: "상벌일자"		,field: "sangbeolDt"    },
		  	{id: "sagwanNo"			,name: "후보생번호"		,field: "sagwanNo"	    },		  	
		  	{id: "kname"			,name: "성명"			,field: "kname"		    },
		  	{id: "psDaedaeNm"		,name: "교육대대"		,field: "psDaedaeNm"    },
		  	{id: "gyobeon"			,name: "교번"			,field: "gyobeon"	    },
		  	{id: "hakgundanNm"		,name: "학군단"			,field: "hakgundanNm"   },
		  	{id: "sangbeolJeomsu"	,name: "점수"			,field: "sangbeolJeomsu"},
		  	{id: "sangbeolGb"		,name: "상/벌"			,field: "sangbeolGb"	},
		  	{id: "sangbeolBunryuNm"	,name: "분류"			,field: "sangbeolBunryuNm"},
		  	{id: "sangbeolNm"		,name: "내용"			,field: "sangbeolNm"	},
		];
		
		// 그리드 설정
		downloadExcelDataView = new Slick.Data.DataView({ inlineFilters: true });
		downloadExcelGrid = new Slick.Grid("#assessmentStatusPoint-downloadFormGrid", downloadExcelDataView, downloadExcelColumns, downloadExcelOptions);
		
		console.log("btnExcel01 item 2 : ", item);
		return new Promise((resolve, reject) => {
			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/traininggrade/selectSb01List.do",
				data : item,
				success : function (responseData, resultList) {
					downloadExcelData = resultList;
					
					// stat, id, No. 설정
					for (var i = 0; i < downloadExcelData.length; i++){
						downloadExcelData[i].id   = "id_" + i;
						downloadExcelData[i].no   = i + 1;
					}
					downloadExcelDataView.beginUpdate();
					downloadExcelDataView.setItems(downloadExcelData);
					downloadExcelDataView.endUpdate();
					
					// 엑셀 저장
					if (downloadExcelGrid.data.items.length == 0) {
						warningModal.show("확인", "저장할 데이터가 없습니다.");
					} else {
						exportExcelForGrid("상벌점 등록현황", downloadExcelGrid.getColumns(), downloadExcelDataView.getItems(), assessmentStatusPoint.menuInfo);
					}
				},
	            error: function(xhr, status, error) {
	                reject(error);
	            }				
			};
			ajaxRequest(ajaxOption);
		});			
	},	

};
</script>
