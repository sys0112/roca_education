<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%-- 오늘날짜 yyyy-MM-dd --%>
<c:set var="now" value="<%=new java.util.Date()%>" />
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" />
</c:set>

<!-- 평가 과목, 과제, 세부과제 복사 모달 -->
<jsp:include page="./popup/submitRegisterTraining.jsp" />

<div class="page-content gap-2" id="assessmentRegisterTraining"
	style="padding: 0.25rem 3px 3px 3px">
	<!--breadcrumb-->
	<div class="page-breadcrumb d-none d-sm-flex align-items-center mb-1">
		<div class="">
			<nav aria-label="breadcrumb">
				<ol class="breadcrumb mb-0 p-0">
					<li class="breadcrumb-item" style="font-size: 14px;"><i
						class="bx bx-home-alt"></i></li>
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
		<div class="card-body d-flex flex-row gap-4" style="padding: 8px;">
			<!-- 좌측 -->
			<div class="d-flex flex-column align-items-left gap-2">
				<!-- 윗줄 -->
				<div class="d-flex flex-column gap-2 w-80">
					<div
						class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
						<div class="col-4 d-flex gap-2">
							<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
							<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
							</select>
							<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="기수 선택"></select>
						</div>
						<div class="d-flex align-items-center gap-2 flex-fill">
							<input type="text" class="form-control form-control-sm" name="s_userId" id="s_userId" placeholder="사용자아이디" title="사용자아이디">
							<button type="button" class="btn btn-sm btn-outline-primary" id="s_btnSearchUser">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" name="s_userNm" id="s_userNm" placeholder="사용자이름" title="사용자이름" readonly disabled tabindex="-1">
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div
					class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-4 d-flex gap-2">
						<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
						<select class="form-select form-select-sm" name="s_jungdaeGb" id="s_jungdaeGb" title="중대 선택"></select>
					</div>
					<div class="d-flex flex-row col-4 flex-fill gap-2">
						<div class="d-flex align-items-center gap-2 flex-fill">
							<input type="text" class="form-control form-control-sm" name="s_gwamokCd" id="s_gwamokCd" placeholder="과목코드" title="과목코드">
							<button type="button" class="btn btn-sm btn-outline-primary" id="s_btnSearchGwamok">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" name="s_gwamokNm" id="s_gwamokNm" placeholder="과목타이틀" title="과목타이틀" readonly disabled tabindex="-1">
						</div>
					</div>
				</div>
			</div>
			<!-- 조회 버튼 영역 -->
			<div class="d-flex align-items-start">
				<button type="button" class="btn btn-sm btn-outline-primary"
					id="btnSelect01">
					<i class="bx bx-search"></i> 조회
				</button>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-7">
					<div class="row align-items-center mb-2">
						<div class="col-sm-7 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">과목별 세부과제( 성적입력할 과제를 더블클릭하세요 )</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="assessmentRegisterTraining-myContainer01">
							<div id="assessmentRegisterTraining-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-5">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">등급조회</div>
						</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12" id="assessmentRegisterTraining-myContainer02">
							<div id="assessmentRegisterTraining-myGrid02" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-12">
					<!-- 그리드와 동기화할 폼 영역 -->
					<div class="row align-items-center" id="detailArea">
						<form class="col-sm-12" name="detailForm" id="detailForm">
							<input type="hidden" name="id" id="id" />
							<input type="hidden" name="stat" id="stat" />
							<!-- SQL 모든 컬럼 존재해야 함 -->
							<input type="hidden" name="nyeondo" id="nyeondo" />
							<input type="hidden" name="gwajeongGb" id="gwajeongGb" />
							<input type="hidden" name="chasu" id="chasu" />
							<input type="hidden" name="jungdaeCd" id="jungdaeCd" />
							<input type="hidden" name="gwamokCd" id="gwamokCd" />
							<input type="hidden" name="gwajeCd" id="gwajeCd" />
							<input type="hidden" name="sebugwajeCd" id="sebugwajeCd" />
							<input type="hidden" name="" id="" />
							<table class="table table-bordered border-secondary-subtle text-center align-middle">
								  <tr>
								    <!-- 평가내용 (좌측 세 줄 전체 차지) -->
								    <td class="table-primary" rowspan="3" style="width: 120px;">평가내용</td>
								    <td rowspan="3" colspan="5" style="width: 400px;">
								      <textarea class="form-control form-control-sm" name="pyeonggaNaeyong" id="pyeonggaNaeyong" rows="5"></textarea>
								    </td>
								
								    <!-- 1줄: 과제특성 -->
								    <td class="table-primary">과제특성</td>
								    <td colspan="5" class="text-start">
								      <c:forEach var="item" items="${gwajeTeukseongList}">
								        <input type="checkbox" class="form-check-input" name="gwajeTeukseong" id="gwajeTeukseong${item.code}" value="${item.code}" />
								        <label class="form-check-label" for="gwajeTeukseong${item.code}">${item.name}&nbsp;&nbsp;</label>
								      </c:forEach>
								    </td>
								    
								  </tr>
								  <tr>
								    <!-- 2줄: 가감점사용, 평가배점, 평가방법 -->
								    <td class="table-primary">평가배점</td>
								    <td>
								      <input type="text" class="form-control form-control-sm num-only text-center" name="baejeom" id="baejeom" />
								    </td>
								    <td class="table-primary">평가방법</td>
								    <td>
								      <select class="form-select form-select-sm" name="pyeonggaMethod" id="pyeonggaMethod"></select>
								    </td>
								    <td class="table-primary">가감점사용</td>
								    <td colspan="11" class="text-start">
								      <c:forEach var="item" items="${gamjeomYnList}">
								        <input type="checkbox" class="form-check-input" name="gamjeomYn" id="gamjeomYn${item.code}" value="${item.code}" />
								        <label class="form-check-label" for="gamjeomYn${item.code}">${item.name}&nbsp;&nbsp;</label>
								      </c:forEach>
								    </td>
								  </tr>
								  <tr>
								    <!-- 3줄: 평가구분, 입력방법, 가감점기준 -->
								    <td class="table-primary">평가구분</td>
								    <td>
								      <select class="form-select form-select-sm" name="pyeonggaGb" id="pyeonggaGb"></select>
								    </td>
								    <td class="table-primary">입력방법</td>
								    <td>
								      <select class="form-select form-select-sm" name="inputMethod" id="inputMethod"></select>
								    </td>
								    <td class="table-primary">가감점기준</td>
								    <td>
								      <input type="text" class="form-control form-control-sm num-only text-center" name="gamjeomTypeNm" id="gamjeomTypeNm" />
								    </td>
								    <td colspan="5"></td> <!-- 빈 셀 정렬 맞춤용 -->
								  </tr>
							</table>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!--<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center">
				  <div class="col-sm-1">
					<select class="form-select form-select-sm" name="s_d" id="s_d" title="교육대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_j" id="s_j" title="중대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_s" id="s_s" title="소대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_b" id="s_b" title="분대 선택"></select>								
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_jechulYn" id="s_jechulYn" title="제출여부 선택"></select>								
				</div>
				<div class="d-flex flex-row col-4 flex-fill gap-2">
					<c:forEach var="item" items="${s_yeoloeYnList}">
						<input type="radio" class="form-check-input" name="s_yeoloeYn" id="s_yeoloeYn${item.code}" value="${item.code}" />
						<label class="form-check-label" for="s_yeoloeYn${item.code}">${item.name}&nbsp;&nbsp;</label>
					</c:forEach>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="btn btn-sm btn-outline-primary"
						id="btnSelect02">
						<i class="bx bx-search"></i> 조회
					</button>
				</div>
			</div>
		</div>
	</div>-->
	
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-12">
					<div class="row align-items-center mb-2">
						<div class="col-sm-auto d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">후보생별 성적입력</div>
						</div>
						<div class="col-sm-auto">
							<select class="form-select form-select-sm" name="s_balue01" id="s_balue01" title="등급 선택"></select>
						</div>
						<div class="col-sm-auto">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnApply01"><i class="bx bx-check-square"></i>일괄적용</button>
						</div>
						<div class="col-sm-auto">
							<select class="form-select form-select-sm" name="s_balue02" id="s_balue02" title="가감점 선택"></select>
						</div>
						<div class="col-sm-auto">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnApply02"><i class="bx bx-check-square"></i>일괄적용</button>
						</div>
						<div class="col-sm-auto">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-eraser"></i>삭제</button>		
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnPublic02"><i class="bx bx-check-square"></i>공개</button>							
						</div>
						<div class="col-sm text-end" id="rowCnt03">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12" id="assessmentRegisterTraining-myContainer03">
							<div id="assessmentRegisterTraining-myGrid03" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>



