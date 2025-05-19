<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<div class="page-content" id="assessmentStatusSubmitSubject" style="padding: 0.25rem 3px 3px 3px">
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
				    <div class="col-4 d-flex gap-2 align-items-center">
					  <label for="s_gwajeongGb" class="form-label mb-0" style="white-space: nowrap;">훈련년도:</label>
					  <input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}"
					         class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
					
					  <label for="s_gwajeongGb" class="form-label mb-0" style="white-space: nowrap;">과정구분:</label>
					  <select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
					    <option value="" disabled selected hidden>과정구분</option>
					  </select>
					</div>
				    <div class="d-flex align-items-center gap-2 flex-fill">
				      <input type="text" class="form-control form-control-sm text-center" name="s_gwamokCd" id="s_gwamokCd" title="과목코드" style="width: 200px;" placeholder="과목코드 입력">
				      <button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect02">
				        <i class="bx bx-search"></i>
				      </button>
				      <input type="text" class="form-control form-control-sm text-center" name="s_gwamokNm" id="s_gwamokNm" style="width: 200px;"placeholder="과목명 입력">
				    </div>
				  </div>
				
				  <div class="d-flex align-items-center gap-2">
					  <label for="s_hunryeonChasu" class="form-label mb-0" style="white-space: nowrap;">훈련명:</label>
					  <select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명 선택" style="width: 200px;">
					    <option value="" disabled selected hidden>훈련명</option>
					  </select>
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
<!-- 평가과목 -->
<div class="col-12">
  <div class="card mb-1">
    <div class="card-body" style="padding: 8px;">
  
    
		    <div class="row" style="height: 500px;">
		  <!-- 왼쪽: 과제별 성적입력현황 -->
		  <div class="col-md-6">
		    <div class="card h-100">
		      <div class="card-body d-flex flex-column h-100" style="padding: 12px;">
		        <div class="d-flex justify-content-between align-items-center mb-1">
		          <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
		          <h6 class="mb-0">과목별 성적입력현황</h6>
		          <div class="text-danger small ms-3">상세조회하고자 하는 세부과제를 클릭하세요</div>
		          <div class="col-sm text-end" id="rowCnt01">총 0 건</div>
		        </div>
		         <div id="assessmentStatusSubmitSubject-myContainer01" class="d-flex flex-column flex-grow-1">
		            <div id="assessmentStatusSubmitSubject-myGrid01" class="slick-container alpine-theme" style="height: 100%;"></div>
		          </div>
		      </div>
		    </div>
		  </div>
		
		  <!-- 오른쪽: 대대별 입력현황 -->
		  <div class="col-md-6" id="grid02-section-2" style="display: none;">
		    <div class="card h-100">
		      <div class="card-body d-flex flex-column h-100" style="padding: 12px;">
		        <div class="d-flex justify-content-between align-items-center mb-1">
		          <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
		          <h6 class="mb-0">대대별 입력현황</h6>
		          <div class="col-sm text-end" id="rowCnt02">총 0 건</div>
		        </div>
		        <div id="assessmentStatusSubmitSubject-myContainer02" class="d-flex flex-column flex-grow-1">
				    <div id="assessmentStatusSubmitSubject-myGrid02" class="slick-container alpine-theme" style="height: 100%;"></div>
				  </div>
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
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	assessmentStatusSubmitSubject.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentStatusSubmitSubject.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	
	// 검색조건: 연도 변경
	 $('#assessmentStatusSubmitSubject').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentStatusSubmitSubject').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentStatusSubmitSubject').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentStatusSubmitSubject').find("#s_gwajeongGb").val()
		});
	});  
	// 검색조건: 과정구분 변경
	 $('#assessmentStatusSubmitSubject').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentStatusSubmitSubject').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentStatusSubmitSubject').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentStatusSubmitSubject').find("#s_gwajeongGb").val()
		});
	}); 
	
	 // 검색조건
	 $('#assessmentStatusSubmitSubject').find("#s_year").on("change", function(e) {
		 $('#assessmentStatusSubmitSubject').find("#s_gwajeongGb").on("change", function(e) {
			// 훈련명 select 설정
			    $('#assessmentStatusSubmitSubject').find('#s_hunryeonChasu').setCommonCodeList({
			        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
			        ,valueField  : 'chasu'
			        ,labelField  : 'hunryeonNm'
			        ,s_year      : $('#assessmentStatusSubmitSubject').find("#s_year").val()
			        ,s_gwajeongGb: $('#assessmentStatusSubmitSubject').find("#s_gwajeongGb").val()
				});
		 });
	 });
	
	$('#assessmentStatusSubmitSubject').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	     ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentStatusSubmitSubject').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#assessmentStatusSubmitSubject').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentStatusSubmitSubject').find("#s_gwajeongGb").val()
			});
   		} 
	});  
	
	
	
	// 조회
	$("#assessmentStatusSubmitSubject").find("#btnSelect01").on("click", function() {
		assessmentStatusSubmitSubject.initGrid01();
		assessmentStatusSubmitSubject.selectList01();

		
		$("#grid02-section-2").hide();
	});
	$('#assessmentStatusSubmitSubject').find("#btnSelect02").on("click", function() {
		assessmentStatusSubmitSubject.selectList02Modal();
	});
	
	//수정 조회
	$("#assessmentStatusSubmitSubject").find("#btnUpdateJechul").on("click", function() {
		assessmentStatusSubmitSubject.updateJechulBtn();
	});
	

	
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentInquerySubject.selectList01();
});


