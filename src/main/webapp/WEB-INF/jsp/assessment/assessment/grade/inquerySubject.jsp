<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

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
	
	<!-- 검색 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center">
<!-- 				<div class="col-sm-auto"> -->
<!-- 					<input type="text" class="form-control form-control-sm" placeholder="작성부서 입력" name="s_jakseongBuseoCd" id="s_jakseongBuseoCd" title="작성부서명 입력" /> -->
<!-- 				</div> -->
				<div class="col-sm-auto">
					<input type="number" class="form-control form-control-sm" name="s_year" id="s_year" title="훈련 년도" min="2000" max="2100" step="1" value="2025">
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
					<select class="form-select form-select-sm" name="s_psDaedae" id="s_psDaedae" title="대대"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>									
				</div>
				<div class="col-sm-auto">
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
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_toesoYn" id="s_toesoYn" title="중도퇴소자"></select>
				</div>
				<div class="col-sm-auto d-flex align-items-center">
				  <label class="me-2">중도퇴소자:</label>
				  <input class="form-check-input toggle-radio" type="radio" id="s_toesoYn" name="s_toesoYn" value="Y">
				</div>
				<div class="col-sm-auto d-flex align-items-center">
				  <label class="me-2">제출여부:</label>
				  <input class="form-check-input toggle-radio" type="radio" id="s_jechulYn" name="s_jechulYn" value="Y">
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_psSodae" id="s_psSodae" title="소대"></select>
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
	/* $('#assessmentInquerySubject').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentInquerySubject').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentInquerySubject').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentInquerySubject').find("#s_gwajeongGb").val()
		});
	});  */
	// 검색조건: 과정구분 변경
	/* $('#assessmentRegisterTaskInstructor').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterTaskInstructor').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentRegisterTaskInstructor').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentRegisterTaskInstructor').find("#s_gwajeongGb").val()
		});
	}); */
	
	$('#assessmentInquerySubject').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    /* ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentInquerySubject').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#assessmentInquerySubject').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentInquerySubject').find("#s_gwajeongGb").val()
			});
   		} */
	});  
	
	$('#assessmentInquerySubject').find('#s_psDaedae').setCommonCodeList({
		 daedae_gb     : '01'
	    ,s_year 	   : $('#assessmentInquerySubject').find("#s_year").val()
	    ,s_gwajeongGb  : $('#assessmentInquerySubject').find("#s_gwajeongGb").val()
	    ,s_chasu       : $('#assessmentInquerySubject').find("#s_hunryeonChasu").val()
	    	
	   
	});  
	// 조회
	$("#assessmentInquerySubject").find("#btnSelect01").on("click", function() {
		assessmentInquerySubject.selectList01();
	});
	
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	assessmentInquerySubject.selectList01();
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
	        	gwajeonggb: $('#assessmentInquerySubject').find("#s_gwajeongGb").val(),
	        	gwamokcd: $('#assessmentInquerySubject').find("#s_gwamokCd").val(),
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
	
	
}


/* function toggleRadio(radio) {
    if (radio.value === "Y") {
      radio.value = "N";
      document.getElementById("s_toesoYn_label").innerText = "아니오";
    } else {
      radio.value = "Y";
      document.getElementById("s_toesoYn_label").innerText = "예";
    }
  }  */

</script>	