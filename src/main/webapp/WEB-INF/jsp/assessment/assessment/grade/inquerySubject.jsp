<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<div class="page-content" id="assessmentInquerySubject" style="padding: 10px 3px 3px 3px">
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
	
	<!-- 검색 영역 
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center">
				<div class="col-sm-auto">
					<input type="number" class="form-control form-control-sm" name="s_year" id="s_year" title="훈련 년도" min="2000" max="2100" step="1" value="2020">
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto d-flex align-items-center">
				  <input type="text" class="form-control form-control-sm text-center" name="s_gwamokCd" id="s_gwamokCd" title="과목코드">
				  <img src="<c:url value='/images/egovframework/com/cmm/btn/btn_search.gif'/>" style="margin-left: 5px; cursor: pointer;" />
				  <input type="text" class="form-control form-control-sm text-center" name="s_gwamokNm" id="s_gwamokNm">
				</div>
				<div class="col-sm-auto">
				    <label class="me-2">대대:</label>
					<select class="form-select form-select-sm" name="s_psDaedae" id="s_psDaedae" title="대대"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>		
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>								
				</div>
				<div class="col-sm-auto">
				    <label class="me-2">훈련명:</label>
					<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명 선택"></select>
				</div>
				<div class="col-sm-auto d-flex align-items-center">
				  <input type="text" class="form-control form-control-sm text-center" name="s_sagwanNo" id="s_sagwanNo" title="성명/번호">
				  <img src="<c:url value='/images/egovframework/com/cmm/btn/btn_search.gif'/>" style="margin-left: 5px; cursor: pointer;" />
				  <input type="text" class="form-control form-control-sm text-center" name="s_kname" id="s_kname">
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_psJungdae" id="s_psJungdae" title="중대"></select>
				</div>
				<div class="col-sm-auto d-flex align-items-center">
				  <label class="me-2">중도퇴소자:</label>
				  <input class="form-check-input toggle-radio" type="radio" id="s_toesoYn" name="s_toesoYn" value="N">
				</div>
				<div class="col-sm-auto d-flex align-items-center">
				  <label class="me-2">제출여부:</label>
				  <input class="form-check-input toggle-radio" type="radio" id="s_jechulYn" name="s_jechulYn" value="N">
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_psSodae" id="s_psSodae" title="소대"></select>
				</div>
			</div>
		</div>
	</div>  -->
	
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
								<option value="" disabled selected hidden>과정구분</option>
							</select>
						</div>
						<div class="d-flex align-items-center gap-2 flex-fill">
							<input type="text" class="form-control form-control-sm text-center" name="s_gwamokCd" id="s_gwamokCd" title="과목코드">
							<button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect02">
								<i class="bx bx-search"></i>
							</button>
							 <input type="text" class="form-control form-control-sm text-center" name="s_gwamokNm" id="s_gwamokNm">
						</div>
						<div class="d-flex align-items-center gap-2 flex-fill">
							<select class="form-select form-select-sm" name="s_psDaedae" id="s_psDaedae" title="대대">
							</select>
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div
					class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-sm-4">
						<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명 선택">
							<option value="" disabled selected hidden>훈련명</option>
						</select>
					</div>
						
					<div class="d-flex align-items-center gap-2 flex-fill">
						<input type="text" class="form-control form-control-sm text-center" name="s_sagwanNo" id="s_sagwanNo" title="성명/번호">
						<button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect04">
							<i class="bx bx-search"></i>
						</button>
						<input type="text" class="form-control form-control-sm text-center" name="s_kname" id="s_kname">
					</div>
					
					<div class="d-flex flex-row col-4 flex-fill gap-2">
						<select class="form-select form-select-sm" name="s_psJungdae" id="s_psJungdae" title="중대"></select>
					</div>
				</div>
				
				
				<div
					class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					
					<div>
						<label class="form-check-label">중도퇴소자</label>
					</div>
					<div class="form-check form-check-inline">
					    <input class="form-check-input toggle-radio" type="radio" id="s_toesoYn_Y" name="s_toesoYn" value="Y">
					    <label class="form-check-label" for="s_toesoYn_Y">포함</label>
					</div>
					<div class="form-check form-check-inline">
					    <input class="form-check-input toggle-radio" type="radio" id="s_toesoYn_N" name="s_toesoYn" value="N" checked>
					    <label class="form-check-label" for="s_toesoYn_N">미포함</label>
					</div>
					
					<!-- 선택된 값을 저장할 hidden input -->
					<input type="hidden" id="s_toesoYn" name="s_toesoYn" value="">
					
					<div>
						<label class="form-check-label">제출여부</label>
					</div>
					<div class="form-check form-check-inline">
					    <input class="form-check-input toggle-radio" type="radio" id="s_jechulYn_ALL" name="s_jechulYn" value="" checked>
					    <label class="form-check-label" for="s_jechulYn_ALL">전체</label>
					</div>
					<div class="form-check form-check-inline">
					    <input class="form-check-input toggle-radio" type="radio" id="s_jechulYn_Y" name="s_jechulYn" value="Y">
					    <label class="form-check-label" for="s_jechulYn_Y">제출</label>
					</div>
					<div class="form-check form-check-inline">
					    <input class="form-check-input toggle-radio" type="radio" id="s_jechulYn_N" name="s_jechulYn" value="N">
					    <label class="form-check-label" for="s_jechulYn_N">미제출</label>
					</div>
					
					<!-- 선택된 값을 저장할 hidden input -->
					<input type="hidden" id="s_jechulYn" name="s_jechulYn" value="">
										
					<div class="d-flex flex-row col-4 flex-fill gap-2">
						<select class="form-select form-select-sm" name="s_psSodae" id="s_psSodae" title="소대"></select>
					</div>
				</div>
			</div>   
			<!-- 조회 버튼 영역 -->
			<div class="d-flex align-items-start">
				<button type="button" class="btn btn-sm btn-outline-primary"
					id="btnSelect01">
					<i class="bx bx-search"></i> 조회
				</button>
				<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>
			</div>
		</div>
	</div>
	
	  <!-- 평가과목 -->
  <div class="col-12">
    <div class="card mb-1">
      <div class="card-body" style="padding: 8px;">
        <div class="row align-items-center mb-2">
          <div class="col-12 d-flex">
            <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
            <div class="ms-1">과목별 성적조회</div>
            <div class="col-sm text-end" id="rowCnt01">총 0 건</div>
          </div>
        </div>
        <div class="row align-items-center">
          <div class="col-sm d-flex" id="assessmentInquerySubject-myContainer01">
            <div id="assessmentInquerySubject-myGrid01" class="slick-container alpine-theme"></div>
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
	assessmentInquerySubject.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentInquerySubject.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	
	// 검색조건: 연도 변경
	 $('#assessmentInquerySubject').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentInquerySubject').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentInquerySubject').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentInquerySubject').find("#s_gwajeongGb").val()
		});
	});  
	
	 $('#assessmentInquerySubject').find("#s_year").on("change", function(e) {
			// 훈련명 select 설정
			 $('#assessmentInquerySubject').find('#s_psDaedae').setNdaeCodeList({
				 daedae_gb     : '01'
			    ,s_year 	   : $('#assessmentInquerySubject').find("#s_year").val()
			    ,s_gwajeongGb  : $('#assessmentInquerySubject').find("#s_gwajeongGb").val()
			    ,s_chasu       : $('#assessmentInquerySubject').find("#s_hunryeonChasu").val()
			    ,optionLabel   : "전체"	
			});  
	 });  
	 
	 $('#assessmentInquerySubject').find("#s_year").on("change", function(e) {
			// 훈련명 select 설정
			 $('#assessmentInquerySubject').find('#s_psJungdae').setNdaeCodeList({
				 daedae_gb     : '02'
			    ,s_year 	   : $('#assessmentInquerySubject').find("#s_year").val()
			    ,s_gwajeongGb  : $('#assessmentInquerySubject').find("#s_gwajeongGb").val()
			    ,s_chasu       : $('#assessmentInquerySubject').find("#s_hunryeonChasu").val()
			    ,s_psDaedae    : $('#assessmentInquerySubject').find("#s_psDaedae").val() 	
			    ,optionLabel   : "전체"
			}); 
	 });  
	 
	 $('#assessmentInquerySubject').find("#s_year").on("change", function(e) {
			// 훈련명 select 설정
			 $('#assessmentInquerySubject').find('#s_psSodae').setNdaeCodeList({
				 daedae_gb     : '03'
			    ,s_year 	   : $('#assessmentInquerySubject').find("#s_year").val()
			    ,s_gwajeongGb  : $('#assessmentInquerySubject').find("#s_gwajeongGb").val()
			    ,s_chasu       : $('#assessmentInquerySubject').find("#s_hunryeonChasu").val()
			    ,s_psJungdae   : $('#assessmentInquerySubject').find("#s_psJungdae").val() 	
			    ,optionLabel   : "전체"
			}); 
	 });  
	
	// 검색조건: 과정구분 변경
	 $('#assessmentInquerySubject').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentInquerySubject').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentInquerySubject').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentInquerySubject').find("#s_gwajeongGb").val()
		});
	}); 
	
	$('#assessmentInquerySubject').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	     ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentInquerySubject').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#assessmentInquerySubject').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentInquerySubject').find("#s_gwajeongGb").val()
			});
   		} 
	});  
	
	
	$('#assessmentInquerySubject').find("#s_gwajeongGb").on("change", function(e) {
		$('#assessmentInquerySubject').find('#s_psDaedae').setNdaeCodeList({
			 daedae_gb     : '01'
		    ,s_year 	   : $('#assessmentInquerySubject').find("#s_year").val()
		    ,s_gwajeongGb  : $('#assessmentInquerySubject').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#assessmentInquerySubject').find("#s_hunryeonChasu").val()
		    ,optionLabel   : "전체"	
		});  
	});	
	
	
	 
	$('#assessmentInquerySubject').find("#s_psDaedae").on("change", function(e) {
		$('#assessmentInquerySubject').find('#s_psJungdae').setNdaeCodeList({
			 daedae_gb     : '02'
		    ,s_year 	   : $('#assessmentInquerySubject').find("#s_year").val()
		    ,s_gwajeongGb  : $('#assessmentInquerySubject').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#assessmentInquerySubject').find("#s_hunryeonChasu").val()
		    ,s_psDaedae    : $('#assessmentInquerySubject').find("#s_psDaedae").val() 	
		    ,optionLabel   : "전체"
		}); 
	});	
	
	$('#assessmentInquerySubject').find("#s_psJungdae").on("change", function(e) {
		$('#assessmentInquerySubject').find('#s_psSodae').setNdaeCodeList({
			 daedae_gb     : '03'
		    ,s_year 	   : $('#assessmentInquerySubject').find("#s_year").val()
		    ,s_gwajeongGb  : $('#assessmentInquerySubject').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#assessmentInquerySubject').find("#s_hunryeonChasu").val()
		    ,s_psJungdae   : $('#assessmentInquerySubject').find("#s_psJungdae").val() 	
		    ,optionLabel   : "전체"
		}); 
	});	
	
	
	$(document).ready(function() {
	    $('input[name="s_jechulYn"]').on("change", function() {
	        let selectedValue = $("input[name='s_jechulYn']:checked").val();
	        $("#s_jechulYn").val(selectedValue); // hidden input 값 업데이트
	        console.log("선택된 값:", selectedValue);
	    });
	});
	
	
	$(document).ready(function() {
	    $('input[name="s_toesoYn"]').on("change", function() {
	        let selectedValue = $("input[name='s_toesoYn']:checked").val();
	        $("#s_toesoYn").val(selectedValue); // hidden input 값 업데이트
	        console.log("선택된 값:", selectedValue);
	    });
	});



	
	// 조회
	$("#assessmentInquerySubject").find("#btnSelect01").on("click", function() {
		assessmentInquerySubject.selectList01();
	});
	$('#assessmentInquerySubject').find("#btnSelect02").on("click", function() {
		assessmentInquerySubject.selectList02();
	});
	$('#assessmentInquerySubject').find("#btnSelect04").on("click", function() {
		assessmentInquerySubject.selectList04();
	});
	
	// 엑셀
	$('#assessmentInquerySubject').find("#btnExcel01").on("click", function() {
		assessmentInquerySubject.excel01();
	});
	
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentInquerySubject.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentInquerySubject = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	resizer02 : null,
	resizer03 : null,
	pagination01 : null,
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
		//createPreHeaderPanel: true,	// 헤더 grouping 사용하는 경우 true (default: false)
	    //showPreHeaderPanel: true,		// 단일행 헤더 grouping 사용인 경우 false, 2개행 헤더인 경우 true (default: false)
	    //preHeaderPanelHeight: 30,		// 2개행 헤더 사용하는 경우 상단 행 높이
	},
	
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		assessmentInquerySubject.initGrid01();
	},
	
	
	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01: function() {
    if (assessmentInquerySubject.dataView01) assessmentInquerySubject.dataView01.destroy();
    if (assessmentInquerySubject.grid01) assessmentInquerySubject.grid01.destroy();

    // Define the columns to match the fields in the resultList
    assessmentInquerySubject.columns01 = [
    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false, editor: Slick.Editors.Text },
    	{ id: "gyobeon", name: "교번", field: "gyobeon", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "sagwanNo", name: "후보생번호", field: "sagwanNo", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "kname", name: "성명", field: "kname", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "daedaeNm", name: "소속", field: "daedaeNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "hakgundanNm", name: "학군단", field: "hakgundanNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "sebuGwajeNmF", name: "세부과제", field: "sebuGwajeNmF", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "rankJeomsu", name: "평가점수", field: "rankJeomsu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "gajeomJeomsu", name: "가감점", field: "gajeomJeomsu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "hwansanJeomsu", name: "최종점수", field: "hwansanJeomsu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "hwakjeongYnNm", name: "제출여부", field: "hwakjeongYnNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "jeongjeongYn", name: "정정신청", field: "jeongjeongYn", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "bigo", name: "비고", field: "bigo", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
	];

    // Instantiate SlickGrid and SlickDataView
    assessmentInquerySubject.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
    assessmentInquerySubject.grid01 = new Slick.Grid("#assessmentInquerySubject-myGrid01", assessmentInquerySubject.dataView01, assessmentInquerySubject.columns01, assessmentInquerySubject.options01);
    assessmentInquerySubject.grid01.setSelectionModel(new Slick.RowSelectionModel());

    // Resizer plugin for grid resizing
    assessmentInquerySubject.resizer01 = new Slick.Plugins.Resizer({
        container: '#assessmentInquerySubject-myContainer01',
        rightPadding: 0,
        bottomPadding: 90,
        minHeight: 180,
        minWidth: 300
    });
    assessmentInquerySubject.grid01.registerPlugin(assessmentInquerySubject.resizer01);
 	// 총 건수 초기화
    $('#assessmentInquerySubject').find('#rowCnt01').text("총 0 건");
 	
  	//---------------------------------------------------
	// 그리드 이벤트 처리
	//---------------------------------------------------
		assessmentInquerySubject.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
		assessmentInquerySubject.grid01.updateRowCount();
		assessmentInquerySubject.grid01.render();
		
		// 총 건수 표시
		$('#assessmentInquerySubject').find('#rowCnt01').text("총 " + args.itemCount + " 건");
	});
	},
	
	
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/standard/selectInquerySubjectList.do",
	        data : { 
	        	chasu: $('#assessmentInquerySubject').find("#s_hunryeonChasu").val(),
	        	year: $('#assessmentInquerySubject').find("#s_year").val(),
	        	gwamokCd: $('#assessmentInquerySubject').find("#s_gwamokCd").val(),
	        	gwajeonggb: $('#assessmentInquerySubject').find("#s_gwajeongGb").val(),
	        	s_psDaedae: $('#assessmentInquerySubject').find("#s_psDaedae").val(),
	        	s_psJungdae: $('#assessmentInquerySubject').find("#s_psJungdae").val(),
	        	s_psSodae: $('#assessmentInquerySubject').find("#s_psSodae").val(),
	        	s_jechulYn: $('#assessmentInquerySubject').find("#s_jechulYn").val(),
	        	s_toesoYn: $('#assessmentInquerySubject').find("#s_toesoYn").val(),
	        },
	        success : assessmentInquerySubject.selectListCallback01
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터_selectInquerySubjectList1:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectInquerySubjectList1:", resultList);    // 결과 리스트 확인
       
	    assessmentInquerySubject.data01 = resultList;

	    for (var i = 0; i < assessmentInquerySubject.data01.length; i++) {

	    	assessmentInquerySubject.data01[i].stat = "R";
	    	assessmentInquerySubject.data01[i].id = "id_" + i;
	    	assessmentInquerySubject.data01[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped selectInquerySubjectList1:", assessmentInquerySubject.data01); // Check the final mapped data
	    
	    assessmentInquerySubject.dataView01.beginUpdate();
	    assessmentInquerySubject.dataView01.setItems(assessmentInquerySubject.data01);
	    assessmentInquerySubject.dataView01.endUpdate();
	    
	    assessmentInquerySubject.grid01.setFocus();
	    assessmentInquerySubject.grid01.invalidate();
	},
	
	selectList02 : function() {
		openModalPopup('searchSubjectModal');
		$("#searchSubjectModal").find(".confirm").on("click", function(e) {
			if (searchSubjectModal.setReturnItem()) {
				var returnItem = searchSubjectModal.returnItem;
				
				// 과목 코드와 과목명 설정
				$('#assessmentInquerySubject').find("#s_gwamokCd").val(returnItem.gwamokCd);
				$('#assessmentInquerySubject').find("#s_gwamokNm").val(returnItem.gwamokNm);
				closeModalPopup('searchSubjectModal');
			}
		});
	},
	
	
	selectList04 : function() {
		openModalPopup('searchCadetModal');
		$("#searchCadetModal").find(".confirm").on("click", function(e) {
			if (searchCadetModal.setReturnItem()) {
				var returnItem = searchCadetModal.returnItem;
				
				// 과목 코드와 과목명 설정
				$('#assessmentInquerySubject').find("#s_sagwanNo").val(returnItem.sagwanNo);
				$('#assessmentInquerySubject').find("#s_kname").val(returnItem.kname);
				closeModalPopup('searchCadetModal');
			}
		});
	},
	
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (assessmentInquerySubject.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("평가점검표", assessmentInquerySubject.grid01.getColumns(), assessmentInquerySubject.dataView01.getItems(), assessmentInquerySubject.menuInfo);
		}
	},
	
};



</script>	