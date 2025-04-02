<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<div class="page-content" id="assessmentStatusCheckTask" style="padding: 10px 3px 3px 3px">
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
				      <input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" value="2020"/>
				      <select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
				        <option value="" disabled selected hidden>과정구분</option>
				      </select>
				    </div>
				    <div class="d-flex align-items-center gap-2 flex-fill">
				      <input type="text" class="form-control form-control-sm text-center" name="s_gwamokCd" id="s_gwamokCd" title="과목코드" style="width: 200px;">
				      <button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect02">
				        <i class="bx bx-search"></i>
				      </button>
				      <input type="text" class="form-control form-control-sm text-center" name="s_gwamokNm" id="s_gwamokNm" style="width: 200px;">
				    </div>
				  </div>
				
				  <!-- 두 번째 줄 -->
				  <div class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
				    <div class="col-4 d-flex gap-2">
				      <select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명 선택">
				        <option value="" disabled selected hidden>훈련명</option>
				      </select>
				    </div>
				    <div class="col-4 d-flex gap-2">
				      <select class="form-select form-select-sm" name="s_gwonyeokGb" id="s_gwonyeokGb" title="권역구분 선택">
				        <option value="" disabled selected hidden>권역구분</option>
				      </select>
				    </div>
				    <div class="col-md-1 d-flex align-items-center gap-2">
						<label class="form-label text-nowrap" style="margin-bottom: 0;">학군단</label>
						<select class="form-select form-select-sm" style="max-width: 300px;" name="s_hakgundanCd" id="s_hakgundanCd"
							title="학군단" >
						</select>
					</div>
				  </div>
			</div>   
			<!-- 조회 버튼 영역 -->
			<div class="d-flex align-items-start">
				<button type="button" class="btn btn-sm btn-outline-primary"
					id="btnSelect01">
					<i class="bx bx-search"></i> 조회
				</button>
			</div>
		</div>
	</div>
