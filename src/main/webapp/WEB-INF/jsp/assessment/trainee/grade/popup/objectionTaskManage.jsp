<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!-- 이의제기 모달 -->
<div class="modal fade" id="objectionTaskManageModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">이의제기 관리</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('objectionTaskManageModal');"></button>
			</div>


				  <!-- 평가과목 -->
			  <div class="col-12">
			    <div class="card mb-1">
			      <div class="card-body" style="padding: 8px;">
			        <div class="row align-items-center mb-2">
			         <div class="col-12 d-flex justify-content-between align-items-center">
					  <div class="d-flex align-items-center">
					    <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					    <div class="ms-1">이의제기 관리</div>
					  </div>
					  <div class="d-flex align-items-center">
						  <div id="rowCnt01" class="me-3" hidden>총 0 건</div> <!-- 기존 me-2 → me-3 -->
						
						
						  <button type="button" class="btn btn-sm btn-outline-primary ms-2" id="btnManageSelect01">
						    <i class="bx bx-search"></i> 조회
						  </button>
						</div>
						</div>
			        </div>
			        <div class="row align-items-center">
			          <div class="col-sm d-flex" id="GradeInquiryManage-myContainer01">
			            <div id="GradeInquiryManage-myGrid01" class="slick-container alpine-theme"></div>
			          </div>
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
	
	console.log("8888");
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	assessmentGradeInquiry.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentGradeInquiry.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------

	



	
	// 조회
	$("#assessmentGradeInquiry").find("#btnSelect01").on("click", function() {
		assessmentGradeInquiry.selectList01();
	});
	

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentInquerySubject.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentGradeInquiry = {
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
		headerHeight: headerHeight*2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,	
	},
	
	
	
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		assessmentGradeInquiry.initGrid01();
	},
	
	
	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01: function() {
    if (assessmentGradeInquiry.dataView01) assessmentGradeInquiry.dataView01.destroy();
    if (assessmentGradeInquiry.grid01) assessmentGradeInquiry.grid01.destroy();

    // Define the columns to match the fields in the resultList
    assessmentGradeInquiry.columns01 = [
    	{ id: "sunwi", name: "순위", field: "sunwi", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
    	{ id: "gunbeon", name: "군번", field: "gunbeon", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "kname", name: "성명", field: "kname", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "sosokBudaeNm", name: "소속부대", field: "sosokBudaeNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "gyegeupNm", name: "계급", field: "gyegeupNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "sexCdNm", name: "성별", field: "sexCdNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
 
	];
    
    
    // Instantiate SlickGrid and SlickDataView
    assessmentGradeInquiry.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
    assessmentGradeInquiry.grid01 = new Slick.Grid("#assessmentGradeInquiry-myGrid01", assessmentGradeInquiry.dataView01, assessmentGradeInquiry.columns01, assessmentGradeInquiry.options01);
    assessmentGradeInquiry.grid01.setSelectionModel(new Slick.RowSelectionModel());

    // Resizer plugin for grid resizing
    assessmentGradeInquiry.resizer01 = new Slick.Plugins.Resizer({
        container: '#assessmentGradeInquiry-myContainer01',
        rightPadding: 0,
        bottomPadding: 90,
        minHeight: 180,
        minWidth: 300
    });
    assessmentGradeInquiry.grid01.registerPlugin(assessmentGradeInquiry.resizer01);
 	// 총 건수 초기화
    $('#assessmentGradeInquiry').find('#rowCnt01').text("총 0 건");
 	
  	//---------------------------------------------------
	// 그리드 이벤트 처리
	//---------------------------------------------------
		assessmentGradeInquiry.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
		assessmentGradeInquiry.grid01.updateRowCount();
		assessmentGradeInquiry.grid01.render();
		
		// 총 건수 표시
		$('#assessmentGradeInquiry').find('#rowCnt01').text("총 " + args.itemCount + " 건");
	});
  	
		 if (assessmentGradeInquiry.createHeaderRow01) assessmentGradeInquiry.createHeaderRow01();	
		    
		 // 헤더 grouping 관련 다시 그리기
			assessmentGradeInquiry.grid01.onRendered.subscribe(function (e, args) {
				assessmentGradeInquiry.createHeaderRow01();
			});
	},
	
	
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		
		// ✅ 훈련명 유효성 검사 여기 추가!
		
	    var ajaxOption = {
	        url : contextRoot + "/assessment/trainee/grade/selectGradeInquiryList.do",
	        data : { 
	        	s_kname: $('#assessmentGradeInquiry').find("#s_kname").val(),
	        },
	        success : assessmentGradeInquiry.selectListCallback01
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터_selectGradeInquiryList:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectGradeInquiryList:", resultList);    // 결과 리스트 확인
       
	    assessmentGradeInquiry.data01 = resultList;

	    for (var i = 0; i < assessmentGradeInquiry.data01.length; i++) {

	    	assessmentGradeInquiry.data01[i].stat = "R";
	    	assessmentGradeInquiry.data01[i].id = "id_" + i;
	    	assessmentGradeInquiry.data01[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped _selectGradeInquiryList:", assessmentGradeInquiry.data01); // Check the final mapped data
	    
	    assessmentGradeInquiry.dataView01.beginUpdate();
	    assessmentGradeInquiry.dataView01.setItems(assessmentGradeInquiry.data01);
	    assessmentGradeInquiry.dataView01.endUpdate();
	    
	    assessmentGradeInquiry.grid01.setFocus();
	    assessmentGradeInquiry.grid01.invalidate();
	},
	

	
};



</script>
