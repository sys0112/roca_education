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

<div class="page-content" id="assessmentObjectionMngInstructor" style="padding: 10px 3px 3px 3px">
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
	      <input type="hidden" id="s_psJungdae" name="s_psJungdae" value="">
	
	      <div class="row">
	        <!-- 1칸: 훈련년도, 과정구분 (수평) / 훈련명 -->
	        <div class="col-md-4"> <!-- 1칸 너비를 col-md-3에서 col-md-4로 늘림 -->
	          <!-- 첫 줄: 훈련년도, 과정구분 -->
	          <div class="d-flex align-items-center mb-2">
	            <!-- 훈련년도 -->
	            <div class="d-flex align-items-center me-2">
	              <label class="form-label mb-0 me-2" style="width: 60px;">훈련년도</label>
	              <input type="number" name="s_year" id="s_year" class="form-control form-control-sm text-center" style="width: 80px;" value="${SYSDATE.substring(0, 4)}" />
	            </div>
	            <!-- 과정구분 -->
	            <div class="d-flex align-items-center">
	              <label class="form-label mb-0 me-2" style="width: 60px;">과정구분</label>
	              <select name="s_gwajeongGb" id="s_gwajeongGb" class="form-select form-select-sm" style="width: 120px;"></select>
	            </div>
	          </div>
	
	          <!-- 둘째 줄: 훈련명 -->
	          <div class="d-flex align-items-center">
	            <label class="form-label mb-0 me-2" style="width: 60px;">훈련명</label>
	            <select name="s_hunryeonChasu" id="s_hunryeonChasu" class="form-select form-select-sm" style="width: 120px;"></select>
	          </div>
	        </div>
	
	        <!-- 2칸: 권역구분 / 학군단 -->
	        <div class="col-md-3"> <!-- 2칸 너비 유지 -->
	          <!-- 첫 줄: 권역구분 -->
	          <div class="d-flex align-items-center mb-2">
	            <label class="form-label mb-0 me-2" style="width: 60px;">권역구분</label>
	            <select name="s_gwonyeokGb" id="s_gwonyeokGb" class="form-select form-select-sm" style="width: 120px;"></select>
	          </div>
	
	          <!-- 둘째 줄: 학군단 -->
	          <div class="d-flex align-items-center">
	            <label class="form-label mb-0 me-2" style="width: 60px;">학군단</label>
	            <select name="s_hakgundanCd" id="s_hakgundanCd" class="form-select form-select-sm" style="width: 120px;"></select>
	          </div>
	        </div>
	
	        <!-- 3칸: 성명 / 처리상태 -->
	        <div class="col-md-3"> <!-- 3칸 너비 유지 -->
	          <!-- 첫 줄: 성명 -->
	          <div class="d-flex align-items-center mb-2">
	            <label class="form-label mb-0 me-2" style="width: 60px;">성명</label>
	            <div class="input-group input-group-sm" style="width: 200px;">
	              <input type="text" class="form-control text-center" name="s_sagwanNo" id="s_sagwanNo" placeholder="후보생" />
	              <button type="button" class="btn btn-outline-primary" id="s_btnSearchCadet">검색</button>
	              <input type="text" class="form-control text-center" name="s_kname" id="s_kname" disabled />
	            </div>
	          </div>
	
	          <!-- 둘째 줄: 처리상태 -->
	          <div class="d-flex align-items-center">
	            <label class="form-label mb-0 me-2" style="width: 60px;">처리상태</label>
	            <select name="s_jeongjeongGb" id="s_jeongjeongGb" class="form-select form-select-sm" style="width: 120px;"></select>
	          </div>
	        </div>
	
	        <!-- 4칸: 조회 버튼 -->
	        <div class="col-md-2 d-flex align-items-center justify-content-end"> <!-- 4칸 너비를 col-md-3에서 col-md-2로 줄임 -->
	          <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i> 조회</button>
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
					<div class="ms-1">교내교육 성적이의제기 현황</div>
				</div>
				<div class="col-sm-5 text-end">
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center mb-2">
				<div class="col-sm d-flex" id="assessmentObjectionMngInstructor-myContainer01">
					<div id="assessmentObjectionMngInstructor-myGrid01" class="slick-container alpine-theme"></div>
				</div>
			</div>
			
			
			
