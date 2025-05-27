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

<!-- 글쓰기 모달 -->
<jsp:include page="./popup/writeEducationBoardPopup.jsp" />

<!-- 상세보기 모달 -->
<jsp:include page="./popup/detailEducationBoardPopup.jsp" />

<!-- 비밀번호 확인 모달 -->
<jsp:include page="./popup/checkPasswordPopup.jsp" />
 
<div class="page-content" id="educationBoard${boardInfo.boardGb}" style="padding: 0.25rem 3px 3px 3px">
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
			<div class="row align-items-center mb-1">
				<div class="col-sm-1">
					<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택" disabled></select>
				</div>
				<div class="col-sm-3">
					<div class="input-group input-group-sm d-flex">
						<input type="text" class="form-control form-control-sm text-center" placeholder="작성자 입력..." name="s_userId" id="s_userId" title="작성자 입력" />
						<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="s_btnSearchUser" id="s_btnSearchUser">검색</button>
						<input type="text" class="form-control form-control-sm text-center" name="s_userNm" id="s_userNm" disabled />
					</div>
				</div>
				<div class="col-sm-3">
					<div class="input-group input-group-sm d-flex">
						<input type="text" class="form-control form-control-sm text-center" placeholder="작성부서 입력..." name="s_buseoCd" id="s_buseoCd" title="작성부서 입력" />
						<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="s_btnSearchBuseo" id="s_btnSearchBuseo">검색</button>
						<input type="text" class="form-control form-control-sm text-center" name="s_buseoNm" id="s_buseoNm" disabled />
					</div>
				</div>
				<div class="col-sm-2">
					<input type="text" class="form-control form-control-sm" placeholder="제목 입력..." name="s_jemok" id="s_jemok" title="제목 입력" />
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
				</div>
			</div>
			<!--  
			<div class="row align-items-center">
				<div class="col-sm-3">
					<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명 선택"></select>
				</div>
				<div class="col-sm-auto">
					<div class="input-group input-group-sm d-flex">
						<input type="text" class="form-control form-control-sm text-center" placeholder="작성부서 입력..." name="s_buseoCd" id="s_buseoCd" title="작성부서 입력" />
						<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="s_btnSearchBuseo" id="s_btnSearchBuseo">검색</button>
						<input type="text" class="form-control form-control-sm text-center" name="s_buseoNm" id="s_buseoNm" disabled />
					</div>
				</div>
			</div>
			-->
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">${boardInfo.title}</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>작성</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="educationBoard${boardInfo.boardGb}-myContainer01">
					<div id="educationBoard${boardInfo.boardGb}-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="educationBoard${boardInfo.boardGb}-pagination01" class="tui-pagination"></div>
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
	educationBoard${boardInfo.boardGb}.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 학군단 사용자인 경우 부서 선택 불가 처리
	//---------------------------------------------------
	<c:if test="${LoginUserVO.rntcYn == 'Y'}">
		$('#educationBoard${boardInfo.boardGb}').find("#s_buseoCd").val("${LoginUserVO.buseoCd}");	// 부서코드
		$('#educationBoard${boardInfo.boardGb}').find("#s_buseoNm").val("${LoginUserVO.buseoNm}");	// 부서명

		$('#educationBoard${boardInfo.boardGb}').find("#s_buseoCd").attr("disabled", true);			// 부서코드
		$('#educationBoard${boardInfo.boardGb}').find("#s_btnSearchBuseo").attr("disabled", true);	// 부서검색버튼
	</c:if>

	//---------------------------------------------------
	// 검색조건 Select 설정
	//---------------------------------------------------
	// 과정구분
    $('#educationBoard${boardInfo.boardGb}').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	: 'DC009'
	    ,sayongYn 	: "Y"
	    ,defaultValue: "${boardInfo.boardGb}"
	    ,callbackFunc : function() {
	    }
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	educationBoard${boardInfo.boardGb}.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	/*
	// 검색조건: 연도 변경
	$('#educationBoard${boardInfo.boardGb}').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#educationBoard${boardInfo.boardGb}').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#educationBoard${boardInfo.boardGb}').find("#s_year").val()
	        ,s_gwajeongGb: $('#educationBoard${boardInfo.boardGb}').find("#s_gwajeongGb").val()
		});
	});
	// 검색조건: 과정구분 변경
	$('#educationBoard${boardInfo.boardGb}').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#educationBoard${boardInfo.boardGb}').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#educationBoard${boardInfo.boardGb}').find("#s_year").val()
	        ,s_gwajeongGb: $('#educationBoard${boardInfo.boardGb}').find("#s_gwajeongGb").val()
		});
	});
	*/

	// 검색조건: 작성자 input 엔터키
	$('#educationBoard${boardInfo.boardGb}').find("#s_userId").on("keydown", function(e) {
		// 작성자 검색 실행
		if (e.keyCode == 13) educationBoard${boardInfo.boardGb}.searchUser();
	});
	// 검색조건: 작성자 검색 버튼
	$('#educationBoard${boardInfo.boardGb}').find("#s_btnSearchUser").on("click", function(e) {
		// 작성자 검색 실행
		educationBoard${boardInfo.boardGb}.searchUser();
	});
	// 검색조건: 작성부서 input 엔터키
	$('#educationBoard${boardInfo.boardGb}').find("#s_buseoCd").on("keydown", function(e) {
		// 작성부서 검색 실행
		if (e.keyCode == 13) educationBoard${boardInfo.boardGb}.searchOrganization();
	});
	// 검색조건: 작성부서 검색 버튼
	$('#educationBoard${boardInfo.boardGb}').find("#s_btnSearchBuseo").on("click", function(e) {
		// 작성부서 검색 실행
		educationBoard${boardInfo.boardGb}.searchOrganization();
	});

	// 조회
	$("#educationBoard${boardInfo.boardGb}").find("#btnSelect01").on("click", function() {
		educationBoard${boardInfo.boardGb}.selectList01();
	});
	// 작성
	$("#educationBoard${boardInfo.boardGb}").find("#btnAdd01").on("click", function() {
		educationBoard${boardInfo.boardGb}.rowAdd01();
	});
	// 삭제
	$("#educationBoard${boardInfo.boardGb}").find("#btnDelete01").on("click", function() {
		educationBoard${boardInfo.boardGb}.rowDelete01();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//educationBoard${boardInfo.boardGb}.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var educationBoard${boardInfo.boardGb} = {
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
	// Formatter 함수
	//---------------------------------------------------
	TaskNameFormatter01 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

		// 제목 컬럼 링크표시
		if (columnDef.field == "jemok") {
			return `<a href="#">\${value}</a> \${dataContext.imgLock}`;
		}

		// 첨부파일 있으면 파일 아이콘 표시
		if (columnDef.field == "fileicon" && value > 0) {
			return `<i class="bx bx-save font-18">`;
		}
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		educationBoard${boardInfo.boardGb}.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (educationBoard${boardInfo.boardGb}.dataView01) educationBoard${boardInfo.boardGb}.dataView01.destroy();
		if (educationBoard${boardInfo.boardGb}.grid01) educationBoard${boardInfo.boardGb}.grid01.destroy();

		educationBoard${boardInfo.boardGb}.columns01 = [
		  	{id: "no"				,name: "No."	,field: "no"				,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "jemok"			,name: "제 목"	,field: "jemok"				,minWidth: 500	,cssClass: ""			,resizable: true	,sortable: false	,formatter: educationBoard${boardInfo.boardGb}.TaskNameFormatter01},
		  	{id: "fileicon"			,name: "첨부파일"	,field: "fileicon"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: educationBoard${boardInfo.boardGb}.TaskNameFormatter01},
		  	{id: "jakseongBuseoNm"	,name: "작성부서"	,field: "jakseongBuseoNm"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jakseongNm"		,name: "작성자"	,field: "jakseongNm"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jakseongDt"		,name: "작성일자"	,field: "jakseongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "viewCnt"			,name: "조회수"	,field: "viewCnt"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		educationBoard${boardInfo.boardGb}.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		educationBoard${boardInfo.boardGb}.grid01 = new Slick.Grid("#educationBoard${boardInfo.boardGb}-myGrid01", educationBoard${boardInfo.boardGb}.dataView01, educationBoard${boardInfo.boardGb}.columns01, educationBoard${boardInfo.boardGb}.options01);
		educationBoard${boardInfo.boardGb}.grid01.setSelectionModel(new Slick.RowSelectionModel());

		educationBoard${boardInfo.boardGb}.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#educationBoard${boardInfo.boardGb}-myContainer01', // DOM element selector, can be an ID or a class name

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
		educationBoard${boardInfo.boardGb}.grid01.registerPlugin(educationBoard${boardInfo.boardGb}.resizer01);
	  	
	  	// 페이징 처리
	    educationBoard${boardInfo.boardGb}.pagination01 = new tui.Pagination('#educationBoard${boardInfo.boardGb}-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    educationBoard${boardInfo.boardGb}.dataView01.setPagingOptions({ pageSize: 20 });
	    educationBoard${boardInfo.boardGb}.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			educationBoard${boardInfo.boardGb}.grid01.getEditController().commitCurrentEdit();
			educationBoard${boardInfo.boardGb}.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
	    // 총 건수 초기화
	    $('#educationBoard${boardInfo.boardGb}').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationBoard${boardInfo.boardGb}.createHeaderRow01) educationBoard${boardInfo.boardGb}.createHeaderRow01();	    
	    
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationBoard${boardInfo.boardGb}.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			educationBoard${boardInfo.boardGb}.grid01.updateRowCount();
			educationBoard${boardInfo.boardGb}.grid01.render();
			
			// 총 건수 표시
			$('#educationBoard${boardInfo.boardGb}').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			educationBoard${boardInfo.boardGb}.pagination01.reset(args.itemCount);
		});
		
		educationBoard${boardInfo.boardGb}.dataView01.onRowsChanged.subscribe(function (e, args) {
			educationBoard${boardInfo.boardGb}.grid01.invalidateRows(args.rows);
			educationBoard${boardInfo.boardGb}.grid01.render();
		});
		
		educationBoard${boardInfo.boardGb}.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationBoard${boardInfo.boardGb}.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			educationBoard${boardInfo.boardGb}.pagination01.movePageTo(1);
		});

		educationBoard${boardInfo.boardGb}.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = educationBoard${boardInfo.boardGb}.pagination01.getCurrentPage();
			var activeRow = educationBoard${boardInfo.boardGb}.grid01.activeRow + (educationBoard${boardInfo.boardGb}.pagination01._options.itemsPerPage * (educationBoard${boardInfo.boardGb}.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") educationBoard${boardInfo.boardGb}.dataView01.items[activeRow].stat = "U";
		});
		
		educationBoard${boardInfo.boardGb}.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = educationBoard${boardInfo.boardGb}.dataView01.getItem(args.rows[0]);
	    	
	    	// 선택한 글의 작성자이거나 관리자인 경우 삭제버튼 활성화
	    	if (item.jakseongId == "${LoginUserVO.userId}" || "${LoginUserVO.adminYn}" == "Y") {
	    		$('#educationBoard${boardInfo.boardGb}').find("#btnDelete01").attr("disabled", false);
	    	} else {
	    		$('#educationBoard${boardInfo.boardGb}').find("#btnDelete01").attr("disabled", true);
	    	}
		});

		// 클릭 이벤트 처리
		educationBoard${boardInfo.boardGb}.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			educationBoard${boardInfo.boardGb}.grid01.getEditController().commitCurrentEdit();

			var item = educationBoard${boardInfo.boardGb}.dataView01.getItem(args.row);
	    	    	
	    	// 제목
	    	if (args.cell == 1) {
	    		//---------------------------------------------------
	    		// 상세보기 팝업
	    		//---------------------------------------------------
	    		item.openWin = "detailEducationBoard${boardInfo.boardGb}Modal";
	    		item.stat = "R";
	    		
	    		// 파라미터 설정
	    		checkPassword${boardInfo.boardGb}Modal.paramItem = item;
	    		detailEducationBoard${boardInfo.boardGb}Modal.paramItem = item;

	    		// 비밀글 여부에 따라 처리
	    		if (item.bimilNo) {
		    		// 비밀번호 확인 모달 열기
		    		openModalPopup("checkPassword${boardInfo.boardGb}Modal");
	    		} else {
		    		// 글보기 모달 열기
		    		openModalPopup("detailEducationBoard${boardInfo.boardGb}Modal");
	    		}
	    	}
		});

	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/trainee/education/education/educationBoard/selectBoardList.do",
			data : {
				s_boardGb		: "${boardInfo.boardGb}",
				s_year			: $("#educationBoard${boardInfo.boardGb}").find("#s_year").val(),
				s_gwajeongGb	: $("#educationBoard${boardInfo.boardGb}").find("#s_gwajeongGb").val(),
				s_hunryeonChasu	: $("#educationBoard${boardInfo.boardGb}").find("#s_hunryeonChasu").val(),
				s_userId		: $("#educationBoard${boardInfo.boardGb}").find("#s_userId").val(),
				s_buseoCd		: $("#educationBoard${boardInfo.boardGb}").find("#s_buseoCd").val(),
				s_jemok			: $("#educationBoard${boardInfo.boardGb}").find("#s_jemok").val(),
			},
			success : educationBoard${boardInfo.boardGb}.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		educationBoard${boardInfo.boardGb}.initGrid01();
		
		educationBoard${boardInfo.boardGb}.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationBoard${boardInfo.boardGb}.data01.length; i++){
			educationBoard${boardInfo.boardGb}.data01[i].stat 		= "R";
			educationBoard${boardInfo.boardGb}.data01[i].id 		= "id_" + i;
			educationBoard${boardInfo.boardGb}.data01[i].no 		= i + 1;
			educationBoard${boardInfo.boardGb}.data01[i].sort 		= (educationBoard${boardInfo.boardGb}.data01[i].sort) ? educationBoard${boardInfo.boardGb}.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			educationBoard${boardInfo.boardGb}.data01[i].fileicon	= educationBoard${boardInfo.boardGb}.data01[i].fileCnt;	// 파일아이콘 표출할 컬럼에 파일 개수 할당
		}
		educationBoard${boardInfo.boardGb}.dataView01.beginUpdate();
		educationBoard${boardInfo.boardGb}.dataView01.setItems(educationBoard${boardInfo.boardGb}.data01);
		educationBoard${boardInfo.boardGb}.dataView01.endUpdate();
		
		educationBoard${boardInfo.boardGb}.grid01.setFocus();
		educationBoard${boardInfo.boardGb}.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가 (작성)
	//---------------------------------------------------
	rowAdd01 : function() {
		// 훈련년도 입력 확인
		if ($("#educationBoard${boardInfo.boardGb}").find("#s_year").val().length != 4) {
			warningModal.show("확인", "훈련년도를 올바르게 입력 하십시오.");
			$("#educationBoard${boardInfo.boardGb}").find("#s_year").focus();
			return;
		}
		// 과정구분 선택 확인
		if ($("#educationBoard${boardInfo.boardGb}").find("#s_gwajeongGb").val() == null || $("#educationBoard${boardInfo.boardGb}").find("#s_gwajeongGb").val() === "") {
			warningModal.show("확인", "과정구분을 선택 하십시오.");
			$("#educationBoard${boardInfo.boardGb}").find("#s_gwajeongGb").focus();
			return;
		}
		// 훈련명 선택 확인
		if ($("#educationBoard${boardInfo.boardGb}").find("#s_hunryeonChasu").val() == null || $("#educationBoard${boardInfo.boardGb}").find("#s_hunryeonChasu").val() === "") {
			warningModal.show("확인", "훈련명을 선택 하십시오.");
			$("#educationBoard${boardInfo.boardGb}").find("#s_hunryeonChasu").focus();
			return;
		}
		
		var item = {
			stat			: "C",
			boardGb			: "${boardInfo.boardGb}",
			jakseongId		: "${LoginUserVO.userId}",
			jakseongNm		: "${LoginUserVO.userNm}",
			jakseongBuseoCd	: "${LoginUserVO.buseoCd}",
			jakseongBuseoNm	: "${LoginUserVO.buseoNm}",
			nyeondo			: $("#educationBoard${boardInfo.boardGb}").find("#s_year").val(),
			gwajeongGbNm	: $('#educationBoard${boardInfo.boardGb}').find('#s_gwajeongGb option:checked').text(),
			hunryeonNm		: $('#educationBoard${boardInfo.boardGb}').find('#s_hunryeonChasu option:checked').text(),
			gwajeongGb		: $('#educationBoard${boardInfo.boardGb}').find('#s_gwajeongGb').val(),
			chasu			: $('#educationBoard${boardInfo.boardGb}').find('#s_hunryeonChasu').val(),
			jakseongDt		: "${SYSDATE}",
		};

		educationBoard${boardInfo.boardGb}.writeEducationBoard(item);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (educationBoard${boardInfo.boardGb}.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (educationBoard${boardInfo.boardGb}.grid01.activeRow === undefined || educationBoard${boardInfo.boardGb}.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			educationBoard${boardInfo.boardGb}.grid01.getEditController().commitCurrentEdit();
			
			var activePage = educationBoard${boardInfo.boardGb}.pagination01.getCurrentPage();
			var activeRow = educationBoard${boardInfo.boardGb}.grid01.activeRow + (educationBoard${boardInfo.boardGb}.pagination01._options.itemsPerPage * (educationBoard${boardInfo.boardGb}.pagination01.getCurrentPage() - 1));
			
    		// 파라미터 설정
    		var item = educationBoard${boardInfo.boardGb}.dataView01.getItem(activeRow);
    		item.stat = "D";
    		checkPassword${boardInfo.boardGb}Modal.paramItem = item;
    		detailEducationBoard${boardInfo.boardGb}Modal.paramItem = item;

    		// 비밀글 여부에 따라 처리
    		if (item.bimilNo) {
	    		// 비밀번호 확인 모달 열기
	    		openModalPopup("checkPassword${boardInfo.boardGb}Modal");
				$("#checkPassword${boardInfo.boardGb}Modal").find(".confirm").off("click").on("click", function() {
					if (!checkPassword${boardInfo.boardGb}Modal.confirm()) return;
					
					confirmModal.show("삭제확인", "해당 게시글을 삭제 하시겠습니까?");
					$("#confirmModal").find(".confirm").off("click").on("click", function() {
						var ajaxOption = {
							url : contextRoot + "/trainee/education/education/educationBoard/deleteBoard.do",
							data : educationBoard${boardInfo.boardGb}.grid01.data.items[activeRow],
							success : educationBoard${boardInfo.boardGb}.deleteCallback01
						};
						ajaxRequest(ajaxOption);
					});
				});
    		} else {
    			confirmModal.show("삭제확인", "해당 게시글을 삭제 하시겠습니까?");
    			$("#confirmModal").find(".confirm").off("click").on("click", function() {
    				var ajaxOption = {
    					url : contextRoot + "/trainee/education/education/educationBoard/deleteBoard.do",
    					data : educationBoard${boardInfo.boardGb}.grid01.data.items[activeRow],
    					success : educationBoard${boardInfo.boardGb}.deleteCallback01
    				};
    				ajaxRequest(ajaxOption);
    			});
    		}
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			educationBoard${boardInfo.boardGb}.selectList01();
			// 모달에서 삭제할 경우 있으므로 모달창 닫기 실행
			closeModalPopup('writeEducationBoard${boardInfo.boardGb}Modal');
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 작성(글쓰기)
	//---------------------------------------------------
	writeEducationBoard : function(item) {
		// 파라미터 설정
		writeEducationBoard${boardInfo.boardGb}Modal.paramItem = item;

		// 글쓰기 모달 열기
		openModalPopup("writeEducationBoard${boardInfo.boardGb}Modal");
	},

	//---------------------------------------------------
	// 검색조건: 사용자검색
	//---------------------------------------------------
	searchUser : function() {
		// 사용자 입력값 있으면 사용자검색창 조회조건 설정
		if ($('#educationBoard${boardInfo.boardGb}').find('#s_userId').val().trim() != "") {
			$("#searchUserModal").find("#s_userNm").val($('#educationBoard${boardInfo.boardGb}').find('#s_userId').val().trim());
		}
		
		// 사용자검색 모달 열기
		openModalPopup("searchUserModal");
		
		$("#searchUserModal").find(".confirm").off("click").on("click", function() {
			if (!searchUserModal.setReturnItem()) return;
			
			$('#educationBoard${boardInfo.boardGb}').find('#s_userId').val(searchUserModal.returnItem.userId);
			$('#educationBoard${boardInfo.boardGb}').find('#s_userNm').val(searchUserModal.returnItem.userNm);
			
			closeModalPopup("searchUserModal");
		});
	},

	//---------------------------------------------------
	// 검색조건 : 작성부서 검색
	//---------------------------------------------------
	searchOrganization : function() {
		// 작성부서 입력값 있으면 부서검색창 조회조건 설정
		if ($('#educationBoard${boardInfo.boardGb}').find('#s_buseoCd').val().trim() != "") {
			$("#searchOrganizationModal").find("#s_buseoNm").val($('#educationBoard${boardInfo.boardGb}').find('#s_buseoCd').val().trim());
		}

		// 부서검색 모달 열기
		openModalPopup("searchOrganizationModal");
		
		$("#searchOrganizationModal").find(".confirm").off("click").on("click", function() {
			if (!searchOrganizationModal.setReturnItem()) return;
			
			$('#educationBoard${boardInfo.boardGb}').find('#s_buseoCd').val(searchOrganizationModal.returnItem.buseoCd);
			$('#educationBoard${boardInfo.boardGb}').find('#s_buseoNm').val(searchOrganizationModal.returnItem.buseoNm);
			
			closeModalPopup("searchOrganizationModal");
		});
	},

};
</script>
