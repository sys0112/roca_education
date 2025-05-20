<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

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
	            <div class="ms-1">개인성적조회</div>
	            <div class="col-sm text-end" id="rowCnt01">총 0 건</div>
	          </div>
	        </div>
	        <div class="row align-items-center">
	          <div class="col-sm d-flex" id="assessmentGradeInquiry-myContainer01">
	            <div id="assessmentGradeInquiry-myGrid01" class="slick-container alpine-theme"></div>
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
	
	// 엑셀
	$('#assessmentGradeInquiry').find("#btnExcel01").on("click", function() {
		assessmentGradeInquiry.excel01();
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
    	{ id: "baejeom", name: "배점", field: "baejeom", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "jeomsu", name: "득점", field: "jeomsu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "bigo", name: "비고", field: "bigo", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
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
	},
	
	
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		
		// ✅ 훈련명 유효성 검사 여기 추가!
		
	    var ajaxOption = {
	        url : contextRoot + "/assessment/trainee/grade/selectGradeInquiryList.do",
	        data : { 
	        	year: $('#assessmentGradeInquiry').find("#s_year").val(),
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
	
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (assessmentGradeInquiry.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("평가점검표", assessmentGradeInquiry.grid01.getColumns(), assessmentGradeInquiry.dataView01.getItems(), assessmentGradeInquiry.menuInfo);
		}
	},
	
};



</script>	