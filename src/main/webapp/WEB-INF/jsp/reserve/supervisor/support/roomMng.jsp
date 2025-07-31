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

<!-- 공개 모달 -->
<jsp:include page="./popup/searchHakjeokaPopup.jsp" />

<div class="page-content gap-2" id="reserveRoomMng"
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
		  <div class="card-body d-flex flex-row align-items-center flex-wrap gap-2" style="padding: 8px;">
		    
		    <!-- 연도 + 과정구분 -->
<%-- 		    <div class="d-flex align-items-center gap-2 col-auto">
		      <input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" 
		             class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
		      <select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
		    </div>
		
		    <!-- 성명/번호 + 검색버튼 -->
		    <div class="input-group input-group-sm col-auto" style="width: 180px;">
		      <input type="text" class="form-control text-center" name="s_sagwanNo" id="s_sagwanNo" placeholder="성명/번호" />
		      <button class="btn btn-outline-secondary" type="button" id="btnSelect04">
		        <i class="bx bx-search"></i>
		      </button>
		    </div> --%>
		
		    <!-- 이름 -->
		    <input type="text" class="form-control form-control-sm text-center col-auto" 
		           name="s_geonmulNm" id="s_geonmulNm" placeholder="건물명" style="width: 200px;" />
		
		    <!-- 기수 선택 -->
<!-- 		    <select class="form-select form-select-sm col-auto" name="s_hunryeonChasu" id="s_hunryeonChasu" title="기수 선택" style="width: 160px;"></select>
		 -->
		    <!-- 조회 버튼 -->
		    <button type="button" class="btn btn-sm btn-outline-primary col-auto" id="btnSelect01">
		      <i class="bx bx-search"></i> 조회
		    </button>
		
		  </div>
	</div>

	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
			   <!-- 그리드와 동기화할 폼 영역 -->
				<!-- <div class="col-sm-12">
					<div class="row" id="detailArea">
							<div class="row" style="padding-right: 0px; padding-bottom: 0px;">
								<form class="col-sm-12" name="detailForm" id="detailForm" style="padding-right: 0px;">
									<input type="hidden" name="id" id="id" />
									<input type="hidden" name="stat" id="stat" />
									<input type="hidden" name="daeCd" id="daeCd" />
									<input type="hidden" name="soCd" id="soCd" />						
									<table class="table table-bordered border-secondary-subtle text-center align-middle">
									  <tr>
									    <td class="table-primary text-nowrap">입실예정인원</td>
									    <td><input type="text" class="form-control form-control-sm text-center" name="allInwon" id="allInwon" readonly /></td>
									
									    <td class="table-primary text-nowrap">호실 배정인원</td>
									    <td><input type="text" class="form-control form-control-sm text-center" name="psInwon" id="psInwon" readonly /></td>
									
									    <td class="table-primary text-nowrap">호실 미배정인원</td>
									    <td><input type="text" class="form-control form-control-sm text-center" name="miPsInwon" id="miPsInwon" readonly /></td>
									
									    <td class="table-primary text-nowrap">입실완료 인원</td>
									    <td><input type="text" class="form-control form-control-sm text-center" name="isInwon" id="isInwon" readonly /></td>
									
									    <td class="table-primary text-nowrap">미입실 인원</td>
									    <td><input type="text" class="form-control form-control-sm text-center" name="miIsInwon" id="miIsInwon" readonly /></td>
									  </tr>
									</table>
								</form>
							</div>
						</div>
					</div> -->
					<div class="col-sm-12">
					  <div class="row align-items-center p-0 m-0 gap-0" style="padding:0; margin:0;">
	 					 <div class="d-flex justify-content-between align-items-center w-100">
					
					    <!-- 상벌점 + 배점 + 등급 셀렉트 -->
						<div class="d-flex align-items-center gap-2 mb-2">
							  <label class="d-flex align-items-center mb-0 font-14 text-primary">
							  <i class="bx bx-right-arrow me-1"></i>숙소편성 신청
							
							<!--   <i class="bx bx-play me-1 ms-1 text-success"></i>층선택
							  <select class="form-control form-control-sm ms-2 me-2" name="s_jechulGb" id="s_jechulGb" style="width: 80px;"></select> -->
							</label>
						
						</div>
						
						<!-- 버튼 오른쪽 정렬 -->
						<div class="d-flex justify-content-end align-items-center gap-2 mb-2">
						  	
						  	<!-- <div>층선택 <select class="form-select form-select-sm" name="s_jechulGb" id="s_jechulGb" title="층선택" style="width: 150px;"></select>  </div> -->
							
						  <!-- <button type="button" class="btn btn-sm btn-outline-primary" id="btnOpen1" name="btnOpen1"><i class="bx bx-search"></i> 배정처리</button> -->
						  <!--  <button type="button" class="btn btn-sm btn-outline-primary" id="btnOpen2"><i class="bx bx-search"></i> 숙박비기준변경</button>
						  <button type="button" class="btn btn-sm btn-outline-primary" id="btnInsert"><i class="bx bx-search"></i> 일괄생성</button>
	  					  <button type="button" class="btn btn-sm btn-outline-primary" id="btnSave"><i class="bx bx-search"></i> 저장</button>
	  					   -->
	  					  <!-- 입실일자 -->
						 <!--  <label class="col-auto col-form-label" style="font-weight: normal; vertical-align: middle;">
						    <span class="text-warning" style="font-size: 6px;">●</span>
						    입실일자
						  </label> -->
						 <!--  <div class="col-auto">
						    <input type="date" class="form-control form-control-sm" id="entryDate" name="entryDate" />
						  </div> -->
						  <button type="button" class="btn btn-sm btn-outline-primary" id="btnAdd02"><i class="bx bx-search"></i> 신규</button>
						  <button type="button" class="btn btn-sm btn-outline-primary" id="btnHwakjeong"><i class="bx bx-search"></i> 저장</button>
						  <button type="button" class="btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-search"></i> 삭제</button>
						  <!--  <button type="button" class="btn btn-sm btn-outline-primary" id="btnPrint01"><i class="bx bx-search"></i> 영수증출력</button> -->
						</div>
	
					    </div>
					  </div>
					
					  <!-- 그리드 -->
					  <div class="row align-items-center mb-0">
					    <div class="col-sm-12 d-flex" id="reserveRoomMng-myContainer01">
					      <div id="reserveRoomMng-myGrid01" class="slick-container alpine-theme"></div>
					    </div>
					    <div id="reserveRoomMng-pagination01" class="tui-pagination"></div>
					  </div>
				</div>
 
			    <div class="col-sm-12">
					  <div class="row align-items-center p-0 m-0 gap-0" style="padding:0; margin:0;">
	 					 <div class="d-flex justify-content-between align-items-center w-100">
					
					    <!-- 상벌점 + 배점 + 등급 셀렉트 -->
						<div class="d-flex align-items-center gap-2 mb-2">
							  <label class="d-flex align-items-center mb-0 font-14 text-primary">
							  <i class="bx bx-right-arrow me-1"></i>숙소편성 신청
							
							  <i class="bx bx-play me-1 ms-1 text-success"></i>층선택
							  <select class="form-control form-control-sm ms-2 me-2" name="s_jechulGb" id="s_jechulGb" style="width: 80px;"></select>
							</label>
						
						</div>
						
						<!-- 버튼 오른쪽 정렬 -->
						<div class="d-flex justify-content-end align-items-center gap-2 mb-2">
						  	
						  	<!-- <div hidden>상벌점등급 <select class="form-select form-select-sm" name="s_jechulGb" id="s_jechulGb" title="상벌점 등급" style="width: 150px;"></select>  </div> -->
							
						  <!-- <button type="button" class="btn btn-sm btn-outline-primary" id="btnOpen1" name="btnOpen1"><i class="bx bx-search"></i> 배정처리</button> -->
						  <!--  <button type="button" class="btn btn-sm btn-outline-primary" id="btnOpen2"><i class="bx bx-search"></i> 숙박비기준변경</button>
						  <button type="button" class="btn btn-sm btn-outline-primary" id="btnInsert"><i class="bx bx-search"></i> 일괄생성</button>
	  					  <button type="button" class="btn btn-sm btn-outline-primary" id="btnSave"><i class="bx bx-search"></i> 저장</button>
	  					   -->
	  					  <!-- 입실일자 -->
						 <!--  <label class="col-auto col-form-label" style="font-weight: normal; vertical-align: middle;">
						    <span class="text-warning" style="font-size: 6px;">●</span>
						    입실일자
						  </label> -->
						 <!--  <div class="col-auto">
						    <input type="date" class="form-control form-control-sm" id="entryDate" name="entryDate" />
						  </div> -->
						  <button type="button" class="btn btn-sm btn-outline-primary" id="btnAdd02"><i class="bx bx-search"></i> 신규</button>
						  <button type="button" class="btn btn-sm btn-outline-primary" id="btnHwakjeong"><i class="bx bx-search"></i> 저장</button>
						  <button type="button" class="btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-search"></i> 삭제</button>
						  <!--  <button type="button" class="btn btn-sm btn-outline-primary" id="btnPrint01"><i class="bx bx-search"></i> 영수증출력</button> -->
						</div>
	
					    </div>
					  </div>
					
					  <!-- 그리드 -->
					  <div class="row align-items-center mb-0">
					    <div class="col-sm-12 d-flex" id="reserveRoomMng-myContainer03" style="height: 600px;">
					      <div id="reserveRoomMng-myGrid03" class="slick-container alpine-theme" style="height: 500px;"></div>
					    </div>
					    <div id="reserveRoomMng-pagination03" class="tui-pagination"></div>
					  </div>
				</div>

