<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<div class="page-content" id="assessmentInquerySubject" style="padding: 0.25rem 3px 3px 3px">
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
	
	      <!-- 성명/번호 
      <div class="col-md-auto">
        <label for="s_sagwanNo" class="form-label mb-1">성명/번호</label>
        <div class="input-group input-group-sm">
          <input type="text" class="form-control text-center" name="s_sagwanNo" id="s_sagwanNo" />
          <button class="btn btn-outline-secondary" type="button" id="btnSelect04">
            <i class="bx bx-search"></i>
          </button>
          <input type="text" class="form-control form-control-sm text-center" name="s_kname" id="s_kname">
        </div>
      </div>
    </div>-->
	
      <!-- 성명/번호 
      <div class="col-md-auto">
        <label for="s_sagwanNo" class="form-label mb-1">성명/번호</label>
        <div class="input-group input-group-sm">
          <input type="text" class="form-control text-center" name="s_sagwanNo" id="s_sagwanNo" />
          <button class="btn btn-outline-secondary" type="button" id="btnSelect04">
            <i class="bx bx-search"></i>
          </button>
          <input type="text" class="form-control form-control-sm text-center" name="s_kname" id="s_kname">
        </div>
      </div>
    </div>-->
	
	<div class="card mb-1">
		<div class="card-body px-3 py-2">
		  <!-- 첫 번째 줄 -->
		  <div class="row mb-2 g-2">
			<!-- 훈련년도 -->
			<div class="col-md-auto">
			  <label for="s_year" class="form-label mb-1">훈련년도</label>
			  <input type="number" class="form-control form-control-sm text-center" id="s_year" name="s_year" value="${SYSDATE.substring(0, 4)}" />
			</div>
	  
			<!-- 과정구분 -->
			<div class="col-md-auto">
			  <label for="s_gwajeongGb" class="form-label mb-1">과정구분</label>
			  <select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb">
				<option value="" disabled selected hidden>선택</option>
			  </select>
			</div>
			
			<!-- 훈련명 -->
			<div class="col-md-auto">
			  <label for="s_hunryeonChasu" class="form-label mb-1">훈련명</label>
			  <select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu">
				<option value="" disabled selected hidden>선택</option>
			  </select>
			</div>
	  
			<!-- 과목코드 -->
			<div class="col-md-auto">
			  <label for="s_gwamokCd" class="form-label mb-1">과목코드</label>
			  <div class="input-group input-group-sm">
				<input type="text" class="form-control text-center" name="s_gwamokCd" id="s_gwamokCd" />
				<button class="btn btn-outline-secondary" type="button" id="btnSelect02">
				  <i class="bx bx-search"></i>
				</button>
				<input type="text" class="form-control form-control-sm text-center" name="s_gwamokNm" id="s_gwamokNm">
			  </div>
			</div>
	  
	  
	  
	  
		  <!-- 두 번째 줄 -->
		  <div class="row align-items-end g-2">
			<!-- 중도퇴소자  -->
			<div class="col-md-auto">
			  <label class="form-label mb-1">중도퇴소자</label><br />
			  <div class="form-check form-check-inline">
				<input class="form-check-input" type="radio" name="s_toesoYn" id="s_toesoYn_Y" value="Y" />
				<label class="form-check-label" for="s_toesoYn_Y">포함</label>
			  </div>
			  <div class="form-check form-check-inline">
				<input class="form-check-input" type="radio" name="s_toesoYn" id="s_toesoYn_N" value="N" checked />
				<label class="form-check-label" for="s_toesoYn_N">미포함</label>
			  </div>
			</div>
	  
			<input type="hidden" id="s_toesoYn" name="s_toesoYn" value="">
			
			
			<!-- 제출여부 -->
			<div class="col-md-auto">
			  <label class="form-label mb-1">제출여부</label><br />
			  <div class="form-check form-check-inline">
				<input class="form-check-input" type="radio" name="s_jechulYn" id="s_jechulYn_ALL"  value="" checked />
				<label class="form-check-label" for="s_jechulYn_ALL">전체</label>
			  </div>
			  <div class="form-check form-check-inline">
				<input class="form-check-input" type="radio" name="s_jechulYn" id="s_jechulYn_Y" value="Y" />
				<label class="form-check-label" for="s_jechulYn_Y">제출</label>
			  </div>
			  <div class="form-check form-check-inline">
				<input class="form-check-input" type="radio" name="s_jechulYn" id="s_jechulYn_N" value="N" />
				<label class="form-check-label" for="s_jechulYn_N">미제출</label>
			  </div>
			</div>
	  
			  <!-- 선택된 값을 저장할 hidden input -->
			  <input type="hidden" id="s_jechulYn" name="s_jechulYn" value="">
						  
			<!-- 대대 -->
			<div class="col-md-auto">
			  <label for="s_psDaedae" class="form-label mb-1">대대</label>
			  <select class="form-select form-select-sm" name="s_psDaedae" id="s_psDaedae" title="대대">
			  </select>
			</div>
	  
			<!-- 중대 -->
			<div class="col-md-auto">
			  <label for="s_psJungdae" class="form-label mb-1">중대</label>
			  <select class="form-select form-select-sm" name="s_psJungdae" id="s_psJungdae" title="중대">
			  </select>
			</div>
	  
			<!-- 소대 -->
			<div class="col-md-auto">
			  <label for="s_psSodae" class="form-label mb-1">소대</label>
			  <select class="form-select form-select-sm" name="s_psSodae" id="s_psSodae" title="소대">
			  </select>
			</div>
	  
			<!-- 버튼 -->
			<div class="col-md-auto">
			  <div class="d-flex gap-1">
				<button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect01">
				  <i class="bx bx-search"></i> 조회
				</button>
				<button type="button" class="btn btn-sm btn-outline-primary" id="btnExcel01">
				  <i class="bx bx-spreadsheet"></i> 엑셀
				</button>
			  </div>
			</div>
		  </div>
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
    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
    	{ id: "gyobeon", name: "교번", field: "gyobeon", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "sagwanNo", name: "후보생번호", field: "sagwanNo", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "kname", name: "성명", field: "kname", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "daedaeNm", name: "소속", field: "daedaeNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "hakgundanNm", name: "학군단", field: "hakgundanNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "sebuGwajeNmF", name: "세부과제", field: "sebuGwajeNmF", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "rankJeomsu", name: "평가점수", field: "rankJeomsu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "gajeomJeomsu", name: "가감점", field: "gajeomJeomsu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "hwansanJeomsu", name: "최종점수", field: "hwansanJeomsu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "hwakjeongYnNm", name: "제출여부", field: "hwakjeongYnNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "jeongjeongYn", name: "정정신청", field: "jeongjeongYn", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "bigo", name: "비고", field: "bigo", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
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
		
		// ✅ 훈련명 유효성 검사 여기 추가!
		var chasuVal = $('#assessmentInquerySubject').find("select[name=s_hunryeonChasu]").val();
		if (!chasuVal || chasuVal.trim() === "") {
			warningModal.show("확인", "훈련 차수를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function () {
				$('#assessmentInquerySubject').find("select[name=s_hunryeonChasu]").focus();
			});
			return;
		}
		
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/standard/selectInquerySubjectList.do",
	        data : { 
	        	chasu: $('#assessmentInquerySubject').find("#s_hunryeonChasu").val(),
	        	year: $('#assessmentInquerySubject').find("#s_year").val(),
	        	gwamokCd: $('#assessmentInquerySubject').find("#s_gwamokCd").val(),
	        	gwajeonggb: $('#assessmentInquerySubject').find("#s_gwajeongGb").val(),
	        	gwajeonggb: $('#assessmentInquerySubject').find("#s_gwajeongGb").val(),
	        	s_psDaedae: $('#assessmentInquerySubject').find("#s_psDaedae").val(),
	        	s_psJungdae: $('#assessmentInquerySubject').find("#s_psJungdae").val(),
	        	s_psSodae: $('#assessmentInquerySubject').find("#s_psSodae").val(),
	        	s_jechulYn: $('#assessmentInquerySubject').find("#s_jechulYn").val(),
	        	s_toesoYn: $('#assessmentInquerySubject').find("#s_toesoYn").val(),
	        	s_sagwanNo: $('#assessmentInquerySubject').find("#s_sagwanNo").val(),
	        	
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