<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<div class="page-content" id="assessmentReportInquerySubject" style="padding: 0.25rem 3px 3px 3px">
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
	
	
	
	
	
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2">
				<div class="col-sm-auto d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">과목성적보고서</div>
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center mb-2">
				<div class="col-sm d-flex" id="assessmentReportInquerySubject-myContainer01">
					<div id="assessmentReportInquerySubject-myGrid01" class="slick-container alpine-theme"></div>
				</div>
			</div>
			<div class="row align-items-center mb-1" id="grid02-section-9" style="display: none;">
				<div class="col-sm-6 justify-content-between d-flex">
					<div class="align-items-center d-flex">
						<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
						<div class="ms-1">과목별 개인점수 취득현황</div>
					</div>
				</div>
				<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="assessmentReportInquerySubject-myContainer02">
					<div id="assessmentReportInquerySubject-myGrid02" class="slick-container alpine-theme"></div>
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
	
	$("#grid02-section-9").hide();
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	assessmentReportInquerySubject.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentReportInquerySubject.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	
	// 검색조건: 연도 변경
	 $('#assessmentReportInquerySubject').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentReportInquerySubject').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentReportInquerySubject').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentReportInquerySubject').find("#s_gwajeongGb").val()
		});
	});  
	// 검색조건: 과정구분 변경
	 $('#assessmentReportInquerySubject').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentReportInquerySubject').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentReportInquerySubject').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentReportInquerySubject').find("#s_gwajeongGb").val()
		});
	}); 
	
	$('#assessmentReportInquerySubject').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	     ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentReportInquerySubject').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#assessmentReportInquerySubject').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentReportInquerySubject').find("#s_gwajeongGb").val()
			});
   		} 
	});  
	
	// 권역구분
    $('#assessmentReportInquerySubject').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
	    ,optionLabel : "전체"
	});
	
	 // 검색조건: 권역구분 변경
	$('#assessmentReportInquerySubject').find('#s_gwonyeokGb').on("change", function(e) {
		// 학군단 select 설정
	    $('#assessmentReportInquerySubject').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/rntc/rntc/mng/rntcMng/selectRntcList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,s_gwonyeokGb: $('#assessmentReportInquerySubject').find("#s_gwonyeokGb").val()
		    ,optionLabel : "전체"
		});
	});
	
	// 조회
	$("#assessmentReportInquerySubject").find("#btnSelect01").on("click", function() {
		assessmentReportInquerySubject.selectList01();
		//assessmentReportInquerySubject.selectList02();
		  if (assessmentReportInquerySubject.dataView02) {
			  assessmentReportInquerySubject.dataView02.beginUpdate();
	            assessmentReportInquerySubject.dataView02.setItems([]);
	            assessmentReportInquerySubject.dataView02.endUpdate();
	        }

	        $("#grid02-section-9").hide();
	});

	
	// 엑셀
	$('#assessmentReportInquerySubject').find("#btnExcel01").on("click", function() {
		assessmentReportInquerySubject.excel01();
	});
	
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentInquerySubject.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentReportInquerySubject = {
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
	options02 : {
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
		assessmentReportInquerySubject.initGrid01();
		assessmentReportInquerySubject.initGrid02();
	},
	
	
	//---------------------------------------------------
	// grid01, grid02, dataView01 초기화 
	//---------------------------------------------------
	initGrid01: function() {
    if (assessmentReportInquerySubject.dataView01) assessmentReportInquerySubject.dataView01.destroy();
    if (assessmentReportInquerySubject.grid01) assessmentReportInquerySubject.grid01.destroy();

    // Define the columns to match the fields in the resultList
    assessmentReportInquerySubject.columns01 = [
    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
    	{ id: "gwamokGbNm", name: "과목구분", field: "gwamokGbNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "gwamokCd", name: "과목코드", field: "gwamokCd", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "sgCnt", name: "세부과제수", field: "sgCnt", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "inwonCnt", name: "평가인원", field: "inwonCnt", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "baejeom", name: "배점", field: "baejeom", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "avgJeomsu", name: "평균점수", field: "avgJeomsu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	];

    // Instantiate SlickGrid and SlickDataView
    assessmentReportInquerySubject.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
    assessmentReportInquerySubject.grid01 = new Slick.Grid("#assessmentReportInquerySubject-myGrid01", assessmentReportInquerySubject.dataView01, assessmentReportInquerySubject.columns01, assessmentReportInquerySubject.options01);
    assessmentReportInquerySubject.grid01.setSelectionModel(new Slick.RowSelectionModel());

    // Resizer plugin for grid resizing
    assessmentReportInquerySubject.resizer01 = new Slick.Plugins.Resizer({
        container: '#assessmentReportInquerySubject-myContainer01',
        rightPadding: 0,
        bottomPadding: 90,
        minHeight: 180,
        minWidth: 300
    });
    assessmentReportInquerySubject.grid01.registerPlugin(assessmentReportInquerySubject.resizer01);
    assessmentReportInquerySubject.grid01.onClick.subscribe(function(e, args) {
        console.log("✔ 행 클릭 이벤트 발생!");
        var activeRow = args.row;
        console.log("클릭된 행 번호:", activeRow);
        console.log("선택된 행 데이터:", assessmentReportInquerySubject.grid01.getDataItem(activeRow));

        // 행 클릭 시 selectList02 함수 호출
        $("#grid02-section-9").show(); 
       assessmentReportInquerySubject.selectList02(activeRow);
    });
    
	$('#assessmentReportInquerySubject').find('#rowCnt01').text("총 0 건");
 	
  	//---------------------------------------------------
	// 그리드 이벤트 처리
	//---------------------------------------------------
	assessmentReportInquerySubject.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
	assessmentReportInquerySubject.grid01.updateRowCount();
	assessmentReportInquerySubject.grid01.render();
		
		// 총 건수 표시
		$('#assessmentReportInquerySubject').find('#rowCnt01').text("총 " + args.itemCount + " 건");
	});
  	
  	
	},
	
	
	initGrid02: function() {
	    if (assessmentReportInquerySubject.dataView02) assessmentReportInquerySubject.dataView02.destroy();
	    if (assessmentReportInquerySubject.grid02) assessmentReportInquerySubject.grid02.destroy();

	    // Define the columns to match the fields in the resultList
	    assessmentReportInquerySubject.columns02 = [
	    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
	    	{ id: "hakgundanNm", name: "학군단", field: "hakgundanNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "gisu", name: "기수", field: "gisu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "sagwanNo", name: "후보생번호", field: "sagwanNo", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "kname", name: "성명", field: "kname", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "birthDt", name: "생년월일", field: "birthDt", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "sexNm", name: "성별", field: "sexNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "allAvg", name: "전체평균", field: "allAvg", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "gAvg", name: "권역평균", field: "gAvg", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "hAvg", name: "학군단평균", field: "hAvg", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "jeomsu", name: "취득점수", field: "jeomsu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false }

		];

	    // Instantiate SlickGrid and SlickDataView
	    assessmentReportInquerySubject.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
	    assessmentReportInquerySubject.grid02 = new Slick.Grid("#assessmentReportInquerySubject-myGrid02", assessmentReportInquerySubject.dataView02, assessmentReportInquerySubject.columns02, assessmentReportInquerySubject.options02);
	    assessmentReportInquerySubject.grid02.setSelectionModel(new Slick.RowSelectionModel());

	    // Resizer plugin for grid resizing
	    assessmentReportInquerySubject.resizer02 = new Slick.Plugins.Resizer({
	        container: '#assessmentReportInquerySubject-myContainer02',
	        rightPadding: 0,
	        bottomPadding: 90,
	        minHeight: 180,
	        minWidth: 300
	    });
	    assessmentReportInquerySubject.grid02.registerPlugin(assessmentReportInquerySubject.resizer02);
	    $('#assessmentReportInquerySubject').find('#rowCnt02').text("총 0 건");
	 	
	  	//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentReportInquerySubject.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
		assessmentReportInquerySubject.grid02.updateRowCount();
		assessmentReportInquerySubject.grid02.render();
			
			// 총 건수 표시
			$('#assessmentReportInquerySubject').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
	  	
	  	
		},
	
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		
		var chasuVal1 = $('#assessmentReportInquerySubject').find("select[name=s_hunryeonChasu]").val();
		if (!chasuVal1 || chasuVal1.trim() === "") {
			warningModal.show("확인", "훈련 차수를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function () {
				$('#assessmentReportInquerySubject').find("select[name=s_hunryeonChasu]").focus();
			});
			return;
		}
		
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/report/selectReportInquerySubjectList.do",
	        data : { 
	        	s_hunryeonChasu: $('#assessmentReportInquerySubject').find("#s_hunryeonChasu").val(),
	        	s_year: $('#assessmentReportInquerySubject').find("#s_year").val(),
	        	s_gwamokCd: $('#assessmentReportInquerySubject').find("#s_gwamokCd").val(),
	        	s_gwajeongGb: $('#assessmentReportInquerySubject').find("#s_gwajeongGb").val(),
	        	s_gwonyeokGb: $('#assessmentReportInquerySubject').find("#s_gwonyeokGb").val(),
	        	s_hakgundanCd: $('#assessmentReportInquerySubject').find("#s_hakgundanCd").val(),
	        },
	        success : assessmentReportInquerySubject.selectListCallback01
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터_selectReportInquerySubjectList1:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectReportInquerySubjectList1:", resultList);    // 결과 리스트 확인
       
	    assessmentReportInquerySubject.data01 = resultList;

	    for (var i = 0; i < assessmentReportInquerySubject.data01.length; i++) {

	    	assessmentReportInquerySubject.data01[i].stat = "R";
	    	assessmentReportInquerySubject.data01[i].id = "id_" + i;
	    	assessmentReportInquerySubject.data01[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped selectReportInquerySubjectList1:", assessmentReportInquerySubject.data01); // Check the final mapped data
	    
	    assessmentReportInquerySubject.dataView01.beginUpdate();
	    assessmentReportInquerySubject.dataView01.setItems(assessmentReportInquerySubject.data01);
	    assessmentReportInquerySubject.dataView01.endUpdate();
	    
	    assessmentReportInquerySubject.grid01.setFocus();
	    assessmentReportInquerySubject.grid01.invalidate();
	    
	    $("#grid02-section-9").hide();
	    
	},
	
	selectList02 : function(activeRow) {
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/report/selectReportInquerySubjectList2.do",
	        data : { 
			    row_GWAMOK_CD: assessmentReportInquerySubject.grid01.data.items[activeRow].gwamokCd,
			    s_hunryeonChasu: $('#assessmentReportInquerySubject').find("#s_hunryeonChasu").val(),
	        	s_year: $('#assessmentReportInquerySubject').find("#s_year").val(),
	        	s_gwajeongGb: $('#assessmentReportInquerySubject').find("#s_gwajeongGb").val(),
	        	s_gwonyeokGb: $('#assessmentReportInquerySubject').find("#s_gwonyeokGb").val(),
	        	s_hakgundanCd: $('#assessmentReportInquerySubject').find("#s_hakgundanCd").val(),
	        	adminYn: "${LoginUserVO.assessmentAdminYn}",
				userId: "${LoginUserVO.userId}"
	        },
	        success : assessmentReportInquerySubject.selectListCallback02
	    };
	    ajaxRequest(ajaxOption);
	},
	
	
	selectListCallback02 : function(responseData, resultList) {
	    console.log("응답 데이터_selectReportInquerySubjectList2:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectReportInquerySubjectList2:", resultList);    // 결과 리스트 확인
       
	    assessmentReportInquerySubject.data02 = resultList;

	    for (var i = 0; i < assessmentReportInquerySubject.data02.length; i++) {

	    	assessmentReportInquerySubject.data02[i].stat = "R";
	    	assessmentReportInquerySubject.data02[i].id = "id_" + i;
	    	assessmentReportInquerySubject.data02[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped selectReportInquerySubjectList2:", assessmentReportInquerySubject.data02); // Check the final mapped data
	    
	    assessmentReportInquerySubject.dataView02.beginUpdate();
	    assessmentReportInquerySubject.dataView02.setItems(assessmentReportInquerySubject.data02);
	    assessmentReportInquerySubject.dataView02.endUpdate();
	    
	    assessmentReportInquerySubject.grid02.setFocus();
	    assessmentReportInquerySubject.grid02.invalidate();
	},
	
	
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (assessmentReportInquerySubject.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("평가점검표", assessmentReportInquerySubject.grid01.getColumns(), assessmentReportInquerySubject.dataView01.getItems(), assessmentReportInquerySubject.menuInfo);
		}
	},
	
};



</script>	