// 수정전
//function openPeriodChangeModal(item) {
//	  openModalPopup('seongjuckDateChangeModal');
//}


	
	
	
	
	function dateFormatter(yyyyMMdd) {
	    if (!yyyyMMdd) return "";
	    return yyyyMMdd.replace(/(\d{4})(\d{2})(\d{2})/, "$1-$2-$3");
	}




//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentStatusSubmitSubject = {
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
		assessmentStatusSubmitSubject.initGrid01();

		if (assessmentStatusSubmitSubject.dataView02) {
			assessmentStatusSubmitSubject.dataView02.beginUpdate();
			assessmentStatusSubmitSubject.dataView02.setItems([]);  // 강제 초기화
			assessmentStatusSubmitSubject.dataView02.endUpdate();
		}
	},
	
	
	//---------------------------------------------------
	// grid01, grid02, dataView01 초기화 
	//---------------------------------------------------
	initGrid01: function() {
    if (assessmentStatusSubmitSubject.dataView01) assessmentStatusSubmitSubject.dataView01.destroy();
    if (assessmentStatusSubmitSubject.grid01) assessmentStatusSubmitSubject.grid01.destroy();

    // Define the columns to match the fields in the resultList
    assessmentStatusSubmitSubject.columns01 = [
    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
    	{ id: "gwamokGbNm", name: "과목구분", field: "gwamokGbNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
	];

    // Instantiate SlickGrid and SlickDataView
    assessmentStatusSubmitSubject.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
    assessmentStatusSubmitSubject.grid01 = new Slick.Grid("#assessmentStatusSubmitSubject-myGrid01", assessmentStatusSubmitSubject.dataView01, assessmentStatusSubmitSubject.columns01, assessmentStatusSubmitSubject.options01);
    assessmentStatusSubmitSubject.grid01.setSelectionModel(new Slick.RowSelectionModel());

    // Resizer plugin for grid resizing
    assessmentStatusSubmitSubject.resizer01 = new Slick.Plugins.Resizer({
        container: '#assessmentStatusSubmitSubject-myContainer01',
        rightPadding: 0,
        bottomPadding: 90,
        minHeight: 180,
        minWidth: 300
    });
    assessmentStatusSubmitSubject.grid01.registerPlugin(assessmentStatusSubmitSubject.resizer01);
    assessmentStatusSubmitSubject.grid01.onClick.subscribe(function(e, args) {
        console.log("✔ 행 클릭 이벤트 발생!");
        var activeRow = args.row;
        console.log("클릭된 행 번호:", activeRow);
        console.log("선택된 행 데이터:", assessmentStatusSubmitSubject.grid01.getDataItem(activeRow));
		
        $("#grid02-section-2").show();
        
        // 행 클릭 시 selectList02 함수 호출
        assessmentStatusSubmitSubject.selectList02(activeRow);
    });
    
	$('#assessmentStatusSubmitSubject').find('#rowCnt01').text("총 0 건");
	 	
	  	//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
			assessmentStatusSubmitSubject.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentStatusSubmitSubject.grid01.updateRowCount();
			assessmentStatusSubmitSubject.grid01.render();
			
			// 총 건수 표시
			$('#assessmentStatusSubmitSubject').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
	},
	

	
	initGrid02: function() {
	    if (assessmentStatusSubmitSubject.dataView02) assessmentStatusSubmitSubject.dataView02.destroy();
	    if (assessmentStatusSubmitSubject.grid02) assessmentStatusSubmitSubject.grid02.destroy();

	    // Define the columns to match the fields in the resultList
	    assessmentStatusSubmitSubject.columns02 = [
	    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
	    	{ id: "daedaeNm", name: "교육대대", field: "daedaeNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
	    	{ 
	    	    id: "hwakjeongYn", 
	    	    name: "상태", 
	    	    field: "hwakjeongYn", 
	    	    minWidth: 100, 
	    	    cssClass: "text-center", 
	    	    resizable: true, 
	    	    sortable: false,
	    	    formatter: function(row, cell, value, columnDef, dataContext) {
	    	        switch (value) {
	    	            case 'L':
	    	                return '최종제출';
	    	            case 'J':
	    	                return '성적공개';
	    	            case 'I':
	    	                return '입력중';
	    	            case 'N':
	    	                return '미입력';
	    	            default:
	    	                return ''; // Return empty if no match
	    	        }
	    	    }
	    	},
	    	{ 
	    	    id: "hwakjeongDt", 
	    	    name: "공개처리일자", 
	    	    field: "hwakjeongDt", 
	    	    minWidth: 120, 
	    	    cssClass: "text-center", 
	    	    resizable: true, 
	    	    sortable: false,
	    	    formatter: function(row, cell, value, columnDef, dataContext) {
	    	        if (value) {
	    	            var date = new Date(value); // Convert milliseconds to Date object
	    	            var formattedDate = date.getFullYear() + '-' + 
	    	                                ('0' + (date.getMonth() + 1)).slice(-2) + '-' + 
	    	                                ('0' + date.getDate()).slice(-2) + ' ' + 
	    	                                ('0' + date.getHours()).slice(-2) + ':' + 
	    	                                ('0' + date.getMinutes()).slice(-2) + ':' + 
	    	                                ('0' + date.getSeconds()).slice(-2); // Format as YYYY-MM-DD HH:mm:ss
	    	            return formattedDate;
	    	        }
	    	        return ''; // Return empty if no value
	    	    }
	    	},
		];

	    // Instantiate SlickGrid and SlickDataView
	    assessmentStatusSubmitSubject.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
	    assessmentStatusSubmitSubject.grid02 = new Slick.Grid("#assessmentStatusSubmitSubject-myGrid02", assessmentStatusSubmitSubject.dataView02, assessmentStatusSubmitSubject.columns02, assessmentStatusSubmitSubject.options01);
	    
	    assessmentStatusSubmitSubject.grid02.onActiveCellChanged.subscribe(function (e, args) {
	    	assessmentStatusSubmitSubject.grid02.activeRow = args.row;
	    });
	    
	    assessmentStatusSubmitSubject.grid02.setSelectionModel(new Slick.RowSelectionModel());

	    // Resizer plugin for grid resizing
	    assessmentStatusSubmitSubject.resizer02 = new Slick.Plugins.Resizer({
	        container: '#assessmentStatusSubmitSubject-myContainer02',
	        rightPadding: 0,
	        bottomPadding: 90,
	        minHeight: 180,
	        minWidth: 300
	    });
	    assessmentStatusSubmitSubject.grid02.registerPlugin(assessmentStatusSubmitSubject.resizer02);

		$('#assessmentStatusSubmitSubject').find('#rowCnt02').text("총 0 건");
			 	
			  	//---------------------------------------------------
				// 그리드 이벤트 처리
				//---------------------------------------------------
					assessmentStatusSubmitSubject.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
					assessmentStatusSubmitSubject.grid02.updateRowCount();
					assessmentStatusSubmitSubject.grid02.render();
					
					// 총 건수 표시
					$('#assessmentStatusSubmitSubject').find('#rowCnt02').text("총 " + args.itemCount + " 건");
				});
		},
		

	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		
		var chasuVal1 = $('#assessmentStatusSubmitSubject').find("select[name=s_hunryeonChasu]").val();
		if (!chasuVal1 || chasuVal1.trim() === "") {
			warningModal.show("확인", "훈련 차수를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function () {
				$('#assessmentStatusSubmitSubject').find("select[name=s_hunryeonChasu]").focus();
			});
			
			// ✅ 그리드 초기화 상태로 되돌림
            assessmentStatusSubmitSubject.dataView01.beginUpdate();
            assessmentStatusSubmitSubject.dataView01.setItems([]);
            assessmentStatusSubmitSubject.dataView01.endUpdate();

            assessmentStatusSubmitSubject.dataView02.beginUpdate();
            assessmentStatusSubmitSubject.dataView02.setItems([]);
            assessmentStatusSubmitSubject.dataView02.endUpdate();

            $("#grid02-section-2").hide();
			return;
		}
		
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/grade/statusSubmitSubject/selectStatusSubmitSubjectList.do",
	        data : { 
	        	chasu: $('#assessmentStatusSubmitSubject').find("#s_hunryeonChasu").val(),
	        	year: $('#assessmentStatusSubmitSubject').find("#s_year").val(),
	        	gwamokCd: $('#assessmentStatusSubmitSubject').find("#s_gwamokCd").val(),
	        	gwajeonggb: $('#assessmentStatusSubmitSubject').find("#s_gwajeongGb").val(),
	        },
	        success : assessmentStatusSubmitSubject.selectListCallback01
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터selectStatusSubmitSubjectList:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트selectStatusSubmitSubjectList:", resultList);    // 결과 리스트 확인
       
	    assessmentStatusSubmitSubject.data01 = resultList;

	    for (var i = 0; i < assessmentStatusSubmitSubject.data01.length; i++) {

	    	assessmentStatusSubmitSubject.data01[i].stat = "R";
	    	assessmentStatusSubmitSubject.data01[i].id = "id_" + i;
	    	assessmentStatusSubmitSubject.data01[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped assessmentStatusSubmitSubject:", assessmentStatusSubmitSubject.data01); // Check the final mapped data
	    
	    assessmentStatusSubmitSubject.dataView01.beginUpdate();
	    assessmentStatusSubmitSubject.dataView01.setItems(assessmentStatusSubmitSubject.data01);
	    assessmentStatusSubmitSubject.dataView01.endUpdate();
	    
	    assessmentStatusSubmitSubject.grid01.setFocus();
	    assessmentStatusSubmitSubject.grid01.invalidate();
	    
	    $("#grid02-section-2").hide();
	    
	},
	
	
	selectList02 : function(activeRow) {
		
		var chasuVal2 = $('#assessmentStatusSubmitSubject').find("select[name=s_hunryeonChasu]").val();
		if (!chasuVal2 || chasuVal2.trim() === "") {
			warningModal.show("확인", "훈련 차수를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function () {
				$('#assessmentStatusSubmitSubject').find("select[name=s_hunryeonChasu]").focus();
			});
			return;
		}
		
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/grade/statusSubmitSubject/selectStatusSubmitSubjectList2.do",
	        data : { 
	        	row_NYEONDO: assessmentStatusSubmitSubject.grid01.data.items[activeRow].nyeondo,
	        	row_GWAJEONG_GB: assessmentStatusSubmitSubject.grid01.data.items[activeRow].gwajeongGb,
			    row_CHASU: assessmentStatusSubmitSubject.grid01.data.items[activeRow].chasu,
			    row_GWAMOK_CD: assessmentStatusSubmitSubject.grid01.data.items[activeRow].gwamokCd,
			    row_GWAJE_CD: assessmentStatusSubmitSubject.grid01.data.items[activeRow].gwajeCd,
			    row_SEBU_GWAJE_CD: assessmentStatusSubmitSubject.grid01.data.items[activeRow].sebuGwajeCd,
			    row_JEOMGEOM_YN: assessmentStatusSubmitSubject.grid01.data.items[activeRow].jeomgeomYn,
	        	adminYn: "${LoginUserVO.assessmentAdminYn}",
				userId: "${LoginUserVO.userId}"
	        },
	        success: function(responseData, resultList) {
	        	assessmentStatusSubmitSubject.selectListCallback02(responseData, resultList, activeRow);
	        }
	    };
	    ajaxRequest(ajaxOption);
	},
	
	
	selectListCallback02 : function(responseData, resultList, activeRow) {
		
		assessmentStatusSubmitSubject.initGrid02();
		
	    console.log("응답 데이터_selectStatusSubmitTaskList2:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectStatusSubmitTaskList2:", resultList);    // 결과 리스트 확인
       
	    assessmentStatusSubmitSubject.data02 = resultList;

	    for (var i = 0; i < assessmentStatusSubmitSubject.data02.length; i++) {

	    	assessmentStatusSubmitSubject.data02[i].stat = "R";
	    	assessmentStatusSubmitSubject.data02[i].id = "id_" + i;
	    	assessmentStatusSubmitSubject.data02[i].no = i + 1; // Set the "No." field for display
	    	//assessmentStatusSubmitTask.data02[i].btnEdit= "기간변경";	
	    	assessmentStatusSubmitSubject.data02[i].parentRowIndex = activeRow;

	    }

	    console.log("Mapped selectStatusSubmitSubjectList2:", assessmentStatusSubmitSubject.data02); // Check the final mapped data
	    
	    assessmentStatusSubmitSubject.dataView02.beginUpdate();
	    assessmentStatusSubmitSubject.dataView02.setItems(assessmentStatusSubmitSubject.data02);
	    assessmentStatusSubmitSubject.dataView02.endUpdate();
	    
	    assessmentStatusSubmitSubject.grid02.setFocus();
	    assessmentStatusSubmitSubject.grid02.invalidate();
	    assessmentStatusSubmitSubject.grid02.render();
	    
	    $("#grid02-section-2").show();
	},
	

	selectList02Modal : function() {
		openModalPopup('searchSubjectModal');
		$("#searchSubjectModal").find(".confirm").on("click", function(e) {
			if (searchSubjectModal.setReturnItem()) {
				var returnItem = searchSubjectModal.returnItem;
				
				// 과목 코드와 과목명 설정
				$('#assessmentStatusSubmitSubject').find("#s_gwamokCd").val(returnItem.gwamokCd);
				$('#assessmentStatusSubmitSubject').find("#s_gwamokNm").val(returnItem.gwamokNm);
				closeModalPopup('searchSubjectModal');
			}
		});
	},
	
	
};



</script>	