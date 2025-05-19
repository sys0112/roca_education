<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<div class="page-content" id="assessmentInqueryRntc" style="padding: 0.25rem 3px 3px 3px">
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
      
      <!-- 권역구분 -->
      <div class="col-md-auto">
        <label for="s_hunryeonChasu" class="form-label mb-1">권역구분</label>
        <select class="form-select form-select-sm" name="s_gwonyeokGb" id="s_gwonyeokGb">
          <option value="" disabled selected hidden>선택</option>
        </select>
      </div>
      
      <!-- 학군단 -->
      <div class="col-md-auto">
        <label for="s_hunryeonChasu" class="form-label mb-1">학군단</label>
        <select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd">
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
	
<div class="col-12">
    <div class="card mb-1">
      <div class="card-body" style="padding: 8px;">
        <div class="row align-items-center mb-2">
          <div class="col-12 d-flex">
            <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
            <div class="ms-1">학군단 합산성적보고서 (중도퇴소자, 귀교자는 제외됩니다)</div>
            <div class="col-sm text-end" id="rowCnt01">총 0 건</div>
          </div>
        </div>
        <div class="row align-items-center">
          <div class="col-sm d-flex" id="assessmentInqueryRntc-myContainer01">
            <div id="assessmentInqueryRntc-myGrid01" class="slick-container alpine-theme"></div>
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
	assessmentInqueryRntc.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentInqueryRntc.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	
	// 검색조건: 연도 변경
	 $('#assessmentInqueryRntc').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentInqueryRntc').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentInqueryRntc').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentInqueryRntc').find("#s_gwajeongGb").val()
		});
	});  
	// 검색조건: 과정구분 변경
	 $('#assessmentInqueryRntc').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentInqueryRntc').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentInqueryRntc').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentInqueryRntc').find("#s_gwajeongGb").val()
		});
	}); 
	
	$('#assessmentInqueryRntc').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	     ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentInqueryRntc').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#assessmentInqueryRntc').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentInqueryRntc').find("#s_gwajeongGb").val()
			});
   		} 
	});  
	
	// 권역구분
    $('#assessmentInqueryRntc').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
	    ,optionLabel : "전체"
	});
	
	 // 검색조건: 권역구분 변경
	$('#assessmentInqueryRntc').find('#s_gwonyeokGb').on("change", function(e) {
		// 학군단 select 설정
	    $('#assessmentInqueryRntc').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/rntc/rntc/mng/rntcMng/selectRntcList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,s_gwonyeokGb: $('#assessmentInqueryRntc').find("#s_gwonyeokGb").val()
		    ,optionLabel : "전체"
		});
	});
	
	// 조회
	$("#assessmentInqueryRntc").find("#btnSelect01").on("click", function() {
		assessmentInqueryRntc.selectList01();
	});

	
	// 엑셀
	$('#assessmentInqueryRntc').find("#btnExcel01").on("click", function() {
		assessmentInqueryRntc.excel01();
	});
	
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentInquerySubject.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentInqueryRntc = {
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
		assessmentInqueryRntc.initGrid01();
	},
	
	
	//---------------------------------------------------
	// grid01, grid02, dataView01 초기화 
	//---------------------------------------------------
	initGrid01: function() {
    if (assessmentInqueryRntc.dataView01) assessmentInqueryRntc.dataView01.destroy();
    if (assessmentInqueryRntc.grid01) assessmentInqueryRntc.grid01.destroy();

    // Define the columns to match the fields in the resultList
    assessmentInqueryRntc.columns01 = [
    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
    	{ id: "gwonyeokGb", name: "권역구분", field: "gwonyeokGb", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
    	{ id: "hakgundanNm", name: "학군단", field: "hakgundanNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "inwon", name: "인원", field: "inwon", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "allAvg", name: "전체평균", field: "allAvg", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "gAvg", name: "권역평균", field: "gAvg", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "hAvg", name: "학군단평균", field: "hAvg", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "hRank", name: "순위", field: "hRank", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
	];

    // Instantiate SlickGrid and SlickDataView
    assessmentInqueryRntc.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
    assessmentInqueryRntc.grid01 = new Slick.Grid("#assessmentInqueryRntc-myGrid01", assessmentInqueryRntc.dataView01, assessmentInqueryRntc.columns01, assessmentInqueryRntc.options01);
    assessmentInqueryRntc.grid01.setSelectionModel(new Slick.RowSelectionModel());

    // Resizer plugin for grid resizing
    assessmentInqueryRntc.resizer01 = new Slick.Plugins.Resizer({
        container: '#assessmentInqueryRntc-myContainer01',
        rightPadding: 0,
        bottomPadding: 90,
        minHeight: 180,
        minWidth: 300
    });
    assessmentInqueryRntc.grid01.registerPlugin(assessmentInqueryRntc.resizer01);
    
    // 총 건수 초기화
    $('#assessmentInqueryRntc').find('#rowCnt01').text("총 0 건");
 	
  	//---------------------------------------------------
	// 그리드 이벤트 처리
	//---------------------------------------------------
	assessmentInqueryRntc.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
	assessmentInqueryRntc.grid01.updateRowCount();
	assessmentInqueryRntc.grid01.render();
		
		// 총 건수 표시
		$('#assessmentInqueryRntc').find('#rowCnt01').text("총 " + args.itemCount + " 건");
	});
	},
	
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		
		var chasuVal1 = $('#assessmentInqueryRntc').find("select[name=s_hunryeonChasu]").val();
		if (!chasuVal1 || chasuVal1.trim() === "") {
			warningModal.show("확인", "훈련 차수를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function () {
				$('#assessmentInqueryRntc').find("select[name=s_hunryeonChasu]").focus();
			});
			return;
		}
		
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/report/selectInqueryRntcList.do",
	        data : { 
	        	s_hunryeonChasu: $('#assessmentInqueryRntc').find("#s_hunryeonChasu").val(),
	        	s_year: $('#assessmentInqueryRntc').find("#s_year").val(),
	        	s_gwamokCd: $('#assessmentInqueryRntc').find("#s_gwamokCd").val(),
	        	s_gwajeongGb: $('#assessmentInqueryRntc').find("#s_gwajeongGb").val(),
	        	s_gwonyeokGb: $('#assessmentInqueryRntc').find("#s_gwonyeokGb").val(),
	        	s_hakgundanCd: $('#assessmentInqueryRntc').find("#s_hakgundanCd").val(),
	        },
	        success : assessmentInqueryRntc.selectListCallback01
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터_selectInqueryRntcList1:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectInqueryRntcList1:", resultList);    // 결과 리스트 확인
       
	    assessmentInqueryRntc.data01 = resultList;

	    for (var i = 0; i < assessmentInqueryRntc.data01.length; i++) {

	    	assessmentInqueryRntc.data01[i].stat = "R";
	    	assessmentInqueryRntc.data01[i].id = "id_" + i;
	    	assessmentInqueryRntc.data01[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped selectInqueryRntcList1:", assessmentInqueryRntc.data01); // Check the final mapped data
	    
	    assessmentInqueryRntc.dataView01.beginUpdate();
	    assessmentInqueryRntc.dataView01.setItems(assessmentInqueryRntc.data01);
	    assessmentInqueryRntc.dataView01.endUpdate();
	    
	    assessmentInqueryRntc.grid01.setFocus();
	    assessmentInqueryRntc.grid01.invalidate();
	},
	
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (assessmentInqueryRntc.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("평가점검표", assessmentInqueryRntc.grid01.getColumns(), assessmentInqueryRntc.dataView01.getItems(), assessmentInqueryRntc.menuInfo);
		}
	},
	
};



</script>	