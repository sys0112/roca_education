<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<div class="page-content" id="assessmentRegisterSubject" style="padding: 10px 3px 3px 3px">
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
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		  <p>- 평가 미대상 과목 : 해당 훈련차수에 평가하지 않는 과목</p>
		  <p>- 평가 과목 : 해당 훈련차수에 평가를 진행하는 과목</p>
		  <p style="color: red;">- 평가 미대상 과목 중 평가하고자 하는 과목을 선택한 후 [전송] 버튼을 클릭하면 평가대상 과목으로 저장됩니다.</p>
		  <p style="color: red;">- [연도/과목별 주교관관리] 화면에서 등록된 주교관의 정보도 [평가과목별 교관관리]로 복사됩니다.</p>
		  <p style="color: red;">(단, 연도/과목별 주교관이 지정되어 있지 않을 경우 별도로 과목별 주교관을 지정해주어야 합니다)</p>
	</div>	
	
	<div class="row">
  <div class="col-sm-6">
    <div class="card mb-1">
      <div class="card-body" style="padding: 8px;">
        <div class="row align-items-center mb-2">
          <div class="col-sm-6 d-flex">
            <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
            <div class="ms-1">평가 미대상 과목</div>
          </div>
          <div class="col-sm-5 text-end">
            <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSend01"><i class="bx bx-book-add"></i>전송</button>
          </div>
        </div>
        <div class="row align-items-center">
          <div class="col-sm d-flex" id="assessmentRegisterSubject-myContainer01">
            <div id="assessmentRegisterSubject-myGrid01" class="slick-container alpine-theme"></div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <div class="col-sm-6">
    <div class="card mb-1">
      <div class="card-body" style="padding: 8px;">
        <div class="row align-items-center mb-2">
          <div class="col-sm-6 d-flex">
            <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
            <div class="ms-1">평가 대상 과목</div>
          </div>
          <div class="col-sm-5 text-end">
            <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>
          </div>
        </div>
        <div class="row align-items-center">
          <div class="col-sm d-flex" id="assessmentRegisterSubject-myContainer02">
            <div id="assessmentRegisterSubject-myGrid02" class="slick-container alpine-theme"></div>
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
	assessmentRegisterSubject.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentRegisterSubject.initGridAll();
	
	//---------------------------------------------------
	// 검색조건 select 설정
	//---------------------------------------------------
	// 업무구분
	assessmentRegisterSubject.setBoardGb_ass();
	
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#assessmentRegisterSubject").find("#btnSelect01").on("click", function() {
		assessmentRegisterSubject.selectList01();
		assessmentRegisterSubject.selectList02();
	});
	
	// 전송
	$("#assessmentRegisterSubject").find("#btnSend01").on("click", function() {
		assessmentRegisterSubject.sendList();
	});
	
	// 삭제
	$("#assessmentRegisterSubject").find("#btnDelete01").on("click", function() {
		assessmentRegisterSubject.rowDelete01();
	});
	
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	assessmentRegisterSubject.selectList01();
    assessmentRegisterSubject.selectList02();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentRegisterSubject = {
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
		assessmentRegisterSubject.initGrid01();
		assessmentRegisterSubject.initGrid02();
	},
	
	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01: function() {
    if (assessmentRegisterSubject.dataView01) assessmentRegisterSubject.dataView01.destroy();
    if (assessmentRegisterSubject.grid01) assessmentRegisterSubject.grid01.destroy();

    // Define the columns to match the fields in the resultList
    assessmentRegisterSubject.columns01 = [
    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
    	{ id: "gwamokNm", name: "과목 구분", field: "gwamokNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "panjeongMethod", name: "판정방법", field: "panjeongMethod", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "gijunBiyul", name: "합격기준", field: "gijunBiyul", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "userNm", name: "교관명", field: "userNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "buseoCd", name: "소속", field: "buseoCd", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "gyegeupCd", name: "계급", field: "gyegeupCd", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	];

    // Instantiate SlickGrid and SlickDataView
    assessmentRegisterSubject.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
    assessmentRegisterSubject.grid01 = new Slick.Grid("#assessmentRegisterSubject-myGrid01", assessmentRegisterSubject.dataView01, assessmentRegisterSubject.columns01, assessmentRegisterSubject.options01);
    assessmentRegisterSubject.grid01.setSelectionModel(new Slick.RowSelectionModel());

    // Resizer plugin for grid resizing
    assessmentRegisterSubject.resizer01 = new Slick.Plugins.Resizer({
        container: '#assessmentRegisterSubject-myContainer01',
        rightPadding: 0,
        bottomPadding: 90,
        minHeight: 180,
        minWidth: 300
    });
    assessmentRegisterSubject.grid01.registerPlugin(assessmentRegisterSubject.resizer01);
	},
	
	initGrid02: function() {
	    if (assessmentRegisterSubject.dataView02) assessmentRegisterSubject.dataView02.destroy();
	    if (assessmentRegisterSubject.grid02) assessmentRegisterSubject.grid02.destroy();

	    // Define the columns to match the fields in the resultList
	    assessmentRegisterSubject.columns02 = [
	    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
	    	{ id: "gwamokGb", name: "과목구분", field: "gwamokGb", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
		];

	    // Instantiate SlickGrid and SlickDataView
	    assessmentRegisterSubject.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
	    assessmentRegisterSubject.grid02 = new Slick.Grid("#assessmentRegisterSubject-myGrid02", assessmentRegisterSubject.dataView02, assessmentRegisterSubject.columns02, assessmentRegisterSubject.options01);
	    assessmentRegisterSubject.grid02.setSelectionModel(new Slick.RowSelectionModel());

	    // Resizer plugin for grid resizing
	    assessmentRegisterSubject.resizer02 = new Slick.Plugins.Resizer({
	        container: '#assessmentRegisterSubject-myContainer02',
	        rightPadding: 0,
	        bottomPadding: 90,
	        minHeight: 180,
	        minWidth: 300
	    });
	    assessmentRegisterSubject.grid02.registerPlugin(assessmentRegisterSubject.resizer02);
		},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/standard/selectRegisterSubjectList.do",
	        data : { 
	        	chasu: $('#assessmentRegisterSubject').find("#s_hunryeon_chasu").val(),
	        	year: $('#assessmentRegisterSubject').find("#s_year").val(),
	        	gwajeonggb: $('#assessmentRegisterSubject').find("#s_gwajeong_gb").val(),
	        },
	        success : assessmentRegisterSubject.selectListCallback01
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터R999:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트R999:", resultList);    // 결과 리스트 확인
       
	    assessmentRegisterSubject.data01 = resultList;

	    for (var i = 0; i < assessmentRegisterSubject.data01.length; i++) {

	        assessmentRegisterSubject.data01[i].stat = "R";
	        assessmentRegisterSubject.data01[i].id = "id_" + i;
	        assessmentRegisterSubject.data01[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped data666:", assessmentRegisterSubject.data01); // Check the final mapped data
	    
	    assessmentRegisterSubject.dataView01.beginUpdate();
	    assessmentRegisterSubject.dataView01.setItems(assessmentRegisterSubject.data01);
	    assessmentRegisterSubject.dataView01.endUpdate();
	    
	    assessmentRegisterSubject.grid01.setFocus();
	    assessmentRegisterSubject.grid01.invalidate();
	},
	
	selectList02 : function() {
	    var ajaxOption2 = {
	        url : contextRoot + "/assessment/assessment/standard/selectRegisterSubjectList2.do",
	        data : { 
	        	chasu: $('#assessmentRegisterSubject').find("#s_hunryeon_chasu").val(),
	        	year: $('#assessmentRegisterSubject').find("#s_year").val(),
	        	gwajeonggb: $('#assessmentRegisterSubject').find("#s_gwajeong_gb").val(), 
	        	},
	        success : assessmentRegisterSubject.selectListCallback02
	    };
	    ajaxRequest(ajaxOption2);
	},
	
	selectListCallback02 : function(responseData2, resultList2) {
	    console.log("응답 데이터R0101:", responseData2);  // 응답 데이터 확인
	    console.log("결과 리스트R0101:", resultList2);    // 결과 리스트 확인
	    
	    assessmentRegisterSubject.data02 = resultList2;

	    for (var i = 0; i < assessmentRegisterSubject.data02.length; i++) {

	        assessmentRegisterSubject.data02[i].stat = "R";
	        assessmentRegisterSubject.data02[i].id = "id_" + i;
	        assessmentRegisterSubject.data02[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped data888:", assessmentRegisterSubject.data02); // Check the final mapped data
	    
	    assessmentRegisterSubject.dataView02.beginUpdate();
	    assessmentRegisterSubject.dataView02.setItems(assessmentRegisterSubject.data02);
	    assessmentRegisterSubject.dataView02.endUpdate();
	    
	    assessmentRegisterSubject.grid02.setFocus();
	    assessmentRegisterSubject.grid02.invalidate();
       
	},
	
	//---------------------------------------------------
	// 리스트 삭제
	//---------------------------------------------------
	
	rowDelete01 : function() {
		if (assessmentRegisterSubject.grid02.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (assessmentRegisterSubject.grid02.activeRow === undefined || assessmentRegisterSubject.grid02.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			assessmentRegisterSubject.grid02.getEditController().commitCurrentEdit();
			
			
			var activeRow = assessmentRegisterSubject.grid02.activeRow;
			
			
			confirmModal.show("삭제확인", "[" + assessmentRegisterSubject.grid02.data.items[activeRow].no + "] 삭제 하시겠습니까?");
			
			// Remove the aria-hidden attribute before showing the modal (if needed)
			$("#confirmModal").removeAttr("aria-hidden");

			// When hiding the modal, set aria-hidden back to true
			$("#confirmModal").on('hidden.bs.modal', function () {
			    $(this).attr("aria-hidden", "true");
			});
			
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				
			    
				var ajaxOption = {
					url : contextRoot + "/assessment/assessment/standard/deleteRegisterSubjectList.do",
					 data: {
					        row_NYEONDO: assessmentRegisterSubject.grid02.data.items[activeRow].nyeondo,
					        row_GWAJEONG_GB: assessmentRegisterSubject.grid02.data.items[activeRow].gwajeongGb,
					        row_CHASU: assessmentRegisterSubject.grid02.data.items[activeRow].chasu,
					        row_GWAMOK_CD: assessmentRegisterSubject.grid02.data.items[activeRow].gwamokCd
					    },
					success : assessmentRegisterSubject.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
	},
	
	
	//---------------------------------------------------
	// 리스트 전송
	//---------------------------------------------------
	
	sendList : function() {
		if (assessmentRegisterSubject.grid01.data.items.length == 0) {
			warningModal.show("확인", "전송할 데이터가 없습니다.");
		} else if (assessmentRegisterSubject.grid01.activeRow === undefined || assessmentRegisterSubject.grid01.activeRow === null) {
			warningModal.show("확인", "전송할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			assessmentRegisterSubject.grid01.getEditController().commitCurrentEdit();
			
			
			var activeRow = assessmentRegisterSubject.grid01.activeRow;
			
			
			confirmModal.show("전송확인", "[" + assessmentRegisterSubject.grid01.data.items[activeRow].no + "] 전송 하시겠습니까?");
			
			
			$("#confirmModal").on("shown.bs.modal", function () {
			    $(".modal-body, .modal-footer", this).attr("aria-hidden", "true"); // 모달 내용 비활성화
			    $(".confirm", this).removeAttr("aria-hidden").focus(); // 확인 버튼 활성화 및 포커스 이동
			});

			$("#confirmModal").on("hidden.bs.modal", function () {
			    $(".modal-body, .modal-footer", this).removeAttr("aria-hidden"); // 모든 요소 다시 활성화
			    $("#someElement").focus(); // 이전 요소로 포커스 이동
			});






			
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/assessment/assessment/standard/sendRegisterSubjectList.do",
					 data: {
						    year: $('#assessmentRegisterSubject').find("#s_year").val(),
						    gwajeonggb: $('#assessmentRegisterSubject').find("#s_gwajeong_gb").val(),
					        row_GWAJEONG_GB: assessmentRegisterSubject.grid01.data.items[activeRow].gwajeongGb,
					        row_CHASU: assessmentRegisterSubject.grid01.data.items[activeRow].chasu,
					        row_GWAMOK_CD: assessmentRegisterSubject.grid01.data.items[activeRow].gwamokCd,
					        row_GIJUN_BIYUL: assessmentRegisterSubject.grid01.data.items[activeRow].gijunBiyul,
					        row_PANJEONG_METHOD: assessmentRegisterSubject.grid01.data.items[activeRow].panjeongMethod,
					        
					    },
					success : assessmentRegisterSubject.sendCallback
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	sendCallback : function(responseData) {
		console.log("AJAX 요청 데이터1215:", responseData);
	},
	
	
	//---------------------------------------------------
	// 검색조건: 상세업무 select 설정
	//---------------------------------------------------
	setBoardGb_ass: function() {
    $('#assessmentRegisterSubject').find('#s_year').setCommonCodeList({
	        codeLvl     : '4',
	        daeCd       : 'CS110',
	        callbackFunc: function() {
	            // 첫 번째 선택 및 값 설정
	            $('#assessmentRegisterSubject').find('#s_year').val(2020).trigger("change");
	            $('#assessmentRegisterSubject').find('#s_gwajeong_gb').val(211).trigger("change");
	            $('#assessmentRegisterSubject').find('#s_hunryeon_chasu').val(1).trigger("change");
	        },
	    });
	}


}
</script>