<form class="col-sm-12" name="detailForm" id="detailForm">
  <div class="row">
    <!-- a: 성적이의제기 상세내역 -->
    <div class="col-sm-7">
      <h6 class="fw-bold text-primary mb-2"><i class="bx bx-list-ul"></i> 성적이의제기 상세내역</h6>
      <table class="table table-bordered border-secondary-subtle table-sm align-middle text-center">
        <tbody>
          <tr>
            <th class="table-primary">후보생번호</th>
            <td><input type="text" class="form-control form-control-sm text-center" id="sagwanNo" name="sagwanNo" readonly></td>
            <th class="table-primary">성명</th>
            <td><input type="text" class="form-control form-control-sm text-center" id="kname" name="kname" readonly></td>
          </tr>
          <tr>
            <th class="table-primary">생년월일</th>
            <td><input type="text" class="form-control form-control-sm text-center" id="birthDt" name="birthDt" readonly></td>
            <th class="table-primary">학군단</th>
            <td><input type="text" class="form-control form-control-sm text-center" id="hakgundanNm" name="hakgundanNm" readonly></td>
          </tr>
          <tr>
            <th class="table-primary">연락처</th>
            <td><input type="text" class="form-control form-control-sm text-center" id="htel" name="htel" readonly></td>
            <th class="table-primary">교번</th>
            <td><input type="text" class="form-control form-control-sm text-center" id="gyobeon" name="gyobeon" readonly></td>
          </tr>
          <tr>
            <th class="table-primary">일자</th>
            <td><input type="text" class="form-control form-control-sm text-center" id="sincheongDt" name="sincheongDt" readonly></td>
            <th class="table-primary">취득점수</th>
            <td><input type="text" class="form-control form-control-sm text-center" id="befJeomsu" name="befJeomsu" readonly></td>
          </tr>
          <tr>
            <th class="table-primary">상태</th>
            <td colspan="3"><input type="text" class="form-control form-control-sm text-center" id="jeongjeongGbNm" name="jeongjeongGbNm" readonly></td>
          </tr>
          <tr>
            <th class="table-primary align-middle" rowspan="2">이의제기<br/>사유</th>
            <td colspan="3" rowspan="2">
              <textarea class="form-control form-control-sm" rows="4" id="sincheongSayu" name="sincheongSayu" readonly></textarea>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <!-- b: 성적이의제기 처리결과 -->
    <div class="col-sm-5">
      <div class="d-flex justify-content-between align-items-center mb-2">
        <h6 class="fw-bold text-danger mb-0">
          <i class="bx bx-check-circle"></i> 성적이의제기 처리결과
        </h6>
        <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01">
          <i class="bx bx-save"></i> 저장
        </button>
      </div>

      <div class="alert alert-warning p-2">
        ※ 훈육관이 <span class="text-danger fw-bold">'정정완료'</span>로 처리할 경우 반드시 정정점수가 입력되어야 하며,<br/>
        정정완료로 선택한 후 저장할 경우 바로 성적정보가 변경됩니다.
      </div>

      <table class="table table-bordered border-secondary-subtle table-sm text-center align-middle">
        <thead class="table-light">
          <tr>
            <th class="table-primary">처리결과</th>
            <th class="table-primary">정정점수</th>
          </tr>
        </thead>
        <tbody>
          <tr>
            <td>
              <select name="s_jeongjeongGbS" id="s_jeongjeongGbS" class="form-select form-select-sm" style="width: 120px;"></select>
            </td>
            <td>
              <input type="text" class="form-control form-control-sm text-center" id="aftJeomsu" name="aftJeomsu">
            </td>
          </tr>
        </tbody>
      </table>

      <div class="row" style="height: 100px; ">
        <div class="col-sm-3 text-center table-primary fw-bold border d-flex align-items-center justify-content-cen	ter">
          처리내용
        </div>
        <div class="col-sm-9 border d-flex align-items-center">
          <textarea class="form-control form-control-sm border-0 w-100" id="jeongjeongNaeyong" name="jeongjeongNaeyong" rows="4" style="resize: none;"></textarea>
        </div>
      </div>
    </div>
  </div>
