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

<div class="page-content" id="educationFemaleCadetOfficer" style="padding: 0.25rem 3px 3px 3px">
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
		<form name="searchForm" id="searchForm">
			<input type="hidden" name="s_hakbeon" id="s_hakbeon" />
			<div class="row align-items-center">
				<div class="col-sm-1">
					<input type="number" size="4" maxlength="4" value="${TrainingSchedule.curYear}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_chasu" id="s_chasu" title="훈련명 선택"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
				</div>
			</div>
		</form>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2">
				<div class="col-sm-6 justify-content-between d-flex">
					<div class="align-items-center d-flex">
						<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
						<div class="ms-1">여후보생대대 훈육관 관리</div>
					</div>
				</div>
				<div class="col-sm text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>
					<span class="ms-3" id="rowCnt01">총 0 건</span>
				</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="educationFemaleCadetOfficer-myContainer01">
					<div id="educationFemaleCadetOfficer-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="educationFemaleCadetOfficer-pagination01" class="tui-pagination"></div>
			</div>
		</div>
	</div>	
	
	<!-- 양식다운로드용 그리드 -->
	<div id="educationFemaleCadetOfficer-downloadFormGrid" class="d-none"></div>
	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".xls,.xlsx," onchange="educationFemaleCadetOfficer.uploadExcel();" />		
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
	educationFemaleCadetOfficer.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#educationFemaleCadetOfficer').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#educationFemaleCadetOfficer').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,callbackFunc : function() {
	    	// 훈련기간인 경우
	    	if ("${trainingSchedule.curYn}" == "Y") $('#educationFemaleCadetOfficer').find('#s_gwajeongGb').val("${trainingSchedule.curGwajeong}");
	    	
	    	// 훈련명 설정
	        $('#educationFemaleCadetOfficer').find('#s_chasu').setCommonCodeList({
	            url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	            ,valueField  : 'chasu'
	            ,labelField  : 'hunryeonNm'
	            ,s_year		 : $('#educationFemaleCadetOfficer').find("#s_year").val()
	            ,s_gwajeongGb: $('#educationFemaleCadetOfficer').find("#s_gwajeongGb").val()
	    	    ,optionLabel : "훈련명 선택"
	    	    ,callbackFunc : function() {
	    	    	// 훈련기간인 경우
	    	    	if ("${trainingSchedule.curYn}" == "Y") $('#educationFemaleCadetOfficer').find('#s_chasu').val("${trainingSchedule.curChasu}");
	    	    }
	    	});
	    }
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	educationFemaleCadetOfficer.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#educationFemaleCadetOfficer').find('#s_year').on("change", function(e) {
    	// 훈련명 설정
        $('#educationFemaleCadetOfficer').find('#s_chasu').setCommonCodeList({
            url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
            ,valueField  : 'chasu'
            ,labelField  : 'hunryeonNm'
            ,s_year		 : $('#educationFemaleCadetOfficer').find("#s_year").val()
            ,s_gwajeongGb: $('#educationFemaleCadetOfficer').find("#s_gwajeongGb").val()
    	    ,callbackFunc : function() {
    	    	// 훈련기간인 경우
    	    	//if ("${trainingSchedule.curYn}" == "Y") $('#educationFemaleCadetOfficer').find('#s_chasu').val("${trainingSchedule.curChasu}");
    	    }
    	});
	});
	// 검색조건: 과정구분 변경
	$('#educationFemaleCadetOfficer').find('#s_gwajeongGb').on("change", function(e) {
    	// 훈련명 설정
        $('#educationFemaleCadetOfficer').find('#s_chasu').setCommonCodeList({
            url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
            ,valueField  : 'chasu'
            ,labelField  : 'hunryeonNm'
            ,s_year		 : $('#educationFemaleCadetOfficer').find("#s_year").val()
            ,s_gwajeongGb: $('#educationFemaleCadetOfficer').find("#s_gwajeongGb").val()
    	    ,callbackFunc : function() {
    	    	// 훈련기간인 경우
    	    	//if ("${trainingSchedule.curYn}" == "Y") $('#educationFemaleCadetOfficer').find('#s_chasu').val("${trainingSchedule.curChasu}");
    	    }
    	});
	});

	// 조회
	$('#educationFemaleCadetOfficer').find("#btnSelect01").on("click", function() {
		educationFemaleCadetOfficer.selectList01();
	});
	// 신규
	$('#educationFemaleCadetOfficer').find("#btnAdd01").on("click", function() {
		educationFemaleCadetOfficer.rowAdd01();
	});
	// 저장
	$('#educationFemaleCadetOfficer').find("#btnSave01").on("click", function() {
		educationFemaleCadetOfficer.dataSave01();
	});
	// 삭제
	$('#educationFemaleCadetOfficer').find("#btnDelete01").on("click", function() {
		educationFemaleCadetOfficer.rowDelete01();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//educationFemaleCadetOfficer.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var educationFemaleCadetOfficer = {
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

	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = educationFemaleCadetOfficer.grid01.getHeader();
	    var headerColumnWidthDiff = educationFemaleCadetOfficer.grid01.getHeaderColumnWidthDiff();
	    const columns = educationFemaleCadetOfficer.grid01.getColumns();

		var preHeaderPanelElm = educationFemaleCadetOfficer.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${educationFemaleCadetOfficer.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#educationFemaleCadetOfficer").find("#educationFemaleCadetOfficer-myGrid01").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#educationFemaleCadetOfficer").find("#educationFemaleCadetOfficer-myGrid01").find("#" + m.id + "_colspan")[0]);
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
		        if ( (i==0 && m.headerColspan) || (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup)) {
		        	// 병합 대상 첫번째 컬럼 정보
		        	var info = {"id": m.id, "left": $("#"+ educationFemaleCadetOfficer.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ educationFemaleCadetOfficer.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ educationFemaleCadetOfficer.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		educationFemaleCadetOfficer.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (educationFemaleCadetOfficer.dataView01) educationFemaleCadetOfficer.dataView01.destroy();
		if (educationFemaleCadetOfficer.grid01) educationFemaleCadetOfficer.grid01.destroy();

		educationFemaleCadetOfficer.columns01 = [
		  	{id: "no"		,name: "No."	,field: "no"		,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "userGbNm"	,name: "*구분"	,field: "userGbNm"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "userId"	,name: "사용자ID"	,field: "userId"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text						,columnGroup: "*사용자ID"	,columnGroupText: "*사용자ID"	,headerColspan: true	},
		  	{id: "btnSearch",name: "검색"		,field: "btnSearch"	,maxWidth: 	45	,cssClass: "text-center",resizable: false	,sortable: false	,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "*사용자ID"	,columnGroupText: "*사용자ID"	,headerColspan: true	},
		  	{id: "userNm"	,name: "성명"		,field: "userNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "buseoNm"	,name: "소속"		,field: "buseoNm"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gyegeupNm",name: "계급"		,field: "gyegeupNm"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "bigo"		,name: "비고"		,field: "bigo"		,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		educationFemaleCadetOfficer.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		educationFemaleCadetOfficer.grid01 = new Slick.Grid("#educationFemaleCadetOfficer-myGrid01", educationFemaleCadetOfficer.dataView01, educationFemaleCadetOfficer.columns01, educationFemaleCadetOfficer.options01);
		educationFemaleCadetOfficer.grid01.setSelectionModel(new Slick.RowSelectionModel());

		educationFemaleCadetOfficer.resizer01 = new Slick.Plugins.Resizer({
		 	container: '#educationFemaleCadetOfficer-myContainer01', // DOM element selector, can be an ID or a class name
		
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
		educationFemaleCadetOfficer.grid01.registerPlugin(educationFemaleCadetOfficer.resizer01);
		
	  	// 페이징 처리
	    educationFemaleCadetOfficer.pagination01 = new tui.Pagination('#educationFemaleCadetOfficer-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10,
	    });
	    educationFemaleCadetOfficer.dataView01.setPagingOptions({ pageSize: 20 });
	    educationFemaleCadetOfficer.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			educationFemaleCadetOfficer.grid01.getEditController().commitCurrentEdit();
			educationFemaleCadetOfficer.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

			// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
			educationFemaleCadetOfficer.grid01.setSelectedRows([]);
	    });
		
		// 총 건수 초기화
	    $('#educationFemaleCadetOfficer').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationFemaleCadetOfficer.createHeaderRow01) educationFemaleCadetOfficer.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationFemaleCadetOfficer.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			educationFemaleCadetOfficer.grid01.updateRowCount();
			educationFemaleCadetOfficer.grid01.render();
			
			// 총 건수 표시
			$('#educationFemaleCadetOfficer').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			educationFemaleCadetOfficer.pagination01.reset(args.itemCount);
		});
		
		educationFemaleCadetOfficer.dataView01.onRowsChanged.subscribe(function (e, args) {
			educationFemaleCadetOfficer.grid01.invalidateRows(args.rows);
			educationFemaleCadetOfficer.grid01.render();
		});
		
		educationFemaleCadetOfficer.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationFemaleCadetOfficer.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			educationFemaleCadetOfficer.pagination01.movePageTo(1);
		});

		educationFemaleCadetOfficer.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = educationFemaleCadetOfficer.pagination01.getCurrentPage();
			var activeRow = educationFemaleCadetOfficer.grid01.activeRow + (educationFemaleCadetOfficer.pagination01._options.itemsPerPage * (educationFemaleCadetOfficer.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") educationFemaleCadetOfficer.dataView01.items[activeRow].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		educationFemaleCadetOfficer.grid01.onRendered.subscribe(function (e, args) {
			educationFemaleCadetOfficer.createHeaderRow01();
		});

		// KeyDown 이벤트 처리
		educationFemaleCadetOfficer.grid01.onKeyDown.subscribe(function (e, args) {
			if (e.keyCode == 13) {
				// 변경사항 반영
				educationFemaleCadetOfficer.grid01.getEditController().commitCurrentEdit();
				var item = educationFemaleCadetOfficer.dataView01.getItem(args.row);
				
				// 사용자 검색 실행
				if (args.cell == 2) educationFemaleCadetOfficer.searchUser01(item);
			}
		});
		
		// 클릭 이벤트 처리
		educationFemaleCadetOfficer.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			educationFemaleCadetOfficer.grid01.getEditController().commitCurrentEdit();			
			var item = educationFemaleCadetOfficer.dataView01.getItem(args.row);

			// 사용자 검색 버튼
			if (args.cell == 3) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		educationFemaleCadetOfficer.searchUser01(item, "all");
			  	}
			}
			
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var item = $('#educationFemaleCadetOfficer').find('#searchForm').serializeFormData()

		// 검색조건: 훈련명
		if (item.s_chasu == null || item.s_chasu == "") {
			warningModal.show("확인", "훈련명을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("#educationFemaleCadetOfficer").find("#s_chasu").focus();
			});
			return;
		}

		var ajaxOption = {
			url : contextRoot + "/education/education/training/femaleCadetOfficer/selectFemaleList.do",
			data : item,
			success : educationFemaleCadetOfficer.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		educationFemaleCadetOfficer.initGrid01();
		
		educationFemaleCadetOfficer.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationFemaleCadetOfficer.data01.length; i++){
			educationFemaleCadetOfficer.data01[i].stat = "R";
			educationFemaleCadetOfficer.data01[i].id = "id_" + i;
			educationFemaleCadetOfficer.data01[i].no = i + 1;
			educationFemaleCadetOfficer.data01[i].sort = (educationFemaleCadetOfficer.data01[i].sort) ? educationFemaleCadetOfficer.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			educationFemaleCadetOfficer.data01[i].btnSearch= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		educationFemaleCadetOfficer.dataView01.beginUpdate();
		educationFemaleCadetOfficer.dataView01.setItems(educationFemaleCadetOfficer.data01);
		educationFemaleCadetOfficer.dataView01.endUpdate();
		
		educationFemaleCadetOfficer.grid01.setFocus();
		educationFemaleCadetOfficer.grid01.invalidate();
	},

	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		educationFemaleCadetOfficer.grid01.getEditController().commitCurrentEdit();

		var item = $('#educationFemaleCadetOfficer').find('#searchForm').serializeFormData()

		// 검색조건: 훈련명
		if (item.s_chasu == null || item.s_chasu == "") {
			warningModal.show("확인", "훈련명을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("#educationFemaleCadetOfficer").find("#s_chasu").focus();
			});
			return;
		}

		var item = {
				stat		: "C",
				id			: "id_" + (new Date()).getTime(),
				nyeondo		: item.s_year,
				gwajeongGb	: item.s_gwajeongGb,
				chasu		: item.s_chasu,
				btnSearch	: "검색",		// 버튼의 텍스트로 사용할 문구 설정
				};
		educationFemaleCadetOfficer.dataView01.beginUpdate();
		educationFemaleCadetOfficer.dataView01.addItem(item);
		educationFemaleCadetOfficer.dataView01.endUpdate();

		educationFemaleCadetOfficer.grid01.setFocus();
		educationFemaleCadetOfficer.grid01.invalidate();
		
		// 마지막 페이지로 이동
		educationFemaleCadetOfficer.pagination01.reset(educationFemaleCadetOfficer.dataView01.items.length);
		educationFemaleCadetOfficer.dataView01.setPagingOptions({ pageNum: educationFemaleCadetOfficer.pagination01._getLastPage() - 1 });
		educationFemaleCadetOfficer.pagination01.movePageTo(educationFemaleCadetOfficer.pagination01._getLastPage());
		educationFemaleCadetOfficer.grid01.scrollRowIntoView((educationFemaleCadetOfficer.dataView01.items.length - (educationFemaleCadetOfficer.pagination01._options.itemsPerPage * (educationFemaleCadetOfficer.pagination01._getLastPage() - 1))) - 1);
		educationFemaleCadetOfficer.grid01.setActiveCell((educationFemaleCadetOfficer.dataView01.items.length - (educationFemaleCadetOfficer.pagination01._options.itemsPerPage * (educationFemaleCadetOfficer.pagination01._getLastPage() - 1))) - 1, 2);
	},

	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (educationFemaleCadetOfficer.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (educationFemaleCadetOfficer.grid01.activeRow === undefined || educationFemaleCadetOfficer.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			educationFemaleCadetOfficer.grid01.getEditController().commitCurrentEdit();
			
			var activePage = educationFemaleCadetOfficer.pagination01.getCurrentPage();
			var activeRow = educationFemaleCadetOfficer.grid01.activeRow + (educationFemaleCadetOfficer.pagination01._options.itemsPerPage * (educationFemaleCadetOfficer.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (educationFemaleCadetOfficer.grid01.data.items[activeRow].stat == "C") {
				educationFemaleCadetOfficer.dataView01.deleteItem(educationFemaleCadetOfficer.grid01.data.items[activeRow].id);
				educationFemaleCadetOfficer.grid01.invalidate();
				educationFemaleCadetOfficer.pagination01.reset(educationFemaleCadetOfficer.grid01.data.items.length);
				educationFemaleCadetOfficer.pagination01.movePageTo(activePage);
				return;
			}
			
			confirmModal.show("삭제확인", "[" + educationFemaleCadetOfficer.grid01.data.items[activeRow].userNm + "]님을 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/education/education/training/femaleCadetOfficer/deletePerson.do",
					data : educationFemaleCadetOfficer.grid01.data.items[activeRow],
					success : educationFemaleCadetOfficer.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);

			// 삭제 성공이므로 재조회
			educationFemaleCadetOfficer.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
		
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		educationFemaleCadetOfficer.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!educationFemaleCadetOfficer.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "여후보생대대 훈육관을 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/training/femaleCadetOfficer/savePerson.do",
				data : {"dataList": JSON.stringify(data)},
				success : educationFemaleCadetOfficer.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			
			// 저장 성공이므로 재조회
			educationFemaleCadetOfficer.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = educationFemaleCadetOfficer.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			educationFemaleCadetOfficer.grid01.scrollRowIntoView((items.length - (educationFemaleCadetOfficer.pagination01._options.itemsPerPage * (educationFemaleCadetOfficer.pagination01._getLastPage() - 1))) - 1);
			educationFemaleCadetOfficer.grid01.setActiveCell((educationFemaleCadetOfficer.dataView01.items.length - (educationFemaleCadetOfficer.pagination01._options.itemsPerPage * (educationFemaleCadetOfficer.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / educationFemaleCadetOfficer.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % educationFemaleCadetOfficer.pagination01._options.itemsPerPage;

			if (items[i].stat == "C" || items[i].stat == "U") {
				educationFemaleCadetOfficer.pagination01.movePageTo(activePage);

				// 성명
				if (items[i].userNm == null || items[i].userNm.trim() === "") {
					warningModal.show("확인", "사용자를 검색해 주십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationFemaleCadetOfficer.grid01.scrollRowIntoView(activeRow);
						educationFemaleCadetOfficer.grid01.setActiveCell(activeRow, 2);	// 사용자ID
					});
					return false;
				}
				
				data.push(items[i]);
			}
		}
		
		return true;
	},
	

	//---------------------------------------------------
	// 그리드01 : 사용자 검색
	//---------------------------------------------------
	searchUser01 : function(item, all) {
		// 파라미터 설정
		searchUserModal.paramItem = item;
		
		// 사용자 입력값 있으면 사용자검색창 조회조건 설정
		if (item.userId && all != "all") {
			$("#searchUserModal").find("#s_userNm").val(item.userId);
		}

		// 사용자 검색 모달 열기
		openModalPopup("searchUserModal");
		
		$("#searchUserModal").find(".confirm").off("click").on("click", function() {
			if (!searchUserModal.setReturnItem()) return;
			
			item.userGb = searchUserModal.returnItem.userGb;
			item.userGbNm = searchUserModal.returnItem.userGbNm;
			item.userId = searchUserModal.returnItem.userId;
			item.userNm = searchUserModal.returnItem.userNm;
			item.buseoNm = searchUserModal.returnItem.buseoNm;
			item.gyegeupCd = searchUserModal.returnItem.gyegeupCd;
			item.gyegeupNm = searchUserModal.returnItem.gyegeupNm;
			if (item.stat == "R") item.stat = "U";
			educationFemaleCadetOfficer.dataView01.updateItem(item.id, item);
			
			var activeRow = educationFemaleCadetOfficer.grid01.activeRow;
			educationFemaleCadetOfficer.grid01.scrollRowIntoView(activeRow);
			educationFemaleCadetOfficer.grid01.setActiveCell(activeRow, 7);	// 입교여부
			
			closeModalPopup("searchUserModal");
		});
	},

};
</script>