<!--  -->
			   </div> 
			</div>
		</div>
		
	</div>



<script>	
$(document).ready(function() {
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	reserveRoomMng.initGridAll();
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	reserveRoomMng.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
/* 	reserveRoomMng.geonmulGbList = ${geonmulGbList};
	reserveRoomMng.chksexList = ${chksexList};
	
	console.log("건물리스트 👉 ", '${geonmulGbList}');
	console.log("건물리스트 👉 ", reserveRoomMng.geonmulGbList);
	console.log("성별리스트 👉 ", reserveRoomMng.chksexList); */
	
	reserveRoomMng.chksexList = ${chksexList};
	console.log("성별리스트 👉 ", reserveRoomMng.chksexList);
	
	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분 
	$('#reserveRoomMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'MA020'
	    ,sayongYn 	 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#reserveRoomMng').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#reserveRoomMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#reserveRoomMng').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	// 훈련구분
    $('#reserveRoomMng').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#reserveRoomMng').find('#s_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#reserveRoomMng').find("#s_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
			});
   		}
	});
 	// 편성반 셀렉트 박스 설정
    $('#reserveRoomMng').find('#s_psBan').setCommonCodeList({
        url 		 : contextRoot + "/reserve/supervisor/support/charge/selectPsBanList.do"
       ,valueField 	 : 'banCd'
       ,labelField 	 : 'banNm'
   	   ,s_year       : $('#reserveRoomMng').find("#s_year").val()
       ,s_gwajeongGb : $('#reserveRoomMng').find("#s_gwajeongGb").val()
       ,s_chasu		 : $('#reserveRoomMng').find("#s_hunryeonChasu").val()
   	   ,optionLabel  : "전체"
   	});
 
 	// 건물코드 셀렉트 박스 설정
    $('#reserveRoomMng').find('#s_geonmulCd').setCommonCodeList({
        url 		 : contextRoot + "/reserve/supervisor/support/charge/selectSGeonmulCdList.do"
       ,valueField 	 : 'geonmulCd'
       ,labelField 	 : 'geonmulNm'
   	   ,optionLabel  : "전체"
   	});
 	
 	
	
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 사용자 검색 버튼
	$('#reserveRoomMng').find("#s_btnSearchUser").on("click", function(e) {
		// 사용자검색 실행
		reserveRoomMng.searchUser();
	});
	$('#reserveRoomMng').find("#s_btnSearchGwamok").on("click", function(e) {
		// 사용자검색 실행
		console.log("dasu");
		reserveRoomMng.searchSubject();
	});
	$('#reserveRoomMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#reserveRoomMng').find('#s_hunryeonChasu').setCommonCodeList({
	    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#reserveRoomMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#reserveRoomMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#reserveRoomMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#reserveRoomMng').find('#s_hunryeonChasu').setCommonCodeList({
	    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#reserveRoomMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#reserveRoomMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 연도 변경
	$('#reserveRoomMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#reserveRoomMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/reserve/supervisor/assessment/sumMng/selectHunryeonList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#reserveRoomMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#reserveRoomMng').find("#s_gwajeongGb").val()
	        ,callbackFunc : function() {
		    	// 훈련명 조회
	        	$('#reserveRoomMng').find('#s_psBan').setCommonCodeList({
	    	        url  : contextRoot + "/reserve/supervisor/assessment/sumMng/selectPsBanList.do"
	    	        ,valueField : 'banCd'
    	            ,labelField : 'banNm'
	        	   ,s_year      : $('#reserveRoomMng').find("#s_year").val()
	    	       ,s_gwajeongGb: $('#reserveRoomMng').find("#s_gwajeongGb").val()
	    	       ,s_chasu: $('#reserveRoomMng').find("#s_hunryeonChasu").val()
	    	   	   ,optionLabel : "전체"
	    	   });
	    	}
		});
	    
	});
	
	// 검색조건: 과정구분 변경
	$('#reserveRoomMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#reserveRoomMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/reserve/supervisor/assessment/sumMng/selectHunryeonList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#reserveRoomMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#reserveRoomMng').find("#s_gwajeongGb").val()
	        ,callbackFunc : function() {
		    	// 훈련명 조회
	        	$('#reserveRoomMng').find('#s_psBan').setCommonCodeList({
	    	        url  : contextRoot + "/reserve/supervisor/assessment/sumMng/selectPsBanList.do"
	    	        ,valueField : 'banCd'
    	            ,labelField : 'banNm'
	        	   ,s_year      : $('#reserveRoomMng').find("#s_year").val()
	    	       ,s_gwajeongGb: $('#reserveRoomMng').find("#s_gwajeongGb").val()
	    	       ,s_chasu: $('#reserveRoomMng').find("#s_hunryeonChasu").val()
	    	   	   ,optionLabel : "전체"
	    	   });
	    	}
		});

	});
	// 검색조건: 교육과정 변경
	$('#reserveRoomMng').find("#s_hunryeonChasu").on("change", function(e) {
		console.log($('#reserveRoomMng').find("#s_hunryeonChasu").val());
	    $('#reserveRoomMng').find('#s_psBan').setCommonCodeList({
	        url  : contextRoot + "/reserve/supervisor/assessment/sumMng/selectPsBanList.do"
	        ,valueField : 'banCd'
            ,labelField : 'banNm'
    	   ,s_year      : $('#reserveRoomMng').find("#s_year").val()
	       ,s_gwajeongGb: $('#reserveRoomMng').find("#s_gwajeongGb").val()
	       ,s_chasu: $('#reserveRoomMng').find("#s_hunryeonChasu").val()
	   	   ,optionLabel : "전체"
	   });
	});
	
	// 층선택 셀렉트 박스 설정
/*  	$('#reserveRoomMng').find("#s_geonmulCd").on("change", function(e) {
 		console.log("zm", $('#reserveRoomMng').find("#s_geonmulCd").val());
	    $('#reserveRoomMng').find('#s_jechulGb').setCommonCodeList({
	        url 		 : contextRoot + "/reserve/supervisor/support/charge/selectSchengCdList.do"
	       ,s_geonmulCd	 : $('#reserveRoomMng').find("#s_geonmulCd").val()
	       ,valueField 	 : 'num'
	       ,labelField 	 : 'numNm'
	   	   ,optionLabel  : "전체"
	   	});
 	}); */
	
	// 조회 
	$('#reserveRoomMng').find("#btnSelect01").on("click", function() {
		reserveRoomMng.selectList01();
		//reserveRoomMng.selectList02();
		//reserveRoomMng.selectList03();
	});
	$('#reserveRoomMng').find("#btnOpen1").on("click", function() {
		reserveRoomMng.selectOpen();
	});
	$('#reserveRoomMng').find("#btnOpen2").on("click", function() {
		reserveRoomMng.selectOpen2();
	});
	$('#reserveRoomMng').find("#btnAdd02").on("click", function() {
		reserveRoomMng.rowAdd02();
	});
	$('#reserveRoomMng').find("#btnCreate").on("click", function() {
		reserveRoomMng.selectCreate();
	});
	$('#reserveRoomMng').find("#btnHwakjeong").on("click", function() {
		reserveRoomMng.dataSave02();
	});
	// 엑셀
	$('#reserveRoomMng').find("#btnPrint01").on("click", function() {
		reserveRoomMng.print01();
	});
	$('#reserveRoomMng').find("#s_sagwanNo").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) reserveRoomMng.searchCadet();
	});
	$('#reserveRoomMng').find("#btnInsert").on("click", function() {
		reserveRoomMng.rowApply02();
	});
