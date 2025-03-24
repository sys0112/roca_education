<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<div class="page-content" id="assessmentRegisterTaskInstructor" style="padding: 10px 3px 3px 3px">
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
					<input type="number" class="form-control form-control-sm" name="s_year" id="s_year" title="훈련 년도" min="2000" max="2100" step="1">

				</div>
				<div class="col-sm-3">
					<input type="text" class="form-control form-control-sm" placeholder="과정구분" name="s_gwajeong_gb" id="s_gwajeong_gb" title="과정구분" />
				</div>
				<div class="col-sm-3">
					<input type="text" class="form-control form-control-sm" placeholder="훈련명" name="s_hunryeon_chasu" id="s_hunryeon_chasu" title="훈련명" />
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>									
				</div>
			</div>
		</div>
	</div>
	
	
	<div class="row">
  <!-- 평가과목 -->
  <div class="col-sm-6">
    <div class="card mb-1">
      <div class="card-body" style="padding: 8px;">
        <div class="row align-items-center mb-2">
          <div class="col-sm-6 d-flex">
            <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
            <div class="ms-1">평가과목</div>
          </div>
        </div>
        <div class="row align-items-center">
          <div class="col-sm d-flex" id="assessmentRegisterTaskInstructor-myContainer01">
            <div id="assessmentRegisterTaskInstructor-myGrid01" class="slick-container alpine-theme"></div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- 평가과목 상세정보 -->
	 <div class="col-sm-6">
	    <div class="card mb-1">
	        <div class="card-body" style="padding: 8px;">
	            <div class="row align-items-center mb-2">
	                <div class="col-sm-6 d-flex">
	                    <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
	                    <div class="ms-1">평가과목 상세정보</div>
	                </div>
	                <div class="col-sm-6 d-flex justify-content-end gap-2">
	                    <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01" style="white-space: nowrap;"><i class="bx bx-plus"></i> 행추가</button>
	                    <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01" style="white-space: nowrap;"><i class="bx bx-trash"></i> 행삭제</button>
	                    <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01" style="white-space: nowrap;"><i class="bx bx-save"></i> 저장</button>
	                </div>  
	            </div>
	            <div class="card mb-1">
					  <p style="color: red;">- 판정방법이 합불제일 경우 합격기준 비율, 등급제일 경우 세부 등급기준표를 반드시 입력하여야 합니다. </p>
					  <p>- 합불제 : 평가성적에 따라서 합격, 불합격 여부를 판정</p>
					  <p>- 이수제 : 해당 과목 이수, 미이수 여부만을 판정 (배점이 없는 과목)</p>
					  <p>- 등급제 : 과목별 총 취득점수의 구간에 따라 등급과 환산점수를 부여</p>
				</div>	
	            <div class="row align-items-center">
	                <div class="col-sm d-flex" id="assessmentRegisterTaskInstructor-myContainer02">
	                    <div id="assessmentRegisterTaskInstructor-myGrid02" class="slick-container alpine-theme"></div>
	                </div>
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
	assessmentRegisterTaskInstructor.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentRegisterTaskInstructor.initGridAll();
	
	//---------------------------------------------------
	// 검색조건 select 설정
	//---------------------------------------------------
	// 업무구분
	// assessmentRegisterTaskInstructor.setBoardGb_taskInstructor();
	
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#assessmentRegisterTaskInstructor").find("#btnSelect01").on("click", function() {
		assessmentRegisterTaskInstructor.selectList01();
	});
	
	
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	assessmentRegisterSubject.selectList01();
});


//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentRegisterTaskInstructor = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	resizer02 : null,
	pagination01 : null,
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
		//createPreHeaderPanel: true,	// 헤더 grouping 사용하는 경우 true (default: false)
	    //showPreHeaderPanel: true,		// 단일행 헤더 grouping 사용인 경우 false, 2개행 헤더인 경우 true (default: false)
	    //preHeaderPanelHeight: 30,		// 2개행 헤더 사용하는 경우 상단 행 높이
	},

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		assessmentRegisterTaskInstructor.initGrid01();
		// assessmentRegisterTaskInstructor.initGrid02();
	},
	
	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01: function() {
    if (assessmentRegisterTaskInstructor.dataView01) assessmentRegisterTaskInstructor.dataView01.destroy();
    if (assessmentRegisterTaskInstructor.grid01) assessmentRegisterTaskInstructor.grid01.destroy();

    // Define the columns to match the fields in the resultList
    assessmentRegisterTaskInstructor.columns01 = [
    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
    	{ id: "gwamokGbNm", name: "과목구분", field: "gwamokGbNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	];

    // Instantiate SlickGrid and SlickDataView
    assessmentRegisterTaskInstructor.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
    assessmentRegisterTaskInstructor.grid01 = new Slick.Grid("#assessmentRegisterTaskInstructor-myGrid01", assessmentRegisterTaskInstructor.dataView01, assessmentRegisterTaskInstructor.columns01, assessmentRegisterTaskInstructor.options01);
    assessmentRegisterTaskInstructor.grid01.setSelectionModel(new Slick.RowSelectionModel());

    // Resizer plugin for grid resizing
    assessmentRegisterTaskInstructor.resizer01 = new Slick.Plugins.Resizer({
        container: '#assessmentRegisterTaskInstructor-myContainer01',
        rightPadding: 0,
        bottomPadding: 90,
        minHeight: 180,
        minWidth: 300
    });
    assessmentRegisterTaskInstructor.grid01.registerPlugin(assessmentRegisterTaskInstructor.resizer01);
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/standard/selectRegisterTaskInstructorList.do",
	        data : { 
	        	chasu: $('#assessmentRegisterTaskInstructor').find("#s_hunryeon_chasu").val(),
	        	year: $('#assessmentRegisterTaskInstructor').find("#s_year").val(),
	        	gwajeonggb: $('#assessmentRegisterTaskInstructor').find("#s_gwajeong_gb").val(),
	        },
	        success : assessmentRegisterTaskInstructor.selectListCallback01
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터_selectRegisterTaskInstructorList1:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectRegisterTaskInstructorList1:", resultList);    // 결과 리스트 확인
       
	    assessmentRegisterTaskInstructor.data01 = resultList;

	    for (var i = 0; i < assessmentRegisterTaskInstructor.data01.length; i++) {

	    	assessmentRegisterTaskInstructor.data01[i].stat = "R";
	    	assessmentRegisterTaskInstructor.data01[i].id = "id_" + i;
	    	assessmentRegisterTaskInstructor.data01[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped selectRegisterTaskInstructorList1:", assessmentRegisterTaskInstructor.data01); // Check the final mapped data
	    
	    assessmentRegisterTaskInstructor.dataView01.beginUpdate();
	    assessmentRegisterTaskInstructor.dataView01.setItems(assessmentRegisterTaskInstructor.data01);
	    assessmentRegisterTaskInstructor.dataView01.endUpdate();
	    
	    assessmentRegisterTaskInstructor.grid01.setFocus();
	    assessmentRegisterTaskInstructor.grid01.invalidate();
	}
	

	



}
</script>