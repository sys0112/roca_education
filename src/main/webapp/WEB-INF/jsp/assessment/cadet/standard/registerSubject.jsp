<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<div class="page-content" id="assessmentRegisterSubject" style="padding: 0.25rem 3px 3px 3px">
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
				<div class="col-sm-1">
					<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_psJungdae" id="s_psJungdae" title="중대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>							
				</div>
			</div>
		</div>
	</div>
	
 
	<div class="card mb-1 warning-message">
		  <p style="color: red;">- 판정방법이 합불제일 경우 합격기준 비율, 등급제일 경우 세부 등급기준표를 반드시 입력하여야 합니다. </p>
		  <p>- 합불제 : 평가성적에 따라서 합격, 불합격 여부를 판정</p>
		  <p>- 이수제 : 해당 과목 이수, 미이수 여부만을 판정 (배점이 없는 과목)</p>
		  <p>- 등급제 : 과목별 총 취득점수의 구간에 따라 등급과 환산점수를 부여</p>
	</div>	
	
	<div class="row">
  
  <div class="col-sm-6">
  <div class="card mb-1">
    <div class="card-body" style="padding: 8px;">
      <div class="row align-items-center mb-2">
        <div class="col-sm-6 d-flex align-items-center">
          <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
          <div class="ms-1">평가 미대상 과목</div>
        </div>

        <!-- ✅ 전송 버튼 + 총 건수 한 줄 정렬 -->
        <div class="col-sm-6 d-flex justify-content-end align-items-center gap-2">
          <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSend01">
            <i class="bx bx-book-add"></i> 전송
          </button>
          <span id="rowCnt01" class="font-14 text-muted">총 0건</span>
        </div>
      </div>

      <div class="row">
        <div class="col-sm d-flex" id="assessmentRegisterSubject-myContainer01">
          <div id="assessmentRegisterSubject-myGrid01" class="slick-container alpine-theme"></div>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- 평가 대상 과목 -->
