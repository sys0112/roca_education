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
<jsp:include page="./popup/writeDataroomPopup.jsp" />

<!-- 상세보기 모달 -->
<jsp:include page="./popup/detailDataroomPopup.jsp" />

<div class="page-content" id="supervisorDataroom" style="padding: 10px 3px 3px 3px">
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
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_boardGb" id="s_boardGb" title="게시판구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="제목 입력..." name="s_jemok" id="s_jemok" title="제목 입력" />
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
					<div class="ms-1">자료실 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>작성</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supervisorDataroom-myContainer01">
					<div id="supervisorDataroom-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supervisorDataroom-pagination01" class="tui-pagination"></div>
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
	supervisorDataroom.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 Select 설정
	//---------------------------------------------------
	// 사용자구분
    $('#supervisorDataroom').find('#s_boardGb').setCommonCodeList({
	     daeCd  : 'CS110'
	    ,soCd 	: "6"
	    ,callbackFunc : function() {
	    	// 리스트 조회
	    	supervisorDataroom.selectList01();
	    }
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorDataroom.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#supervisorDataroom").find("#btnSelect01").on("click", function() {
		supervisorDataroom.selectList01();
	});
	// 작성
	$("#supervisorDataroom").find("#btnAdd01").on("click", function() {
		supervisorDataroom.rowAdd01();
	});
	// 삭제
	$("#supervisorDataroom").find("#btnDelete01").on("click", function() {
		supervisorDataroom.rowDelete01();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//supervisorDataroom.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorDataroom = {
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
			return `<a href="#">\${value}</a>`;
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
		supervisorDataroom.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorDataroom.dataView01) supervisorDataroom.dataView01.destroy();
		if (supervisorDataroom.grid01) supervisorDataroom.grid01.destroy();

		supervisorDataroom.columns01 = [
		  	{id: "no"				,name: "No."	,field: "no"				,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "jemok"			,name: "제 목"	,field: "jemok"				,minWidth: 500	,cssClass: ""			,resizable: true	,sortable: false	,formatter: supervisorDataroom.TaskNameFormatter01},
		  	{id: "fileicon"			,name: "첨부파일"	,field: "fileicon"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,formatter: supervisorDataroom.TaskNameFormatter01},
		  	{id: "jakseongBuseoNm"	,name: "작성부서"	,field: "jakseongBuseoNm"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jakseongNm"		,name: "작성자"	,field: "jakseongNm"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jakseongDt"		,name: "작성일자"	,field: "jakseongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "viewCnt"			,name: "조회수"	,field: "viewCnt"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorDataroom.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorDataroom.grid01 = new Slick.Grid("#supervisorDataroom-myGrid01", supervisorDataroom.dataView01, supervisorDataroom.columns01, supervisorDataroom.options01);
		supervisorDataroom.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorDataroom.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorDataroom-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorDataroom.grid01.registerPlugin(supervisorDataroom.resizer01);
	  	
	  	// 페이징 처리
	    supervisorDataroom.pagination01 = new tui.Pagination('#supervisorDataroom-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supervisorDataroom.dataView01.setPagingOptions({ pageSize: 20 });
	    supervisorDataroom.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supervisorDataroom.grid01.getEditController().commitCurrentEdit();
			supervisorDataroom.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
	    // 총 건수 초기화
	    $('#supervisorDataroom').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorDataroom.createHeaderRow01) supervisorDataroom.createHeaderRow01();	    
	    
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorDataroom.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorDataroom.grid01.updateRowCount();
			supervisorDataroom.grid01.render();
			
			// 총 건수 표시
			$('#supervisorDataroom').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supervisorDataroom.pagination01.reset(args.itemCount);
		});
		
		supervisorDataroom.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorDataroom.grid01.invalidateRows(args.rows);
			supervisorDataroom.grid01.render();
		});
		
		supervisorDataroom.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorDataroom.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supervisorDataroom.pagination01.movePageTo(1);
		});

		supervisorDataroom.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supervisorDataroom.pagination01.getCurrentPage();
			var activeRow = supervisorDataroom.grid01.activeRow + (supervisorDataroom.pagination01._options.itemsPerPage * (supervisorDataroom.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supervisorDataroom.dataView01.items[activeRow].stat = "U";
		});
		
		// 클릭 이벤트 처리
		supervisorDataroom.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supervisorDataroom.grid01.getEditController().commitCurrentEdit();

			var item = supervisorDataroom.dataView01.getItem(args.row);
	    	    	
	    	// 제목
	    	if (args.cell == 1) {
	    		//---------------------------------------------------
	    		// 자료실 상세보기 팝업
	    		//---------------------------------------------------
	    		// 파라미터 설정
	    		detailDataroomModal.paramItem = item;

	    		// 글보기 모달 열기
	    		openModalPopup("detailDataroomModal");
	    	}
		});

	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/common/common/dataroom/selectDataroomList.do",
			data : {
				s_boardGb	: $("#supervisorDataroom").find("#s_boardGb").val(),
				s_jemok		: $("#supervisorDataroom").find("#s_jemok").val(),
			},
			success : supervisorDataroom.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorDataroom.initGrid01();
		
		supervisorDataroom.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorDataroom.data01.length; i++){
			supervisorDataroom.data01[i].stat 		= "R";
			supervisorDataroom.data01[i].id 		= "id_" + i;
			supervisorDataroom.data01[i].no 		= i + 1;
			supervisorDataroom.data01[i].sort 		= (supervisorDataroom.data01[i].sort) ? supervisorDataroom.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			supervisorDataroom.data01[i].fileicon	= supervisorDataroom.data01[i].fileCnt;	// 파일아이콘 표출할 컬럼에 파일 개수 할당
		}
		supervisorDataroom.dataView01.beginUpdate();
		supervisorDataroom.dataView01.setItems(supervisorDataroom.data01);
		supervisorDataroom.dataView01.endUpdate();
		
		supervisorDataroom.grid01.setFocus();
		supervisorDataroom.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가 (작성)
	//---------------------------------------------------
	rowAdd01 : function() {
		var item = {
			stat			: "C",
			jakseongId		: "${LoginUserVO.userId}",
			jakseongNm		: "${LoginUserVO.userNm}",
			jakseongBuseoCd	: "${LoginUserVO.buseoCd}",
			jakseongBuseoNm	: "${LoginUserVO.buseoNm}",
			jakseongTel		: "${LoginUserVO.htel}",
			jakseongDt		: "${SYSDATE}",
		};

		supervisorDataroom.writeDataroom(item);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supervisorDataroom.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorDataroom.grid01.activeRow === undefined || supervisorDataroom.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorDataroom.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supervisorDataroom.pagination01.getCurrentPage();
			var activeRow = supervisorDataroom.grid01.activeRow + (supervisorDataroom.pagination01._options.itemsPerPage * (supervisorDataroom.pagination01.getCurrentPage() - 1));
			
			confirmModal.show("삭제확인", "해당 게시글을 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/common/common/dataroom/deleteDataroom.do",
					data : supervisorDataroom.grid01.data.items[activeRow],
					success : supervisorDataroom.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorDataroom.selectList01();
			// 모달에서 삭제할 경우 있으므로 모달창 닫기 실행
			closeModalPopup('writeDataroomModal');
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 작성(글쓰기)
	//---------------------------------------------------
	writeDataroom : function(item) {
		// 파라미터 설정
		writeDataroomModal.paramItem = item;

		// 글쓰기 모달 열기
		openModalPopup("writeDataroomModal");
	},

};
</script>