</form>


		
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
	assessmentObjectionMngInstructor.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	
	//assessmentObjectionMngInstructor.createHeaderRow01();
	//assessmentObjectionMngInstructor.grid01.resizeCanvas();
	//---------------------------------------------------
	
	// Form select 설정
	//---------------------------------------------------
	
	// 권역구분
    $('#assessmentObjectionMngInstructor').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
	    ,optionLabel : "전체"
	    ,callbackFunc : function() {
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#assessmentObjectionMngInstructor').find('#s_gwonyeokGb').val("");
	    		$('#assessmentObjectionMngInstructor').find('#s_gwonyeokGb').attr("disabled", true);	// 비활성화
	    	}
	    }
	});
	// 학군단
    $('#assessmentObjectionMngInstructor').find('#s_hakgundanCd').setCommonCodeList({
        url  	     : contextRoot + "/common/selectRntcList.do"
        ,valueField  : 'hakgundanCd'
        ,labelField  : 'hakgundanNm'
        ,s_gwonyeokGb: $('#assessmentObjectionMngInstructor').find("#s_gwonyeokGb").val()
        ,sayongYn	 : "Y"
	    ,optionLabel : "전체"
	    ,callbackFunc : function() {
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#assessmentObjectionMngInstructor').find('#s_hakgundanCd').val("${LoginUserVO.buseoCd.substring(2)}");
	    		$('#assessmentObjectionMngInstructor').find('#s_hakgundanCd').attr("disabled", true);	// 비활성화
	    	}
	    }
	});
	
	// 검색조건: 연도 변경
	 $('#assessmentObjectionMngInstructor').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentObjectionMngInstructor').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentObjectionMngInstructor').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentObjectionMngInstructor').find("#s_gwajeongGb").val()
		});
		
		$('#assessmentObjectionMngInstructor').find('#s_psDaedae').setNdaeCodeList({
			 daedae_gb     : '01'
		    ,s_year 	   : $('#assessmentObjectionMngInstructor').find("#s_year").val()
		    ,s_gwajeongGb  : $('#assessmentObjectionMngInstructor').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#assessmentObjectionMngInstructor').find("#s_hunryeonChasu").val()
		});
	});  
	
	$('#assessmentObjectionMngInstructor').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	     ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentObjectionMngInstructor').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#assessmentObjectionMngInstructor').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentObjectionMngInstructor').find("#s_gwajeongGb").val()
			});
  		} 
	});  
	
	$('#assessmentObjectionMngInstructor').find("#s_gwajeongGb").on("change", function(e) {
		$('#assessmentObjectionMngInstructor').find('#s_psDaedae').setNdaeCodeList({
			 daedae_gb     : '01'
		    ,s_year 	   : $('#assessmentObjectionMngInstructor').find("#s_year").val()
		    ,s_gwajeongGb  : $('#assessmentObjectionMngInstructor').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#assessmentObjectionMngInstructor').find("#s_hunryeonChasu").val()
		});  
	});		
	
	
	$('#assessmentObjectionMngInstructor').find("#s_hunryeonChasu").on("change", function(e) {
		$('#assessmentObjectionMngInstructor').find('#s_psDaedae').setNdaeCodeList({
			 daedae_gb     : '01'
		    ,s_year 	   : $('#assessmentObjectionMngInstructor').find("#s_year").val()
		    ,s_gwajeongGb  : $('#assessmentObjectionMngInstructor').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#assessmentObjectionMngInstructor').find("#s_hunryeonChasu").val()
		});  
	});	
	
	
	// 상벌
    $('#assessmentObjectionMngInstructor').find('#s_jeongjeongGb').setCommonCodeList({
	     daeCd  	 : 'AA150'
	    ,sayongYn 	 : "Y"
	    ,soCd		 : "01"
	    ,optionLabel : "전체"
	    ,callbackFunc : function() {
   		}
	});
	
    $('#assessmentObjectionMngInstructor').find('#s_jeongjeongGbS').setCommonCodeList({
	     daeCd  	 : 'AA150'
	    ,sayongYn 	 : "Y"
	    ,item03 	 : "Y"
	    ,callbackFunc : function() {
  		}
	});	
	
	//---------------------------------------------------
	// 검색조건 select 설정
	//---------------------------------------------------
	// 업무구분
	//assessmentObjectionMngInstructor.setSysGb();

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	//assessmentObjectionMngInstructor.roleLevelList = ${roleLevelList};

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentObjectionMngInstructor.initGridAll();
	
	assessmentObjectionMngInstructor.createHeaderRow01();
	assessmentObjectionMngInstructor.grid01.resizeCanvas();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	
	$('#assessmentObjectionMngInstructor').find("#s_sagwanNo").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) assessmentObjectionMngInstructor.searchCadet();
	});	
	// 검색조건: 후보생 검색 버튼
	$('#assessmentObjectionMngInstructor').find("#s_btnSearchCadet").on("click", function(e) {
		// 소속 검색 실행
		assessmentObjectionMngInstructor.searchCadet("all");
	});
	
	
	// 검색조건: 업무구분 변경
	$('#assessmentObjectionMngInstructor').find("#s_sysGb").on("change", function(e) {
		// 상세업무 select 설정
		assessmentObjectionMngInstructor.setEopmuGb();
	});
	// 검색조건: 상세업무 변경
	$('#assessmentObjectionMngInstructor').find("#s_eopmuGb").on("change", function(e) {
		// 프로그램 리스트 조회
		assessmentObjectionMngInstructor.selectList01();
	});	
	
	// 조회
	$('#assessmentObjectionMngInstructor').find("#btnSelect01").on("click", function() {
		assessmentObjectionMngInstructor.selectList01();
	});
	// 엑셀
	$("#assessmentObjectionMngInstructor").find("#btnExcel01").on("click", function() {
		assessmentObjectionMngInstructor.excel01();
	});
	// 신규
	$('#assessmentObjectionMngInstructor').find("#btnAdd01").on("click", function() {
		assessmentObjectionMngInstructor.rowAdd01();
	});
	// 저장
	$('#assessmentObjectionMngInstructor').find("#btnSave01").on("click", function() {
		assessmentObjectionMngInstructor.dataSave01();
	});
	// 삭제
	$('#assessmentObjectionMngInstructor').find("#btnDelete01").on("click", function() {
		assessmentObjectionMngInstructor.rowDelete01();
	});
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var assessmentObjectionMngInstructor = {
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
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 그리드 SelectBox 목록 저장할 변수
	roleLevelList : [],
	
	mergeItem : {},
	
	//---------------------------------------------------
	// Form 요소 변경사항 그리드에 반영
	//---------------------------------------------------
	formDataToGrid : function() {
		// 해당 데이터의 stat="R" 이면 "U"로 변경
		//if ($('#assessmentObjectionMngInstructor').find('#detailForm').find('#stat').val() == "R") $('#assessmentObjectionMngInstructor').find('#detailForm').find('#stat').val('U');

		assessmentRegisterChecklist.dataView02.updateItem($('#assessmentObjectionMngInstructor').find('#detailForm').find('#id').val() , $('#assessmentObjectionMngInstructor').find('#detailForm').serializeFormData());
		assessmentRegisterChecklist.grid02.render();
	},	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = assessmentObjectionMngInstructor.grid01.getHeader();
	    var headerColumnWidthDiff = assessmentObjectionMngInstructor.grid01.getHeaderColumnWidthDiff();
	    const columns = assessmentObjectionMngInstructor.grid01.getColumns();

		var preHeaderPanelElm = assessmentObjectionMngInstructor.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${assessmentObjectionMngInstructor.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#assessmentObjectionMngInstructor").find("#assessmentObjectionMngInstructor-myGrid01").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#assessmentObjectionMngInstructor").find("#assessmentObjectionMngInstructor-myGrid01").find("#" + m.id + "_colspan")[0]);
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
		        //if ( (i==0 && m.headerColspan) || (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup)) {
			    if (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup) {		        	
		        	// 병합 대상 첫번째 컬럼 정보
		        	var info = {"id": m.id, "left": $("#"+ assessmentObjectionMngInstructor.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ assessmentObjectionMngInstructor.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ assessmentObjectionMngInstructor.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	
	//---------------------------------------------------
	// 검색조건 : 후보생 검색
	//---------------------------------------------------
	searchCadet : function(all) {
		// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
		if ($('#assessmentObjectionMngInstructor').find('#s_sagwanNo').val().trim() != "" && all != "all") {
			$("#searchCadetModal").find("#s_sagwanNo").val($('#assessmentObjectionMngInstructor').find('#s_sagwanNo').val().trim());
		}

		// 후보생 검색 모달 열기
		openModalPopup("searchCadetModal");
		
		$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
			if (!searchCadetModal.setReturnItem()) return;
			
			$('#assessmentObjectionMngInstructor').find('#s_sagwanNo').val(searchCadetModal.returnItem.sagwanNo);
			$('#assessmentObjectionMngInstructor').find('#s_kname').val(searchCadetModal.returnItem.kname);
			
			closeModalPopup("searchCadetModal");
		});
	},	
	
	//---------------------------------------------------
	// 그리드01 : 후보생 검색
	//---------------------------------------------------
	searchCadet01 : function(item, all) {
		item.gwonyeokGb = $("#assessmentObjectionMngInstructor").find("#s_gwonyeokGb").val()		// 권역 추가
		item.hakgundanCd = $("#assessmentObjectionMngInstructor").find("#s_hakgundanCd").val()		// 학군단 추가
		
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
			assessmentObjectionMngInstructor.dataView01.updateItem(item.id, item);
			
			var activeRow = assessmentObjectionMngInstructor.grid01.activeRow;
			assessmentObjectionMngInstructor.grid01.scrollRowIntoView(activeRow);
			assessmentObjectionMngInstructor.grid01.setActiveCell(activeRow, 10);	// 입교여부
			
			closeModalPopup("searchCadetModal");
		});
	},	

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		assessmentObjectionMngInstructor.initGrid01();
		//assessmentObjectionMngInstructor.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (assessmentObjectionMngInstructor.dataView01) assessmentObjectionMngInstructor.dataView01.destroy();
		if (assessmentObjectionMngInstructor.grid01) assessmentObjectionMngInstructor.grid01.destroy();

		assessmentObjectionMngInstructor.columns01 = [
		  	{id: "no"				,name: "No"			,field: "no"			,minWidth:  10	,cssClass: "text-center",resizable: false	,sortable: false ,columnGroup: "No"	,columnGroupText: ""},
		  	{id: "sincheongDt"		,name: "신청일자"	,field: "sincheongDt"	,minWidth: 80	,cssClass: "text-center",resizable: false	,sortable: false ,columnGroup: "신청일자"	,columnGroupText: ""},
		  	{id: "sagwanNo"			,name: "후보생번호"	,field: "sagwanNo"		,minWidth:  120	,cssClass: "text-center",resizable: false	,sortable: false ,columnGroup: "후보생번호"	,columnGroupText: ""},
		  	{id: "kname"			,name: "성명"		,field: "kname"			,minWidth:  100	,cssClass: "text-center",resizable: false	,sortable: false ,columnGroup: "성명"	,columnGroupText: ""},
		  	{id: "hakgundanNm"		,name: "학군단"		,field: "hakgundanNm"	,minWidth:  120	,cssClass: "text-center",resizable: false	,sortable: false ,columnGroup: "학군단"	,columnGroupText: ""},
		  	{id: "gwamokNm"			,name: "과목명"		,field: "gwamokNm"		,minWidth: 120	,cssClass: ""			,resizable: false	,sortable: false ,columnGroup: "과목명"	,columnGroupText: ""},
		  	{id: "sebuGwajeNm"		,name: "훈련과제"	,field: "sebuGwajeNm"	,minWidth: 120	,cssClass: ""			,resizable: false	,sortable: false ,columnGroup: "훈련과제"	,columnGroupText: ""},
		  	{id: "befJeomsu"		,name: "원점수"		,field: "befJeomsu"		,minWidth: 40	,cssClass: "text-center",resizable: false	,sortable: false ,columnGroup: "취득점수"	,columnGroupText: "취득점수"	,headerColspan: true },
		  	{id: "jjAftJeomsu"		,name: "정정점수"	,field: "jjAftJeomsu"	,minWidth: 40	,cssClass: "text-center",resizable: false	,sortable: false ,columnGroup: "취득점수"	,columnGroupText: "취득점수"	,headerColspan: true },
		  	{id: "userNm"			,name: "확인자"		,field: "userNm"		,minWidth:  120	,cssClass: "text-center",resizable: false	,sortable: false ,columnGroup: "확인자"	,columnGroupText: ""},
		  	{id: "jeongjeongGbNm"	,name: "진행"		,field: "jeongjeongGbNm",minWidth:  120	,cssClass: "text-center",resizable: false	,sortable: false ,columnGroup: "진행"	,columnGroupText: ""},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentObjectionMngInstructor.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentObjectionMngInstructor.grid01 = new Slick.Grid("#assessmentObjectionMngInstructor-myGrid01", assessmentObjectionMngInstructor.dataView01, assessmentObjectionMngInstructor.columns01, assessmentObjectionMngInstructor.options01);
		assessmentObjectionMngInstructor.grid01.setSelectionModel(new Slick.RowSelectionModel());

		//var detailAreaHeight = $('#assessmentObjectionMngInstructor').find('#detailArea').height();
		assessmentObjectionMngInstructor.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#assessmentObjectionMngInstructor-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 300, //  + detailAreaHeight,  // defaults to 20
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
		assessmentObjectionMngInstructor.grid01.registerPlugin(assessmentObjectionMngInstructor.resizer01);
	  	
		// 총 건수 초기화
	    $('#assessmentObjectionMngInstructor').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentObjectionMngInstructor.createHeaderRow01) assessmentObjectionMngInstructor.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentObjectionMngInstructor.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentObjectionMngInstructor.grid01.updateRowCount();
			assessmentObjectionMngInstructor.grid01.render();
			
			// 총 건수 표시
			$('#assessmentObjectionMngInstructor').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		assessmentObjectionMngInstructor.dataView01.onRowsChanged.subscribe(function (e, args) {
			assessmentObjectionMngInstructor.grid01.invalidateRows(args.rows);
			assessmentObjectionMngInstructor.grid01.render();
		});
		
		assessmentObjectionMngInstructor.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentObjectionMngInstructor.dataView01.sort(comparer, args.sortAsc);
		});

		assessmentObjectionMngInstructor.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentObjectionMngInstructor.dataView01.items[args.row].stat = "U";
		});
		
		assessmentObjectionMngInstructor.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = assessmentObjectionMngInstructor.dataView01.getItem(args.rows[0]);
	    	
			// 현재 Row의 상세정보 표출
			$('#assessmentObjectionMngInstructor').find('#detailForm').setDataToForm(item);
	    	// 역할 리스트 조회
		    assessmentObjectionMngInstructor.selectList02(item);
		});
		
		// 헤더 grouping 관련
		assessmentObjectionMngInstructor.grid01.onRendered.subscribe(function (e, args) {
			assessmentObjectionMngInstructor.createHeaderRow01();
		});		
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (assessmentObjectionMngInstructor.dataView02) assessmentObjectionMngInstructor.dataView02.destroy();
		if (assessmentObjectionMngInstructor.grid02) assessmentObjectionMngInstructor.grid02.destroy();

		assessmentObjectionMngInstructor.columns02 = [
		  	{id: "roleCd"		,name: "역할코드"		,field: "roleCd"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "roleNm"		,name: "역할명칭"		,field: "roleNm"		,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentObjectionMngInstructor.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentObjectionMngInstructor.grid02 = new Slick.Grid("#assessmentObjectionMngInstructor-myGrid02", assessmentObjectionMngInstructor.dataView02, assessmentObjectionMngInstructor.columns02, assessmentObjectionMngInstructor.options02);
		assessmentObjectionMngInstructor.grid02.setSelectionModel(new Slick.RowSelectionModel());

		assessmentObjectionMngInstructor.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#assessmentObjectionMngInstructor-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		assessmentObjectionMngInstructor.grid02.registerPlugin(assessmentObjectionMngInstructor.resizer02);
		
		// 총 건수 초기화
	    $('#assessmentObjectionMngInstructor').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentObjectionMngInstructor.createHeaderRow02) assessmentObjectionMngInstructor.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentObjectionMngInstructor.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentObjectionMngInstructor.grid02.updateRowCount();
			assessmentObjectionMngInstructor.grid02.render();
			
			// 총 건수 표시
			$('#assessmentObjectionMngInstructor').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		assessmentObjectionMngInstructor.dataView02.onRowsChanged.subscribe(function (e, args) {
			assessmentObjectionMngInstructor.grid02.invalidateRows(args.rows);
			assessmentObjectionMngInstructor.grid02.render();
		});
		
		assessmentObjectionMngInstructor.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentObjectionMngInstructor.dataView02.sort(comparer, args.sortAsc);
		});

		assessmentObjectionMngInstructor.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentObjectionMngInstructor.dataView02.items[args.row].stat = "U";
		});
		
		assessmentObjectionMngInstructor.grid02.onClick.subscribe(function (e, args) {
			var item = assessmentObjectionMngInstructor.dataView02.getItem(args.row);
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var item = $('#assessmentObjectionMngInstructor').find('#searchForm').serializeFormData()

		// disabled input 수동 설정
		item.s_gwonyeokGb = $('#assessmentObjectionMngInstructor').find('#s_gwonyeokGb').val();
		item.s_hakgundanCd = $('#assessmentObjectionMngInstructor').find('#s_hakgundanCd').val();
		
		item.s_year = $('#assessmentObjectionMngInstructor').find('#s_year').val();
		item.s_gwajeongGb = $('#assessmentObjectionMngInstructor').find('#s_gwajeongGb').val();
		item.s_chasu = $('#assessmentObjectionMngInstructor').find('#s_hunryeonChasu').val();
		item.s_hakbeon = $('#assessmentObjectionMngInstructor').find('#s_hakbeon').val();
		item.s_gwonyeokGb = $('#assessmentObjectionMngInstructor').find('#s_gwonyeokGb').val();
		item.s_hakgundanCd = $('#assessmentObjectionMngInstructor').find('#s_hakgundanCd').val();

		
		//console.log("req date : ", item);
		
		// 검색조건: 훈련명
		if (item.s_chasu == "") {
			warningModal.show("확인", "훈련명을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("#assessmentObjectionMngInstructor").find("#s_chasu").focus();
			});
			return;
		}
		return new Promise((resolve, reject) => {
			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/grade/selectObjectionMngInstructorList.do",
				data : item,
				success : assessmentObjectionMngInstructor.selectListCallback01,
	            error: function(xhr, status, error) {
	                reject(error);
	            }				
			};
			ajaxRequest(ajaxOption);
		});	
		
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentObjectionMngInstructor.initGrid01();
		
		//console.log("resultList : ", resultList);
		
		assessmentObjectionMngInstructor.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentObjectionMngInstructor.data01.length; i++){
			assessmentObjectionMngInstructor.data01[i].stat = "R";
			assessmentObjectionMngInstructor.data01[i].id = "id_" + i;
			assessmentObjectionMngInstructor.data01[i].no = i + 1;
			assessmentObjectionMngInstructor.data01[i].sort = (assessmentObjectionMngInstructor.data01[i].sort) ? assessmentObjectionMngInstructor.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			assessmentObjectionMngInstructor.data01[i].btnSearch= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		assessmentObjectionMngInstructor.dataView01.beginUpdate();
		assessmentObjectionMngInstructor.dataView01.setItems(assessmentObjectionMngInstructor.data01);
		assessmentObjectionMngInstructor.dataView01.endUpdate();
		
		assessmentObjectionMngInstructor.grid01.setFocus();
		assessmentObjectionMngInstructor.grid01.invalidate();
	},
	checkValid02 : function(item) {
		
		
		return new Promise((resolve, reject) => {	
			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/grade/selectHwakjeongCountByGwamok.do",
				data : item,
				success : assessmentObjectionMngInstructor.callvalid02Callback,
	            error: function(xhr, status, error) {
	                reject(error);
	            }				
			};
			ajaxRequest(ajaxOption);
		});			

		
	},
	callvalid02Callback : function(responseData, resultList) {
		
		
		var item = assessmentObjectionMngInstructor.mergeItem;
		
//		const merged = { ...a, ...b };
		var cnt = responseData.count;
		if( cnt > 0 ) {
			warningModal.show("확인", "[성적확인 및 평가실 제출]에서 최종제출된 과목입니다.");
		}
		
		if (item.jeongjeongGbS == null || item.jeongjeongGbS.trim() === "") {
			warningModal.show("확인", "처리결과를 선택하세요.");
			return false;
		}	
		
		if (item.jeongjeongNaeyong == null || item.jeongjeongNaeyong.trim() === "") {
			warningModal.show("확인", "처리내용을 입력하세요.");
			return false;
		}	
		
		// 정정필요일 경우
		if (item.jeongjeongGbS == '02' || item.jeongjeongGbS == '04'){
			if (item.aftJeomsu.length == 0 || item.aftJeomsu == 0){
				warningModal.show("확인", "(변경) 정정 점수를 입력하세요.");
				return;
			}

			if (item.orgBaejeom < item.aftJeomsu){
				warningModal.show("확인", "해당 세부과제의 배점을 초과할 수 없습니다.\n - 세부과제 배점 : " + item.orgBaejeom);
				return;
			}
		}

		console.log("callvalid02Callback st: responseData ", responseData.count);
			
		console.log("callvalid02Callback st: resultList ", resultList);
	},
	
	
	// 그리드에서 클릭발생시 호출 
	selectList02 : function(item) {
		
		
		// 정정없음 또는 정정완료일 경우 수정 불가
		/*
		if (List1.JEONGJEONG_GB = '03' or List1.JEONGJEONG_GB = '04'){
			Disable f11.Btn_Save;
			Disable Form1.JEONGJEONG_GB_S, Form1.AFT_JEOMSU, Form1.JEONGJEONG_NAEYONG;
		}
		else {
			Enable f11.Btn_Save;
			Enable Form1.JEONGJEONG_GB_S, Form1.JEONGJEONG_NAEYONG;
				
			if (List1.JEONGJEONG_GB = '04' or List1.JEONGJEONG_GB = '02') {
				Enable Form1.AFT_JEOMSU;
			}
			else {
				Form1.AFT_JEOMSU = 0;
				Disable Form1.AFT_JEOMSU;
			}	
		}
		*/
		

	
	
		console.log("selectList02 : ", item);
		
		assessmentObjectionMngInstructor.mergeItem = item;
		
		assessmentObjectionMngInstructor.callvalid02(assessmentObjectionMngInstructor.mergeItem);
		
		return new Promise((resolve, reject) => {	
			var ajaxOption = {
					url : contextRoot + "/assessment/assessment/grade/selectObjectionMngInstructorDetailInfo.do",
					data : item,
					success : assessmentObjectionMngInstructor.selectListCallback02,
		            error: function(xhr, status, error) {
		                reject(error);
		            }				
				};
				ajaxRequest(ajaxOption);
			});	
	},
	selectListCallback02 : function(responseData, resultList) {
		
//		const merged = { ...a, ...b };
			
		console.log("selectListCallback02 st: ", resultList[0]);
		assessmentObjectionMngInstructor.mergeItem = { ...assessmentObjectionMngInstructor.mergeItem, ... resultList[0]};
		
		// 현재 Row의 상세정보 표출
		$('#assessmentObjectionMngInstructor').find('#detailForm').setDataToForm(assessmentObjectionMngInstructor.mergeItem);
    	// 역할 리스트 조회
	   // assessmentObjectionMngInstructor.selectList02(item);
	
		console.log("selectListCallback02 ed: ", assessmentObjectionMngInstructor.mergeItem);
		
		assessmentObjectionMngInstructor.selectDetailSe(assessmentObjectionMngInstructor.mergeItem);

	},
	// 그리드에서 클릭발생시 호출 
	selectDetailSe : function(item) {
	
		console.log("selectDetailSe : ", item);
		
		assessmentObjectionMngInstructor.mergeItem = item; 
		
		return new Promise((resolve, reject) => {	
			var ajaxOption = {
					url : contextRoot + "/assessment/assessment/grade/selectObjectionMngInstructorDetailInfoSE.do",
					data : item,
					success : assessmentObjectionMngInstructor.selectListCallbackSe02,
		            error: function(xhr, status, error) {
		                reject(error);
		            }				
				};
				ajaxRequest(ajaxOption);
			});	
	},
	selectListCallbackSe02 : function(responseData, resultList) {
		
//		const merged = { ...a, ...b };
			
		console.log("selectListCallbackSe02 st: ", resultList[0]);
		assessmentObjectionMngInstructor.mergeItem = { ...assessmentObjectionMngInstructor.mergeItem, ... resultList[0]};
		
		// 현재 Row의 상세정보 표출
		$('#assessmentObjectionMngInstructor').find('#detailForm').setDataToForm(assessmentObjectionMngInstructor.mergeItem);
    	// 역할 리스트 조회
	   // assessmentObjectionMngInstructor.selectList02(item);
	
		console.log("selectListCallbackSe02 ed: ", assessmentObjectionMngInstructor.mergeItem);
		
		$("#assessmentObjectionMngInstructor").find("#s_jeongjeongGbS").val(assessmentObjectionMngInstructor.mergeItem.jeongjeongGbS);
		
	},	

	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		var activeRow = assessmentObjectionMngInstructor.grid01.activeRow;
		var item = {
				stat		: "C",
				id			: "id_" + (new Date()).getTime(),
				sayongYn	: "Y",
				menuLevel	: "0",
				roleLevel	: "",
				eopmuCd		: $('#assessmentObjectionMngInstructor').find("#s_eopmuGb").val(),
				eopmuGb		: $('#assessmentObjectionMngInstructor').find("#s_sysGb").val(),
				};
		
		if (assessmentObjectionMngInstructor.dataView01.items.length == 0) {
			item.menuCd = $('#assessmentObjectionMngInstructor').find("#s_eopmuGb").val() + "0000";
			item.menuLevel = "0";
		}
		assessmentObjectionMngInstructor.dataView01.beginUpdate();
		// 그리드 현재 Row의 다음 행에 삽입
		assessmentObjectionMngInstructor.dataView01.insertItem(activeRow + 1, item);
		assessmentObjectionMngInstructor.dataView01.endUpdate();

		assessmentObjectionMngInstructor.grid01.setFocus();
		assessmentObjectionMngInstructor.grid01.invalidate();
		
		// 새로 삽입한 Row로 이동
		assessmentObjectionMngInstructor.grid01.scrollRowIntoView(activeRow + 1);
		assessmentObjectionMngInstructor.grid01.setActiveCell(activeRow + 1, 0);
		
		// detailForm에 값 표출
		$('#assessmentObjectionMngInstructor').find('#detailForm').setDataToForm(assessmentObjectionMngInstructor.dataView01.items[activeRow + 1]);
	},

	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (assessmentObjectionMngInstructor.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (assessmentObjectionMngInstructor.grid01.activeRow === undefined || assessmentObjectionMngInstructor.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			assessmentObjectionMngInstructor.grid01.getEditController().commitCurrentEdit();
			
			var activeRow = assessmentObjectionMngInstructor.grid01.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (assessmentObjectionMngInstructor.grid01.data.items[activeRow].stat == "C") {
				assessmentObjectionMngInstructor.dataView01.deleteItem(assessmentObjectionMngInstructor.grid01.data.items[activeRow].id);
				assessmentObjectionMngInstructor.grid01.invalidate();

				// 활성 Row 데이터 detailForm에 값 표출
				if (activeRow == assessmentObjectionMngInstructor.dataView01.items.length) activeRow--;
				assessmentObjectionMngInstructor.grid01.scrollRowIntoView(activeRow);
				assessmentObjectionMngInstructor.grid01.setActiveCell(activeRow, 0);
				$('#assessmentObjectionMngInstructor').find('#detailForm').setDataToForm(assessmentObjectionMngInstructor.dataView01.items[activeRow]);
				return;
			}
			
			// 사용중 코드 확인
			if (assessmentObjectionMngInstructor.grid01.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 프로그램ID는 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + assessmentObjectionMngInstructor.grid01.data.items[activeRow].menuNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/menu/programMng/deleteProgram.do",
					data : assessmentObjectionMngInstructor.grid01.data.items[activeRow],
					success : assessmentObjectionMngInstructor.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			assessmentObjectionMngInstructor.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		assessmentObjectionMngInstructor.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!assessmentObjectionMngInstructor.checkValid02(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		
		

		confirmModal.show("저장확인", "성적이의제기 처리내역을 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/menu/programMng/saveProgram.do",
				data : {"dataList": JSON.stringify(data)},
				success : assessmentObjectionMngInstructor.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			assessmentObjectionMngInstructor.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = assessmentObjectionMngInstructor.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			assessmentObjectionMngInstructor.grid01.scrollRowIntoView(items.length - 1);
			assessmentObjectionMngInstructor.grid01.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 프로그램ID
				if (items[i].menuCd == null || items[i].menuCd.trim() === "") {
					warningModal.show("확인", "프로그램ID를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						assessmentObjectionMngInstructor.grid01.scrollRowIntoView(i);
						assessmentObjectionMngInstructor.grid01.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#assessmentObjectionMngInstructor').find('#detailForm').setDataToForm(items[i]);
					});
					return false;
				}
				// Level
				if (items[i].menuLevel == null || items[i].menuLevel === "") {
					warningModal.show("확인", "Level을 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						assessmentObjectionMngInstructor.grid01.scrollRowIntoView(i);
						assessmentObjectionMngInstructor.grid01.setActiveCell(i, 1);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#assessmentObjectionMngInstructor').find('#detailForm').setDataToForm(items[i]);
					});
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},

};
</script>