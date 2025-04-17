<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>


<div class="page-content" id="assessmentStatusCheckTask" style="padding: 0.25rem 3px 3px 3px">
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

<div class="col-12">
  <div class="card mb-1">
    <div class="card-body" style="padding: 8px;">
    
    
    
    
    
      
      
      <div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-3">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">과목별 성적확인현황</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="assessmentStatusCheckTask-myContainer01">
							<div id="assessmentStatusCheckTask-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-9" >
				   <div class="col-md-6" id="grid02-section-1" style="display: none;">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">대대별 성적확인내역</div>
						</div>
						<span style="color: red; margin-left: 10px;">상세조회할 내역을 클릭하세요</span>
					</div>
					<div class="row align-items-center mb-2">
						<div class="row">
							<div class="col-sm-12" id="assessmentStatusCheckTask-myContainer02">
								<div id="assessmentStatusCheckTask-myGrid02" class="slick-container alpine-theme"></div>
							</div>
						</div>
					 </div>
					</div>
					<div class="col-md-6" id="grid03-section" style="display: none;">
						<div class="row align-items-center mb-2">
							<div class="col-sm-6 d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">후보생별 성적확인내역</div>
							</div>
							<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
						</div>
						<div class="row align-items-center mb-2">
							<div class="row">
								<div class="col-sm-12" id="assessmentStatusCheckTask-myContainer03">
									<div id="assessmentStatusCheckTask-myGrid03" class="slick-container alpine-theme"></div>
								</div>
							</div>
						</div>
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
	    $('#assessmentStatusCheckTask').find('#s_hunryeonChasu').setCommonCodeList({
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
	
	 // 검색조건
	 $('#assessmentStatusCheckTask').find("#s_year").on("change", function(e) {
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
	
	// 권역구분
    $('#assessmentStatusCheckTask').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
	    ,optionLabel : "전체"
	});
	
	 // 검색조건: 권역구분 변경
	$('#assessmentStatusCheckTask').find('#s_gwonyeokGb').on("change", function(e) {
		// 학군단 select 설정
	    $('#assessmentStatusCheckTask').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/rntc/rntc/mng/rntcMng/selectRntcList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,s_gwonyeokGb: $('#assessmentStatusCheckTask').find("#s_gwonyeokGb").val()
		    ,optionLabel : "전체"
		});
	});
	
	
	
	// 조회
	$("#assessmentStatusCheckTask").find("#btnSelect01").on("click", function() {
		assessmentStatusCheckTask.initGrid01();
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
		var header = assessmentStatusCheckTask.grid02.getHeader();
	    var headerColumnWidthDiff = assessmentStatusCheckTask.grid02.getHeaderColumnWidthDiff();
	    const columns = assessmentStatusCheckTask.grid02.getColumns();

		var preHeaderPanelElm = assessmentStatusCheckTask.grid02.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${assessmentStatusCheckTask.grid02.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#assessmentStatusCheckTask").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#assessmentStatusCheckTask").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ assessmentStatusCheckTask.grid02.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ assessmentStatusCheckTask.grid02.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ assessmentStatusCheckTask.grid02.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		assessmentStatusCheckTask.initGrid01();
		assessmentStatusCheckTask.initGrid02();
		assessmentStatusCheckTask.initGrid03();
	},
	
	
	//---------------------------------------------------
	// grid01, grid02, dataView01 초기화 
	//---------------------------------------------------
	initGrid01: function() {
    if (assessmentStatusCheckTask.dataView01) assessmentStatusCheckTask.dataView01.destroy();
    if (assessmentStatusCheckTask.grid01) assessmentStatusCheckTask.grid01.destroy();

    // Define the columns to match the fields in the resultList
    assessmentStatusCheckTask.columns01 = [
    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "sebuGwajeNmF", name: "세부과제", field: "sebuGwajeNmF", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "pyeonggaMethodNm", name: "평가", field: "pyeonggaMethodNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "baejeom", name: "점수", field: "baejeom", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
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
        //$("#grid02-section-1").show();
        console.log("클릭된 행 번호:", activeRow);
        console.log("선택된 행 데이터:", assessmentStatusCheckTask.grid01.getDataItem(activeRow));

        // 행 클릭 시 selectList02 함수 호출
        assessmentStatusCheckTask.selectList02(activeRow);
        
        setTimeout(() => {
            assessmentStatusCheckTask.grid02.resizeCanvas();  // ✨ 핵심
        }, 10);
    });
    
 	// 총 건수 초기화
    $('#assessmentStatusCheckTask').find('#rowCnt01').text("총 0 건");
 	
  	//---------------------------------------------------
	// 그리드 이벤트 처리
	//---------------------------------------------------
	assessmentStatusCheckTask.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
		assessmentStatusCheckTask.grid01.updateRowCount();
		assessmentStatusCheckTask.grid01.render();
		
		// 총 건수 표시
		$('#assessmentStatusCheckTask').find('#rowCnt01').text("총 " + args.itemCount + " 건");
	});
	},
	
	
	initGrid02: function() {
	    if (assessmentStatusCheckTask.dataView02) assessmentStatusCheckTask.dataView02.destroy();
	    if (assessmentStatusCheckTask.grid02) assessmentStatusCheckTask.grid02.destroy();

	    // Define the columns to match the fields in the resultList
	    assessmentStatusCheckTask.columns02 = [
	    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
	    	{ id: "daedaeNm", name: "교육대대", field: "daedaeNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
   	        { 
 	    	    id: "hwakjeongYn", name: "확정", field: "hwakjeongYn", width: 40, cssClass: "text-center", resizable: false, sortable: false,
 	    	    formatter: function(row, cell, value, columnDef, dataContext) {
 	    	        return '<input type="checkbox" class="row-checkbox" data-row="' + row + '"/>';
 	    	    }
 	    	},
	    	{ id: "allInwon", name: "전체", field: "allInwon", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, 
 	    		//editor: Slick.Editors.Text, 
 	    		columnGroup: "인원정보"	,columnGroupText: "인원정보"	,headerColspan: true },
	    	{ id: "okInwon", name: "이상없음", field: "okInwon", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, 
 	    		//editor: Slick.Editors.Text, 
 	    		columnGroup: "인원정보"	,columnGroupText: "인원정보"	,headerColspan: true },
	    	{
	    	    id: "jjInwon", 
	    	    name: "이의제기", 
	    	    field: "jjInwon", 
	    	    minWidth: 120, 
	    	    cssClass: "text-center", 
	    	    resizable: true, 
	    	    sortable: false, 
	    	    //editor: Slick.Editors.Text,
	    	    columnGroup: "인원정보"	,columnGroupText: "인원정보"	,headerColspan: true,
	    	    formatter: function (row, cell, value, columnDef, dataContext) {
	    	        return '<span style="color: red;">' + value + '</span>';
	    	    }
	    	},
	    	{
	    	    id: "noInwon", 
	    	    name: "미확인", 
	    	    field: "noInwon", 
	    	    minWidth: 120, 
	    	    cssClass: "text-center", 
	    	    resizable: true, 
	    	    sortable: false, 
	    	    //editor: Slick.Editors.Text,
	    	    columnGroup: "인원정보"	,columnGroupText: "인원정보"	,headerColspan: true,
	    	    formatter: function (row, cell, value, columnDef, dataContext) {
	    	        return '<span style="color: blue;">' + value + '</span>';
	    	    }
	    	},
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
	    assessmentStatusCheckTask.grid02.onClick.subscribe(function(e, args) {
	        console.log("✔ 행 클릭 이벤트 발생!");
	        var activeRow = args.row;
	        $("#grid03-section").show();
	        console.log("클릭된 행 번호:", activeRow);
	        console.log("선택된 행 데이터:", assessmentStatusCheckTask.grid02.getDataItem(activeRow));

	        // 행 클릭 시 selectList02 함수 호출
	        assessmentStatusCheckTask.selectList03(activeRow);
	        setTimeout(() => {
	            assessmentStatusCheckTask.grid03.resizeCanvas();  // ✨ 이거!
	        }, 10);
	    });
	    
	    if (assessmentStatusCheckTask.createHeaderRow01) assessmentStatusCheckTask.createHeaderRow01();	
	    
	 // 헤더 grouping 관련 다시 그리기
		assessmentStatusCheckTask.grid02.onRendered.subscribe(function (e, args) {
			assessmentStatusCheckTask.createHeaderRow01();
		});
		},
	
		
	initGrid03: function() {
	    if (assessmentStatusCheckTask.dataView03) assessmentStatusCheckTask.dataView03.destroy();
	    if (assessmentStatusCheckTask.grid03) assessmentStatusCheckTask.grid03.destroy();

	    // Define the columns to match the fields in the resultList
	    assessmentStatusCheckTask.columns03 = [
	    	{ id: "gyobeon", name: "교번", field: "gyobeon", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
	    	{ id: "sagwanNo", name: "후보생번호", field: "sagwanNo", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
	    	{ id: "kname", name: "성명", field: "kname", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
	    	{ id: "rankHwansan", name: "등급", field: "rankHwansan", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
	    	{ id: "hwakinYnNm", name: "성적확인", field: "hwakinYnNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
	    	{ 
	    	    id: "hwakinDt", 
	    	    name: "확인일자", 
	    	    field: "hwakinDt", 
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
	    	{ id: "jeongjeongGbNm", name: "정정구분", field: "jeongjeongGbNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
	    	{ id: "sincheongSayu", name: "이의제기사유", field: "sincheongSayu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
	    	{ id: "jeongjeongNaeyong", name: "이의신청결과", field: "jeongjeongNaeyong", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
		];

	    // Instantiate SlickGrid and SlickDataView
	    assessmentStatusCheckTask.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
	    assessmentStatusCheckTask.grid03 = new Slick.Grid("#assessmentStatusCheckTask-myGrid03", assessmentStatusCheckTask.dataView03, assessmentStatusCheckTask.columns03, assessmentStatusCheckTask.options03);
	    assessmentStatusCheckTask.grid03.setSelectionModel(new Slick.RowSelectionModel());

	    // Resizer plugin for grid resizing
	    assessmentStatusCheckTask.resizer03 = new Slick.Plugins.Resizer({
	        container: '#assessmentStatusCheckTask-myContainer03',
	        rightPadding: 0,
	        bottomPadding: 90,
	        minHeight: 180,
	        minWidth: 300
	    });
	    assessmentStatusCheckTask.grid03.registerPlugin(assessmentStatusCheckTask.resizer03);
		 // 총 건수 초기화
	    $('#assessmentStatusCheckTask').find('#rowCnt02').text("총 0 건");
	 	
	  	//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentStatusCheckTask.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentStatusCheckTask.grid03.updateRowCount();
			assessmentStatusCheckTask.grid03.render();
			
			// 총 건수 표시
			$('#assessmentStatusCheckTask').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
	},
		
	
	
	
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		
		var chasuVal = $('#assessmentStatusCheckTask').find("select[name=s_hunryeonChasu]").val();
		if (!chasuVal || chasuVal.trim() === "") {
			warningModal.show("확인", "훈련 차수를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function () {
				$('#assessmentStatusCheckTask').find("select[name=s_hunryeonChasu]").focus();
			});
			
			// ✅ 그리드 초기화 상태로 되돌림
            assessmentStatusCheckTask.dataView01.beginUpdate();
            assessmentStatusCheckTask.dataView01.setItems([]);
            assessmentStatusCheckTask.dataView01.endUpdate();

            assessmentStatusCheckTask.dataView02.beginUpdate();
            assessmentStatusCheckTask.dataView02.setItems([]);
            assessmentStatusCheckTask.dataView02.endUpdate();
            
            assessmentStatusCheckTask.dataView03.beginUpdate();
            assessmentStatusCheckTask.dataView03.setItems([]);
            assessmentStatusCheckTask.dataView03.endUpdate();

            $("#grid03-section").hide();
            $("#grid02-section-1").hide();
            
			return;
		}
		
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
	    
	    $("#grid02-section-1").hide();
	    $("#grid03-section").hide();
	},
	
	
	selectList02 : function(activeRow) {
		
		var chasuVal2 = $('#assessmentStatusCheckTask').find("select[name=s_hunryeonChasu]").val();
		if (!chasuVal2 || chasuVal2.trim() === "") {
			warningModal.show("확인", "훈련 차수를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function () {
				$('#assessmentStatusCheckTask').find("select[name=s_hunryeonChasu]").focus();
			});
			
			// ✅ 그리드 초기화 상태로 되돌림
            assessmentStatusCheckTask.dataView01.beginUpdate();
            assessmentStatusCheckTask.dataView01.setItems([]);
            assessmentStatusCheckTask.dataView01.endUpdate();

            assessmentStatusCheckTask.dataView02.beginUpdate();
            assessmentStatusCheckTask.dataView02.setItems([]);
            assessmentStatusCheckTask.dataView02.endUpdate();
            
            assessmentStatusCheckTask.dataView03.beginUpdate();
            assessmentStatusCheckTask.dataView03.setItems([]);
            assessmentStatusCheckTask.dataView03.endUpdate();

            $("#grid03-section").hide();
            $("#grid02-section-1").hide();
            
			return;
		}
		
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/grade/selectStatusCheckTaskList2.do",
	        data : { 
	        	row_NYEONDO: assessmentStatusCheckTask.grid01.data.items[activeRow].nyeondo,
	        	row_GWAJEONG_GB: assessmentStatusCheckTask.grid01.data.items[activeRow].gwajeongGb,
			    row_CHASU: assessmentStatusCheckTask.grid01.data.items[activeRow].chasu,
			    row_GWAMOK_CD: assessmentStatusCheckTask.grid01.data.items[activeRow].gwamokCd,
			    row_GWAJE_CD: assessmentStatusCheckTask.grid01.data.items[activeRow].gwajeCd,
			    row_SEBU_GWAJE_CD: assessmentStatusCheckTask.grid01.data.items[activeRow].sebuGwajeCd,
	        	adminYn: "${LoginUserVO.assessmentAdminYn}",
				userId: "${LoginUserVO.userId}"
	        },
	        success : assessmentStatusCheckTask.selectListCallback02
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback02 : function(responseData, resultList) {
	    console.log("응답 데이터_selectStatusCheckTaskList2:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectStatusCheckTaskList2:", resultList);    // 결과 리스트 확인
       
	    assessmentStatusCheckTask.data02 = resultList;

	    for (var i = 0; i < assessmentStatusCheckTask.data02.length; i++) {

	    	assessmentStatusCheckTask.data02[i].stat = "R";
	    	assessmentStatusCheckTask.data02[i].id = "id_" + i;
	    	assessmentStatusCheckTask.data02[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }
	    
	    assessmentStatusCheckTask.initGrid02(); 

	    console.log("Mapped selectStatusCheckTaskList2:", assessmentStatusCheckTask.data02); // Check the final mapped data
	    
	    assessmentStatusCheckTask.dataView02.beginUpdate();
	    assessmentStatusCheckTask.dataView02.setItems(assessmentStatusCheckTask.data02);
	    assessmentStatusCheckTask.dataView02.endUpdate();
	    
	    assessmentStatusCheckTask.grid02.setFocus();
	    assessmentStatusCheckTask.grid02.invalidate();
	    
	    $("#grid02-section-1").show();
	},
	
	
	selectList03 : function(activeRow) {
		
		var chasuVal3 = $('#assessmentStatusCheckTask').find("select[name=s_hunryeonChasu]").val();
		if (!chasuVal3 || chasuVal3.trim() === "") {
			warningModal.show("확인", "훈련 차수를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function () {
				$('#assessmentStatusCheckTask').find("select[name=s_hunryeonChasu]").focus();
			});
			
			// ✅ 그리드 초기화 상태로 되돌림
            assessmentStatusCheckTask.dataView01.beginUpdate();
            assessmentStatusCheckTask.dataView01.setItems([]);
            assessmentStatusCheckTask.dataView01.endUpdate();

            assessmentStatusCheckTask.dataView02.beginUpdate();
            assessmentStatusCheckTask.dataView02.setItems([]);
            assessmentStatusCheckTask.dataView02.endUpdate();
            
            assessmentStatusCheckTask.dataView03.beginUpdate();
            assessmentStatusCheckTask.dataView03.setItems([]);
            assessmentStatusCheckTask.dataView03.endUpdate();

            $("#grid03-section").hide();
            $("#grid02-section-1").hide();
            
			return;
		}
		
		
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/grade/selectStatusCheckTaskList3.do",
	        data : { 
	        	row_NYEONDO: assessmentStatusCheckTask.grid01.data.items[activeRow].nyeondo,
	        	row_GWAJEONG_GB: assessmentStatusCheckTask.grid01.data.items[activeRow].gwajeongGb,
			    row_CHASU: assessmentStatusCheckTask.grid01.data.items[activeRow].chasu,
			    row_GWAMOK_CD: assessmentStatusCheckTask.grid01.data.items[activeRow].gwamokCd,
			    row_GWAJE_CD: assessmentStatusCheckTask.grid01.data.items[activeRow].gwajeCd,
			    row_SEBU_GWAJE_CD: assessmentStatusCheckTask.grid01.data.items[activeRow].sebuGwajeCd,
			    row_DAEDAE_CD: assessmentStatusCheckTask.grid02.data.items[activeRow].daedaeCd,
	        	adminYn: "${LoginUserVO.assessmentAdminYn}",
				userId: "${LoginUserVO.userId}"
	        },
	        success : assessmentStatusCheckTask.selectListCallback03
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback03 : function(responseData, resultList) {
	    console.log("응답 데이터_selectStatusCheckTaskList3:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectStatusCheckTaskList3:", resultList);    // 결과 리스트 확인
       
	    assessmentStatusCheckTask.data03 = resultList;

	    for (var i = 0; i < assessmentStatusCheckTask.data03.length; i++) {

	    	assessmentStatusCheckTask.data03[i].stat = "R";
	    	assessmentStatusCheckTask.data03[i].id = "id_" + i;
	    	assessmentStatusCheckTask.data03[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped selectStatusCheckTaskList2:", assessmentStatusCheckTask.data03); // Check the final mapped data
	    
	    assessmentStatusCheckTask.dataView03.beginUpdate();
	    assessmentStatusCheckTask.dataView03.setItems(assessmentStatusCheckTask.data03);
	    assessmentStatusCheckTask.dataView03.endUpdate();
	    
	    assessmentStatusCheckTask.grid03.setFocus();
	    assessmentStatusCheckTask.grid03.invalidate();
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