<div class="col-sm-6">
  <div class="card mb-1">
    <div class="card-body" style="padding: 8px;">
      <div class="row align-items-center mb-2">
        <div class="col-sm-6 d-flex align-items-center">
          <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
          <div class="ms-1">평가 대상 과목</div>
        </div>

        <!-- ✅ 삭제 버튼 + 총 건수 한 줄 정렬 -->
        <div class="col-sm-6 d-flex justify-content-end align-items-center gap-2">
          <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01">
            <i class="bx bx-eraser"></i> 삭제
          </button>
          <span id="rowCnt02" class="font-14 text-muted">총 0건</span>
        </div>
      </div>

      <div class="row">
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
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	
	assessmentRegisterSubject = assessmentRegisterSubject || {};
	assessmentRegisterSubject.panjeongMethodList = ${panjeongMethodList};
	
	console.log("판정방법리스트 👉 ", '${panjeongMethodList}');
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentRegisterSubject.initGridAll();
	
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	
	// 과정구분
	$('#assessmentRegisterSubject').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentRegisterSubject').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#assessmentRegisterSubject').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentRegisterSubject').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	
	// 훈련구분
    $('#assessmentRegisterSubject').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "훈련구분 선택"
	});
	
 	// 중대구분
    $('#assessmentRegisterSubject').find("#s_hunryeonGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterSubject').find('#s_psJungdae').setCommonCodeList({
	    	 daeCd       : 'EE160'
	    	,sayongYn	 : 'Y'
	        ,item01      : $('#assessmentRegisterSubject').find("#s_hunryeonGb").val()
	        ,optionLabel : "중대 선택"
		});
	});
	
 	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	$('#assessmentRegisterSubject').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterSubject').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentRegisterSubject').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentRegisterSubject').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentRegisterSubject').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterSubject').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentRegisterSubject').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentRegisterSubject').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	
	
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
    lastSearchedChasu : null,  // 마지막 조회한 차수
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


	// 그리드 SelectBox 목록 저장할 변수
	panjeongMethodList : [],
	
	
	createHeaderRow01 : function() {
		var header = assessmentRegisterSubject.grid01.getHeader();
	    var headerColumnWidthDiff = assessmentRegisterSubject.grid01.getHeaderColumnWidthDiff();
	    const columns = assessmentRegisterSubject.grid01.getColumns();

		var preHeaderPanelElm = assessmentRegisterSubject.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${assessmentRegisterSubject.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#assessmentRegisterSubject").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#assessmentRegisterSubject").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ assessmentRegisterSubject.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ assessmentRegisterSubject.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ assessmentRegisterSubject.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{id: "panjeongMethod"	,name: "판정방법"	,field: "panjeongMethod"	,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: assessmentRegisterSubject.panjeongMethodList, columnGroup: "평가기준"	,columnGroupText: "평가기준"	,headerColspan: true	},
	  	{id: "gijunBiyul"		,name: "합격기준"	,field: "gijunBiyul"		,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer, columnGroup: "평가기준"	,columnGroupText: "평가기준"	,headerColspan: true},
    	//{ id: "userNm", name: "교관명", field: "userNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	//{ id: "buseoCd", name: "소속", field: "buseoCd", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	//{ id: "gyegeupCd", name: "계급", field: "gyegeupCd", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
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
    assessmentRegisterSubject.grid01.onClick.subscribe(function(e, args) {
        console.log("✔ 행 클릭 이벤트 발생!");
        var activeRow = args.row;
        console.log("클릭된 행 번호:", activeRow);
        console.log("선택된 행 데이터:", assessmentRegisterSubject.grid01.getDataItem(activeRow));
        
        

        // 행 클릭 시 selectList02 함수 호출
        //assessmentStatusSubmitTask.selectList02(activeRow);
        
    });
    
 // 총 건수 초기화
    $('#assessmentRegisterSubject').find('#rowCnt01').text("총 0 건");
 	
  	//---------------------------------------------------
	// 그리드 이벤트 처리
	//---------------------------------------------------
		assessmentRegisterSubject.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
		assessmentRegisterSubject.grid01.updateRowCount();
		assessmentRegisterSubject.grid01.render();
		
		// 총 건수 표시
		$('#assessmentRegisterSubject').find('#rowCnt01').text("총 " + args.itemCount + " 건");
	});
  	
  	
	 if (assessmentRegisterSubject.createHeaderRow01) assessmentRegisterSubject.createHeaderRow01();	
	    
	 // 헤더 grouping 관련 다시 그리기
		assessmentRegisterSubject.grid01.onRendered.subscribe(function (e, args) {
			assessmentRegisterSubject.createHeaderRow01();
		});
		
	},
	
	initGrid02: function() {
	    if (assessmentRegisterSubject.dataView02) assessmentRegisterSubject.dataView02.destroy();
	    if (assessmentRegisterSubject.grid02) assessmentRegisterSubject.grid02.destroy();

	    // Define the columns to match the fields in the resultList
	    assessmentRegisterSubject.columns02 = [
	    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
	    	{ id: "gwamokGbNm", name: "과목구분", field: "gwamokGbNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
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
	 	// 총 건수 초기화
	    $('#assessmentRegisterSubject').find('#rowCnt02').text("총 0 건");
	 	
	  	//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
			assessmentRegisterSubject.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentRegisterSubject.grid02.updateRowCount();
			assessmentRegisterSubject.grid02.render();
			
			// 총 건수 표시
			$('#assessmentRegisterSubject').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		
		// ✅ 훈련명 유효성 검사 여기 추가!
		var chasuVal = $('#assessmentRegisterSubject').find("select[name=s_hunryeonChasu]").val();
		if (!chasuVal || chasuVal.trim() === "") {
			warningModal.show("확인", "훈련 차수를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function () {
				$('#assessmentRegisterSubject').find("select[name=s_hunryeonChasu]").focus();
			});
			return;
		}
		
		var chasu = $('#assessmentRegisterSubject').find("#s_hunryeonChasu").val();
	    var ajaxOption = {
	        url : contextRoot + "/assessment/cadet/standard/selectRegisterSubjectList.do",
	        data : { 
	        	chasu: chasu,
	        	year: $('#assessmentRegisterSubject').find("#s_year").val(),
	        	gwajeonggb: $('#assessmentRegisterSubject').find("#s_gwajeongGb").val(),
	        	s_psJungdae: $('#assessmentRegisterSubject').find("#s_psJungdae").val(),
	        },
	        success : function(responseData, resultList) {
	            assessmentRegisterSubject.selectListCallback01(responseData, resultList);
	            assessmentRegisterSubject.lastSearchedChasu = chasu;  // ✅ 조회 후 chasu 저장
	        }
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터R999:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트R999:", resultList);    // 결과 리스트 확인
       
	    assessmentRegisterSubject.data01 = resultList;
	    
	    const fixedGwajeongGb = $('#assessmentRegisterSubject').find('#s_gwajeongGb').val();

	    for (var i = 0; i < assessmentRegisterSubject.data01.length; i++) {

	        assessmentRegisterSubject.data01[i].stat = "R";
	        assessmentRegisterSubject.data01[i].id = "id_" + i;
	        assessmentRegisterSubject.data01[i].no = i + 1; // Set the "No." field for display
	        
	        assessmentRegisterSubject.data01[i].gwajeongGb = fixedGwajeongGb;
	    }

	    console.log("Mapped data666:", assessmentRegisterSubject.data01); // Check the final mapped data
	    
	    assessmentRegisterSubject.dataView01.beginUpdate();
	    assessmentRegisterSubject.dataView01.setItems(assessmentRegisterSubject.data01);
	    assessmentRegisterSubject.dataView01.endUpdate();
	    
	    assessmentRegisterSubject.grid01.setFocus();
	    assessmentRegisterSubject.grid01.invalidate();
	},
	
	selectList02 : function() {
		var chasuVal2 = $('#assessmentRegisterSubject').find("select[name=s_hunryeonChasu]").val();
		if (!chasuVal2 || chasuVal2.trim() === "") {
			warningModal.show("확인", "훈련 차수를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function () {
				$('#assessmentRegisterSubject').find("select[name=s_hunryeonChasu]").focus();
			});
			return;
		}
	    var ajaxOption2 = {
	        url : contextRoot + "/assessment/cadet/standard/selectRegisterSubjectList2.do",
	        data : { 
	        	chasu: $('#assessmentRegisterSubject').find("#s_hunryeonChasu").val(),
	        	year: $('#assessmentRegisterSubject').find("#s_year").val(),
	        	gwajeonggb: $('#assessmentRegisterSubject').find("#s_gwajeongGb").val(), 
	        	s_psJungdae: $('#assessmentRegisterSubject').find("#s_psJungdae").val(),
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
			//var activeRow = assessmentRegisterSubject.grid02.data.items[activeRow].jungdaeCd;
			
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				
			    
				var ajaxOption = {
					url : contextRoot + "/assessment/cadet/standard/deleteRegisterSubjectList.do",
					 data: {
					        row_NYEONDO: assessmentRegisterSubject.grid02.data.items[activeRow].nyeondo,
					        row_GWAJEONG_GB: assessmentRegisterSubject.grid02.data.items[activeRow].gwajeongGb,
					        row_CHASU: assessmentRegisterSubject.grid02.data.items[activeRow].chasu,
					        row_GWAMOK_CD: assessmentRegisterSubject.grid02.data.items[activeRow].gwamokCd,
					        row_JUNGDAE_CD: assessmentRegisterSubject.grid02.data.items[activeRow].jungdaeCd
					    },
					success : assessmentRegisterSubject.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		
		console.log(responseData, "중대 추가");
		var activeRow01 = assessmentRegisterSubject.grid02.activeRow;
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			assessmentRegisterSubject.selectList02(assessmentRegisterSubject.grid02.data.items[activeRow01]);
			assessmentRegisterSubject.selectList01(assessmentRegisterSubject.grid01.data.items[activeRow01]);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	
	//---------------------------------------------------
	// 리스트 전송
	//---------------------------------------------------
	
	sendList : function() {
		const selectedChasu = $('#assessmentRegisterSubject').find("#s_hunryeonChasu").val();

	    // ✅ 조회 안 한 상태에서 전송 시도하면 경고
	    if (assessmentRegisterSubject.lastSearchedChasu !== selectedChasu) {
	        warningModal.show("확인", "훈련차수를 선택한 후 조회 버튼을 눌러주세요.");
	        return;
	    }

	    
		if (assessmentRegisterSubject.grid01.data.items.length == 0) {
			warningModal.show("확인", "전송할 데이터가 없습니다.");
		} else if (assessmentRegisterSubject.grid01.activeRow === undefined || assessmentRegisterSubject.grid01.activeRow === null) {
			warningModal.show("확인", "전송할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			assessmentRegisterSubject.grid01.getEditController().commitCurrentEdit();
			
			
			var activeRow = assessmentRegisterSubject.grid01.activeRow;
			
			var selectedRow = assessmentRegisterSubject.grid01.data.items[activeRow];

			// ✅ 판정방법 유효성 검사 간소화
			if (!selectedRow.panjeongMethod || selectedRow.panjeongMethod.trim() === "") {
				warningModal.show("확인", "성적 판정방법을 선택하세요.");
				assessmentRegisterSubject.grid01.scrollRowIntoView(activeRow);
				assessmentRegisterSubject.grid01.setActiveCell(activeRow, 2);
				return;
			}
			
			if (!selectedRow.gijunBiyul || String(selectedRow.gijunBiyul).trim() === "") {
				warningModal.show("확인", "합격기준비율을 입력하세요.");
				assessmentRegisterSubject.grid01.scrollRowIntoView(activeRow);
				assessmentRegisterSubject.grid01.setActiveCell(activeRow, 3);  // 셀 포커싱
				return;
			}
			
			
			
			// ✅ 훈련명 유효성 검사 여기 추가!
			var chasuVal = $('#assessmentRegisterSubject').find("select[name=s_hunryeonChasu]").val();
			if (!chasuVal || chasuVal.trim() === "") {
				warningModal.show("확인", "훈련 차수를 입력하세요.");
				$("#warningModal").find(".confirm").off("click").on("click", function () {
					$('#assessmentRegisterSubject').find("select[name=s_hunryeonChasu]").focus();
				});
				return;
			}
			
			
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
					url : contextRoot + "/assessment/cadet/standard/sendRegisterSubjectList.do",
					 data: {
						    year: $('#assessmentRegisterSubject').find("#s_year").val(),
						    gwajeonggb: $('#assessmentRegisterSubject').find("#s_gwajeongGb").val(),
						    chasu: $('#assessmentRegisterSubject').find("#s_hunryeonChasu").val(),
						    s_psJungdae: $('#assessmentRegisterSubject').find("#s_psJungdae").val(),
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
		var activeRow01 = assessmentRegisterSubject.grid01.activeRow;
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			
	        
			// 저장 성공이므로 재조회
			assessmentRegisterSubject.selectList01(assessmentRegisterSubject.grid01.data.items[activeRow01]);
			assessmentRegisterSubject.selectList02(assessmentRegisterSubject.grid02.data.items[activeRow01]);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	

}
</script>
