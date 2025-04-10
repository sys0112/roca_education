<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<div class="page-content" id="assessmentInqueryIndivisualCourse" style="padding: 10px 3px 3px 3px">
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
	
	
	<div class="card mb-1">
		<div class="card-body d-flex flex-row gap-4" style="padding: 8px;">
			<!-- 좌측 -->
			<div class="d-flex flex-column align-items-left gap-2">
				<!-- 윗줄 -->
				<div class="d-flex flex-column gap-2 w-80">
				  <!-- 첫 번째 줄 -->
				  <div class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
				    <div class="col-4 d-flex gap-2">
				      <input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
				      <select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
				      </select>
				      <select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명 선택">
				      </select>
				    </div>
				     <div class="col-4 d-flex gap-2">
				      <select class="form-select form-select-sm" name="s_gwonyeokGb" id="s_gwonyeokGb" title="권역구분 선택">
				        <option value="" disabled selected hidden>권역구분</option>
				      </select>
				    </div>
				    <!--<div class="col-md-1 d-flex align-items-center gap-2">
						<label class="form-label text-nowrap" style="margin-bottom: 0;">학군단</label>
						<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 선택">
				        </select>
					</div>
				  </div>  -->
				
				  <!-- 두 번째 줄 -->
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
            <div class="ms-1">개인성적보고서</div>
          </div>
        </div>
        <div class="row">
		  <!-- 왼쪽 컨테이너 -->
		  <div class="col-sm-8 d-flex flex-column">
		    <!-- 첫 번째 리스트 -->
		    <div id="assessmentInqueryIndivisualCourse-myContainer01" class="d-flex flex-column">
		      <div id="assessmentInqueryIndivisualCourse-myGrid01" class="slick-container alpine-theme"></div>
		    </div>
		  </div>
		
		  <!-- 오른쪽 여백 영역 (필요한 경우 추가) -->
		  <div class="col-sm-4"></div>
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
	assessmentInqueryIndivisualCourse.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentInqueryIndivisualCourse.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	
	// 검색조건: 연도 변경
	 $('#assessmentInqueryIndivisualCourse').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentInqueryIndivisualCourse').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentInqueryIndivisualCourse').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentInqueryIndivisualCourse').find("#s_gwajeongGb").val()
		});
	});  
	// 검색조건: 과정구분 변경
	 $('#assessmentInqueryIndivisualCourse').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentInqueryIndivisualCourse').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentInqueryIndivisualCourse').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentInqueryIndivisualCourse').find("#s_gwajeongGb").val()
		});
	}); 
	
	$('#assessmentInqueryIndivisualCourse').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	     ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentInqueryIndivisualCourse').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#assessmentInqueryIndivisualCourse').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentInqueryIndivisualCourse').find("#s_gwajeongGb").val()
			});
   		} 
	});  
	
	// 권역구분
    $('#assessmentInqueryIndivisualCourse').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
	    ,optionLabel : "전체"
	});
	
	 // 검색조건: 권역구분 변경
	$('#assessmentInqueryIndivisualCourse').find('#s_gwonyeokGb').on("change", function(e) {
		// 학군단 select 설정
	    $('#assessmentInqueryIndivisualCourse').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/rntc/rntc/mng/rntcMng/selectRntcList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,s_gwonyeokGb: $('#assessmentInqueryIndivisualCourse').find("#s_gwonyeokGb").val()
		    ,optionLabel : "전체"
		});
	});
	
	// 조회
	$("#assessmentInqueryIndivisualCourse").find("#btnSelect01").on("click", function() {
		assessmentInqueryIndivisualCourse.selectList01();
	});

	
	// 엑셀
	$('#assessmentInqueryIndivisualCourse').find("#btnExcel01").on("click", function() {
		assessmentInqueryIndivisualCourse.excel01();
	});
	
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentInquerySubject.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentInqueryIndivisualCourse = {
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
		assessmentInqueryIndivisualCourse.initGrid01();
	},
	
	
	//---------------------------------------------------
	// grid01, grid02, dataView01 초기화 
	//---------------------------------------------------
	initGrid01: function() {
    if (assessmentInqueryIndivisualCourse.dataView01) assessmentInqueryIndivisualCourse.dataView01.destroy();
    if (assessmentInqueryIndivisualCourse.grid01) assessmentInqueryIndivisualCourse.grid01.destroy();

    // Define the columns to match the fields in the resultList
    assessmentInqueryIndivisualCourse.columns01 = [
    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false, editor: Slick.Editors.Text },
    	{ id: "hakgundanNm", name: "학군단", field: "hakgundanNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "gisu", name: "기수", field: "gisu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "sagwanNo", name: "후보생번호", field: "sagwanNo", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "kname", name: "성명", field: "kname", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "birthDt", name: "생년월일", field: "birthDt", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "sexNm", name: "성별", field: "sexNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "allAvg", name: "전체평균", field: "allAvg", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "gAvg", name: "권역평균", field: "gAvg", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "hAvg", name: "학군단평균", field: "hAvg", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "jeomsu", name: "취득점수", field: "jeomsu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
	];

    // Instantiate SlickGrid and SlickDataView
    assessmentInqueryIndivisualCourse.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
    assessmentInqueryIndivisualCourse.grid01 = new Slick.Grid("#assessmentInqueryIndivisualCourse-myGrid01", assessmentInqueryIndivisualCourse.dataView01, assessmentInqueryIndivisualCourse.columns01, assessmentInqueryIndivisualCourse.options01);
    assessmentInqueryIndivisualCourse.grid01.setSelectionModel(new Slick.RowSelectionModel());

    // Resizer plugin for grid resizing
    assessmentInqueryIndivisualCourse.resizer01 = new Slick.Plugins.Resizer({
        container: '#assessmentInqueryIndivisualCourse-myContainer01',
        rightPadding: 0,
        bottomPadding: 90,
        minHeight: 180,
        minWidth: 300
    });
    assessmentInqueryIndivisualCourse.grid01.registerPlugin(assessmentInqueryIndivisualCourse.resizer01);
	},
	
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/report/selectInqueryIndivisualCourseList.do",
	        data : { 
	        	s_hunryeonChasu: $('#assessmentInqueryIndivisualCourse').find("#s_hunryeonChasu").val(),
	        	s_year: $('#assessmentInqueryIndivisualCourse').find("#s_year").val(),
	        	s_gwamokCd: $('#assessmentInqueryIndivisualCourse').find("#s_gwamokCd").val(),
	        	s_gwajeongGb: $('#assessmentInqueryIndivisualCourse').find("#s_gwajeongGb").val(),
	        	s_gwonyeokGb: $('#assessmentInqueryIndivisualCourse').find("#s_gwonyeokGb").val(),
	        	s_hakgundanCd: $('#assessmentInqueryIndivisualCourse').find("#s_hakgundanCd").val(),
	        },
	        success : assessmentInqueryIndivisualCourse.selectListCallback01
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터_selectInqueryIndivisualCourseList1:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectInqueryIndivisualCourseList1:", resultList);    // 결과 리스트 확인
       
	    assessmentInqueryIndivisualCourse.data01 = resultList;

	    for (var i = 0; i < assessmentInqueryIndivisualCourse.data01.length; i++) {

	    	assessmentInqueryIndivisualCourse.data01[i].stat = "R";
	    	assessmentInqueryIndivisualCourse.data01[i].id = "id_" + i;
	    	assessmentInqueryIndivisualCourse.data01[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped selectInqueryIndivisualCourseList1:", assessmentInqueryIndivisualCourse.data01); // Check the final mapped data
	    
	    assessmentInqueryIndivisualCourse.dataView01.beginUpdate();
	    assessmentInqueryIndivisualCourse.dataView01.setItems(assessmentInqueryIndivisualCourse.data01);
	    assessmentInqueryIndivisualCourse.dataView01.endUpdate();
	    
	    assessmentInqueryIndivisualCourse.grid01.setFocus();
	    assessmentInqueryIndivisualCourse.grid01.invalidate();
	},
	

	selectList03 : function() {
		openModalPopup('searchSubjectModal');
		$("#searchSubjectModal").find(".confirm").on("click", function(e) {
			if (searchSubjectModal.setReturnItem()) {
				var returnItem = searchSubjectModal.returnItem;
				
				// 과목 코드와 과목명 설정
				$('#assessmentInqueryIndivisualCourse').find("#s_gwamokCd").val(returnItem.gwamokCd);
				$('#assessmentInqueryIndivisualCourse').find("#s_gwamokNm").val(returnItem.gwamokNm);
				closeModalPopup('searchSubjectModal');
			}
		});
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (assessmentInqueryIndivisualCourse.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("평가점검표", assessmentInqueryIndivisualCourse.grid01.getColumns(), assessmentInqueryIndivisualCourse.dataView01.getItems(), assessmentInqueryIndivisualCourse.menuInfo);
		}
	},
	
};



</script>	