</div>

   <div class="col-12">
    <div class="card mb-1">
      <div class="card-body" style="padding: 8px;">
        <div class="row align-items-center mb-2">
          <div class="col-12 d-flex">
            <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
            <div class="ms-1" style="display: flex; justify-content: space-between; align-items: center;">
			    <span>과제별 성적확인현황</span>
			</div>

          </div>
        </div>
        <div class="row">
		  <!-- 왼쪽 컨테이너 -->
		  <div class="col-sm-8 d-flex flex-column">
		    <!-- 첫 번째 리스트 -->
		    <div id="assessmentStatusCheckTask-myContainer01" class="d-flex flex-column">
		      <div id="assessmentStatusCheckTask-myGrid01" class="slick-container alpine-theme"></div>
		      
		    </div>
		  </div>
		
		  <!-- 오른쪽 여백 영역 (필요한 경우 추가) -->
		 <div class="col-sm-4"></div>
		</div>
		
		<div class="ms-1" style="display: flex; justify-content: space-between; align-items: center;">
			    <span>대대별 성적확인내역</span>
			    <span style="color: red; margin-left: 10px;">()상세조회할 내역을 클릭하세요</span>
			</div>
		  <!-- 오른쪽 컨테이너 -->
		  <div class="col-sm-8 d-flex flex-column">
		    <!-- 첫 번째 리스트 -->
		    <div id="assessmentStatusSubmitTask-myContainer02" class="d-flex flex-column">
		      <div id="assessmentStatusSubmitTask-myGrid02" class="slick-container alpine-theme"></div>
		      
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
	assessmentStatusCheckTask.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentStatusCheckTask.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	
	// 검색조건: 연도 변경
	 $('#assessmentStatusCheckTask').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentStatusSubmitTask').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentStatusCheckTask').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentStatusCheckTask').find("#s_gwajeongGb").val()
		});
	});  
	// 검색조건: 과정구분 변경
	 $('#assessmentStatusCheckTask').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentStatusCheckTask').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentStatusCheckTask').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentStatusCheckTask').find("#s_gwajeongGb").val()
		});
	}); 
	
	$('#assessmentStatusCheckTask').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	     ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentStatusCheckTask').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#assessmentStatusCheckTask').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentStatusCheckTask').find("#s_gwajeongGb").val()
			});
   		} 
	});  
	
	$('#assessmentStatusCheckTask').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd  	 : 'RA010'
	});  
	
	
	
	// 조회
	$("#assessmentStatusCheckTask").find("#btnSelect01").on("click", function() {
		assessmentStatusCheckTask.selectList01();
	});
	$('#assessmentStatusCheckTask').find("#btnSelect02").on("click", function() {
		assessmentStatusCheckTask.selectList02Modal();
	});
	
	
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentInquerySubject.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentStatusCheckTask = {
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
		assessmentStatusCheckTask.initGrid01();
		assessmentStatusCheckTask.initGrid02();
	},
	
	
	//---------------------------------------------------
	// grid01, grid02, dataView01 초기화 
	//---------------------------------------------------
	initGrid01: function() {
    if (assessmentStatusCheckTask.dataView01) assessmentStatusCheckTask.dataView01.destroy();
    if (assessmentStatusCheckTask.grid01) assessmentStatusCheckTask.grid01.destroy();

    // Define the columns to match the fields in the resultList
    assessmentStatusCheckTask.columns01 = [
    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false, editor: Slick.Editors.Text },
    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "sebuGwajeNmF", name: "세부과제", field: "sebuGwajeNmF", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "pyeonggaMethodNm", name: "평가", field: "pyeonggaMethodNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "baejeom", name: "점수", field: "baejeom", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
	];

    // Instantiate SlickGrid and SlickDataView
    assessmentStatusCheckTask.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
    assessmentStatusCheckTask.grid01 = new Slick.Grid("#assessmentStatusCheckTask-myGrid01", assessmentStatusCheckTask.dataView01, assessmentStatusCheckTask.columns01, assessmentStatusCheckTask.options01);
    assessmentStatusCheckTask.grid01.setSelectionModel(new Slick.RowSelectionModel());

    // Resizer plugin for grid resizing
    assessmentStatusCheckTask.resizer01 = new Slick.Plugins.Resizer({
        container: '#assessmentStatusCheckTask-myContainer01',
        rightPadding: 0,
        bottomPadding: 90,
        minHeight: 180,
        minWidth: 300
    });
    assessmentStatusCheckTask.grid01.registerPlugin(assessmentStatusCheckTask.resizer01);
    assessmentStatusCheckTask.grid01.onClick.subscribe(function(e, args) {
        console.log("✔ 행 클릭 이벤트 발생!");
        var activeRow = args.row;
        console.log("클릭된 행 번호:", activeRow);
        console.log("선택된 행 데이터:", assessmentStatusCheckTask.grid01.getDataItem(activeRow));

        // 행 클릭 시 selectList02 함수 호출
        assessmentStatusCheckTask.selectList02(activeRow);
    });
	},
	
	
	initGrid02: function() {
	    if (assessmentStatusCheckTask.dataView02) assessmentStatusCheckTask.dataView02.destroy();
	    if (assessmentStatusCheckTask.grid02) assessmentStatusCheckTask.grid02.destroy();

	    // Define the columns to match the fields in the resultList
	    assessmentStatusCheckTask.columns02 = [
	    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false, editor: Slick.Editors.Text },
	    	{ id: "daedaeNm", name: "교육대대", field: "daedaeNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
	    	{ id: "daesangCnt", name: "입교", field: "daesangCnt", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
	    	{ id: "inputCnt", name: "입력", field: "inputCnt", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
		];

	    // Instantiate SlickGrid and SlickDataView
	    assessmentStatusCheckTask.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
	    assessmentStatusCheckTask.grid02 = new Slick.Grid("#assessmentStatusCheckTask-myGrid02", assessmentStatusCheckTask.dataView02, assessmentStatusCheckTask.columns02, assessmentStatusCheckTask.options02);
	    assessmentStatusCheckTask.grid02.setSelectionModel(new Slick.RowSelectionModel());

	    // Resizer plugin for grid resizing
	    assessmentStatusCheckTask.resizer02 = new Slick.Plugins.Resizer({
	        container: '#assessmentStatusCheckTask-myContainer02',
	        rightPadding: 0,
	        bottomPadding: 90,
	        minHeight: 180,
	        minWidth: 300
	    });
	    assessmentStatusCheckTask.grid02.registerPlugin(assessmentStatusCheckTask.resizer02);
		},
	
	
	
	
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/grade/selectStatusCheckTaskList.do",
	        data : { 
	        	chasu: $('#assessmentStatusCheckTask').find("#s_hunryeonChasu").val(),
	        	year: $('#assessmentStatusCheckTask').find("#s_year").val(),
	        	gwamokCd: $('#assessmentStatusCheckTask').find("#s_gwamokCd").val(),
	        	gwajeonggb: $('#assessmentStatusCheckTask').find("#s_gwajeongGb").val(),
	        },
	        success : assessmentStatusCheckTask.selectListCallback01
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터_selectStatusCheckTaskList:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectStatusCheckTaskList:", resultList);    // 결과 리스트 확인
       
	    assessmentStatusCheckTask.data01 = resultList;

	    for (var i = 0; i < assessmentStatusCheckTask.data01.length; i++) {

	    	assessmentStatusCheckTask.data01[i].stat = "R";
	    	assessmentStatusCheckTask.data01[i].id = "id_" + i;
	    	assessmentStatusCheckTask.data01[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped selectStatusCheckTaskList:", assessmentStatusCheckTask.data01); // Check the final mapped data
	    
	    assessmentStatusCheckTask.dataView01.beginUpdate();
	    assessmentStatusCheckTask.dataView01.setItems(assessmentStatusCheckTask.data01);
	    assessmentStatusCheckTask.dataView01.endUpdate();
	    
	    assessmentStatusCheckTask.grid01.setFocus();
	    assessmentStatusCheckTask.grid01.invalidate();
	},
	
	//
	selectList02 : function() {
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/grade/selectStatusCheckTaskList.do",
	        data : { 
	        	chasu: $('#assessmentStatusCheckTask').find("#s_hunryeonChasu").val(),
	        	year: $('#assessmentStatusCheckTask').find("#s_year").val(),
	        	gwamokCd: $('#assessmentStatusCheckTask').find("#s_gwamokCd").val(),
	        	gwajeonggb: $('#assessmentStatusCheckTask').find("#s_gwajeongGb").val(),
	        },
	        success : assessmentStatusCheckTask.selectListCallback01
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터_selectStatusCheckTaskList:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectStatusCheckTaskList:", resultList);    // 결과 리스트 확인
       
	    assessmentStatusCheckTask.data01 = resultList;

	    for (var i = 0; i < assessmentStatusCheckTask.data01.length; i++) {

	    	assessmentStatusCheckTask.data01[i].stat = "R";
	    	assessmentStatusCheckTask.data01[i].id = "id_" + i;
	    	assessmentStatusCheckTask.data01[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped selectStatusCheckTaskList:", assessmentStatusCheckTask.data01); // Check the final mapped data
	    
	    assessmentStatusCheckTask.dataView01.beginUpdate();
	    assessmentStatusCheckTask.dataView01.setItems(assessmentStatusCheckTask.data01);
	    assessmentStatusCheckTask.dataView01.endUpdate();
	    
	    assessmentStatusCheckTask.grid01.setFocus();
	    assessmentStatusCheckTask.grid01.invalidate();
	},
	
	
	selectList02Modal : function() {
		openModalPopup('searchSubjectModal');
		$("#searchSubjectModal").find(".confirm").on("click", function(e) {
			if (searchSubjectModal.setReturnItem()) {
				var returnItem = searchSubjectModal.returnItem;
				
				// 과목 코드와 과목명 설정
				$('#assessmentStatusCheckTask').find("#s_gwamokCd").val(returnItem.gwamokCd);
				$('#assessmentStatusCheckTask').find("#s_gwamokNm").val(returnItem.gwamokNm);
				closeModalPopup('searchSubjectModal');
			}
		});
	},
	
	
};



</script>