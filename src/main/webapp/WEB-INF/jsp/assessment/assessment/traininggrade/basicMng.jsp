<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%-- 오늘날짜 yyyy-MM-dd --%>
<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<!-- 과정별 시간 편성 및 배점 복사 모달 -->
<!-- jsp:include page="./popup/copyCurriculumPopup.jsp" / -->

<div class="page-content" id="traininggradeBasicMng" style="padding: 10px 3px 3px 3px">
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
	<!-- 검색 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center">
<!-- 				<div class="col-sm-auto"> -->
<!-- 					<input type="text" class="form-control form-control-sm" placeholder="작성부서 입력" name="s_jakseongBuseoCd" id="s_jakseongBuseoCd" title="작성부서명 입력" /> -->
<!-- 				</div> -->
				<div class="col-sm-auto">
				
					<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm" name="s_year" id="s_year" title="연도 입력" />
					<input type="hidden" name="s_jucha" id="s_jucha"> 
				</div>
				<div class="col-sm-3">
					<select type="text" class="form-control form-control-sm" placeholder="과정구분" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분" ></select> 
				</div>
				<div class="col-sm-3">
					<select type="text" class="form-control form-control-sm" placeholder="훈련명" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명" ></select> 
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>									
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">과정 / 훈련일정별 주차관리</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnBatch01"><i class="bx bx-batch"></i>일괄생성</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			
			<div class="card mb-1">
			  <p>- [일괄생성]은 교육 훈련일정에 따라서 자동으로 주차를 생성합니다.</p>
			  <p>- 훈육차수 : 훈육평가 점수를 집계하는 기준입니다.</p>
			  <p>  (훈육차수별로 집계하여 환산점수를 계산합니다)</p>
			</div>	
			
			
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="traininggradeBasicMng-myContainer01">
					<div id="traininggradeBasicMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="traininggradeBasicMng-pagination01" class="tui-pagination"></div>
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
	traininggradeBasicMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// 검색조건 Select 설정
	//---------------------------------------------------
	traininggradeBasicMng.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	

	$('#traininggradeBasicMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#traininggradeBasicMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#traininggradeBasicMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#traininggradeBasicMng').find("#s_gwajeongGb").val()
		});
	});
	
	$('#traininggradeBasicMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#traininggradeBasicMng').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#traininggradeBasicMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#traininggradeBasicMng').find("#s_gwajeongGb").val()
			});
  		}
	}); 	

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	//---------------------------------------------------
	// 검색조건 select 설정
	//---------------------------------------------------
	// 업무구분
	//traininggradeBasicMng.setBoardGb_ass();
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	
	// 조회
	$("#traininggradeBasicMng").find("#btnSelect01").on("click", function() {
		traininggradeBasicMng.selectList01();
	});
	// 일괄생성
	$("#traininggradeBasicMng").find("#btnBatch01").on("click", function() {
		traininggradeBasicMng.btnBatch01();
	});
	// 엑셀
	$("#traininggradeBasicMng").find("#btnExcel01").on("click", function() {
		traininggradeBasicMng.excel01();
	});
	// 신규
	$("#traininggradeBasicMng").find("#btnAdd01").on("click", function() {
		traininggradeBasicMng.rowAdd01();
	});
	// 저장
	$("#traininggradeBasicMng").find("#btnSave01").on("click", function() {
		traininggradeBasicMng.dataSave01();
	});
	// 삭제
	$("#traininggradeBasicMng").find("#btnDelete01").on("click", function() {
		traininggradeBasicMng.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	// traininggradeBasicMng.selectList01();
	// traininggradeBasicMng.selectList02();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var traininggradeBasicMng = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	pagination01 : null,
	grid01 : null,
	dataView01 : null,
	data01 : {},
	columns01 : [],
	options01 : {
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 그리드 SelectBox 목록 저장할 변수
	gwajeongGb : null, 
	chasu : null,
	jucha : null,
	gwajeongGbList : [],
	hunryeonGwajeongList : [],
	hunryeonGbList : [],
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = traininggradeBasicMng.grid01.getHeader();
	    var headerColumnWidthDiff = traininggradeBasicMng.grid01.getHeaderColumnWidthDiff();
	    const columns = traininggradeBasicMng.grid01.getColumns();

		var preHeaderPanelElm = traininggradeBasicMng.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${traininggradeBasicMng.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#traininggradeBasicMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#traininggradeBasicMng").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ traininggradeBasicMng.grid01.getHeaderColumn(m.id).id).position().left};
		        	mergeStartInfo.push(info);
		        }
		        
		        if (m.headerColspan && (i == (columns.length-1) || m.columnGroup != columns[i+1].columnGroup)) {
		        	var mergeCol = headerElm.cloneNode(true);
		        	mergeCol.id = m.id + "_colspan";
		        	mergeCol.classList.remove("slick-group-header-span");
		        	mergeCol.style.position = "absolute";
		        	mergeCol.style.backgroundColor = "var(--alpine-header-bg-color,#f8f8f8)";
		        	mergeCol.style.left = mergeStartInfo.pop().left + "px";
		        	header.appendChild(mergeCol);
		        }
		        
		        if (m.headerColspan) {
		        	// 헤더 Merge 대상 컬럼인 경우  height, top 조정
		        	$("#"+ traininggradeBasicMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ traininggradeBasicMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		traininggradeBasicMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (traininggradeBasicMng.dataView01) traininggradeBasicMng.dataView01.destroy();
		if (traininggradeBasicMng.grid01) traininggradeBasicMng.grid01.destroy();

		traininggradeBasicMng.columns01 = [
		  	{id: "no"				,name: "No."		,field: "no"			,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "jucha"			,name: "주차"			,field: "jucha"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "startDt"			,name: "시작일자"		,field: "startDt"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "endDt"			,name: "종료일자"		,field: "endDt"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},		  	
		  	{id: "jipgyeChasu"		,name: "훈육차수"		,field: "jipgyeChasu"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "bigo"				,name: "비고"			,field: "bigo"			,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "chasu"			,name: ""			,field: "chasu"			,minWidth: 0	,hidden: true	,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		];

		// instantiate SlickGrid and SlickDataView
		traininggradeBasicMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		traininggradeBasicMng.grid01 = new Slick.Grid("#traininggradeBasicMng-myGrid01", traininggradeBasicMng.dataView01, traininggradeBasicMng.columns01, traininggradeBasicMng.options01);
		
//		traininggradeBasicMng.gwajeongGb = traininggradeBasicMng.dataView01.items[0].gwajeongGb;
		
//		console.log(traininggradeBasicMng.dataView01);
		
		traininggradeBasicMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		traininggradeBasicMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#traininggradeBasicMng-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 90,  // defaults to 20
	        minHeight: 180,     // defaults to 180
	        minWidth: 300,      // defaults to 300

	        // you can also add some max values (none by default)
	        // maxHeight: 1000
	        // maxWidth: 2000
	    }
	    // the 2nd argument is an object and is optional
	    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
	    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
	    // { height: 300 }
	  	);
		traininggradeBasicMng.grid01.registerPlugin(traininggradeBasicMng.resizer01);
	  	
	  	// 페이징 처리
	    traininggradeBasicMng.pagination01 = new tui.Pagination('#traininggradeBasicMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    traininggradeBasicMng.dataView01.setPagingOptions({ pageSize: 20 });
	    traininggradeBasicMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			traininggradeBasicMng.grid01.getEditController().commitCurrentEdit();
			traininggradeBasicMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#traininggradeBasicMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (traininggradeBasicMng.createHeaderRow01) traininggradeBasicMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		traininggradeBasicMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			traininggradeBasicMng.grid01.updateRowCount();
			traininggradeBasicMng.grid01.render();
			
			// 총 건수 표시
			$('#traininggradeBasicMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			traininggradeBasicMng.pagination01.reset(args.itemCount);
		});
		
		traininggradeBasicMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			traininggradeBasicMng.grid01.invalidateRows(args.rows);
			traininggradeBasicMng.grid01.render();
		});
		
		traininggradeBasicMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    traininggradeBasicMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			traininggradeBasicMng.pagination01.movePageTo(1);
		});

		traininggradeBasicMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = traininggradeBasicMng.pagination01.getCurrentPage();
			var activeRow = traininggradeBasicMng.grid01.activeRow + (traininggradeBasicMng.pagination01._options.itemsPerPage * (traininggradeBasicMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") traininggradeBasicMng.dataView01.items[activeRow].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		traininggradeBasicMng.grid01.onRendered.subscribe(function (e, args) {
			traininggradeBasicMng.createHeaderRow01();
		});

		// KeyDown 이벤트 처리
		traininggradeBasicMng.grid01.onKeyDown.subscribe(function (e, args) {
			if (e.keyCode == 13) {
				// 변경사항 반영
				traininggradeBasicMng.grid01.getEditController().commitCurrentEdit();
				var item = traininggradeBasicMng.dataView01.getItem(args.row);
				
				// 과목 검색 실행
				if (args.cell == 5) traininggradeBasicMng.searchSubject01(item);
			}
		});
		
		// 클릭 이벤트 처리
		traininggradeBasicMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			traininggradeBasicMng.grid01.getEditController().commitCurrentEdit();

			var item = traininggradeBasicMng.dataView01.getItem(args.row);
	    	    	
			// 신규(C) 아니면 return
			if (item.stat != "C") return;

			// 과목검색 버튼
	    	if (args.cell == 6) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		traininggradeBasicMng.searchSubject01(item, "all");
			  	}
	    	}
		});

		// 신규(C) 아닌 경우 수정불가 컬럼 처리
		traininggradeBasicMng.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = traininggradeBasicMng.dataView01.getItem(args.row);
    	
	    	if (item.stat != "C") {
	    		if (args.column.field == "gwajeongGb") return false;		// 과정구분
	    		if (args.column.field == "gwamokCd") return false;			// 과목코드
	    		if (args.column.field == "btnSearchGwamok") return false;	// 과목찾기버튼
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {

		traininggradeBasicMng.nyeondo 		= $("#traininggradeBasicMng").find("#s_year").val();
		traininggradeBasicMng.gwajeongGb 	= $("#traininggradeBasicMng").find("#s_gwajeongGb").val();
		traininggradeBasicMng.chasu 		= $("#traininggradeBasicMng").find("#s_hunryeonChasu").val();
		traininggradeBasicMng.jucha 		= $("#traininggradeBasicMng").find("#s_jucha").val();
		
		var ajaxOption = {
			url : contextRoot + "/assessment/assessment/traininggrade/selectBasicMngList.do",
			data : {
				s_year: $("#traininggradeBasicMng").find("#s_year").val(),
				s_gwajeongGb: $("#traininggradeBasicMng").find("#s_gwajeongGb").val(),
				s_chasu		: $("#traininggradeBasicMng").find("#s_hunryeonChasu").val(),
			},
			success : traininggradeBasicMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		traininggradeBasicMng.initGrid01();
		
		traininggradeBasicMng.data01 = resultList;
		
		console.log("select data -- ", resultList);
		
		// stat, id, No. 설정
		for (var i = 0; i < traininggradeBasicMng.data01.length; i++){
			traininggradeBasicMng.data01[i].stat 		= "R";
			traininggradeBasicMng.data01[i].id 			= "id_" + i;
			traininggradeBasicMng.data01[i].no 			= i + 1;
			traininggradeBasicMng.data01[i].sort 		= (traininggradeBasicMng.data01[i].sort) ? traininggradeBasicMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			traininggradeBasicMng.data01[i].btnSearchGwamok= "검색";		// 버튼의 텍스트로 사용할 문구 설정
			traininggradeBasicMng.gwajeongGb = traininggradeBasicMng.data01[i].gwajeongGb;
			traininggradeBasicMng.jucha = traininggradeBasicMng.data01[i].jucha;
//			console.log("log 0100101010 ");
//			console.log(traininggradeBasicMng.data01[i]);
			$("#traininggradeBasicMng").find("#s_jucha").val(traininggradeBasicMng.data01[i].jucha);

		}
		traininggradeBasicMng.dataView01.beginUpdate();
		traininggradeBasicMng.dataView01.setItems(traininggradeBasicMng.data01);
		traininggradeBasicMng.dataView01.endUpdate();
		
		traininggradeBasicMng.grid01.setFocus();
		traininggradeBasicMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		var v_today = new Date();
		traininggradeBasicMng.grid01.getEditController().commitCurrentEdit();

		var item = {
			stat			: "C",
			id				: "id_" + (new Date()).getTime(),
			sayongYn		: "Y",
			gwajeongGb		: traininggradeBasicMng.gwajeongGb,
			chasu			: traininggradeBasicMng.chasu,
			nyeondo			: v_today.getFullYear(),
		};
		traininggradeBasicMng.dataView01.beginUpdate();
		traininggradeBasicMng.dataView01.addItem(item);
		traininggradeBasicMng.dataView01.endUpdate();
		
		traininggradeBasicMng.grid01.setFocus();
		traininggradeBasicMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		traininggradeBasicMng.pagination01.reset(traininggradeBasicMng.dataView01.items.length);
		traininggradeBasicMng.dataView01.setPagingOptions({ pageNum: traininggradeBasicMng.pagination01._getLastPage() - 1 });
		traininggradeBasicMng.pagination01.movePageTo(traininggradeBasicMng.pagination01._getLastPage());
		traininggradeBasicMng.grid01.scrollRowIntoView((traininggradeBasicMng.dataView01.items.length - (traininggradeBasicMng.pagination01._options.itemsPerPage * (traininggradeBasicMng.pagination01._getLastPage() - 1))) - 1);
		traininggradeBasicMng.grid01.setActiveCell((traininggradeBasicMng.dataView01.items.length - (traininggradeBasicMng.pagination01._options.itemsPerPage * (traininggradeBasicMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (traininggradeBasicMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (traininggradeBasicMng.grid01.activeRow === undefined || traininggradeBasicMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			traininggradeBasicMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = traininggradeBasicMng.pagination01.getCurrentPage();
			var activeRow = traininggradeBasicMng.grid01.activeRow + (traininggradeBasicMng.pagination01._options.itemsPerPage * (traininggradeBasicMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (traininggradeBasicMng.grid01.data.items[activeRow].stat == "C") {
				traininggradeBasicMng.dataView01.deleteItem(traininggradeBasicMng.grid01.data.items[activeRow].id);
				traininggradeBasicMng.grid01.invalidate();
				traininggradeBasicMng.pagination01.reset(traininggradeBasicMng.grid01.data.items.length);
				traininggradeBasicMng.pagination01.movePageTo(activePage);
				return;
			}
			
			console.log("0000000111 activeRow : " + activeRow);
			console.log(traininggradeBasicMng.grid01.data.items[activeRow]);
			
			confirmModal.show("삭제확인", "[" + traininggradeBasicMng.grid01.data.items[activeRow].jucha + "주차]를 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/assessment/assessment/traininggrade/deleteBasicMng.do",
					data : traininggradeBasicMng.grid01.data.items[activeRow],
					success : traininggradeBasicMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			traininggradeBasicMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		traininggradeBasicMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!traininggradeBasicMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/traininggrade/saveBasicMng.do",
				data : {"dataList": JSON.stringify(data)},
				success : traininggradeBasicMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			traininggradeBasicMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = traininggradeBasicMng.grid01.data.items;
		
		//console.log("items ----0-0-0-0 111 ");
		//console.log(items);
		
		for (var i = 0; i < items.length; i++) {
			traininggradeBasicMng.grid01.scrollRowIntoView((items.length - (traininggradeBasicMng.pagination01._options.itemsPerPage * (traininggradeBasicMng.pagination01._getLastPage() - 1))) - 1);
			traininggradeBasicMng.grid01.setActiveCell((traininggradeBasicMng.dataView01.items.length - (traininggradeBasicMng.pagination01._options.itemsPerPage * (traininggradeBasicMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / traininggradeBasicMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % traininggradeBasicMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				traininggradeBasicMng.pagination01.movePageTo(activePage);

				
				// 과정구분
				if (items[i].gwajeongGb == null || items[i].gwajeongGb == 0) {
					warningModal.show("확인", "훈련명을 선택 하십시오.");
					traininggradeBasicMng.grid01.scrollRowIntoView(activeRow);
					traininggradeBasicMng.grid01.setActiveCell(activeRow, 1);
					return false;
				}
				// 주차
				if (items[i].jucha == null || items[i].jucha == 0) {
					warningModal.show("확인", "주차를 입력 하십시오.");
					traininggradeBasicMng.grid01.scrollRowIntoView(activeRow);
					traininggradeBasicMng.grid01.setActiveCell(activeRow, 2);
					return false;
				}
				// 시작일자
				if (items[i].startDt == null || items[i].startDt === "") {
					warningModal.show("확인", "시작일자를 입력 하십시오.");
					traininggradeBasicMng.grid01.scrollRowIntoView(activeRow);
					traininggradeBasicMng.grid01.setActiveCell(activeRow, 3);
					return false;
				}
				// 종료일자
				if (items[i].endDt == null || items[i].endDt === "") {
					warningModal.show("확인", "종료일자를 입력 하십시오.");
					traininggradeBasicMng.grid01.scrollRowIntoView(activeRow);
					traininggradeBasicMng.grid01.setActiveCell(activeRow, 4);
					return false;
				}
				// 훈육차수
				if (items[i].jipgyeChasu == null || items[i].jipgyeChasu === "") {
					warningModal.show("확인", "훈육차수를 입력 하십시오.");
					traininggradeBasicMng.grid01.scrollRowIntoView(activeRow);
					traininggradeBasicMng.grid01.setActiveCell(activeRow, 5);
					return false;
				}
				// 차수
				if (items[i].chasu == null || items[i].chasu == 0) {
					warningModal.show("확인", "차수를 입력 하십시오.");
					traininggradeBasicMng.grid01.scrollRowIntoView(activeRow);
					return false;
				}				
				
				// 입력한 과목코드가 리스트에 존재하는지 확인
				var count = items.reduce((acc, curr) => {
					if (curr["gwajeongGb"] == items[i].gwajeongGb && curr["chasu"] == items[i].chasu &&
						curr["jipgyeChasu"] == items[i].jipgyeChasu && curr["startDt"] == items[i].startDt &&
						curr["endDt"] == items[i].endDt) {
						return (acc + 1);
					}
					return acc;
				}, 0);
				if (count > 1) {
					warningModal.show("확인", "이미 입력된 교육과목입니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						traininggradeBasicMng.grid01.scrollRowIntoView(i);
						traininggradeBasicMng.grid01.setActiveCell(i, 5);
					});
					return false;
				}
				console.log("items ----0-0-0-0 ");
				console.log(items[i]);
				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크 ( 배치 )
	//---------------------------------------------------
	checkValid02 : function(data) {
		var items = traininggradeBasicMng.grid01.data.items;
		
		for (var i = 0; i < items.length; i++) {
			traininggradeBasicMng.grid01.scrollRowIntoView((items.length - (traininggradeBasicMng.pagination01._options.itemsPerPage * (traininggradeBasicMng.pagination01._getLastPage() - 1))) - 1);
			traininggradeBasicMng.grid01.setActiveCell((traininggradeBasicMng.dataView01.items.length - (traininggradeBasicMng.pagination01._options.itemsPerPage * (traininggradeBasicMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / traininggradeBasicMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % traininggradeBasicMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				traininggradeBasicMng.pagination01.movePageTo(activePage);

				
				// 과정구분
				if (items[i].gwajeongGb == null || items[i].gwajeongGb == 0) {
					warningModal.show("확인", "훈련명을 선택 하십시오.");
					traininggradeBasicMng.grid01.scrollRowIntoView(activeRow);
					traininggradeBasicMng.grid01.setActiveCell(activeRow, 1);
					return false;
				}
				console.log("items ----0-0-0-0 11");
				console.log(items[i]);
				data.push(items[i]);
			}
		}
		
		return true;
	},
	

	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (traininggradeBasicMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("과정별교육과목및배점리스트", traininggradeBasicMng.grid01.getColumns(), traininggradeBasicMng.dataView01.getItems(), traininggradeBasicMng.menuInfo);
		}
	},
	
	//---------------------------------------------------
	// 배치작업
	//---------------------------------------------------
	saveCallback05 : function() {
		warningModal.show("확인", " saveCallback05.");
		console.log("saveCallback05");
	},
	
	commonFetch : async function(url, data, contextRoot = '', options = {}) {
		
	    const defaultOptions = {
	        method: 'POST',
	        headers: {
	            'Content-Type': 'application/json',
	        },
	        body: data
	    };

	    try {
	        const response = await fetch(contextRoot + url, {
	            ...defaultOptions,
	            ...options
	        });

	        if (!response.ok) {
	            throw new Error(`HTTP error! status: ${response.status}`);
	        }

	        return await response.json();

	    } catch (error) {
	        console.error('commonFetch error:', error);
	        throw error;
	    }
	},
	
	btnBatch01 : function() {
		
		var returnResult = 0;
		traininggradeBasicMng.grid01.getEditController().commitCurrentEdit();
		var item = { ...traininggradeBasicMng.grid01.data.items[0] };
	
		traininggradeBasicMng.nyeondo 		= $("#traininggradeBasicMng").find("#s_year").val();
		traininggradeBasicMng.gwajeongGb 	= $("#traininggradeBasicMng").find("#s_gwajeongGb").val();
		traininggradeBasicMng.chasu 		= $("#traininggradeBasicMng").find("#s_hunryeonChasu").val();
		traininggradeBasicMng.jucha 		= $("#traininggradeBasicMng").find("#s_jucha").val();
		
		setTimeout(function() {
			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/traininggrade/haveJucha.do",
				data : {
					nyeondo		: $("#traininggradeBasicMng").find("#s_year").val(),
					gwajeongGb	: $("#traininggradeBasicMng").find("#s_gwajeongGb").val(),
					chasu		: $("#traininggradeBasicMng").find("#s_hunryeonChasu").val(),
				},
				success : traininggradeBasicMng.btnBatchCallback10
			};
			ajaxRequest(ajaxOption);
		}, 1);
	},
	dWrap : function (callback, ms = 1) {
	    setTimeout(callback, ms);
	},
	btnBatchCallback10 : function(responseData, resultList) {
		console.log("responseData : ", responseData);
		var cnt = responseData.resultCode;
		
		console.log("gogogo choice comform  : " + cnt)
 		if( cnt > 0 ) { //있는 경우 - 진행할지 여부 확인  - 진행으로 결정한 경우
 			confirmModal.show("삭제확인", "이미 생성된 주차가 있습니다.\n삭제 후 재생성하시겠습니까?");
 		
 			$("#confirmModal").find(".confirm").off("click").on("click", function() {
 				setTimeout(function() { 				
	 				var ajaxOption = {
						url : contextRoot + "/assessment/assessment/traininggrade/deleteInsertBatchMng.do",
						data : {
							nyeondo		: $("#traininggradeBasicMng").find("#s_year").val(),
							gwajeongGb	: $("#traininggradeBasicMng").find("#s_gwajeongGb").val(),
							chasu		: $("#traininggradeBasicMng").find("#s_hunryeonChasu").val(),
							jucha		: $("#traininggradeBasicMng").find("#s_jucha").val(),
						},
						success : traininggradeBasicMng.btnBatchCallback11
					};
					ajaxRequest(ajaxOption);
 				}, 1);
 				
 				console.log("insertBatchMng.do out");
 			});	 			
 		} else { //없는 경우 진행
 			confirmModal.show("생성확인", "주차를 생성하시겠습니까?");
 			$("#confirmModal").find(".confirm").off("click").on("click", function() {
 				traininggradeBasicMng.dWrap( function() {
	 				var ajaxOption = {
						url : contextRoot + "/assessment/assessment/traininggrade/insertBatchMng.do",
						data : {
							nyeondo		: $("#traininggradeBasicMng").find("#s_year").val(),
							gwajeongGb	: $("#traininggradeBasicMng").find("#s_gwajeongGb").val(),
							chasu		: $("#traininggradeBasicMng").find("#s_hunryeonChasu").val(),
							jucha		: $("#traininggradeBasicMng").find("#s_jucha").val(),							
						},
						success : traininggradeBasicMng.btnBatchCallback12
					};
					ajaxRequest(ajaxOption); 
				});
 				console.log("deleteInsertBatchMng.do out");
 			});	 			
 		}		
		
	},
	btnBatchCallback11 : function(responseData, resultList) {
		console.log("insertBatchMng choice 11 ");
	},
	btnBatchCallback12 : function(responseData, resultList) {
		console.log("deleteInsertBatchMng choice 12 ");
	},	
	

	
	
	saveCallback05 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			traininggradeBasicMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},	
	
	
	//---------------------------------------------------
	// 그리드01 : 과목 검색
	//---------------------------------------------------
	searchSubject01 : function(item, all) {
		// 과목 입력값 있으면 과목검색창 조회조건 설정
		if (item.gwamokCd && all != "all") {
			$("#searchSubjectModal").find("#s_name").val(item.gwamokCd);
		}

		// 과목검색 모달 열기
		openModalPopup("searchSubjectModal");
		
		$("#searchSubjectModal").find(".confirm").off("click").on("click", function() {
			if (!searchSubjectModal.setReturnItem()) return;
			
			// 현재 페이지 변수
			var activePage = traininggradeBasicMng.pagination01._currentPage;
			
			item.gwamokCd = searchSubjectModal.returnItem.gwamokCd;
			item.gwamokNm = searchSubjectModal.returnItem.gwamokNm;
			if (item.stat == "R") item.stat = "U";
			traininggradeBasicMng.dataView01.updateItem(item.id, item);
			
			// 현재 페이지로 이동
			traininggradeBasicMng.pagination01.movePageTo(activePage);
			
			closeModalPopup("searchSubjectModal");
		});
	},
	
};
</script>
