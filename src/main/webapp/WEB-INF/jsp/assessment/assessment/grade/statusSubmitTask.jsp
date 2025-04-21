<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<div class="page-content" id="assessmentStatusSubmitTask" style="padding: 0.25rem 3px 3px 3px">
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
				  <!-- 왼쪽 텍스트 묶음 -->
				  <div class="d-flex align-items-center">
				    <div class="font-14 text-primary me-2"><i class="bx bx-right-arrow"></i></div>
				    <h6 class="mb-0 me-3">과제별 성적입력현황</h6>
				    <div class="text-danger small">상세조회하고자 하는 세부과제를 클릭하세요</div>
				  </div>
				
				  <!-- 오른쪽 건수 -->
				  <div class="text-end" id="rowCnt01">총 0 건</div>
				</div>

		         <div id="assessmentStatusSubmitTask-myContainer01" class="d-flex flex-column flex-grow-1">
		            <div id="assessmentStatusSubmitTask-myGrid01" class="slick-container alpine-theme" style="height: 100%;"></div>
		          </div>
		      </div>
		    </div>
		  </div>
		
		  <!-- 오른쪽: 대대별 입력현황 -->
		  <div class="col-md-6" id="grid02-section" style="display: none;">
		    <div class="card h-100">
		      <div class="card-body d-flex flex-column h-100" style="padding: 12px;">
		        <div class="d-flex justify-content-between align-items-center mb-1">
		          <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
		          <h6 class="mb-0">대대별 입력현황</h6>
		          <div class="col-sm text-end" id="rowCnt02">총 0 건</div>
		        </div>
		        <div id="assessmentStatusSubmitTask-myContainer02" class="d-flex flex-column flex-grow-1">
				    <div id="assessmentStatusSubmitTask-myGrid02" class="slick-container alpine-theme" style="height: 100%;"></div>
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
	
	$("#grid02-section").hide();

	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	assessmentStatusSubmitTask.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentStatusSubmitTask.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	
	// 검색조건: 연도 변경
	 $('#assessmentStatusSubmitTask').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentStatusSubmitTask').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentStatusSubmitTask').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentStatusSubmitTask').find("#s_gwajeongGb").val()
		});
	 });  
	 // 검색조건: 과정구분 변경
	 $('#assessmentStatusSubmitTask').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentStatusSubmitTask').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentStatusSubmitTask').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentStatusSubmitTask').find("#s_gwajeongGb").val()
		});
	 }); 
	 // 검색조건
	 $('#assessmentStatusSubmitTask').find("#s_year").on("change", function(e) {
		 $('#assessmentStatusSubmitTask').find("#s_gwajeongGb").on("change", function(e) {
			// 훈련명 select 설정
			    $('#assessmentStatusSubmitTask').find('#s_hunryeonChasu').setCommonCodeList({
			        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
			        ,valueField  : 'chasu'
			        ,labelField  : 'hunryeonNm'
			        ,s_year      : $('#assessmentStatusSubmitTask').find("#s_year").val()
			        ,s_gwajeongGb: $('#assessmentStatusSubmitTask').find("#s_gwajeongGb").val()
				});
		 });
	 });
	
	$('#assessmentStatusSubmitTask').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	     ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentStatusSubmitTask').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#assessmentStatusSubmitTask').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentStatusSubmitTask').find("#s_gwajeongGb").val()
			});
   		} 
	});  
	
	
	
	// 조회
	$("#assessmentStatusSubmitTask").find("#btnSelect01").on("click", function() {
		assessmentStatusSubmitTask.selectList01();
		//assessmentReportInquerySubject.selectList02();
		  if (assessmentStatusSubmitTask.dataView02) {
			  assessmentStatusSubmitTask.dataView02.beginUpdate();
			  assessmentStatusSubmitTask.dataView02.setItems([]);
			  assessmentStatusSubmitTask.dataView02.endUpdate();
	        }

	        $("#grid02-section").hide();
		
	});
	$('#assessmentStatusSubmitTask').find("#btnSelect02").on("click", function() {
		assessmentStatusSubmitTask.selectList02Modal();
	});
	
	//수정 조회
	$("#assessmentStatusSubmitTask").find("#btnUpdateJechul").on("click", function() {
		assessmentStatusSubmitTask.updateJechulBtn();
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



	
	var selectedPeriodChangeData = {};
	
	
	// 버튼 클릭 시 daedaeNm 출력
	$(document).on('click', '.btn-period-change', function() {
		 const rowIndex = $(this).data('row');
	     selectedRowIndex = rowIndex;
	     selectedParentRowIndex = assessmentStatusSubmitTask.data02[rowIndex].parentRowIndex;

	     const rowData = assessmentStatusSubmitTask.data02[rowIndex];
	    // 선택된 값 저장
	    selectedPeriodChangeData = {
	    	psDaedae: rowData.psDaedae,
	        nyeondo: assessmentStatusSubmitTask.grid01.data.items[rowData.parentRowIndex].nyeondo,
	        gwajeongGb: assessmentStatusSubmitTask.grid01.data.items[rowData.parentRowIndex].gwajeongGb,
	        chasu: assessmentStatusSubmitTask.grid01.data.items[rowData.parentRowIndex].chasu,
	        gwamokCd: assessmentStatusSubmitTask.grid01.data.items[rowData.parentRowIndex].gwamokCd,
	        gwajeCd: assessmentStatusSubmitTask.grid01.data.items[rowData.parentRowIndex].gwajeCd,
	        sebuGwajeCd: assessmentStatusSubmitTask.grid01.data.items[rowData.parentRowIndex].sebuGwajeCd
	    };
	
	    console.log("클릭한 행의 selectedPeriodChangeData999:", selectedPeriodChangeData);
	    
	    // 모달 열기
	    $('#seongjuckDateChangeModal').modal('show');
	});

	
	$(document).on('click', '.row-checkbox', function() {
	    var rowIndex = $(this).data('row');
	    var rowData = assessmentStatusSubmitTask.data02[rowIndex];

	    console.log("✔ 클릭한 행의 데이터:", rowData);
	    
	    selectedPeriodChangeData = {
	    	psDaedae: rowData.psDaedae,
	        nyeondo: assessmentStatusSubmitTask.grid01.data.items[rowData.parentRowIndex].nyeondo,
	        gwajeongGb: assessmentStatusSubmitTask.grid01.data.items[rowData.parentRowIndex].gwajeongGb,
	        chasu: assessmentStatusSubmitTask.grid01.data.items[rowData.parentRowIndex].chasu,
	        gwamokCd: assessmentStatusSubmitTask.grid01.data.items[rowData.parentRowIndex].gwamokCd,
	        gwajeCd: assessmentStatusSubmitTask.grid01.data.items[rowData.parentRowIndex].gwajeCd,
	        sebuGwajeCd: assessmentStatusSubmitTask.grid01.data.items[rowData.parentRowIndex].sebuGwajeCd
	    };
		
		console.log("클릭한 행의 selectedPeriodChangeData919:", selectedPeriodChangeData);
	});
	
	
	
	function dateFormatter(yyyyMMdd) {
	    if (!yyyyMMdd) return "";
	    return yyyyMMdd.replace(/(\d{4})(\d{2})(\d{2})/, "$1-$2-$3");
	}






//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentStatusSubmitTask = {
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
		headerHeight: headerHeight*2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	
	
	createHeaderRow01 : function() {
		var header = assessmentStatusSubmitTask.grid02.getHeader();
	    var headerColumnWidthDiff = assessmentStatusSubmitTask.grid02.getHeaderColumnWidthDiff();
	    const columns = assessmentStatusSubmitTask.grid02.getColumns();

		var preHeaderPanelElm = assessmentStatusSubmitTask.grid02.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${assessmentStatusSubmitTask.grid02.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#assessmentStatusSubmitTask").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#assessmentStatusSubmitTask").find("#" + m.id + "_colspan")[0]);
	    	}
	    	
    		if (m) {
        		if (lastColumnGroup === m.columnGroup && i>0) {
          			widthTotal += m.width;
          			headerElm.style.width = `\${widthTotal - headerColumnWidthDiff}px`;
        		} else {
            		widthTotal = m.width;
		            headerElm = document.createElement("div");
		            headerElm.className = "slick-group-header-span slick-group-header-cell slick-header-column";
		            headerElm.style.width = `\${m.width - headerColumnWidthDiff}px`;
		            headerElm.dataset.group = m.columnGroup || "";
	
		            const spanElm = document.createElement("span");
		            spanElm.className = "slick-column-name";
		            spanElm.textContent = m.columnGroupText || "";
		            headerElm.appendChild(spanElm);
		            if (spanElm.textContent == "") headerElm.classList.remove("slick-group-header-span");
		            preHeaderPanelElm.appendChild(headerElm);
		        }
		        
        		// 헤더 Merge 처리 시작
		        if (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup) {
		        	// 병합 대상 첫번째 컬럼 정보
		        	var info = {"id": m.id, "left": $("#"+ assessmentStatusSubmitTask.grid02.getHeaderColumn(m.id).id).position().left};
		        	mergeStartInfo.push(info);
		        }
		        
		        if (m.headerColspan && (i == (columns.length-1) || m.columnGroup != columns[i+1].columnGroup)) {
		        	var mergeCol = headerElm.cloneNode(true);
		        	mergeCol.id = m.id + "_colspan";
		        	//mergeCol.classList.remove("slick-group-header-span");
		        	mergeCol.style.position = "absolute";
		        	//mergeCol.style.backgroundColor = "var(--alpine-header-bg-color,#f8f8f8)";
		        	mergeCol.style.left = mergeStartInfo.pop().left + "px";
		        	header.appendChild(mergeCol);
		        }
		        
		        if (m.headerColspan) {
		        	// 헤더 Merge 대상 컬럼인 경우  height, top 조정
		        	$("#"+ assessmentStatusSubmitTask.grid02.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ assessmentStatusSubmitTask.grid02.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝		        

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		assessmentStatusSubmitTask.initGrid01();

		if (assessmentStatusSubmitTask.dataView02) {
			assessmentStatusSubmitTask.dataView02.beginUpdate();
			assessmentStatusSubmitTask.dataView02.setItems([]);  // 강제 초기화
			assessmentStatusSubmitTask.dataView02.endUpdate();
		}
	},
	
	
	//---------------------------------------------------
	// grid01, grid02, dataView01 초기화 
	//---------------------------------------------------
	initGrid01: function() {
    if (assessmentStatusSubmitTask.dataView01) assessmentStatusSubmitTask.dataView01.destroy();
    if (assessmentStatusSubmitTask.grid01) assessmentStatusSubmitTask.grid01.destroy();

    // Define the columns to match the fields in the resultList
    assessmentStatusSubmitTask.columns01 = [
    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "sebuGwajeNmF", name: "세부과제", field: "sebuGwajeNmF", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "pyeonggaMethodNm", name: "평가", field: "pyeonggaMethodNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "baejeom", name: "점수", field: "baejeom", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	];

    // Instantiate SlickGrid and SlickDataView
    assessmentStatusSubmitTask.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
    assessmentStatusSubmitTask.grid01 = new Slick.Grid("#assessmentStatusSubmitTask-myGrid01", assessmentStatusSubmitTask.dataView01, assessmentStatusSubmitTask.columns01, assessmentStatusSubmitTask.options01);
    assessmentStatusSubmitTask.grid01.setSelectionModel(new Slick.RowSelectionModel());

    // Resizer plugin for grid resizing
    assessmentStatusSubmitTask.resizer01 = new Slick.Plugins.Resizer({
        container: '#assessmentStatusSubmitTask-myContainer01',
        rightPadding: 0,
        bottomPadding: 90,
        minHeight: 180,
        minWidth: 300
    });
    assessmentStatusSubmitTask.grid01.registerPlugin(assessmentStatusSubmitTask.resizer01);
    assessmentStatusSubmitTask.grid01.onClick.subscribe(function(e, args) {
        console.log("✔ 행 클릭 이벤트 발생!");
        var activeRow = args.row;
        console.log("클릭된 행 번호:", activeRow);
        console.log("선택된 행 데이터:", assessmentStatusSubmitTask.grid01.getDataItem(activeRow));

        $("#grid02-section").show(); 
        // 행 클릭 시 selectList02 함수 호출
        assessmentStatusSubmitTask.selectList02(activeRow);
    });
    
	$('#assessmentStatusSubmitTask').find('#rowCnt01').text("총 0 건");
	 	
	  	//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
			assessmentStatusSubmitTask.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentStatusSubmitTask.grid01.updateRowCount();
			assessmentStatusSubmitTask.grid01.render();
			
			// 총 건수 표시
			$('#assessmentStatusSubmitTask').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
	},
	

	
	initGrid02: function() {
	    if (assessmentStatusSubmitTask.dataView02) assessmentStatusSubmitTask.dataView02.destroy();
	    if (assessmentStatusSubmitTask.grid02) assessmentStatusSubmitTask.grid02.destroy();

	    // Define the columns to match the fields in the resultList
	    assessmentStatusSubmitTask.columns02 = [
	    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
	    	{ id: "daedaeNm", name: "교육대대", field: "daedaeNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "daesangCnt", name: "입교", field: "daesangCnt", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "인원"	,columnGroupText: "인원"	,headerColspan: true },
	    	{ id: "inputCnt", name: "입력", field: "inputCnt", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "인원"	,columnGroupText: "인원"	,headerColspan: true },
	    	{ id: "yeoloeCnt", name: "예외", field: "yeoloeCnt", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, columnGroup: "인원"	,columnGroupText: "인원"	,headerColspan: true },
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
	    	//{ id: "btnEdit"	, name: "기간변경"	 ,field: "btnEdit"	,minWidth: 40	,cssClass: "text-center",resizable: false	,sortable: false			,formatter: Slick.Formatters.ButtonSearch, columnGroup: "이의제기"	,columnGroupText: "이의제기"	,headerColspan: true},
	    	{ 
	    	    id: "gsStartDt", 
	    	    name: "시작일자", 
	    	    field: "gsStartDt", 
	    	    minWidth: 120, 
	    	    cssClass: "text-center", 
	    	    resizable: true, 
	    	    sortable: false,
	    	    columnGroup: "이의제기"	,columnGroupText: "이의제기"	,headerColspan: true,
	    	    formatter: function(row, cell, value, columnDef, dataContext) {
	    	        return dateFormatter(value);
	    	    }
	    	},
	    	{ 
	    	    id: "gsEndDt", 
	    	    name: "종료일자", 
	    	    field: "gsEndDt", 
	    	    minWidth: 120, 
	    	    cssClass: "text-center", 
	    	    resizable: true, 
	    	    sortable: false,
	    	    columnGroup: "이의제기"	,columnGroupText: "이의제기"	,headerColspan: true,
	    	    formatter: function(row, cell, value, columnDef, dataContext) {
	    	        return dateFormatter(value);
	    	    }
	    	},
		];

	    // Instantiate SlickGrid and SlickDataView
	    assessmentStatusSubmitTask.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
	    assessmentStatusSubmitTask.grid02 = new Slick.Grid("#assessmentStatusSubmitTask-myGrid02", assessmentStatusSubmitTask.dataView02, assessmentStatusSubmitTask.columns02, assessmentStatusSubmitTask.options02);
	    
	    assessmentStatusSubmitTask.grid02.onActiveCellChanged.subscribe(function (e, args) {
	        assessmentStatusSubmitTask.grid02.activeRow = args.row;
	    });
	    
	    assessmentStatusSubmitTask.grid02.setSelectionModel(new Slick.RowSelectionModel());

	    // Resizer plugin for grid resizing
	    assessmentStatusSubmitTask.resizer02 = new Slick.Plugins.Resizer({
	        container: '#assessmentStatusSubmitTask-myContainer02',
	        rightPadding: 0,
	        bottomPadding: 90,
	        minHeight: 180,
	        minWidth: 300
	    });
	    assessmentStatusSubmitTask.grid02.registerPlugin(assessmentStatusSubmitTask.resizer02);

		$('#assessmentStatusSubmitTask').find('#rowCnt02').text("총 0 건");
			 	
			  	//---------------------------------------------------
				// 그리드 이벤트 처리
				//---------------------------------------------------
					assessmentStatusSubmitTask.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
					assessmentStatusSubmitTask.grid02.updateRowCount();
					assessmentStatusSubmitTask.grid02.render();
					
					// 총 건수 표시
					$('#assessmentStatusSubmitTask').find('#rowCnt02').text("총 " + args.itemCount + " 건");
				});
			  	
		 if (assessmentStatusSubmitTask.createHeaderRow01) assessmentStatusSubmitTask.createHeaderRow01();	
		    
		 // 헤더 grouping 관련 다시 그리기
			assessmentStatusSubmitTask.grid02.onRendered.subscribe(function (e, args) {
				assessmentStatusSubmitTask.createHeaderRow01();
			});
			  	
			  	
		},
		

	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		
		var chasuVal = $('#assessmentStatusSubmitTask').find("select[name=s_hunryeonChasu]").val();
		if (!chasuVal || chasuVal.trim() === "") {
			warningModal.show("확인", "훈련 차수를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function () {
				$('#assessmentStatusSubmitTask').find("select[name=s_hunryeonChasu]").focus();
			});
			
			// ✅ 그리드 초기화 상태로 되돌림
            assessmentStatusSubmitTask.dataView01.beginUpdate();
            assessmentStatusSubmitTask.dataView01.setItems([]);
            assessmentStatusSubmitTask.dataView01.endUpdate();

            assessmentStatusSubmitTask.dataView02.beginUpdate();
            assessmentStatusSubmitTask.dataView02.setItems([]);
            assessmentStatusSubmitTask.dataView02.endUpdate();

            $("#grid02-section").hide();
            
			return;
		}
		
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/grade/selectStatusSubmitTaskList.do",
	        data : { 
	        	chasu: $('#assessmentStatusSubmitTask').find("#s_hunryeonChasu").val(),
	        	year: $('#assessmentStatusSubmitTask').find("#s_year").val(),
	        	gwamokCd: $('#assessmentStatusSubmitTask').find("#s_gwamokCd").val(),
	        	gwajeonggb: $('#assessmentStatusSubmitTask').find("#s_gwajeongGb").val(),
	        	adminYn: "${LoginUserVO.assessmentAdminYn}",
				userId: "${LoginUserVO.userId}"
	        },
	        success : assessmentStatusSubmitTask.selectListCallback01
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터_selectStatusSubmitTaskList1:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectStatusSubmitTaskList1:", resultList);    // 결과 리스트 확인
       
	    assessmentStatusSubmitTask.data01 = resultList;

	    for (var i = 0; i < assessmentStatusSubmitTask.data01.length; i++) {

	    	assessmentStatusSubmitTask.data01[i].stat = "R";
	    	assessmentStatusSubmitTask.data01[i].id = "id_" + i;
	    	assessmentStatusSubmitTask.data01[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped selectStatusSubmitTaskList1:", assessmentStatusSubmitTask.data01); // Check the final mapped data
	    
	    assessmentStatusSubmitTask.dataView01.beginUpdate();
	    assessmentStatusSubmitTask.dataView01.setItems(assessmentStatusSubmitTask.data01);
	    assessmentStatusSubmitTask.dataView01.endUpdate();
	    
	    assessmentStatusSubmitTask.grid01.setFocus();
	    assessmentStatusSubmitTask.grid01.invalidate();
	    
	    $("#grid02-section").hide();
	    
	 // ✅ 약간의 지연 후 grid02 강제 조회
	    if (assessmentStatusSubmitTask.data01.length > 0) {
	        setTimeout(function () {
	            assessmentStatusSubmitTask.selectList02(0);
	        }, 50);  // 50ms 지연을 줘서 dataView 세팅을 기다림
	    }
	},
	
	
	selectList02 : function(activeRow) {
		
		var chasuVal2 = $('#assessmentStatusSubmitTask').find("select[name=s_hunryeonChasu]").val();
		if (!chasuVal2 || chasuVal2.trim() === "") {
			warningModal.show("확인", "훈련 차수를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function () {
				$('#assessmentStatusSubmitTask').find("select[name=s_hunryeonChasu]").focus();
			});
			return;
		}
		
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/grade/selectStatusSubmitTaskList2.do",
	        data : { 
	        	row_NYEONDO: assessmentStatusSubmitTask.grid01.data.items[activeRow].nyeondo,
	        	row_GWAJEONG_GB: assessmentStatusSubmitTask.grid01.data.items[activeRow].gwajeongGb,
			    row_CHASU: assessmentStatusSubmitTask.grid01.data.items[activeRow].chasu,
			    row_GWAMOK_CD: assessmentStatusSubmitTask.grid01.data.items[activeRow].gwamokCd,
			    row_GWAJE_CD: assessmentStatusSubmitTask.grid01.data.items[activeRow].gwajeCd,
			    row_SEBU_GWAJE_CD: assessmentStatusSubmitTask.grid01.data.items[activeRow].sebuGwajeCd,
	        	adminYn: "${LoginUserVO.assessmentAdminYn}",
				userId: "${LoginUserVO.userId}"
	        },
	        success: function(responseData, resultList) {
	            assessmentStatusSubmitTask.selectListCallback02(responseData, resultList, activeRow);
	        }
	    };
	    ajaxRequest(ajaxOption);
	},
	
	
	selectListCallback02 : function(responseData, resultList, activeRow) {
		
		assessmentStatusSubmitTask.initGrid02();
		
	    console.log("응답 데이터_selectStatusSubmitTaskList2:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectStatusSubmitTaskList2:", resultList);    // 결과 리스트 확인
       
	    assessmentStatusSubmitTask.data02 = resultList;

	    for (var i = 0; i < assessmentStatusSubmitTask.data02.length; i++) {

	    	assessmentStatusSubmitTask.data02[i].stat = "R";
	    	assessmentStatusSubmitTask.data02[i].id = "id_" + i;
	    	assessmentStatusSubmitTask.data02[i].no = i + 1; // Set the "No." field for display
	    	//assessmentStatusSubmitTask.data02[i].btnEdit= "기간변경";	
	    	assessmentStatusSubmitTask.data02[i].btnEdit = '<button class="btn-period-change" data-row="' + i + '">기간변경</button>';
	    	assessmentStatusSubmitTask.data02[i].parentRowIndex = activeRow;

	    }

	    console.log("Mapped selectStatusSubmitTaskList2:", assessmentStatusSubmitTask.data02); // Check the final mapped data
	    
	    assessmentStatusSubmitTask.dataView02.beginUpdate();
	    assessmentStatusSubmitTask.dataView02.setItems(assessmentStatusSubmitTask.data02);
	    assessmentStatusSubmitTask.dataView02.endUpdate();
	    
	    assessmentStatusSubmitTask.grid02.setFocus();
	    assessmentStatusSubmitTask.grid02.invalidate();
	    assessmentStatusSubmitTask.grid02.render();
	},
	

	selectList02Modal : function() {
		openModalPopup('searchSubjectModal');
		$("#searchSubjectModal").find(".confirm").on("click", function(e) {
			if (searchSubjectModal.setReturnItem()) {
				var returnItem = searchSubjectModal.returnItem;
				
				// 과목 코드와 과목명 설정
				$('#assessmentStatusSubmitTask').find("#s_gwamokCd").val(returnItem.gwamokCd);
				$('#assessmentStatusSubmitTask').find("#s_gwamokNm").val(returnItem.gwamokNm);
				closeModalPopup('searchSubjectModal');
			}
		});
	},
	
	
	updateJechulBtn : function() {
		
		console.log("전송될 selectedPeriodChangeData929:", selectedPeriodChangeData);
		
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/grade/updateSeongjuckDateChange3.do",
	        data : { 
	        	 psDaedae: selectedPeriodChangeData.psDaedae,
	             nyeondo: selectedPeriodChangeData.nyeondo,
	             gwajeongGb: selectedPeriodChangeData.gwajeongGb,
	             chasu: selectedPeriodChangeData.chasu,
	             gwamokCd: selectedPeriodChangeData.gwamokCd,
	             gwajeCd: selectedPeriodChangeData.gwajeCd,
	             sebuGwajeCd: selectedPeriodChangeData.sebuGwajeCd,
	        },
	        success: function(response) {
				console.log("성공:", response);
			}
	    };
	    ajaxRequest(ajaxOption);
	}
	
	
	
};



</script>	