/* 	$('#reserveRoomMng').find("#btnSave").on("click", function() {
		reserveRoomMng.dataSave02();
	}); */
	// 삭제
	$('#reserveRoomMng').find("#btnDelete02").on("click", function() {
		reserveRoomMng.rowDelete02();
	});
	$('#reserveRoomMng').find("#btnSelect04").on("click", function() {
		reserveRoomMng.searchHakjeok();
	});
	$('#reserveRoomMng').find("#btnCancel").on("click", function() {
		reserveRoomMng.dataSave03();
	});
	$('#reserveRoomMng').find("#btnJechul").on("click", function() {
		reserveRoomMng.dataJechul();
	});
});
//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var reserveRoomMng = {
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
			createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 true (default: false)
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
		panjeongMethodList : [],
		rankHwanSanList : [],
		chksexList : [],
		// 체크박스 행 선택기 할당 변수
		checkboxSelector01 : null,
		
		//---------------------------------------------------
		// 헤더 Grouping 함수
		//---------------------------------------------------
		createHeaderRow01 : function() {
			var header = reserveRoomMng.grid01.getHeader();
		    var headerColumnWidthDiff = reserveRoomMng.grid01.getHeaderColumnWidthDiff();
		    const columns = reserveRoomMng.grid01.getColumns();

			var preHeaderPanelElm = reserveRoomMng.grid01.getPreHeaderPanel();
		    preHeaderPanelElm.innerHTML = "";
		    preHeaderPanelElm.className = "slick-header-columns";
		    preHeaderPanelElm.style.left = "-1000px";
		    preHeaderPanelElm.style.width = `${reserveRoomMng.grid01.getHeadersWidth()}px`;
		    preHeaderPanelElm.parentElement.classList.add("slick-header");
		    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
		    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
		    
		    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

		    for (var i = 0; i < columns.length; i++) {
		    	m = columns[i];
		    	
		    	if ($("#reserveRoomMng").find("#" + m.id + "_colspan")[0]) {
		    		header.removeChild($("#reserveRoomMng").find("#" + m.id + "_colspan")[0]);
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
			        	var info = {"id": m.id, "left": $("#"+ reserveRoomMng.grid01.getHeaderColumn(m.id).id).position().left};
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
			        	$("#"+ reserveRoomMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
			        	$("#"+ reserveRoomMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
			        }
			        // 헤더 Merge 처리 끝		        

			        lastColumnGroup = m.columnGroup;
	    		}
	    	}
		},
		
 		initGridAll : function() {
			reserveRoomMng.initGrid01();
			//reserveRoomMng.initGrid02();
			//reserveRoomMng.initGrid03();
		}, 
		
		//---------------------------------------------------
		// grid01, dataView01 초기화 
		//---------------------------------------------------
		initGrid01 : function() {
			if (reserveRoomMng.dataView01) reserveRoomMng.dataView01.destroy();
			if (reserveRoomMng.grid01) reserveRoomMng.grid01.destroy();
			
			/* const geonmulOptions = reserveRoomMng.geonmulGbList.map(item => ({
				code: item.geonmulCd,
				name: item.geonmulNm
			})); */
			
			//console.log("zzqq", geonmulOptions);

			reserveRoomMng.columns01 = [
				{id: "no"				,name: "no"		,field: "no"					,minWidth: 30	,cssClass: ""			,resizable: true	,sortable: false},
/* 				{id: "hakbeon"			,name: "관리번호"	,field: "hakbeon"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
				//{id: "sayongYn"			,name: ""		,field: "sayongYn"				,minWidth: 40	,cssClass: ""			,resizable: true	,sortable: false  ,editor: Slick.Editors.Checkbox,formatter: Slick.Formatters.Checkbox},
			  	{id: "gunbeon"			,name: ""		,field: "gunbeon"				,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false																					,columnGroup: "군번/성명"	,columnGroupText: "군번/성명"	,headerColspan: true	},
			  	{id: "btnSearch"		,name: ""		,field: "btnSearch"				,minWidth: 	40	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "군번/성명"	,columnGroupText: "군번/성명"	,headerColspan: true	},
			  	// {id: "kname"			,name: ""		,field: "kname"					,minWidth: 120	,cssClass: "text-center",resizable: false	,sortable: false	 */																				//,columnGroup: "군번/성명"	,columnGroupText: "군번/성명"	,headerColspan: true	},
				{id: "geonmulCd"		,name: "코드" 	,field: "geonmulCd"				,maxWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false ,editor: Slick.Editors.Text},
				{id: "geonmulNm"		,name: "건물명" 	,field: "geonmulNm"				,maxWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false ,editor: Slick.Editors.Text},
				
			  	{id: "floorJisang"		,name: "지상층수" 	,field: "floorJisang"			,maxWidth:  120	,cssClass: "text-center",resizable: false	,sortable: false ,editor: Slick.Editors.Text},
			  	{id: "floorJiha"		,name: "지하층수"	,field: "floorJiha"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false ,editor: Slick.Editors.Text},
			  	{id: "sayongYn"			,name: ""		,field: "sayongYn"				,minWidth: 40	,cssClass: ""			,resizable: true	,sortable: false  ,editor: Slick.Editors.Checkbox,formatter: Slick.Formatters.Checkbox},
				{id: "bigo"				,name: "비고"		,field: "bigo"					,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false ,editor: Slick.Editors.Text},
			  	
			  	/* {id: "kname"			,name: ""		,field: "kname"					,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false																					,columnGroup: "배정인원"	,columnGroupText: "배정인원"	,headerColspan: true	},
			  	{id: "btnSearch"		,name: ""		,field: "btnSearch"				,minWidth: 	40	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "배정인원"	,columnGroupText: "배정인원"	,headerColspan: true	},
			  	{id: "gyegeupNm"		,name: ""		,field: "gyegeupNm"				,minWidth: 120	,cssClass: "text-center",resizable: false	,sortable: false																					,columnGroup: "배정인원"	,columnGroupText: "배정인원"	,headerColspan: true	}, */
			  	
			  /* 	{id: "sosokBudaeNm"		,name: "소속명"	,field: "sosokBudaeNm"			,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "htel"				,name: "휴대전화"	,field: "htel"					,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "ipgyoYn"			,name: "입실"		,field: "ipgyoYn"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false ,editor: Slick.Editors.Checkbox,formatter: Slick.Formatters.Checkbox},
			  	{id: "ipgyoDt"			,name: "입실일자" 	,field: "ipgyoDt"				,maxWidth:  120	,cssClass: "text-center",resizable: false	,sortable: false}, */
	/* 		  	{id: "toesoYejeongDt"	,name: "퇴실일자"	,field: "toesoYejeongDt"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "sukbakIlsu"		,name: "일수"		,field: "sukbakIlsu"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "sanjeongNaeyeok"	,name: "숙박비 산정",field: "sanjeongNaeyeok"		,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "gibonAmt"			,name: "기본요금"	,field: "gibonAmt"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false ,editor: Slick.Editors.Text},
			  	{id: "chugaAmt"			,name: "추가요금"	,field: "chugaAmt"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false ,editor: Slick.Editors.Text},
			  	{id: "sukbakAmt"		,name: "요금합계" 	,field: "sukbakAmt"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "bigo"				,name: "비고"		,field: "bigo"					,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "hwakjeongYn"		,name: "확정"		,field: "hwakjeongYn"			,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "sincheongSayu"	,name: "이의제기사유",field: "sincheongSayu"		,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "jeongjeongNaeyong",name: "이의신청결과",field: "jeongjeongNaeyong"	,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,editor: Slick.Editors.Checkbox,formatter: Slick.Formatters.Checkbox}, */
			];

			// instantiate SlickGrid and SlickDataView
			reserveRoomMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			reserveRoomMng.grid01 = new Slick.Grid("#reserveRoomMng-myGrid01", reserveRoomMng.dataView01, reserveRoomMng.columns01, reserveRoomMng.options01);
			reserveRoomMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

			reserveRoomMng.resizer01 = new Slick.Plugins.Resizer({
		    	container: '#reserveRoomMng-myContainer01', // DOM element selector, can be an ID or a class name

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
			reserveRoomMng.grid01.registerPlugin(reserveRoomMng.resizer01);
		  	
			// 페이징 처리
		    reserveRoomMng.pagination01 = new tui.Pagination('#reserveRoomMng-pagination01', {
		        totalItems: 0,
		        itemsPerPage: 20,
		        visiblePages: 10
		    });
		    reserveRoomMng.dataView01.setPagingOptions({ pageSize: 20 });
		    reserveRoomMng.pagination01.on('beforeMove', function(eventData) {
				// 변경사항 반영
				reserveRoomMng.grid01.getEditController().commitCurrentEdit();
				reserveRoomMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
		    });
		    
			// 총 건수 초기화
		    $('#reserveRoomMng').find('#rowCnt01').text("총 0 건");
		    
		    reserveRoomMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				reserveRoomMng.grid01.updateRowCount();
				reserveRoomMng.grid01.render();
				
				// 총 건수 표시
				$('#reserveRoomMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
				reserveRoomMng.pagination01.reset(args.itemCount);
			});
			
			reserveRoomMng.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    reserveRoomMng.dataView01.sort(comparer, args.sortAsc);
			 	// 첫 페이지로 이동
				reserveRoomMng.pagination01.movePageTo(1);
			});

			reserveRoomMng.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				var activePage = reserveRoomMng.pagination01.getCurrentPage();
				var activeRow = reserveRoomMng.grid01.activeRow + (reserveRoomMng.pagination01._options.itemsPerPage * (reserveRoomMng.pagination01.getCurrentPage() - 1));
				if (args.item.stat == "R") reserveRoomMng.dataView01.items[activeRow].stat = "U";
			});

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			reserveRoomMng.dataView01.onRowsChanged.subscribe(function (e, args) {
				reserveRoomMng.grid01.invalidateRows(args.rows);
				reserveRoomMng.grid01.render();
			});
			
			