<script>	
$(document).ready(function() {
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	assessmentRegisterTraining.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();
	
	
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분 
	$('#assessmentRegisterTraining').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentRegisterTraining').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#assessmentRegisterTraining').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	// 훈련구분
    $('#assessmentRegisterTraining').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#assessmentRegisterTraining').find('#s_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#assessmentRegisterTraining').find("#s_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
			});
   		}
	});
	$('#assessmentRegisterTraining').find('#s_balue02').setCommonCodeList({
	     daeCd  	 : 'AA140'
	    ,sayongYn 	 : "Y"
	});
	//---------------------------------------------------
	// Form select 설정 
	//---------------------------------------------------
	// 평가방법
	$('#assessmentRegisterTraining').find('#pyeonggaMethod').setCommonCodeList({
	     daeCd  	 : 'AA020'
	    ,sayongYn 	 : "Y"
	});
	// 평가구분
	$('#assessmentRegisterTraining').find('#pyeonggaGb').setCommonCodeList({
	     daeCd  	 : 'AA050'
	    ,sayongYn 	 : "Y"
	});
	// 입력방법
	$('#assessmentRegisterTraining').find('#inputMethod').setCommonCodeList({
	     daeCd  	 : 'AA030'
	    ,sayongYn 	 : "Y"
	});
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	assessmentRegisterTraining.gajeomCdList = ${gajeomCdList};
	//assessmentRegisterTraining.rankHwanSanList = ${rankHwanSanList};
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentRegisterTraining.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 사용자 input 엔터키
	$('#assessmentRegisterTraining').find("#s_userId").on("keydown", function(e) {
		// 사용자검색 실행
		if (e.keyCode == 13) assessmentRegisterTraining.searchUser();
	});
	$('#assessmentRegisterTraining').find("#s_gwamokCd").on("keydown", function(e) {
		// 사용자검색 실행
		if (e.keyCode == 13) assessmentRegisterTraining.searchSubject();
	});
	// 검색조건: 사용자 검색 버튼
	$('#assessmentRegisterTraining').find("#s_btnSearchUser").on("click", function(e) {
		// 사용자검색 실행
		assessmentRegisterTraining.searchUser();
	});
	$('#assessmentRegisterTraining').find("#s_btnSearchGwamok").on("click", function(e) {
		// 사용자검색 실행
		assessmentRegisterTraining.searchSubject();
	});
	$('#assessmentRegisterTraining').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterTraining').find('#s_hunryeonChasu').setCommonCodeList({
	    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentRegisterTraining').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentRegisterTraining').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterTraining').find('#s_hunryeonChasu').setCommonCodeList({
	    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentRegisterTraining').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 교육대 변경
	$('#assessmentRegisterTraining').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#assessmentRegisterTraining').find('#s_jungdaeGb').setCommonCodeList({
	    	daeCd       : 'EE160'
    	    ,sayongYn	 : 'Y'
   	    	,item01      : $('#assessmentRegisterTraining').find("#s_hunryeonGb").val()
    	    ,optionLabel : "중대 선택"
		});
	});
	// 조회 
	$('#assessmentRegisterTraining').find("#btnSelect01").on("click", function() {
		assessmentRegisterTraining.selectList01();
	});
	//$('#assessmentRegisterTraining').find("#btnSelect02").on("click", function() {
	//	assessmentRegisterTraining.selectList03();
	//});
	$('#assessmentRegisterTraining').find("#btnSave02").on("click", function() {
		assessmentRegisterTraining.dataSave02();
	});
	$('#assessmentRegisterTraining').find("#btnDelete02").on("click", function() {
		assessmentRegisterTraining.dataDelete02();
	});
	$('#assessmentRegisterTraining').find("#btnPublic02").on("click", function() {
		assessmentRegisterTraining.public02();
	});
	// 일관적용
	$('#assessmentRegisterTraining').find("#btnApply01").on("click", function() {
		assessmentRegisterTraining.rowApply01();
	});
	// 일관적용
	$('#assessmentRegisterTraining').find("#btnApply02").on("click", function() {
		assessmentRegisterTraining.rowApply02();
	});
});
//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentRegisterTraining = {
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
			editable: true,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		},
		options02 : {
			editable: true,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		},
		options03 : {
			editable: true,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight * 2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
			createPreHeaderPanel: true,	
		},
		
		// 그리드 SelectBox 목록 저장할 변수
		gajeomCdList : [],
		rankHwanSanList : [],
		// 체크박스 행 선택기 할당 변수
		checkboxSelector01 : null,
		
		//---------------------------------------------------
		// 헤더 Grouping 함수
		//---------------------------------------------------
		createHeaderRow01 : function() {
			var header = assessmentRegisterTraining.grid03.getHeader();
		    var headerColumnWidthDiff = assessmentRegisterTraining.grid03.getHeaderColumnWidthDiff();
		    const columns = assessmentRegisterTraining.grid03.getColumns();

			var preHeaderPanelElm = assessmentRegisterTraining.grid03.getPreHeaderPanel();
		    preHeaderPanelElm.innerHTML = "";
		    preHeaderPanelElm.className = "slick-header-columns";
		    preHeaderPanelElm.style.left = "-1000px";
		    preHeaderPanelElm.style.width = `\${assessmentRegisterTraining.grid03.getHeadersWidth()}px`;
		    preHeaderPanelElm.parentElement.classList.add("slick-header");
		    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
		    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
		    
		    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

		    for (var i = 0; i < columns.length; i++) {
		    	m = columns[i];
		    	
		    	if ($("#assessmentRegisterTraining").find("#" + m.id + "_colspan")[0]) {
		    		header.removeChild($("#assessmentRegisterTraining").find("#" + m.id + "_colspan")[0]);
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
			        if (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup) {
			        	// 병합 대상 첫번째 컬럼 정보
			        	var info = {"id": m.id, "left": $("#"+ assessmentRegisterTraining.grid03.getHeaderColumn(m.id).id).position().left};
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
			        	$("#"+ assessmentRegisterTraining.grid03.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
			        	$("#"+ assessmentRegisterTraining.grid03.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
			        }
			        // 헤더 Merge 처리 끝		        

			        lastColumnGroup = m.columnGroup;
	    		}
	    	}
		},
		
		initGridAll : function() {
			assessmentRegisterTraining.initGrid01();
			assessmentRegisterTraining.initGrid02();
			assessmentRegisterTraining.initGrid03();
		},
		
		//---------------------------------------------------
		// grid01, dataView01 초기화 
		//---------------------------------------------------
		initGrid01 : function() {
			if (assessmentRegisterTraining.dataView01) assessmentRegisterTraining.dataView01.destroy();
			if (assessmentRegisterTraining.grid01) assessmentRegisterTraining.grid01.destroy();

			assessmentRegisterTraining.columns01 = [
			  	{id: "no"				,name: "No."	,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "gwamokNm"			,name: "과목명"	,field: "gwamokNm"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "sebuGwajeNmF"		,name: "세부과제"	,field: "sebuGwajeNmF"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "pyeonggaMethodNm"	,name: "평가"		,field: "pyeonggaMethodNm"	,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "baejeom"			,name: "점수"		,field: "baejeom"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			];

			// instantiate SlickGrid and SlickDataView
			assessmentRegisterTraining.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentRegisterTraining.grid01 = new Slick.Grid("#assessmentRegisterTraining-myGrid01", assessmentRegisterTraining.dataView01, assessmentRegisterTraining.columns01, assessmentRegisterTraining.options01);
			assessmentRegisterTraining.grid01.setSelectionModel(new Slick.RowSelectionModel());

			assessmentRegisterTraining.resizer01 = new Slick.Plugins.Resizer({
		    	container: '#assessmentRegisterTraining-myContainer01', // DOM element selector, can be an ID or a class name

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
			assessmentRegisterTraining.grid01.registerPlugin(assessmentRegisterTraining.resizer01);
		  	
			// 총 건수 초기화
		    $('#assessmentRegisterTraining').find('#rowCnt01').text("총 0 건");
		    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentRegisterTraining.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid01.updateRowCount();
				assessmentRegisterTraining.grid01.render();
				
				// 총 건수 표시
				$('#assessmentRegisterTraining').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			});
			
			assessmentRegisterTraining.dataView01.onRowsChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid01.invalidateRows(args.rows);
				assessmentRegisterTraining.grid01.render();
			});
			
			assessmentRegisterTraining.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    assessmentRegisterTraining.dataView01.sort(comparer, args.sortAsc);
			});

			assessmentRegisterTraining.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") assessmentRegisterTraining.dataView01.items[args.row].stat = "U";
			});
			
			assessmentRegisterTraining.grid01.onClick.subscribe(function (e, args) {
			});
			
			assessmentRegisterTraining.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentRegisterTraining.dataView01.getItem(args.rows[0]);
				assessmentRegisterTraining.selectFormList(item);
				setTimeout(function() {
					assessmentRegisterTraining.selectList02(item);
				}, 100);
				assessmentRegisterTraining.selectRankValueList01(item);
				assessmentRegisterTraining.selectList03(item);
			});
		},
		
		initGrid02 : function() {
			if (assessmentRegisterTraining.dataView02) assessmentRegisterTraining.dataView02.destroy();
			if (assessmentRegisterTraining.grid02) assessmentRegisterTraining.grid02.destroy();

			assessmentRegisterTraining.columns02 = [
			  	{id: "rankCd"		,name: "등급"			,field: "rankCd"		,maxWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "rankNm"		,name: "등급명"		,field: "rankNm"		,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "rankNaeyong"	,name: "등급별 평가기준"	,field: "rankNaeyong"	,minWidth:  100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
			  	{id: "baejeomByul"	,name: "배점비율"		,field: "baejeomByul"	,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
			];

			// instantiate SlickGrid and SlickDataView
			assessmentRegisterTraining.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentRegisterTraining.grid02 = new Slick.Grid("#assessmentRegisterTraining-myGrid02", assessmentRegisterTraining.dataView02, assessmentRegisterTraining.columns02, assessmentRegisterTraining.options02);
			assessmentRegisterTraining.grid02.setSelectionModel(new Slick.RowSelectionModel());

			assessmentRegisterTraining.resizer02 = new Slick.Plugins.Resizer({
			 	container: '#assessmentRegisterTraining-myContainer02', // DOM element selector, can be an ID or a class name
			
			     // optionally define some padding and dimensions
			     rightPadding: 0,    // defaults to 0
			     bottomPadding: 30,  // defaults to 20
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
			assessmentRegisterTraining.grid02.registerPlugin(assessmentRegisterTraining.resizer02);
			
			// 총 건수 초기화
		    //$('#assessmentRegisterTraining').find('#rowCnt02').text("총 0 건");	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentRegisterTraining.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid02.updateRowCount();
				assessmentRegisterTraining.grid02.render();
				
				// 총 건수 표시
				//$('#assessmentRegisterTraining').find('#rowCnt02').text("총 " + args.itemCount + " 건");
			});
			
			assessmentRegisterTraining.dataView02.onRowsChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid02.invalidateRows(args.rows);
				assessmentRegisterTraining.grid02.render();
			});
			
			assessmentRegisterTraining.grid02.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    assessmentRegisterTraining.dataView02.sort(comparer, args.sortAsc);
			});

			assessmentRegisterTraining.grid02.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") assessmentRegisterTraining.dataView02.items[args.row].stat = "U";
			});
			
			assessmentRegisterTraining.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentRegisterTraining.dataView02.getItem(args.rows[0]);
				
			});
		},
		
		//---------------------------------------------------
		// grid03, dataView03 초기화 
		//---------------------------------------------------
		initGrid03 : function() {
			if (assessmentRegisterTraining.dataView03) assessmentRegisterTraining.dataView03.destroy();
			if (assessmentRegisterTraining.grid03) assessmentRegisterTraining.grid03.destroy();
			
			// checkboxSelector 생성
			assessmentRegisterTraining.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });
			
			assessmentRegisterTraining.columns03 = [
				assessmentRegisterTraining.checkboxSelector01.getColumnDefinition(),
			  	{id: "no"			,name: "No."	,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "joGb"			,name: "조구분"	,field: "joGb"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "daedaeNm"		,name: "소속"		,field: "daedaeNm"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "gyobeon"		,name: "교번"		,field: "gyobeon"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "sagwanNo"		,name: "후보생번호"	,field: "sagwanNo"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "kname"		,name: "성명"		,field: "kname"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "yeoloeYn"		,name: "대상 제회"	,field: "yeoloeYn"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
			  	{id: "orgYeoloeYn"	,name: "열외 여부"	,field: "orgYeoloeYn"	,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
			  	{id: "rankCd"		,name: "점수"		,field: "rankCd"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false	,columnGroup: "평가"	,columnGroupText: "평가"	,headerColspan: true	,editor: Slick.Editors.Float	,inputFormat: "num-dot"},
			  	{id: "rankJeomsu"	,name: "환산점수"	,field: "rankJeomsu"	,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false	,columnGroup: "평가"	,columnGroupText: "평가"	,headerColspan: true	,editor: Slick.Editors.Float	,inputFormat: "num-dot"
			  		,formatter: function(row, cell, value, columnDef, dataContext) {
				  	    if (value == null || value === "") return "";
				  	    return parseFloat(value).toFixed(2);  // 소수점 둘째 자리까지 고정
				  	  }},
			  	{id: "rankHwanSan"	,name: "환산등급"	,field: "rankHwanSan"	,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false	,columnGroup: "평가"	,columnGroupText: "평가"	,headerColspan: true	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: assessmentRegisterTraining.rankHwanSanList},
			  	{id: "gajeomCd"		,name: "구분"		,field: "gajeomCd"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false	,columnGroup: "가감점"	,columnGroupText: "가감점"	,headerColspan: true	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: assessmentRegisterTraining.gajeomCdList},
			  	{id: "gajeomJeomsu"	,name: "환산점수"	,field: "gajeomJeomsu"	,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false	,columnGroup: "가감점"	,columnGroupText: "가감점"	,headerColspan: true	,editor: Slick.Editors.Float	,inputFormat: "num-dot"
			  		,formatter: function(row, cell, value, columnDef, dataContext) {
				  	    if (value == null || value === "") return "";
				  	    return parseFloat(value).toFixed(2);  // 소수점 둘째 자리까지 고정
				  	  }},
			  	{id: "hwansanJeomsu",name: "최종 점수"	,field: "hwansanJeomsu"	,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "bigo"			,name: "비고"		,field: "bigo"			,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "hwakjeongYnNm",name: "최종 제출"	,field: "hwakjeongYnNm"	,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false}
			];
			//formatter: function(row, cell, value, columnDef, dataContext) {
		  	  //  if (value == null || value === "") return "";
		  	    //return parseFloat(value).toFixed(2);  // 소수점 둘째 자리까지 고정
		  	  //}
			// instantiate SlickGrid and SlickDataView
			assessmentRegisterTraining.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentRegisterTraining.grid03 = new Slick.Grid("#assessmentRegisterTraining-myGrid03", assessmentRegisterTraining.dataView03, assessmentRegisterTraining.columns03, assessmentRegisterTraining.options03);
			assessmentRegisterTraining.grid03.setSelectionModel(new Slick.RowSelectionModel());
			assessmentRegisterTraining.grid03.registerPlugin(assessmentRegisterTraining.checkboxSelector01);
			
			assessmentRegisterTraining.resizer03 = new Slick.Plugins.Resizer({
			 	container: '#assessmentRegisterTraining-myContainer03', // DOM element selector, can be an ID or a class name
			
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
			assessmentRegisterTraining.grid03.registerPlugin(assessmentRegisterTraining.resizer03);
			
			// 총 건수 초기화
		    $('#assessmentRegisterTraining').find('#rowCnt03').text("총 0 건");
		    
		    // 헤더 grouping 함수 있는 경우 실행
		    if (assessmentRegisterTraining.createHeaderRow01) assessmentRegisterTraining.createHeaderRow01();	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentRegisterTraining.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid03.updateRowCount();
				assessmentRegisterTraining.grid03.render();
				
				// 총 건수 표시
				$('#assessmentRegisterTraining').find('#rowCnt03').text("총 " + args.itemCount + " 건");
			});
			
			assessmentRegisterTraining.dataView03.onRowsChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid03.invalidateRows(args.rows);
				assessmentRegisterTraining.grid03.render();
			});
			
			assessmentRegisterTraining.grid03.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    assessmentRegisterTraining.dataView03.sort(comparer, args.sortAsc);
			});

			assessmentRegisterTraining.grid03.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") assessmentRegisterTraining.dataView03.items[args.row].stat = "U";
				var item = assessmentRegisterTraining.dataView03.items[args.row]
				if (args.cell === assessmentRegisterTraining.grid03.getColumnIndex('rankCd')) {
					console.log("111111111111111111");
					const rankCd = parseFloat(item.rankCd || 0);
					const gajeomJeomsu = parseFloat(item.gajeomJeomsu || 0);

					// 선택된 과제의 배점 가져오기
					const activeRow01 = assessmentRegisterTraining.grid01.activeRow;
					const grid01Item = assessmentRegisterTraining.grid01.data.items[activeRow01];
					const baejeom = parseFloat(grid01Item.baejeom || 0);

					// 유효성 체크: rankCd > baejeom이면 경고 후 baejeom으로 수정
					if (rankCd > baejeom) {
						warningModal.show("확인", "입력한 점수가 세부과제 배점보다 큽니다.");
						item.rankCd = baejeom;
					}

					// 환산점수 계산: rankCd
					item.rankJeomsu = parseFloat(item.rankCd || 0);

					// 최종점수 계산
					const jeomsuChk = parseFloat(item.rankCd || 0) + gajeomJeomsu;
					item.hwansanJeomsu = jeomsuChk > baejeom ? baejeom : jeomsuChk;

					// 그리드 리렌더링
					assessmentRegisterTraining.grid03.invalidateRow(args.row);
					assessmentRegisterTraining.grid03.render();
				}
			});
			
			assessmentRegisterTraining.grid03.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentRegisterTraining.dataView03.getItem(args.rows[0]);
			});
			
			// 헤더 grouping 관련 다시 그리기
			assessmentRegisterTraining.grid03.onRendered.subscribe(function (e, args) {
				assessmentRegisterTraining.createHeaderRow01();
			});
		},
		
		//---------------------------------------------------
		// 리스트 조회 
		//---------------------------------------------------
		selectList01 : function() {
			return new Promise((resolve, reject) => {
				// 훈련차수
				if ($('#assessmentRegisterTraining').find('#s_hunryeonChasu').val() == null || $('#assessmentRegisterTraining').find('#s_hunryeonChasu').val() == 0) {
					warningModal.show("확인", "훈련차수를 선택하세요.");
					return;
				}
			
				var ajaxOption = {
						url : contextRoot + "/assessment/cadet/grade/registerTraining/selectSubjectList.do",
						data : {
							s_year			: $('#assessmentRegisterTraining').find("#s_year").val(),
							s_gwajeongGb	: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val(),
							s_hunryeonChasu	: $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val(),
							s_userId		: $('#assessmentRegisterTraining').find("#s_userId").val(),
							s_jungdaeGb		: $('#assessmentRegisterTraining').find("#s_jungdaeGb").val(),
							adminYn			: "${LoginUserVO.assessmentAdminYn}",
							userId			: "${LoginUserVO.userId}",
						},
						success : assessmentRegisterTraining.selectListCallback01
					};
					ajaxRequest(ajaxOption);
			});
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			assessmentRegisterTraining.initGrid01();
			
			assessmentRegisterTraining.data01 = resultList;
			console.log("resultList2 : ",resultList);
			// stat, id, No. 설정
			for (var i = 0; i < assessmentRegisterTraining.data01.length; i++){
				assessmentRegisterTraining.data01[i].stat 	= "R";
				assessmentRegisterTraining.data01[i].id 	= "id_" + i;
				assessmentRegisterTraining.data01[i].no 	= i + 1;
				assessmentRegisterTraining.data01[i].sort 	= (assessmentRegisterTraining.data01[i].sort) ? assessmentRegisterTraining.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
				assessmentRegisterTraining.data01[i].btnSearchGwamok= "검색";		// 버튼의 텍스트로 사용할 문구 설정
			}
			assessmentRegisterTraining.dataView01.beginUpdate();
			assessmentRegisterTraining.dataView01.setItems(assessmentRegisterTraining.data01);
			assessmentRegisterTraining.dataView01.endUpdate();
			
			assessmentRegisterTraining.grid01.setFocus();
			assessmentRegisterTraining.grid01.invalidate();
			
			// 첫번째 Row 선택
			assessmentRegisterTraining.grid01.setActiveCell(0, 0);
		},
		selectList02 : function(item) {
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/grade/registerTraining/selectRankList.do",
					data : item,
					success : assessmentRegisterTraining.selectListCallback02
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback02 : function(responseData, resultList) {
			// 그리드 초기화
			assessmentRegisterTraining.initGrid02();
			
			assessmentRegisterTraining.data02 = resultList;

			// stat, id, No. 설정
			for (var i = 0; i < assessmentRegisterTraining.data02.length; i++){
				assessmentRegisterTraining.data02[i].stat 	= "R";
				assessmentRegisterTraining.data02[i].id 		= "id_" + i;
				assessmentRegisterTraining.data02[i].no 		= i + 1;
				assessmentRegisterTraining.data02[i].sort 	= (assessmentRegisterTraining.data02[i].sort) ? assessmentRegisterTraining.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			assessmentRegisterTraining.dataView02.beginUpdate();
			assessmentRegisterTraining.dataView02.setItems(assessmentRegisterTraining.data02);
			assessmentRegisterTraining.dataView02.endUpdate();
			
			assessmentRegisterTraining.grid02.setFocus();
			assessmentRegisterTraining.grid02.invalidate();
			
			// 첫번째 Row 선택
			//assessmentInstructorMng.grid02.setActiveCell(0, 0);
		},
		selectFormList : function(item) {
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/grade/registerTraining/selectFormData.do",
					data : item,
					success : assessmentRegisterTraining.selectFormListCallback
				};
				ajaxRequest(ajaxOption);
		},
		selectFormListCallback : function(responseData, resultList) {
			console.log("resultList : ",resultList[0]);
			const form = $('#assessmentRegisterTraining').find('#detailForm');
			const item = resultList[0];

			// input/textarea 값 세팅
			form.find('#nyeondo').val(item.nyeondo);
			form.find('#gwajeongGb').val(item.gwajeongGb);
			form.find('#chasu').val(item.chasu);
			form.find('#gwamokCd').val(item.gwamokCd);
			form.find('#gwajeCd').val(item.gwajeCd);
			form.find('#sebugwajeCd').val(item.sebuGwajeCd);
			form.find('#pyeonggaNaeyong').val(item.pyeonggaNaeyong || '');
			form.find('#baejeom').val(item.baejeom || '');
			form.find('#gamjeomTypeNm').val(item.gamjeomTypeNm || '');
			form.find('#jungdaeCd').val(item.jungdaeCd || '');
			// select box 설정 
			form.find('#pyeonggaGb').val(item.pyeonggaGb);
			form.find('#inputMethod').val(item.inputMethod);
			form.find('#pyeonggaMethod').val(item.pyeonggaMethod);

			// 체크박스 세팅 - 과제특성
			form.find("input[name='gwajeTeukseong']").each(function() {
				$(this).prop('checked', $(this).val() === item.gwajeTeukseong);
			});

			// 체크박스 세팅 - 가감점사용
			form.find("input[name='gamjeomYn']").each(function() {
				$(this).prop('checked', $(this).val() === item.gamjeomYn);
			});
			//$("#assessmentRegisterTaskInstructor").find("input[name='panjeongMethod'][value='" + resultList[0].panjeongMethod + "']").prop("checked", true);
			//$("#assessmentRegisterTaskInstructor").find("#gijunBiyul").val(resultList[0].gijunBiyul);
		},
		
		selectList03 : function(item) {
			// 변경사항 반영
			assessmentRegisterTraining.grid01.getEditController().commitCurrentEdit();
			
			console.log("item : ",item);
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/grade/registerTraining/selectJeomsuList.do",
					data : {...item,
						s_userId		: $('#assessmentRegisterTraining').find("#s_userId").val(),
						adminYn			: "${LoginUserVO.assessmentAdminYn}",
						userId			: "${LoginUserVO.userId}",},
					success : assessmentRegisterTraining.selectListCallback03
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback03 : function(responseData, resultList) {
			
			var activeRow01 = assessmentRegisterTraining.grid01.activeRow;
			
			const item = assessmentRegisterTraining.grid01.data.items[activeRow01]
			
			assessmentRegisterTraining.selectRankValueList02(item);
			
			// 그리드 초기화 
			assessmentRegisterTraining.initGrid03();
			
			assessmentRegisterTraining.data03 = resultList;
			
			// stat, id, No. 설정
			for (var i = 0; i < assessmentRegisterTraining.data03.length; i++){
				assessmentRegisterTraining.data03[i].stat 	= "R";
				assessmentRegisterTraining.data03[i].id 		= "id_" + i;
				assessmentRegisterTraining.data03[i].no 		= i + 1;
				assessmentRegisterTraining.data03[i].sort 	= (assessmentRegisterTraining.data03[i].sort) ? assessmentRegisterTraining.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			assessmentRegisterTraining.dataView03.beginUpdate();
			assessmentRegisterTraining.dataView03.setItems(assessmentRegisterTraining.data03);
			assessmentRegisterTraining.dataView03.endUpdate();
			
			assessmentRegisterTraining.grid03.setFocus();
			assessmentRegisterTraining.grid03.invalidate();
			
			// 첫번째 Row 선택
			//assessmentInstructorMng.grid02.setActiveCell(0, 0);
		},
		
		//---------------------------------------------------
		// Data 저장
		//---------------------------------------------------
		dataSave02 : function() {
			// 변경사항 반영
			assessmentRegisterTraining.grid03.getEditController().commitCurrentEdit();
			var data = [];
			if (!assessmentRegisterTraining.checkValid01(data)) return;
			
			if (data.length == 0) {
				warningModal.show("확인", "저장할 데이터가 없습니다.");
				return;
			}

			confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				(async function() {
					try {
	                    var result = await $.ajax({
	                    	url : contextRoot + "/assessment/cadet/grade/registerTraining/saveJeomsu.do",
	                        data : {"dataList": JSON.stringify(data)},
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await assessmentRegisterTraining.saveCallback01(result);
	                } catch (error) {
	                    console.error("저장 실패:", error);
	                    dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
	                }
				})();
			});
		},
		saveCallback01 : async function(responseData) {
			var activeRow01 = assessmentRegisterTraining.grid01.activeRow;
			
			const item = assessmentRegisterTraining.grid01.data.items[activeRow01]
			try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            	await assessmentRegisterTraining.selectList03(item);
		        } else {
		            await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("저장 실패:", error);
                dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
		    }
		},
		
		
		
		//---------------------------------------------------
		// Data 삭제
		//---------------------------------------------------
		dataDelete02 : function() {
			// 변경사항 반영
			assessmentRegisterTraining.grid03.getEditController().commitCurrentEdit();
			var data = [];
			var items = assessmentRegisterTraining.grid03.data.items;
			var selctedIdx = assessmentRegisterTraining.grid03.getSelectedRows();
			const selectedCount = selctedIdx.length;
			
			if (assessmentRegisterTraining.grid03.data.items.length == 0) {
				warningModal.show("확인", "삭제 할 내역이 없습니다.");
			} else if (selectedCount <= 0) {
				warningModal.show("확인", "선택된 내역이 없습니다.");
				return;
			} else {
				const message = "선택한 후보생 " + selectedCount + "명의 성적 입력정보를 삭제하시겠습니까?";
				confirmModal.show("확인", message);
		        $("#confirmModal").find(".confirm").off("click").on("click", function() {
		        	for (var i = 0; i < selctedIdx.length; i++) {
						
						const idx = selctedIdx[i];  // 선택된 인덱스 값
						if (idx >= 0 && items[idx]) {
							data.push(items[idx]);
						}
					}
		        	console.log("data : ",data);
		        	(async function() {
						try {
		                    var result = await $.ajax({
		                    	url : contextRoot + "/assessment/cadet/grade/registerTraining/deleteJeomsu.do",
		                        data : {"dataList": JSON.stringify(data)},
		                        type : "post",
		                        dataType : "json"
		                    });
		                    await assessmentRegisterTraining.dataDeleteCallback01(result);
		                } catch (error) {
		                    console.error("저장 실패:", error);
		                    dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
		                }
					})();
		        });
		        
			}
		},
		dataDeleteCallback01 : async function(responseData) {
			var activeRow01 = assessmentRegisterTraining.grid01.activeRow;
			
			const item = assessmentRegisterTraining.grid01.data.items[activeRow01]
			try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            	await assessmentRegisterTraining.selectList03(item);
		        } else {
		            await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("저장 실패:", error);
                dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
		    }
		},
		
		//---------------------------------------------------
		// 데이터 유효성 체크
		//---------------------------------------------------
		checkValid01 : function(data) {
			var items = assessmentRegisterTraining.grid03.data.items;

			for (var i = 0; i < items.length; i++) {
				assessmentRegisterTraining.grid03.scrollRowIntoView(items.length - 1);
				assessmentRegisterTraining.grid03.setActiveCell(items.length - 1, 0);
				
				if (items[i].stat == "C" || items[i].stat == "U") {
					
					// 담당구분
					if (items[i].rankCd == null || items[i].rankCd === "") {
						warningModal.show("확인", "평가점수를 입력하세요.");
						assessmentRegisterTraining.grid03.scrollRowIntoView(i);
						assessmentRegisterTraining.grid03.setActiveCell(i, 1);
						return false;
					}
					
					data.push(items[i]);
				}
			}
			
			return true;
		},
		
		//---------------------------------------------------
		// 셀렉트 박스 검색
		//---------------------------------------------------
		selectRankValueList01 : function(item) {
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/grade/registerTraining/selectRankValueList.do",
					data : item,
					success : assessmentRegisterTraining.selectRankValueList01Callback
				};
				ajaxRequest(ajaxOption);
		},
		selectRankValueList01Callback : function(responseData, resultList) {
			const $select = $('#assessmentRegisterTraining').find('#s_balue01');
			$select.empty();
			resultList.forEach(opt => {
				  $select.append(new Option(opt.rankNm, opt.rankCd));
				});
			
		},
		selectRankValueList02 : function(item) {
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/grade/registerTraining/selectRankValueList.do",
					data : item,
					success : assessmentRegisterTraining.selectRankValueList02Callback
				};
				ajaxRequest(ajaxOption);
		},
		selectRankValueList02Callback : function(responseData, resultList) {
			assessmentRegisterTraining.rankHwanSanList = [];
			resultList.forEach(opt => {
				  assessmentRegisterTraining.rankHwanSanList.push({
					  	name: opt.rankNm,
						code: opt.rankCd
					});
				});
			console.log("assessmentRegisterTraining.rankHwanSanList: ",assessmentRegisterTraining.rankHwanSanList);
			assessmentRegisterTraining.columns03.forEach(col => {
				if (col.id === "rankHwanSan") {
					col.dataSource = assessmentRegisterTraining.rankHwanSanList;
				}
			});

			// 컬럼 재적용
			assessmentRegisterTraining.grid03.setColumns(assessmentRegisterTraining.columns03);
			assessmentRegisterTraining.grid03.invalidate();
		},
		
		//---------------------------------------------------
		// 일괄적용 
		//---------------------------------------------------
		rowApply01 : function() {
			// 변경사항 반영
			assessmentRegisterTraining.grid03.getEditController().commitCurrentEdit();
			// 변경사항 반영
			assessmentRegisterTraining.grid01.getEditController().commitCurrentEdit();
			var activeRow01 = assessmentRegisterTraining.grid01.activeRow;
			const item = assessmentRegisterTraining.grid01.data.items[activeRow01]
			var items = assessmentRegisterTraining.grid03.data.items;
			var selctedIdx = assessmentRegisterTraining.grid03.getSelectedRows();
			const selectedCount = selctedIdx.length;
			const s_balue = $('#assessmentRegisterTraining').find("#s_balue01").val();
			const s_balueNM = $('#assessmentRegisterTraining').find("#s_balue01 option:checked").text();
			if (assessmentRegisterTraining.grid03.data.items.length == 0) {
				warningModal.show("확인", "저장할 내역이 없습니다.");
			} else if (selectedCount <= 0) {
				warningModal.show("확인", "선택된 내역이 없습니다.");
			} else if (!s_balue || s_balue.trim() === ""){
				warningModal.show("확인", "등급을 입력하세요.");
			} else {
				
				var ajaxOption = {
						url : contextRoot + "/assessment/cadet/grade/registerTraining/selectBaejeomBiyulList.do",
						data : {
							...item,
							s_balue01			: $('#assessmentRegisterTraining').find("#s_balue01").val()
						},
						success : assessmentRegisterTraining.rowApply01Callback
					};
					ajaxRequest(ajaxOption);
		        
			}
			
		},
		rowApply01Callback : function(responseData, resultList) {
			
			console.log("1111111111111111");
			var activeRow01 = assessmentRegisterTraining.grid01.activeRow;
			const item = assessmentRegisterTraining.grid01.data.items[activeRow01]
			var items = assessmentRegisterTraining.grid03.data.items;
			var selctedIdx = assessmentRegisterTraining.grid03.getSelectedRows();
			const selectedCount = selctedIdx.length;
			const s_balue = $('#assessmentRegisterTraining').find("#s_balue01").val();
			const baejeom = item.baejeom;
			const vRankJeomsu = (baejeom * resultList[0].baejeomBiyul) / 100;
			var vRankHwansan = s_balue;
			var vJeomsuChk = vRankJeomsu;
			var vHwansanJeomsu = 0;
			if (baejeom < vJeomsuChk) {
				vHwansanJeomsu = baejeom;
			} else {
				vHwansanJeomsu = vJeomsuChk;
			}
			const message = "선택하신 " + selectedCount + "건을 일괄 적용하시겠습니까?\n(일괄변경 후 반드시 저장버튼을 클릭하여야합니다)";
			confirmModal.show("확인", message);
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
	        	
	        	for (var i = 0; i < selctedIdx.length; i++) {
					
					const idx = selctedIdx[i];  // 선택된 인덱스 값
					if (idx >= 0 && items[idx]) {
					    items[idx].rankCd = s_balue;
					    items[idx].rankJeomsu = vRankJeomsu;
					    items[idx].rankHwanSan = vRankHwansan;
					    items[idx].hwansanJeomsu = vHwansanJeomsu + items[idx].gajeomJeomsu;
					    items[idx].stat = "U"; 
					    assessmentRegisterTraining.dataView03.updateItem(items[idx].id, items[idx]);
					}
				}
	        });
		},
		
		rowApply02 : function() {
			// 변경사항 반영
			assessmentRegisterTraining.grid03.getEditController().commitCurrentEdit();
			// 변경사항 반영
			assessmentRegisterTraining.grid01.getEditController().commitCurrentEdit();
			var activeRow01 = assessmentRegisterTraining.grid01.activeRow;
			const item = assessmentRegisterTraining.grid01.data.items[activeRow01]
			var items = assessmentRegisterTraining.grid03.data.items;
			var selctedIdx = assessmentRegisterTraining.grid03.getSelectedRows();
			const selectedCount = selctedIdx.length;
			const s_balue = $('#assessmentRegisterTraining').find("#s_balue02").val();
			const s_balueNM = $('#assessmentRegisterTraining').find("#s_balue02 option:checked").text();
			var vGajeomJeomsu = 0;
			if (assessmentRegisterTraining.grid03.data.items.length == 0) {
				warningModal.show("확인", "저장할 내역이 없습니다.");
			} else if (selectedCount <= 0) {
				warningModal.show("확인", "선택된 내역이 없습니다.");
			} else if (!s_balue || s_balue.trim() === ""){
				warningModal.show("확인", "등급을 입력하세요.");
			} else {
				
				const message = "선택하신 " + selectedCount + "건을 일괄 적용하시겠습니까?\n(일괄변경 후 반드시 저장버튼을 클릭하여야합니다)";
				confirmModal.show("확인", message);
				$("#confirmModal").find(".confirm").off("click").on("click", function() {
		        	if (s_balue === "+") {
		        		vGajeomJeomsu = Math.floor(item.gamjeomJeomsu * 1000) / 1000;
		        	} else if (s_balue === '-') {
		        	    vGajeomJeomsu = Math.floor(Math.abs(item.gamjeomJeomsu) * 1000) / 1000 * -1;
		        	} else {
		        	    vGajeomJeomsu = 0;
		        	}
		        	for (var i = 0; i < selctedIdx.length; i++) {
						
						const idx = selctedIdx[i];  // 선택된 인덱스 값
						if (idx >= 0 && items[idx]) {
						    items[idx].gajeomCd = s_balue;
						    items[idx].gajeomJeomsu = vGajeomJeomsu;
						    items[idx].hwansanJeomsu = rankJeomsu + vGajeomJeomsu;
						    items[idx].stat = "U"; 
						    assessmentRegisterTraining.dataView03.updateItem(items[idx].id, items[idx]);
						}
					}
		        });
			}
			
		},
		//---------------------------------------------------
		// 사용자 검색 
		//---------------------------------------------------
		searchUser : function() {
			// 사용자 입력값 있으면 사용자검색창 조회조건 설정
			if ($('#assessmentRegisterTraining').find('#s_userId').val().trim() != "") {
				$("#searchUserModal").find("#s_userNm").val($('#assessmentRegisterTraining').find('#s_userId').val().trim());
			}
			
			// 사용자검색 모달 열기
			openModalPopup("searchUserModal");
			
			$("#searchUserModal").find(".confirm").off("click").on("click", function() {
				if (!searchUserModal.setReturnItem()) return;
				
				$('#assessmentRegisterTraining').find('#s_userId').val(searchUserModal.returnItem.userId);
				$('#assessmentRegisterTraining').find('#s_userNm').val(searchUserModal.returnItem.userNm);
				
				closeModalPopup("searchUserModal");
			});
		},
		
		//---------------------------------------------------
		// 과목 검색
		//---------------------------------------------------
		searchSubject : function() {
			// 과목 입력값 있으면 과목검색창 조회조건 설정
			if ($('#assessmentRegisterTraining').find('#s_gwamokCd').val().trim() != "") {
				$("#searchSubjectModal").find("#s_gwamokNm").val($('#assessmentRegisterTraining').find('#s_gwamokCd').val().trim());
			}
			
			// 사용자검색 모달 열기
			openModalPopup("searchSubjectModal");
			
			$("#searchSubjectModal").find(".confirm").off("click").on("click", function() {
				if (!searchSubjectModal.setReturnItem()) return;
				
				$('#assessmentRegisterTraining').find('#s_gwamokCd').val(searchSubjectModal.returnItem.gwamokCd);
				$('#assessmentRegisterTraining').find('#s_gwamokNm').val(searchSubjectModal.returnItem.gwamokNm);
				
				closeModalPopup("searchSubjectModal");
			});
		},
		
		//---------------------------------------------------
		// 공개
		//---------------------------------------------------
		public02: async function () {
			// 변경사항 반영
			assessmentRegisterTraining.grid01.getEditController().commitCurrentEdit();
			// 그리드01 현재 Row
			var activeRow01 = assessmentRegisterTraining.grid01.activeRow;
			var item = assessmentRegisterTraining.grid01.data.items[activeRow01];
			console.log("item",item);
			if (item == null || item === undefined) {
				warningModal.show("확인", "평가과목 목록이 없습니다.");
				return;
			}
		    // 모달 열면서 값 세팅
		    submitRegisterTrainingModal.setParamItem({ 
		        g_year			: item.nyeondo,
		        g_gwajeongGb	: item.gwajeongGb,
		        g_chasu			: item.chasu,
		        g_jungdaeGb		: item.jungdaeCd,
		        g_gwamokCd		: item.gwamokCd,
		        g_gwamokNm		: item.gwamokNm,
		        g_gwajeCd		: item.gwajeCd,
		        g_gwajeNm		: item.gwajeNm,
		        g_sebuGwajeCd	: item.sebuGwajeCd,
		        g_sebuGwajeNm	: item.sebuGwajeNm,
		        g_gyogwan		: item.s_userId,
		        g_adminYn		: "${LoginUserVO.assessmentAdminYn}"
		    });
		
		    await openModalPopup("submitRegisterTrainingModal");
		    
		    setTimeout(() => {
		        $('#submitRegisterTrainingModal').modal('show'); // 강제 show
		    }, 100);
		},
}
</script>
