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

<div class="page-content" id="assessmentGradeInquiry" style="padding: 0.25rem 3px 3px 3px">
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
	  <div class="card-body py-2 px-3">
	    
	    <!-- 상단: 훈련년도 ~ 훈련구분 -->
	    <div class="row align-items-center g-2 mb-2">
	      <div class="col-auto">
	        <input type="number" class="form-control form-control-sm text-center" name="s_year" id="s_year"
	               maxlength="4" value="${SYSDATE.substring(0, 4)}" title="연도 입력" placeholder="훈련년도" />
	      </div>
	
	      <div class="col-auto">
	        <select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
	          <option>과정구분</option>
	        </select>
	      </div>
	
	      <div class="col-auto">
	        <select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련차수 선택"></select>
	      </div>
	
	      <div class="col-auto">
	        <select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
	      </div>
	      
	       <div class="col-auto">
	        <select class="form-select form-select-sm" name="s_psJungdae" id="s_psJungdae" title="중대 선택"></select>
	      </div>
	      
	       <div class="col-auto">
	        <select class="form-select form-select-sm" name="s_jeongjeongGb" id="s_jeongjeongGb" title="처리상태"></select>
	      </div>

	      <div class="col-md-auto">
	        <button type="button" class="btn btn-sm btn-outline-primary ms-2" id="btnSelect01">
	          <i class="bx bx-search"></i> 조회
	        </button>
	      </div>
	    </div>
	
	    <!-- 하단: 성명/번호 ~ 체크박스 ~ 조회 버튼 -->
	    <div class="row align-items-center g-2">
	      <div class="col-md-auto">
	        <div class="input-group input-group-sm">
	          <input type="text" class="form-control text-center" name="s_sagwanNo" id="s_sagwanNo" placeholder="성명/번호" />
	          <button class="btn btn-outline-secondary" type="button" id="btnSelect04">
	            <i class="bx bx-search"></i>
	          </button>
	        </div>
	      </div>
	
	      <div class="col-md-auto">
	        <input type="text" class="form-control form-control-sm text-center" name="s_kname" id="s_kname" placeholder="이름" />
	      </div>
	    </div>
	  </div>
	</div>

	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2">
				<div class="col-sm-3 d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">성적이의제기 현황</div>
				</div>
				<div class="col-sm-2 text-end ms-auto" id="rowCnt01" style="margin-right: 25px;">총 0 건</div>
			
				<div class="row align-items-center mb-2">
					<div class="col-sm d-flex" id="assessmentGradeInquiry-myContainer01">
						<div id="assessmentGradeInquiry-myGrid01" class="slick-container alpine-theme" ></div>
					</div>
				</div>
			</div>
			<!-- 그리드와 동기화할 폼 영역 -->
			<div class="row">
			  <div class="col-sm-6">
				<div class="row" id="detailArea">
						<div class="row align-items-center">
							<div class="col-sm-auto d-flex mb-2">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">성적이의제기 상세내역</div>
							</div>
						</div>
						<div class="row" style="padding-right: 0px; padding-bottom: 0px;">
							<form class="col-sm" name="detailForm" id="detailForm" style="padding-right: 0px;">
								<input type="hidden" name="id" id="id" />
								<input type="hidden" name="stat" id="stat" />
								<!-- SQL 모든 컬럼 존재해야 함 -->
								<input type="hidden" name="daeCd" id="daeCd" />
								<input type="hidden" name="soCd" id="soCd" />
								
								<!-- 그리드 수정 가능하여 양방향 동기화되어야 하는 경우 table onClick 이벤트에 그리드 변경사항 반영하는 스크립트 추가해야 함 -->
								<table class="table table-bordered border-secondary-subtle text-center align-middle" onClick="assessmentGradeInquiry.grid01.getEditController().commitCurrentEdit();">
									<tr>
										<td class="table-primary" colspan="2">후보생번호</td>
										<td>
											<input class="form-control form-control-sm" name="sagwanNo" id="sagwanNo" readonly onChange="assessmentGradeInquiry.formDataToGrid();" />
										</td>
										<td class="table-primary">성명</td>
										<td>
											<input class="form-control form-control-sm" name="kname" id="kname" readonly onChange="assessmentGradeInquiry.formDataToGrid();" />
										</td>
										<td class="table-primary">생년월일</td>
										<td>
											<input class="form-control form-control-sm" name="birthDt" id="birthDt" readonly onChange="assessmentGradeInquiry.formDataToGrid();" />
										</td>
									</tr>
									<tr>
										<td class="table-primary" colspan="2">학군단</td>
										<td>
											<input class="form-control form-control-sm" name="hakgundanNm" id="hakgundanNm" readonly onChange="assessmentGradeInquiry.formDataToGrid();" />
										</td>
										<td class="table-primary">연락처</td>
										<td>
											<input class="form-control form-control-sm" name="htel" id="htel" readonly onChange="assessmentGradeInquiry.formDataToGrid();" />
										</td>
										<td class="table-primary">교번</td>
										<td>
											<input class="form-control form-control-sm" name="gyobeon" id="gyobeon" readonly onChange="assessmentGradeInquiry.formDataToGrid();" />
										</td>
									</tr>
									<tr>
										<td class="table-primary" colspan="2">교육단</td>
										<td>
											<input class="form-control form-control-sm" name="daedaeNm" id="daedaeNm" readonly onChange="assessmentGradeInquiry.formDataToGrid();" />
										</td>
										<td class="table-primary">교육대장</td>
										<td>
											<input class="form-control form-control-sm" name="daedaejangNm" id="daedaejangNm" readonly onChange="assessmentGradeInquiry.formDataToGrid();" />
										</td>
										<td class="table-primary">중대장</td>
										<td>
											<input class="form-control form-control-sm" name="jungdaejangNm" id="jungdaejangNm" readonly onChange="assessmentGradeInquiry.formDataToGrid();" />
										</td>
									</tr>
									<tr>
										<td class="table-primary" rowspan="2">이의제기</td>
										<td class="table-primary">일자</td>
										<td>
											<input class="form-control form-control-sm" name="sincheongDt" id="sincheongDt" readonly onChange="assessmentGradeInquiry.formDataToGrid();" />
										</td>
										<td class="table-primary">취득점수</td>
										<td>
											<input class="form-control form-control-sm" name="befJeomsu" id="befJeomsu" readonly onChange="assessmentGradeInquiry.formDataToGrid();" />
										</td>
										<td class="table-primary">상태</td>
										<td>
											<input class="form-control form-control-sm" name="jeongjeongGbNm" id="jeongjeongGbNm" readonly onChange="assessmentGradeInquiry.formDataToGrid();" />
										</td>
									</tr>
									<tr>
										<td class="table-primary">이의제기 사유</td>
										<td colspan="5">
											<input class="form-control form-control-sm" name="sincheongSayu" id="sincheongSayu" readonly onChange="assessmentGradeInquiry.formDataToGrid();" />
										</td>
									</tr>
								</table>
							</form>
						</div>
					</div>
				</div>
					
					
				<div class="col-sm-6">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">성적이의제기 처리결과</div>
						</div>
					    <div class="col-sm-6 text-end">
					       <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02" style="white-space: nowrap; margin-right: 22px;"><i class="bx bx-save"></i> 저장</button>		
					    </div>
					</div>
					
					<div style="color: red; padding: 6px; margin-bottom: 8px; font-size: 14px; width: 100%; margin-right: 0px;">
						  ※ 담당교관이 ‘정정필요’로 처리할 경우 반드시 정정점수가 입력되어야 하며,  
						  평가실 최종 확인 후 ‘정정완료’ 또는 ‘정정없음’으로 처리됩니다.
					</div>
					
					<!--<div style="border: 1px solid #ced4da; color: red; padding: 6px; margin-bottom: 8px; font-size: 14px; width: 100%; margin-right: 0px;">
						  ※ 담당교관이 ‘정정필요’로 처리할 경우 반드시 정정점수가 입력되어야 하며,  
						  평가실 최종 확인 후 ‘정정완료’ 또는 ‘정정없음’으로 처리됩니다.
					</div> -->

					<div class="row" style="padding-right: 0px; padding-bottom: 0px;">
							<form class="col-12" name="detailForm" id="detailForm" style="padding-right: 0px; width: 755px;">
								<input type="hidden" name="id" id="id" />
								<input type="hidden" name="stat" id="stat" />
								<!-- SQL 모든 컬럼 존재해야 함 -->
								<input type="hidden" name="daeCd" id="daeCd" />
								<input type="hidden" name="soCd" id="soCd" />
								<input type="hidden" name="codeNm" id="codeNm" />
								<input type="hidden" name="codeEnm" id="codeEnm" />
								<input type="hidden" name="codeYakeoNm" id="codeYakeoNm" />
								<input type="hidden" name="codeYakeoEnm" id="codeYakeoEnm" />
								<input type="hidden" name="codeNaeyeok" id="codeNaeyeok" />
								<input type="hidden" name="sayongYn" id="sayongYn" />
								<input type="hidden" name="sayongjaSayongYn" id="sayongjaSayongYn" />
								<input type="hidden" name="sort" id="sort" />
								<input type="hidden" name="codeLvl" id="codeLvl" />
								<!-- 그리드 수정 가능하여 양방향 동기화되어야 하는 경우 table onClick 이벤트에 그리드 변경사항 반영하는 스크립트 추가해야 함 -->
								<table class="table table-bordered border-secondary-subtle text-center align-middle" onClick="assessmentGradeInquiry.grid01.getEditController().commitCurrentEdit();">
									<tr>
										<td class="table-primary">처리결과</td>
										<td class="text-start">
											<c:forEach var="item" items="${jeongjeongMethodList}">
											<input type="radio" class="form-check-input" name="jeongjeongGbS" id="jeongjeongGbS${item.code}" value="${item.code}" disabled />
											<label class="form-check-label" for="jeongjeongGbS${item.code}">${item.name}&nbsp;&nbsp;</label>
											</c:forEach>
										</td>
										<td class="table-primary">정정점수</td>
										<td>
											<input type="number" class="form-control form-control-sm" name="aftJeomsu1" id="aftJeomsu1" onChange="assessmentGradeInquiry.formDataToGrid();" value="0.00" />
										</td>
									</tr>
									<tr>
										<td class="table-primary">처리내용</td>
										<td colspan="5">
											<textarea class="form-control form-control-sm" name="jeongjeongNaeyong" id="jeongjeongNaeyong" onChange="assessmentGradeInquiry.formDataToGrid();" style="height: 150px;"></textarea>
										</td>
									</tr>
								</table>
							</form>
						</div>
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
	assessmentGradeInquiry.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	assessmentGradeInquiry.jeongjeongMethodList = ${jeongjeongMethodList};	// 평가방법
	
	console.log("jeongjeongMethodList", assessmentGradeInquiry.jeongjeongMethodList)
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentGradeInquiry.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	
	
	// 과정구분
	$('#assessmentGradeInquiry').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentGradeInquiry').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#assessmentGradeInquiry').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentGradeInquiry').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	
	// 훈련구분
    $('#assessmentGradeInquiry').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "훈련구분 선택"
	});
	
 	// 중대구분
    $('#assessmentGradeInquiry').find("#s_hunryeonGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentGradeInquiry').find('#s_psJungdae').setCommonCodeList({
	    	 daeCd       : 'EE160'
	    	,sayongYn	 : 'Y'
	        ,item01      : $('#assessmentGradeInquiry').find("#s_hunryeonGb").val()
	        ,optionLabel : "중대 선택"
		});
	});

	$('#assessmentGradeInquiry').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentGradeInquiry').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentGradeInquiry').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentGradeInquiry').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentGradeInquiry').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterSubject').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentGradeInquiry').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentGradeInquiry').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	
	// 검색조건: 처리상태
	$('#assessmentGradeInquiry').find('#s_jeongjeongGb').setCommonCodeList({
	     daeCd  	 : 'AA150'
	    ,sayongYn 	 : "Y"
	   	,optionLabel : "처리상태"
	});
	
	$('input[name="jeongjeongGbS"]').on('change', function () {
	    const selectedValue = $('input[name="jeongjeongGbS"]:checked').val();
	    

	    if (selectedValue === "03") {
	        $('#aftJeomsu1').prop('readonly', true);
	        $('#jeongjeongNaeyong').prop('readonly', true);
	    } else {
	        $('#aftJeomsu1').prop('readonly', false);
	        $('#jeongjeongNaeyong').prop('readonly', false);
	    }
	});

	
	// 조회
	$('#assessmentGradeInquiry').find("#btnSelect01").on("click", function() {
		$('#detailForm')[0].reset();
		assessmentGradeInquiry.selectList01();
		// 라디오 버튼 값 초기화 (선택 해제)
		$("input[name='jeongjeongGbS']").prop("checked", false);
	});
	// 저장
	$('#assessmentGradeInquiry').find("#btnSave02").on("click", function() {
		assessmentGradeInquiry.dataSave02();
	});
	
	// 저장
	$('#assessmentGradeInquiry').find("#btnSelect04").on("click", function() {
		assessmentGradeInquiry.selectList04();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	assessmentGradeInquiry.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var assessmentGradeInquiry = {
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
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: false,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	
	//---------------------------------------------------
	// Form 요소 변경사항 그리드에 반영
	//---------------------------------------------------
	formDataToGrid : function() {
		// 해당 데이터의 stat="R" 이면 "U"로 변경
		if ($('#assessmentGradeInquiry').find('#detailForm').find('#stat').val() == "R") $('#supervisorCommonCodeMng').find('#detailForm').find('#stat').val('U');

		assessmentGradeInquiry.dataView01.updateItem($('#assessmentGradeInquiry').find('#detailForm').find('#id').val() , $('#assessmentGradeInquiry').find('#detailForm').serializeFormData());
		assessmentGradeInquiry.grid01.render();
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		assessmentGradeInquiry.initGrid01();
		//assessmentGradeInquiry.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (assessmentGradeInquiry.dataView01) assessmentGradeInquiry.dataView01.destroy();
		if (assessmentGradeInquiry.grid01) assessmentGradeInquiry.grid01.destroy();

		  // Define the columns to match the fields in the resultList
	    assessmentGradeInquiry.columns01 = [
	    	{ id: "sincheongDt", name: "신청일자", field: "sincheongDt", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
	    	{ id: "sagwanNo", name: "후보생번호", field: "sagwanNo", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "kname", name: "성명", field: "kname", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "hakgundanNm", name: "학군단", field: "hakgundanNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "daedaeNm", name: "교육단", field: "daedaeNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "sebuGwajeNm", name: "훈련과제", field: "sebuGwajeNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "befJeomsu", name: "취득점수", field: "befJeomsu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "userNm", name: "확인자", field: "userNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "jeongjeongGbNm", name: "진행상태", field: "jeongjeongGbNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
		];

		// instantiate SlickGrid and SlickDataView
		assessmentGradeInquiry.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentGradeInquiry.grid01 = new Slick.Grid("#assessmentGradeInquiry-myGrid01", assessmentGradeInquiry.dataView01, assessmentGradeInquiry.columns01, assessmentGradeInquiry.options01);
		assessmentGradeInquiry.grid01.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#assessmentGradeInquiry').find('#detailArea').height();
		assessmentGradeInquiry.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#assessmentGradeInquiry-myContainer01', // DOM element selector, can be an ID or a class name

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
		assessmentGradeInquiry.grid01.registerPlugin(assessmentGradeInquiry.resizer01);
	  	
		// 총 건수 초기화
	    $('#assessmentGradeInquiry').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentGradeInquiry.createHeaderRow01) assessmentGradeInquiry.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentGradeInquiry.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentGradeInquiry.grid01.updateRowCount();
			assessmentGradeInquiry.grid01.render();
			
			// 총 건수 표시
			$('#assessmentGradeInquiry').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		assessmentGradeInquiry.dataView01.onRowsChanged.subscribe(function (e, args) {
			assessmentGradeInquiry.grid01.invalidateRows(args.rows);
			assessmentGradeInquiry.grid01.render();
		});
		
		assessmentGradeInquiry.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentGradeInquiry.dataView01.sort(comparer, args.sortAsc);
		});

		assessmentGradeInquiry.grid01.onCellChange.subscribe(function (e, args) {
	    	// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentGradeInquiry.dataView01.items[args.row].stat = "U";
			
			// 현재 Row의 상세정보 표출
			$('#assessmentGradeInquiry').find('#detailForm').setDataToForm(args.item);
		});
		
		assessmentGradeInquiry.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = assessmentGradeInquiry.dataView01.getItem(args.rows[0]);
	
			// 부서 하위리스트 조회
			setTimeout(function() {
						assessmentGradeInquiry.selectList02(item);
						}, 100);
	    	assessmentGradeInquiry.selectedItem = item;
	    	
			// 현재 Row의 상세정보 표출
			$('#assessmentGradeInquiry').find('#detailForm').setDataToForm(item);
			
			// jeongjeongGb 값에 해당하는 라디오 버튼 선택
		    if (item.jeongjeongGb) {
		        const selector = '#jeongjeongGbS' + item.jeongjeongGb;
		        const $radio = $('#assessmentGradeInquiry').find(selector);
		        if ($radio.length) {
		            $radio.prop('checked', true);
		        }
		    }
	    	
		});

		// 신규(C) 아닌 경우 수정불가 컬럼 처리
		assessmentGradeInquiry.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = assessmentGradeInquiry.dataView01.getItem(args.row);

	    	if (item.stat != "C") {
	    		if (args.column.field == "soCd") return false;	// 코드
	    	}
		});
	},

	
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		
		var s_year = $('#assessmentGradeInquiry').find("#s_year").val();
		var s_gwajeongGb = $('#assessmentGradeInquiry').find("#s_gwajeongGb").val();
		var s_jeongjeongGb = $('#assessmentGradeInquiry').find("#s_jeongjeongGb").val();
		var s_hunryeonChasu = $('#assessmentGradeInquiry').find("#s_hunryeonChasu").val();
		var s_sagwanNo = $('#assessmentGradeInquiry').find("#s_sagwanNo").val();
		var s_psJungdae = $('#assessmentGradeInquiry').find("#s_psJungdae").val();

		console.log("년도", s_year);
		console.log("GB", s_gwajeongGb);
		console.log("정정GB", s_jeongjeongGb);
		console.log("차수", s_hunryeonChasu);
		console.log("학번", s_sagwanNo);
		console.log("중대", s_psJungdae);
		

		
		var ajaxOption = {
				url : contextRoot + "/assessment/trainee/grade/selectGradeInquiryList.do",
				data : {
					s_year			: $('#assessmentGradeInquiry').find("#s_year").val(),
					s_gwajeongGb	: $('#assessmentGradeInquiry').find("#s_gwajeongGb").val(),
					s_hunryeonChasu	: $('#assessmentGradeInquiry').find("#s_hunryeonChasu").val(),
					s_sagwanNo 		: $('#assessmentGradeInquiry').find("#s_sagwanNo").val(),
					s_jeongjeongGb  : $('#assessmentGradeInquiry').find("#s_jeongjeongGb").val(),
					s_psJungdae  	: $('#assessmentGradeInquiry').find("#s_psJungdae").val(),
					adminYn			: "${LoginUserVO.assessmentAdminYn}",
					userId			: "${LoginUserVO.userId}",
				},
				success : assessmentGradeInquiry.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentGradeInquiry.initGrid01();
		
		assessmentGradeInquiry.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentGradeInquiry.data01.length; i++){
			assessmentGradeInquiry.data01[i].stat 	= "R";
			assessmentGradeInquiry.data01[i].id 	= "id_" + i;
			assessmentGradeInquiry.data01[i].no 	= i + 1;
			assessmentGradeInquiry.data01[i].sort 	= (assessmentGradeInquiry.data01[i].sort) ? assessmentGradeInquiry.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentGradeInquiry.dataView01.beginUpdate();
		assessmentGradeInquiry.dataView01.setItems(assessmentGradeInquiry.data01);
		assessmentGradeInquiry.dataView01.endUpdate();
		
		assessmentGradeInquiry.grid01.setFocus();
		assessmentGradeInquiry.grid01.invalidate();
		
		// 첫번째 Row 선택
		assessmentGradeInquiry.grid01.setActiveCell(0, 1);
	},
	
	
	selectList02 : function(item) {
		console.log(item, "item ///")
		var ajaxOption = {
				url : contextRoot + "/assessment/trainee/grade/selectGradeInquiryList2.do",
				data : item,
				success : assessmentGradeInquiry.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		 console.log("####11", resultList);
			
		 if (!resultList || resultList.length === 0) return;

		    const data = resultList[0]; // 결과 1건 가정

		    // resultList에 들어온 값을 detailForm에 자동 매핑
		    const form = document.getElementById("detailForm");
		    if (!form) return;

		    // form 안의 모든 input 요소 반복
		    Array.from(form.elements).forEach(input => {
		        const name = input.name;
		        if (name && data.hasOwnProperty(name)) {
		            input.value = data[name] ?? ""; // null/undefined 방지
		        }
		    });
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : function() {
		
	var item = assessmentGradeInquiry.selectedItem;
	
	// 처리결과
	if (item == null || item === "") {
			warningModal.show("확인", "저장할 내역이 없습니다.");
		
		return false;
	}
		
		item.jeongjeongGbS = $('input[name="jeongjeongGbS"]:checked').val(); // 처리결과
		item.aftJeomsu1 = $('#aftJeomsu1').val();                             // 정정점수
		item.jeongjeongNaeyong = $('#jeongjeongNaeyong').val();             // 처리내용
		
		
		console.log(item, "667788")
	    if (!item) {
	    	//warningModal.show("확인", "저장할 내역이 없습니다.");
	        return;
	    }
		
		// 변경사항 반영
		assessmentGradeInquiry.grid01.getEditController().commitCurrentEdit();
		var data = [], dataDetail01 = [], dataDetail02 = [];
		if (!assessmentGradeInquiry.checkValid01(data)) return;

		//if ((data.length + dataDetail01.length + dataDetail02.length) == 0) {
		//	warningModal.show("확인", "저장할 데이터가 없습니다.");
		//	return;
		//}
		
		
		
		
		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
	    
		var ajaxOption = {
				url : contextRoot + "/assessment/trainee/grade/updateGradeInquiry.do",
				data : item ,
				success : assessmentGradeInquiry.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		var activeRow01 = assessmentGradeInquiry.grid01.activeRow;
		
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			setTimeout(function() {
				assessmentGradeInquiry.selectList01(assessmentGradeInquiry.grid01.data.items[activeRow01]);
			}, 200);
			//setTimeout(function() {
			//	assessmentRegisterTaskInstructor.selectList03(assessmentRegisterTaskInstructor.grid01.data.items[activeRow01]);
			//}, 300);
			
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
		
	},
	
	checkValid01 : function(data) {
		
		var item = assessmentGradeInquiry.selectedItem;
		
		
		const jeongjeongGbS = $('input[name="jeongjeongGbS"]:checked').val(); // 처리결과
		const aftJeomsu1 = $('#aftJeomsu1').val();                             // 정정점수
		const jeongjeongNaeyong = $('#jeongjeongNaeyong').val();             // 처리내용
		
		console.log(jeongjeongGbS, aftJeomsu1, jeongjeongNaeyong);
		

		
		// 처리결과
		if (jeongjeongGbS == null || jeongjeongGbS === "") {
				warningModal.show("확인", "처리결과를 선택하세요.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentGradeInquiry').find('#detailForm').find('#jeongjeongGbS').focus();
				});
			
			return false;
		}
		
		// 처리결과
		if (jeongjeongGbS === "03" || jeongjeongGbS === "04") {
				warningModal.show("확인", "수정할 수 없습니다.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentGradeInquiry').find('#detailForm').find('#jeongjeongGbS').focus();
				});
			
			return false;
		}
		

		// 처리내용
		if (jeongjeongGbS == "02" || jeongjeongGbS == "01") {

			if (jeongjeongNaeyong == null || jeongjeongNaeyong === "") {
					warningModal.show("확인", "처리내용 입력하세요.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						$('#assessmentGradeInquiry').find('#detailForm').find('#jeongjeongNaeyong').focus();
					});
				
					return false;
			}
			
			if (aftJeomsu1 == "" || aftJeomsu1 === 0) {
				warningModal.show("확인", "(변경) 정정 점수를 입력하세요.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentGradeInquiry').find('#detailForm').find('#aftJeomsu1').focus();
				});
				return false;
			}
			
			
			if (item.orgBaejeom < aftJeomsu1) {
				warningModal.show("해당 세부과제의 배점을 초과할 수 없습니다. 세부과제 배점:", item.orgBaejeom);
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentGradeInquiry').find('#detailForm').find('#aftJeomsu1').focus();
				});
				return false;
			}
			

		}

		// 그리드01 현재 Row
		//var activeRow01 = assessmentRegisterTaskInstructor.grid01.activeRow;
		//var itemdata = assessmentRegisterTaskInstructor.grid01.data.items[activeRow01];
		//var item = {...itemdata, panjeongMethod : panjeongMethod, gijunBiyul : gijunBiyulStr};
		//data.push(item);
		return true;
	},
	
	selectList04 : function() {
		openModalPopup('searchCadetModal');
		$("#searchCadetModal").find(".confirm").on("click", function(e) {
			if (searchCadetModal.setReturnItem()) {
				var returnItem = searchCadetModal.returnItem;
				
				// 과목 코드와 과목명 설정
				$('#assessmentGradeInquiry').find("#s_sagwanNo").val(returnItem.hakbeon);
				$('#assessmentGradeInquiry').find("#s_kname").val(returnItem.kname);
				closeModalPopup('searchCadetModal');
			}
		});
	},
	
	

	
	

};
</script>