/* 			reserveRoomMng.grid01.onClick.subscribe(function (e, args) {
			}); */
			

			if (reserveRoomMng.createHeaderRow01) reserveRoomMng.createHeaderRow01();	
		    
			 // 헤더 grouping 관련 다시 그리기
				reserveRoomMng.grid01.onRendered.subscribe(function (e, args) {
					reserveRoomMng.createHeaderRow01();
				});
			 
			// 클릭 이벤트 처리
			reserveRoomMng.grid01.onClick.subscribe(function (e, args) {
				// 변경사항 반영
				reserveRoomMng.grid01.getEditController().commitCurrentEdit();

				var item = reserveRoomMng.dataView01.getItem(args.row);
		    	    	
		    	// 부서검색 버튼
		    	if (args.cell == 3) {
				  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
				  		reserveRoomMng.searchOrganization(item);
				  	}
		    	}

		    	// 직인 파일선택 버튼
		    	/* if (args.cell == 6 || args.cell == 8) {
				  	if (e.getNativeEvent().target.classList.contains("btnFileSearch")) {
						// 파일 선택창 열기
						$("#reserveRoomMng").find("#uploadFile").trigger("click");
				  	}
		    	} */
			});
			
			reserveRoomMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = reserveRoomMng.dataView01.getItem(args.rows[0]);
				currentItem = item; // 👈 저장해둠
				//reserveRoomMng.selectFormList(item);
				console.log(item.geonmulCd, "dfzzzz");
			    setTimeout(function() {
				    $('#reserveRoomMng').find('#s_jechulGb').setCommonCodeList({
				        url 		 : contextRoot + "/reserve/supervisor/support/charge/selectSchengCdList.do"
				       ,s_geonmulCd	 : item.geonmulCd
				       ,valueField 	 : 'num'
				       ,labelField 	 : 'numNm'
				   	   ,optionLabel  : "전체"
				   	});
				    $('#reserveRoomMng').find('#s_jechulGb').off('change').on('change', function () {
				    	//reserveRoomMng.initGrid03();
			            reserveRoomMng.selectList03(currentItem);
			        });
				}, 100); 
				//reserveRoomMng.selectRankValueList01(item);
				//reserveRoomMng.selectList03(item);
			});
		},
		
		initGrid03 : function() {
			if (reserveRoomMng.dataView03) reserveRoomMng.dataView03.destroy();
			if (reserveRoomMng.grid03) reserveRoomMng.grid03.destroy();

			reserveRoomMng.columns03 = [
				{id: "sayongYn"		,name: ""			,field: "sayongYn"				,minWidth: 40	,cssClass: ""			,resizable: true	,sortable: false  ,editor: Slick.Editors.Checkbox,formatter: Slick.Formatters.Checkbox},
			  	{id: "no"			,name: "No."		,field: "no"					,maxWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "hosilCd"		,name: "코드"			,field: "hosilCd"				,maxWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "floor"		,name: "층수"			,field: "floor"					,maxWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "hosu"			,name: "호수"			,field: "hosu"					,maxWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "hosilGb"		,name: "호실구분" 		,field: "hosilGb"				,maxWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false  ,editor: SelectEditor ,formatter: SelectFormatter	,dataSource: reserveRoomMng.chksexList},
			  	{id: "gijunInwon"	,name: "기준인원"		,field: "gijunInwon"			,maxWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "sayongYn"		,name: "사용"			,field: "sayongYn"				,minWidth: 40	,cssClass: ""			,resizable: true	,sortable: false  ,editor: Slick.Editors.Checkbox,formatter: Slick.Formatters.Checkbox},
			  	{id: "pyeonseongYn"	,name: "편성가능"		,field: "pyeonseongYn"			,minWidth: 40	,cssClass: ""			,resizable: true	,sortable: false  ,editor: Slick.Editors.Checkbox,formatter: Slick.Formatters.Checkbox},
			  	{id: "bigo"			,name: "비고"			,field: "bigo"					,maxWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			 /*  	{id: "sDt"			,name: "일자"			,field: "sDt"			,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false  ,columnGroup: "상"	,columnGroupText: "상"	,headerColspan: true},
			  	{id: "sBunryuNm"	,name: "분류"			,field: "sBunryuNm"		,minWidth:  100	,cssClass: "text-center",resizable: true	,sortable: false  ,columnGroup: "상"	,columnGroupText: "상"	,headerColspan: true},
			  	{id: "sNm"			,name: "내용"			,field: "sNm"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "상"	,columnGroupText: "상"	,headerColspan: true},
			  	{id: "sJeomsu"		,name: "점수"			,field: "sJeomsu"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "상"	,columnGroupText: "상"	,headerColspan: true},
			  	{id: "bDt"			,name: "일자"			,field: "bDt"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "벌"	,columnGroupText: "벌"	,headerColspan: true},
			  	{id: "bBunryuNm"	,name: "분류"			,field: "bBunryuNm"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "벌"	,columnGroupText: "벌"	,headerColspan: true},
			  	{id: "bNm"			,name: "내용"			,field: "bNm"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "벌"	,columnGroupText: "벌"	,headerColspan: true},
			  	{id: "bJeomsu"		,name: "점수"			,field: "bJeomsu"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "벌"	,columnGroupText: "벌"	,headerColspan: true}, */
			];

			// instantiate SlickGrid and SlickDataView
			reserveRoomMng.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
			reserveRoomMng.grid03 = new Slick.Grid("#reserveRoomMng-myGrid03", reserveRoomMng.dataView03, reserveRoomMng.columns03, reserveRoomMng.options03);
			reserveRoomMng.grid03.setSelectionModel(new Slick.RowSelectionModel());

			reserveRoomMng.resizer03 = new Slick.Plugins.Resizer({
			 	container: '#reserveRoomMng-myContainer03', // DOM element selector, can be an ID or a class name
			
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
			reserveRoomMng.grid03.registerPlugin(reserveRoomMng.resizer03);
			
			// 페이징 처리
	 	    reserveRoomMng.pagination03 = new tui.Pagination('#reserveRoomMng-pagination03', {
		        totalItems: 0,
		        itemsPerPage: 20,
		        visiblePages: 10
		    });
		    reserveRoomMng.dataView03.setPagingOptions({ pageSize: 20 });
		    reserveRoomMng.pagination03.on('beforeMove', function(eventData) {
				// 변경사항 반영
				reserveRoomMng.grid03.getEditController().commitCurrentEdit();
				reserveRoomMng.dataView03.setPagingOptions({ pageNum: eventData.page - 1 });
		    });
		     
			// 총 건수 초기화
		    //$('#reserveRoomMng').find('#rowCnt01').text("총 0 건");
		    
		    reserveRoomMng.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
				reserveRoomMng.grid03.updateRowCount();
				reserveRoomMng.grid03.render();
				
				// 총 건수 표시
				$('#reserveRoomMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
				reserveRoomMng.pagination03.reset(args.itemCount);
			});
			
			reserveRoomMng.grid03.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    reserveRoomMng.dataView03.sort(comparer, args.sortAsc);
			 	// 첫 페이지로 이동
				reserveRoomMng.pagination03.movePageTo(1);
			});

			reserveRoomMng.grid03.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				var activePage = reserveRoomMng.pagination03.getCurrentPage();
				var activeRow = reserveRoomMng.grid03.activeRow + (reserveRoomMng.pagination03._options.itemsPerPage * (reserveRoomMng.pagination03.getCurrentPage() - 1));
				if (args.item.stat == "R") reserveRoomMng.dataView03.items[activeRow].stat = "U"; 
			});
			
			// 총 건수 초기화
		    //$('#reserveRoomMng').find('#rowCnt02').text("총 0 건");	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			/* reserveRoomMng.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
				reserveRoomMng.grid03.updateRowCount();
				reserveRoomMng.grid03.render();
				
				// 총 건수 표시
				//$('#reserveRoomMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
			});
			
			reserveRoomMng.grid03.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    reserveRoomMng.dataView02.sort(comparer, args.sortAsc);
			}); */
			
			/* if (reserveRoomMng.createHeaderRow01) reserveRoomMng.createHeaderRow01();	
			    
			 // 헤더 grouping 관련 다시 그리기
				reserveRoomMng.grid03.onRendered.subscribe(function (e, args) {
					reserveRoomMng.createHeaderRow01();
				}); */
				
		}, 
		
		
		
		//---------------------------------------------------
		// 리스트 조회 
		//---------------------------------------------------
		selectList01 : function() {
			return new Promise((resolve, reject) => {
				// 훈련차수
				/* if ($('#reserveRoomMng').find('#s_hunryeonChasu').val() == null || $('#reserveRoomMng').find('#s_hunryeonChasu').val() == 0) {
					warningModal.show("확인", "훈련차수를 선택하세요.");
					return;
				}
				if ($('#reserveRoomMng').find('#s_jungdaeGb').val() == null || $('#reserveRoomMng').find('#s_jungdaeGb').val() == 0) {
					warningModal.show("확인", "중대를 선택하세요.");
					return;
				}
				if ($('#reserveRoomMng').find('#s_gwamokCd').val() == null || $('#reserveRoomMng').find('#s_gwamokCd').val() == 0) {
					warningModal.show("확인", "과목을 선택하세요.");
					return;
				} */
				var ajaxOption = {
						url : contextRoot + "/reserve/supervisor/support/roomMng/selectList1.do",
						data : {
							s_geonmulNm		: $('#reserveRoomMng').find("#s_geonmulNm").val(),
							adminYn			: "${LoginUserVO.assessmentAdminYn}",
							userId			: "${LoginUserVO.userId}",
						},
						success : reserveRoomMng.selectListCallback01
					};
					ajaxRequest(ajaxOption);
			});
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			reserveRoomMng.initGrid01();
			
			reserveRoomMng.data01 = resultList;
			console.log("resultList2 : ",resultList);
			// stat, id, No. 설정
			for (var i = 0; i < reserveRoomMng.data01.length; i++){
				reserveRoomMng.data01[i].stat 	= "R";
				reserveRoomMng.data01[i].id 	= "id_" + i;
				reserveRoomMng.data01[i].no 	= i + 1;
				reserveRoomMng.data01[i].sort 	= (reserveRoomMng.data01[i].sort) ? reserveRoomMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
				reserveRoomMng.data01[i].btnSearch= "선택";		// 버튼의 텍스트로 사용할 문구 설정
			}
			reserveRoomMng.dataView01.beginUpdate();
			reserveRoomMng.dataView01.setItems(reserveRoomMng.data01);
			reserveRoomMng.dataView01.endUpdate();
			
			reserveRoomMng.grid01.setFocus();
			reserveRoomMng.grid01.invalidate();
			
			// 첫번째 Row 선택
			reserveRoomMng.grid01.setActiveCell(0, 0);
		},
		
		selectList02 : function() {
			//console.log(item, "item ///")
			var ajaxOption = {
					url : contextRoot + "/reserve/supervisor/support/formroom/selectForm1.do",
					data : {
						s_year			: $('#reserveRoomMng').find("#s_year").val(),
						s_gwajeongGb	: $('#reserveRoomMng').find("#s_gwajeongGb").val(),
						s_hunryeonChasu	: $('#reserveRoomMng').find("#s_hunryeonChasu").val(),
						adminYn			: "${LoginUserVO.assessmentAdminYn}",
						userId			: "${LoginUserVO.userId}",
					},
					success : reserveRoomMng.selectListCallback02
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback02 : function(responseData, resultList) {
			console.log("resultList : ",resultList[0]);
			const form = $('#reserveRoomMng').find('#detailForm');
			const item = resultList[0];

			// input/textarea 값 세팅
			form.find('#allInwon').val(item.allInwon);
			form.find('#psInwon').val(item.psInwon);
			form.find('#miPsInwon').val(item.miPsInwon);
			form.find('#isInwon').val(item.isInwon);
			form.find('#miIsInwon').val(item.miIsInwon);
		},
		
		selectFormList : function(item) {
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/grade/registerTraining/selectFormData.do",
					data : item,
					success : reserveRoomMng.selectFormListCallback
				};
				ajaxRequest(ajaxOption);
		},
		selectFormListCallback : function(responseData, resultList) {
			console.log("resultList : ",resultList[0]);
			const form = $('#reserveRoomMng').find('#detailForm');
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
			//$("#reserveRoomMngInstructor").find("input[name='panjeongMethod'][value='" + resultList[0].panjeongMethod + "']").prop("checked", true);
			//$("#reserveRoomMngInstructor").find("#gijunBiyul").val(resultList[0].gijunBiyul);
		},
		
		selectList03 : function(item) {
			// 변경사항 반영
			reserveRoomMng.grid01.getEditController().commitCurrentEdit();
			
			console.log("item : ",item);
			var ajaxOption = {
					url : contextRoot + "/reserve/supervisor/support/roomMng/selectList3.do",
					data : {
						geonmulCd       : item.geonmulCd,
						s_jechulGb		: $('#reserveRoomMng').find("#s_jechulGb").val(),
						},
					success : reserveRoomMng.selectListCallback03
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback03 : function(responseData, resultList) {
			
			var activeRow01 = reserveRoomMng.grid01.activeRow;
			
			const item = reserveRoomMng.grid01.data.items[activeRow01]
			
			//reserveRoomMng.selectRankValueList02(item);
			
			// 그리드 초기화 
			reserveRoomMng.initGrid03();
			
			reserveRoomMng.data03 = resultList;
			
			// stat, id, No. 설정
			for (var i = 0; i < reserveRoomMng.data03.length; i++){
				reserveRoomMng.data03[i].stat 	= "R";
				reserveRoomMng.data03[i].id 		= "id_" + i;
				reserveRoomMng.data03[i].no 		= i + 1;
				reserveRoomMng.data03[i].sort 	= (reserveRoomMng.data03[i].sort) ? reserveRoomMng.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			//reserveRoomMng.grid03.init();
			reserveRoomMng.dataView03.beginUpdate();
			reserveRoomMng.dataView03.setItems(reserveRoomMng.data03);
			reserveRoomMng.dataView03.endUpdate();
			reserveRoomMng.pagination03.reset(reserveRoomMng.data03.length);
			
			reserveRoomMng.grid03.setFocus();
			reserveRoomMng.grid03.invalidate();
			//reserveRoomMng.grid03.resizeCanvas(); 
			
			// 첫번째 Row 선택
			reserveRoomMng.grid03.setActiveCell(0, 0);
		},
		
		//---------------------------------------------------
		// Data 저장
		//---------------------------------------------------
		dataSave02 : function() {
			// 변경사항 반영
			reserveRoomMng.grid01.getEditController().commitCurrentEdit();
			var data01 = [];
			if (!reserveRoomMng.checkValid01(data01)) return;
			
			if (data01.length == 0) {
				warningModal.show("확인", "저장할 데이터가 없습니다.");
				return;
			}

			confirmModal.show("저장확인", "저장하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				(async function() {
					try {
	                    var result = await $.ajax({
	                    	url : contextRoot + "/reserve/supervisor/support/list/saveListold.do",
	                        data : {"dataList": JSON.stringify(data01)},
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await reserveRoomMng.saveCallback01(result);
	                } catch (error) {
	                    console.error("저장 실패:", error);
	                    //dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
	                }
				})();
			});
		},
		saveCallback01 : async function(responseData) {
			var activeRow01 = reserveRoomMng.grid01.activeRow;
			
			//const item = reserveRoomMng.grid01.data.items[activeRow01]
			try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            	//await reserveRoomMng.selectList03(item);
		        } else {
		            //await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("저장 실패:", error);
                //dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
		    }
		},
		
		//---------------------------------------------------
		// 입실처리
		//---------------------------------------------------
		/* dataSave01 : function() {
			// 변경사항 반영
			reserveRoomMng.grid01.getEditController().commitCurrentEdit();
			//var data01 = [];
			//if (!reserveRoomMng.checkValid01(data01)) return;
			
			//if (data01.length == 0) {
			//	warningModal.show("확인", "저장할 데이터가 없습니다.");
			//	return;
			//}
			

			confirmModal.show("저장확인", "요금을 확정 처리하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				(async function() {
					try {
	                    var result = await $.ajax({
	                    	url : contextRoot + "/reserve/supervisor/support/charge/hwakjeongYogm1.do",
	                        data : {
	                        	s_year			: $('#reserveRoomMng').find("#s_year").val(),
	    						s_gwajeongGb	: $('#reserveRoomMng').find("#s_gwajeongGb").val(),
	    						s_hunryeonChasu	: $('#reserveRoomMng').find("#s_hunryeonChasu").val(),
	                        },
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await reserveRoomMng.saveCallback02(result);
	                } catch (error) {
	                    console.error("저장 실패:", error);
	                    //dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
	                }
				})();
			});
		},
		saveCallback02 : async function(responseData) {
			//var activeRow01 = reserveRoomMng.grid01.activeRow;
			
			//const item = reserveRoomMng.grid01.data.items[activeRow01]
			try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            	//await reserveRoomMng.selectList03(item);
		        } else {
		            //await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("저장 실패:", error);
                //dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
		    }
		}, */
		
		//---------------------------------------------------
		// 입실처리
		//---------------------------------------------------
		dataSave01 : function() {
			// 변경사항 반영
			reserveRoomMng.grid01.getEditController().commitCurrentEdit();
 			const entryDate = $('#reserveRoomMng').find('#entryDate').val().trim();

			if (entryDate === "") {
				alertModal.show("확인", "입실일자를 입력하세요.");
				//alert("입실일자를 입력하세요.");
				return; // 함수 종료
			}; 
			
			const formattedDate = entryDate.replace(/-/g, '');
		/* 	if ($('#reserveRoomMng').find('#entryDate').val().trim() != "") {
				alert("입실일자를 입력하세요.");
				return; // 함수 종료
			} */
			// sayongYn 체크된 항목만 수집
			var data01 = reserveRoomMng.dataView01.getItems().filter(item =>
				item.sayongYn === true ||
				item.sayongYn === "Y" ||
				item.sayongYn === "true" ||
				item.sayongYn === 1 ||
				item.sayongYn === "1"
			).map(item => ({
		        ...item,
		        formattedDate
		    }));
			
			console.log(data01,"nnmmzz");
			
/* 		 	var data01 = [];
			if (!reserveRoomMng.checkValid01(data01)) return;
			 */
			if (data01.length == 0) {
				warningModal.show("확인", "선택된 데이터가 없습니다.");
				return;
			} 
			

			confirmModal.show("저장확인", "교육생을 입실처리하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				(async function() {
					try {
	                    var result = await $.ajax({
	                    	url : contextRoot + "/reserve/supervisor/support/formroom/insertBaejeongNn.do",
	                        data : {"dataList": JSON.stringify(data01)},
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await reserveRoomMng.saveCallback02(result);
	                } catch (error) {
	                    console.error("저장 실패:", error);
	                    //dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
	                }
				})();
			});
		},
		saveCallback02 : async function(responseData) {
			//var activeRow01 = reserveRoomMng.grid01.activeRow;
			
			//const item = reserveRoomMng.grid01.data.items[activeRow01]
			try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            	//await reserveRoomMng.selectList03(item);
		        } else {
		            //await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("저장 실패:", error);
                //dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
		    }
		},
		
		
		//---------------------------------------------------
		// 배정취소3
		//---------------------------------------------------
		dataSave03 : function() {
			// 변경사항 반영
			reserveRoomMng.grid01.getEditController().commitCurrentEdit();
			
			// sayongYn 체크된 항목만 수집
			var data01 = reserveRoomMng.dataView01.getItems().filter(item =>
				item.sayongYn === true ||
				item.sayongYn === "Y" ||
				item.sayongYn === "true" ||
				item.sayongYn === 1 ||
				item.sayongYn === "1"
			);
			
/* 		 	var data01 = [];
			if (!reserveRoomMng.checkValid01(data01)) return;
			 */
			if (data01.length == 0) {
				warningModal.show("확인", "선택된 데이터가 없습니다.");
				return;
			} 
			

			confirmModal.show("저장확인", "교육생을 배정취소하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				(async function() {
					try {
	                    var result = await $.ajax({
	                    	url : contextRoot + "/reserve/supervisor/support/formroom/cancelBaejeongNn.do",
	                        data : {"dataList": JSON.stringify(data01)},
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await reserveRoomMng.saveCallback03(result);
	                } catch (error) {
	                    console.error("저장 실패:", error);
	                    //dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
	                }
				})();
			});
		},
		saveCallback03 : async function(responseData) {
			//var activeRow01 = reserveRoomMng.grid01.activeRow;
			
			//const item = reserveRoomMng.grid01.data.items[activeRow01]
			try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            	//await reserveRoomMng.selectList03(item);
		        } else {
		            //await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("저장 실패:", error);
                //dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
		    }
		},
		
		//---------------------------------------------------
		// Row 삭제
		//---------------------------------------------------
		rowDelete02 : function() {
			if (reserveRoomMng.grid01.data.items.length == 0) {
				warningModal.show("확인", "삭제할 데이터가 없습니다.");
			} else if (reserveRoomMng.grid01.activeRow === undefined || reserveRoomMng.grid01.activeRow === null) {
				warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
			} else {
				// 변경사항 반영
				reserveRoomMng.grid01.getEditController().commitCurrentEdit();
				
				var activePage = reserveRoomMng.pagination01.getCurrentPage();
				var activeRow = reserveRoomMng.grid01.activeRow + (reserveRoomMng.pagination01._options.itemsPerPage * (reserveRoomMng.pagination01.getCurrentPage() - 1));
				
				// 신규  Row이면 바로 삭제
				if (reserveRoomMng.grid01.data.items[activeRow].stat == "C") {
					reserveRoomMng.dataView01.deleteItem(reserveRoomMng.grid01.data.items[activeRow].id);
					reserveRoomMng.grid01.invalidate();
					reserveRoomMng.pagination01.reset(reserveRoomMng.grid01.data.items.length);
					reserveRoomMng.pagination01.movePageTo(activePage);
					return;
				}
				
				// 사용중 코드 확인
				if (reserveRoomMng.grid01.data.items[activeRow].sayongYn == "Y") {
					warningModal.show("확인", "사용중인 훈련코드는 삭제할 수 없습니다.");
					return;
				}
				
				confirmModal.show("삭제확인", "[" + reserveRoomMng.grid01.data.items[activeRow].kname + "] 삭제 하시겠습니까?");
				$("#confirmModal").find(".confirm").off("click").on("click", function() {
					var ajaxOption = {
						url : contextRoot + "/reserve/supervisor/support/list/deletereserveRoomMng.do",
						data : reserveRoomMng.grid01.data.items[activeRow],
						success : reserveRoomMng.deleteCallback01
					};
					ajaxRequest(ajaxOption);
				});
			}
		},
		deleteCallback01 : function(responseData) {
			if (responseData.resultCode == "0") {
				alertModal.show("확인", responseData.resultMsg);
				// 삭제 성공이므로 재조회
				reserveRoomMng.selectList01();
			} else {
				dangerModal.show("확인", responseData.resultMsg);
			}
		},
		
		
		//---------------------------------------------------
		// Data 삭제
		//---------------------------------------------------
		cancelSave : function() {
			
			// 변경사항 반영
			reserveRoomMng.grid01.getEditController().commitCurrentEdit();
			var data = [];
			var items = reserveRoomMng.grid01.data.items;
			var s_jungdaeGb = $('#reserveRoomMng').find("#s_jungdaeGb").val();
			//var selctedIdx = reserveRoomMng.grid01.getSelectedRows();
			//const selectedCount = selctedIdx.length;
			
			if (reserveRoomMng.grid01.data.items.length == 0) {
				warningModal.show("확인", "삭제 할 내역이 없습니다.");
			} else {
				const message = "상벌점 공개내역을 취소하시겠습니까?";
				confirmModal.show("확인", message);
		        $("#confirmModal").find(".confirm").off("click").on("click", function() {
		        	(async function() {
						try {
		                    var result = await $.ajax({
		                    	url : contextRoot + "/assessment/cadet/traininggrade/pointMng/deleteJechul.do",
		                        data : {
		                        	s_year			: $('#reserveRoomMng').find("#s_year").val(),
									s_gwajeongGb	: $('#reserveRoomMng').find("#s_gwajeongGb").val(),
									s_hunryeonChasu	: $('#reserveRoomMng').find("#s_hunryeonChasu").val(),
									s_gwamokCd		: $('#reserveRoomMng').find("#s_gwamokCd").val(),
									s_jungdaeGb		: $('#reserveRoomMng').find("#s_jungdaeGb").val(),
									adminYn			: "${LoginUserVO.assessmentAdminYn}",
									userId			: "${LoginUserVO.userId}",
									},
		                    });
		                    await reserveRoomMng.dataDeleteCallback01(result);
		                } catch (error) {
		                    //console.error("저장 실패:", error);
		                    //dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
		                }
					})();
		        });
		        
			}
		},
		dataDeleteCallback01 : async function(responseData) {
			//var activeRow01 = reserveRoomMng.grid01.activeRow;
			
			//const item = reserveRoomMng.grid01.data.items[activeRow01]
			try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            	//await reserveRoomMng.selectList03(item);
		        } else {
		           // await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("저장 실패:", error);
                //dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
		    }
		},
		
		//---------------------------------------------------
		// 데이터 유효성 체크
		//---------------------------------------------------
		checkValid01 : function(data01) {
			var items = reserveRoomMng.grid01.data.items;

			for (var i = 0; i < items.length; i++) {
				reserveRoomMng.grid01.scrollRowIntoView(items.length - 1);
				reserveRoomMng.grid01.setActiveCell(items.length - 1, 0);
				
				if (items[i].stat == "C" || items[i].stat == "U") {
					
					
					// 기본요금 체크
			/* 		if (isNaN(items[i].gibonAmt) || items[i].gibonAmt === "") {
					warningModal.show("확인", "기본요금은 숫자만 입력하세요.");
					//reserveRoomMng.grid01.scrollRowIntoView(i);
					//reserveRoomMng.grid01.setActiveCell(i, 1);
					return false;
					}
					
					// 추가요금 체크
					if (isNaN(items[i].chugaAmt) || items[i].chugaAmt === "") {
					warningModal.show("확인", "추가요금은 숫자만 입력하세요.");
					//reserveRoomMng.grid01.scrollRowIntoView(i);
					//reserveRoomMng.grid01.setActiveCell(i, 1);
					return false;
					} */
					
					
					data01.push(items[i]);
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
					success : reserveRoomMng.selectRankValueList01Callback
				};
				ajaxRequest(ajaxOption);
		},
		selectRankValueList01Callback : function(responseData, resultList) {
			const $select = $('#reserveRoomMng').find('#s_balue01');
			$select.empty();
			resultList.forEach(opt => {
				  $select.append(new Option(opt.rankNm, opt.rankCd));
				});
			
		},
		selectRankValueList02 : function(item) {
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/grade/registerTraining/selectRankValueList.do",
					data : item,
					success : reserveRoomMng.selectRankValueList02Callback
				};
				ajaxRequest(ajaxOption);
		},
		selectRankValueList02Callback : function(responseData, resultList) {
			reserveRoomMng.rankHwanSanList = [];
			resultList.forEach(opt => {
				  reserveRoomMng.rankHwanSanList.push({
					  	name: opt.rankNm,
						code: opt.rankCd
					});
				});
			console.log("reserveRoomMng.rankHwanSanList: ",reserveRoomMng.rankHwanSanList);
			reserveRoomMng.columns03.forEach(col => {
				if (col.id === "rankHwanSan") {
					col.dataSource = reserveRoomMng.rankHwanSanList;
				}
			});

			// 컬럼 재적용
			reserveRoomMng.grid03.setColumns(reserveRoomMng.columns03);
			reserveRoomMng.grid03.invalidate();
		},
		
		rowAdd02 : function() {
			// grid01 변경사항 반영
			reserveRoomMng.grid01.getEditController().commitCurrentEdit();

			var activeRow = reserveRoomMng.grid01.activeRow;
			
			// 대분류코드 저장했는지 확인
		/* 	if (reserveRoomMng.grid01.data.items[activeRow].stat == "C") {
				warningModal.show("확인", "대분류를 먼저 저장 후 처리하십시오.");
				return;
			} */
			
			var item = {
					stat: "C",
					id: "id_" + (new Date()).getTime(),
					sayongYn: "Y",
					btnSearch	: "검색",		// 버튼의 텍스트로 사용할 문구 설정
 					nyeondo			: $("#reserveRoomMng").find("#s_year").val(),
					gwajeongGb		: $("#reserveRoomMng").find("#s_gwajeongGb").val(),
					chasu			: $("#reserveRoomMng").find("#s_hunryeonChasu").val(),
					//daeCd: reserveRoomMng.dataView01.items[activeRow].soCd,	// 대분류코드 리스트의 코드
					};
			reserveRoomMng.dataView01.beginUpdate();
			reserveRoomMng.dataView01.addItem(item);
			reserveRoomMng.dataView01.endUpdate();

			reserveRoomMng.grid01.setFocus();
			reserveRoomMng.grid01.invalidate();
			
			// 마지막 Row로 이동
			reserveRoomMng.grid01.scrollRowIntoView(reserveRoomMng.dataView01.items.length - 1);
			reserveRoomMng.grid01.setActiveCell(reserveRoomMng.dataView01.items.length - 1, 0);
		},

		
		//---------------------------------------------------
		// 일괄적용 
		//---------------------------------------------------

			
		rowApply01: function () {
			
			 console.log("일괄생성 버튼 클릭됨");
			 
				  var item = {
					    s_year:         $('#reserveRoomMng').find("#s_year").val(),
					    s_gwajeongGb:   $('#reserveRoomMng').find("#s_gwajeongGb").val(),
					    s_hunryeonChasu:$('#reserveRoomMng').find("#s_hunryeonChasu").val(),
				}; 
			 
			    // 모달 열기
			    openModalPopup("ingwalCreateModal");
			    
			    ingwalCreateModal.setParamItem(item);

			    setTimeout(() => {
			        $('#ingwalCreateModal').modal('show'); // 강제 show
			    }, 100);
			    
		},

		
		rowApply02 : function() {
			// 변경사항 반영
			reserveRoomMng.grid01.getEditController().commitCurrentEdit();
			var activeRow01 = reserveRoomMng.grid01.activeRow;
			const item = reserveRoomMng.grid01.data.items[activeRow01]
			var items = reserveRoomMng.grid01.data.items;
			var selctedIdx = reserveRoomMng.grid01.getSelectedRows();
			const selectedCount = selctedIdx.length;
		    const s_balue = $('#reserveRoomMng').find("#s_balue02").val();
			const s_balueNM = $('#reserveRoomMng').find("#s_balue02 option:checked").text();
			var vGajeomJeomsu = 0;
			if (reserveRoomMng.grid03.data.items.length == 0) {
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
						    reserveRoomMng.dataView03.updateItem(items[idx].id, items[idx]);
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
			
			openModalPopup('searchCadetModal');
			$("#searchCadetModal").find(".confirm").on("click", function(e) {
				if (searchCadetModal.setReturnItem()) {
					var returnItem = searchCadetModal.returnItem;
					
					// 과목 코드와 과목명 설정
					$('#reserveRoomMng').find("#s_sagwanNo").val(returnItem.hakbeon);
					$('#reserveRoomMng').find("#s_kname").val(returnItem.kname);
					closeModalPopup('searchCadetModal');
				}
			});
		},
		
		//---------------------------------------------------
		// 배정인원 선택
		//---------------------------------------------------
		searchOrganization : function(item) {
		// 부서검색 모달 열기
		openModalPopup("searchHakjeokaModal");
		
			$("#searchHakjeokaModal").find(".confirm").off("click").on("click", function() {
				if (!searchHakjeokaModal.setReturnItem()) return;
				
				// 현재 페이지 변수
				//var activePage = reserveRoomMng.pagination01._currentPage;
				/* 
				$('#reserveRoomMng').find("#s_sagwanNo").val(returnItem.pHakbeon);
				$('#reserveRoomMng').find("#s_kname").val(returnItem.pKname); */
				
				item.hakbeon = searchHakjeokaModal.returnItem.pHakbeon;
				item.gunbeon = searchHakjeokaModal.returnItem.pGunbeon;
				item.sosokBudaeNm = searchHakjeokaModal.returnItem.pSosokBudaeNm;
				item.gyegeupNm = searchHakjeokaModal.returnItem.pGyegeupNm;
				item.kname = searchHakjeokaModal.returnItem.pKname;
				if (item.stat == "R") item.stat = "U";
				reserveRoomMng.dataView01.updateItem(item.id, item);
				
				// 현재 페이지로 이동
				//reserveRoomMng.pagination01.movePageTo(activePage);
				
				closeModalPopup("searchHakjeokaModal");
			});
		},
		/* searchOrganization : function(item) {
			// 부서검색 모달 열기
			openModalPopup("searchSuksoBaeseongModal");
			
			searchSuksoBaeseongModal.setParamItem(item);

		    setTimeout(() => {
		        $('#searchSuksoBaeseongModal').modal('show'); // 강제 show
		    }, 100);
			console.log("itemitem", item);
			
			$("#searchSuksoBaeseongModal").find(".confirm").off("click").on("click", function() {
				if (!searchSuksoBaeseongModal.setReturnItem()) return;
				
				// 현재 페이지 변수
				//var activePage = reserveRoomMng.pagination01._currentPage;
				
				item.buseoCd = searchSuksoBaeseongModal.returnItem.buseoCd;
				item.buseoNm = searchSuksoBaeseongModal.returnItem.buseoNm;
				if (item.stat == "R") item.stat = "U";
				reserveRoomMng.dataView01.updateItem(item.id, item);
				
				// 현재 페이지로 이동
				//reserveRoomMng.pagination01.movePageTo(activePage);
				
				closeModalPopup("searchSuksoBaeseongModal");
			});
		}, */
		//---------------------------------------------------
		// 과목 검색
		//---------------------------------------------------
		searchSubject : function() {
			// 과목 입력값 있으면 과목검색창 조회조건 설정
			if ($('#reserveRoomMng').find('#s_gwamokCd').val().trim() != "") {
				$("#searchSubjectModal").find("#s_gwamokNm").val($('#reserveRoomMng').find('#s_gwamokCd').val().trim());
			}
			
			// 사용자검색 모달 열기
			openModalPopup("searchSubjectModal");
			
			$("#searchSubjectModal").find(".confirm").off("click").on("click", function() {
				if (!searchSubjectModal.setReturnItem()) return;
				
				$('#reserveRoomMng').find('#s_gwamokCd').val(searchSubjectModal.returnItem.gwamokCd);
				$('#reserveRoomMng').find('#s_gwamokNm').val(searchSubjectModal.returnItem.gwamokNm);
				
				closeModalPopup("searchSubjectModal");
			});
		},
		
		//---------------------------------------------------
		// 배정처리 버튼
		//---------------------------------------------------
		selectOpen: function () {
			//reserveRoomMng.chksexList
			
			var item = {
				    s_year:         $('#reserveRoomMng').find("#s_year").val(),
				    s_gwajeongGb:   $('#reserveRoomMng').find("#s_gwajeongGb").val(),
				    s_hunryeonChasu:$('#reserveRoomMng').find("#s_hunryeonChasu").val(),
				    s_geonmulCd		:$('#reserveRoomMng').find("#s_geonmulCd").val(),
				    s_chksex        :reserveRoomMng.chksexList
			}; 
			
			// 부서검색 모달 열기
			openModalPopup("searchBaeseongModal");
			
			searchBaeseongModal.setParamItem(item);

		    setTimeout(() => {
		        $('#searchBaeseongModal').modal('show'); // 강제 show
		    }, 100);
			console.log("itemitem", item);
			
			$("#searchBaeseongModal").find(".confirm").off("click").on("click", function() {
				if (!searchBaeseongModal.setReturnItem()) return;
				
				// 현재 페이지 변수
				//var activePage = reserveRoomMng.pagination01._currentPage;
				
				item.buseoCd = searchBaeseongModal.returnItem.buseoCd;
				item.buseoNm = searchBaeseongModal.returnItem.buseoNm;
				if (item.stat == "R") item.stat = "U";
				reserveRoomMng.dataView01.updateItem(item.id, item);
				
				// 현재 페이지로 이동
				//reserveRoomMng.pagination01.movePageTo(activePage);
				
				closeModalPopup("searchBaeseongModal");
			});
			    
		},
		
		//---------------------------------------------------
		// 숙박비기준변경
		//---------------------------------------------------
		selectOpen2: function () {
			
			 //console.log("성적공개 버튼 클릭됨");
			 
				/*  var item = {
					    s_year:         $('#reserveRoomMng').find("#s_year").val(),
					    s_gwajeongGb:   $('#reserveRoomMng').find("#s_gwajeongGb").val(),
					    s_hunryeonChasu:$('#reserveRoomMng').find("#s_hunryeonChasu").val(),
					    s_gwamokCd:     $('#reserveRoomMng').find("#s_gwamokCd").val(),
					    s_jungdaeGb:    $('#reserveRoomMng').find("#s_jungdaeGb").val(),
					    g_type:         'SB'
				}; 
			    console.log(item, "성적공개 아이템 클릭12"); */
			 
			    // 모달 열기
			    openModalPopup("homeChangeModal");
			    
			    //pointMngModal.setParamItem(item);

			    setTimeout(() => {
			        $('#homeChangeModal').modal('show'); // 강제 show
			    }, 100);
			    
		},
		
		
		//---------------------------------------------------
		// 성적집계
		//---------------------------------------------------
		selectCreate: function () {
			
			 var item = {
					    s_year:         $('#reserveRoomMng').find("#s_year").val(),
					    s_gwajeongGb:   $('#reserveRoomMng').find("#s_gwajeongGb").val(),
					    s_hunryeonChasu:$('#reserveRoomMng').find("#s_hunryeonChasu").val(),
					    s_gwamokCd:     $('#reserveRoomMng').find("#s_gwamokCd").val(),
					    s_jungdaeGb:    $('#reserveRoomMng').find("#s_jungdaeGb").val(),
				}; 
			 
			ajaxRequest({
				url: contextRoot + "/assessment/cadet/traininggrade/pointMng/ssaCheck.do",
				data: item,
				success: function(responseData) {
					console.log("responseDatazz", responseData);
					console.log("cnt 확인", responseData.resultList);
					const cnt = responseData.resultList?.[0] ?? 0;

					if (cnt> 0) {
						message = "이미 생성된 상벌점 내역이 있습니다.\n삭제 후 재생성하시겠습니까?";
					} else {
						message = "상벌점 내역을 집계하시겠습니까?";
					}

					confirmModal.show("확인", message);
					$("#confirmModal").find(".confirm").off("click").on("click", function () {
						const ajaxOption = {
							url: contextRoot + "/assessment/cadet/traininggrade/pointMng/fnJipgye.do",
							data: {
								...item,
								adminYn: "${LoginUserVO.assessmentAdminYn}",
								userId: "${LoginUserVO.userId}"
							},
							success: reserveRoomMng.selectCreateCallback03
						};
						ajaxRequest(ajaxOption);
					});
				}
			});
		},    
		
		selectCreateCallback03 : function(responseData, resultList) {
				console.log("resultCode:", responseData.resultCode, typeof responseData.resultCode);
				if (responseData.resultCode == "0") {
					alertModal.show("확인", responseData.resultMsg);
					// 저장 성공이므로 재조회
					//pointMngModal.selectList01();
				} else {
					dangerModal.show("확인", "이미 집계가 완료됀 성적입니다.");
				}
			
		},
		
		s_btnSearchGwamok : function() {
			// 과목 입력값 있으면 과목검색창 조회조건 설정
			if ($('#reserveRoomMng').find('#s_gwamokCd').val().trim() != "") {
				$("#searchSubjectModal").find("#s_gwamokNm").val($('#reserveRoomMng').find('#s_gwamokCd').val().trim());
			}
			
			// 사용자검색 모달 열기
			openModalPopup("searchSubjectModal");
			
			$("#searchSubjectModal").find(".confirm").off("click").on("click", function() {
				if (!searchSubjectModal.setReturnItem()) return;
				
				$('#reserveRoomMng').find('#s_gwamokCd').val(searchSubjectModal.returnItem.gwamokCd);
				$('#reserveRoomMng').find('#s_gwamokNm').val(searchSubjectModal.returnItem.gwamokNm);
				
				closeModalPopup("searchSubjectModal");
			});
		},
		
		//---------------------------------------------------
		// 검색조건 : 학적 검색
		//---------------------------------------------------
		searchHakjeok : function() {
			openModalPopup('searchHakjeokaModal');
			$("#searchHakjeokaModal").find(".confirm").on("click", function(e) {
				if (searchHakjeokaModal.setReturnItem()) {
					var returnItem = searchHakjeokaModal.returnItem;
					
					// 과목 코드와 과목명 설정
					$('#reserveRoomMng').find("#s_sagwanNo").val(returnItem.pHakbeon);
					$('#reserveRoomMng').find("#s_kname").val(returnItem.pKname);
					closeModalPopup('searchHakjeokaModal');
				}
			});
		},
		
		//---------------------------------------------------
		// 평가실 제출
		//---------------------------------------------------
		dataJechul: function () {
			
				 var item = {
					    s_year:         $('#reserveRoomMng').find("#s_year").val(),
					    s_gwajeongGb:   $('#reserveRoomMng').find("#s_gwajeongGb").val(),
					    s_hunryeonChasu:$('#reserveRoomMng').find("#s_hunryeonChasu").val(),
					    s_gwamokCd:     $('#reserveRoomMng').find("#s_gwamokCd").val(),
					    s_jungdaeGb:    $('#reserveRoomMng').find("#s_jungdaeGb").val(),
				}; 

			    var ajaxOption = {
						url : contextRoot + "/assessment/cadet/traininggrade/pointMng/dataJechul.do",
						data : {...item,
							adminYn			: "${LoginUserVO.assessmentAdminYn}",
							userId			: "${LoginUserVO.userId}",},
						success : reserveRoomMng.dataJechulCallback03
					};
					ajaxRequest(ajaxOption);
		},    
		
		dataJechulCallback03 : function(responseData, resultList) {
			console.log("resultCode:", responseData.resultCode, typeof responseData.resultCode);
			if (responseData.resultCode == "-1") {
				alertModal.show("확인", responseData.resultMsg);
				// 저장 성공이므로 재조회
				//pointMngModal.selectList01();
			} else {
				dangerModal.show("확인", "이미 집계가 완료됀 성적입니다.");
			}
		},
		
		//---------------------------------------------------
		// 검색조건 : 후보생 검색
		//---------------------------------------------------
		searchCadet : function(all) {
			// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
			if ($('#reserveRoomMng').find('#s_sagwanNo').val().trim() != "" && all != "all") {
				$("#searchCadetModal").find("#s_sagwanNo").val($('#reserveRoomMng').find('#s_sagwanNo').val().trim());
			}

			// 후보생 검색 모달 열기
			openModalPopup("searchCadetModal");
			
			$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
				if (!searchCadetModal.setReturnItem()) return;
				
				$('#reserveRoomMng').find('#s_sagwanNo').val(searchCadetModal.returnItem.sagwanNo);
				$('#reserveRoomMng').find('#s_kname').val(searchCadetModal.returnItem.kname);
				
				closeModalPopup("searchCadetModal");
			});
		},
		
		
		//---------------------------------------------------
		// 공개
		//---------------------------------------------------
		public02: async function () {
			// 변경사항 반영
			reserveRoomMng.grid01.getEditController().commitCurrentEdit();
			// 그리드01 현재 Row
			var activeRow01 = reserveRoomMng.grid01.activeRow;
			var item = reserveRoomMng.grid01.data.items[activeRow01];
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
		
		print01: function () {
			reserveRoomMng.grid01.getEditController().commitCurrentEdit();

		    const data = reserveRoomMng.grid01.getData().getItems();
		    const columns = reserveRoomMng.grid01.getColumns();

		    const newWindow = window.open('', '', 'width=1000,height=800');

		    let html = '';
		    html += '<html><head><title>요금정산관리 출력</title>';
		    html += '<style>';
		    html += 'body { font-family: sans-serif; font-size: 12px; padding: 20px; }';
		    html += 'table { border-collapse: collapse; width: 100%; }';
		    html += 'th, td { border: 1px solid #000; padding: 5px; text-align: center; }';
		    html += 'h3 { margin-bottom: 20px; }';
		    html += '</style></head><body>';
		    html += '<h3>요금정산관리 출력</h3>';
		    html += '<table><thead><tr>';

		    columns.forEach(col => {
		        html += '<th>' + (col.name || '-') + '</th>';
		    });

		    html += '</tr></thead><tbody>';

		    data.forEach(row => {
		        html += '<tr>';
		        columns.forEach(col => {
		            let val = row[col.field];
		            html += '<td>' + (val === null || val === undefined || val === '' ? '-' : val) + '</td>';
		        });
		        html += '</tr>';
		    });

		    html += '</tbody></table></body></html>';

		    newWindow.document.write(html);
		    newWindow.document.close();

		    setTimeout(() => {
		        newWindow.focus();
		        newWindow.print();
		        newWindow.close();
		    }, 500);
		}
}
</script>
