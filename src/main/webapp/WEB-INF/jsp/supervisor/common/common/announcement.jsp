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

<jsp:include page="./popup/writeAnnouncePopup.jsp" />	<!-- 상세정보 등록 모달 -->
<jsp:include page="./popup/detailAnnouncePopup.jsp" /> 	<!-- 상세정보 조회 모달 -->

<div class="page-content" id="supervisorAnnouncement" style="padding: 0.25rem 3px 3px 3px">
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
<!-- 				<div class="col-sm-auto"> -->
<!-- 					<input type="text" class="form-control form-control-sm" placeholder="작성부서 입력" name="s_jakseongBuseoCd" id="s_jakseongBuseoCd" title="작성부서명 입력" /> -->
<!-- 				</div> -->
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_boardGb" id="s_boardGb" title="업무구분 선택"></select>
				</div>
				<div class="col-sm-3">
					<input type="text" class="form-control form-control-sm" placeholder="제목 입력" name="s_jemok" id="s_jemok" title="제목 입력" />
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
					<div class="ms-1">공지사항</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>작성</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supervisorAnnouncement-myContainer01">
					<div id="supervisorAnnouncement-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supervisorAnnouncement-pagination01" class="tui-pagination"></div>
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
	supervisorAnnouncement.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorAnnouncement.initGridAll();
	
	//---------------------------------------------------
	// 검색조건 select 설정
	//---------------------------------------------------
	// 업무구분
	supervisorAnnouncement.setBoardGb();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#supervisorAnnouncement").find("#btnSelect01").on("click", function() {
		supervisorAnnouncement.selectList01();
	});
	// 신규
	$("#supervisorAnnouncement").find("#btnAdd01").on("click", function() {
		var item = {
			stat			: "C",
			jakseongId		: "${LoginUserVO.userId}",
			jakseongNm		: "${LoginUserVO.userNm}",
			jakseongBuseoCd	: "${LoginUserVO.buseoCd}",
			jakseongBuseoNm	: "${LoginUserVO.buseoNm}",
			jakseongTel		: "${LoginUserVO.htel}",
			jakseongDt		: "${SYSDATE}",
		};
		
		// 파라미터 설정
		writeAnnounceModal.paramItem = item;
		
		// 상세정보 등록 모달 열기
		openModalPopup("writeAnnounceModal");
	});
	// 삭제
	$("#supervisorAnnouncement").find("#btnDelete01").on("click", function() {
		supervisorAnnouncement.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supervisorAnnouncement.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var supervisorAnnouncement = {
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
		//createPreHeaderPanel: true,	// 헤더 grouping 사용하는 경우 true (default: false)
	    //showPreHeaderPanel: true,		// 단일행 헤더 grouping 사용인 경우 false, 2개행 헤더인 경우 true (default: false)
	    //preHeaderPanelHeight: 30,		// 2개행 헤더 사용하는 경우 상단 행 높이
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
// 		if (columnDef.field == "fileicon" && value > 0) {
// 			return `<i class="bx bx-save font-18">`;
// 		}
	},

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supervisorAnnouncement.initGrid01();
	},
	
	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorAnnouncement.dataView01) supervisorAnnouncement.dataView01.destroy();
		if (supervisorAnnouncement.grid01) supervisorAnnouncement.grid01.destroy();
		
		supervisorAnnouncement.columns01 = [
		  	{id: "no"			,name: "No."	,field: "no"		,minWidth:  60	,cssClass: "text-center"	,resizable: false		,sortable: false	},
		  	{id: "jemok"		,name: "제목"		,field: "jemok"		,minWidth: 400	,cssClass: ""				,resizable: true		,sortable: false	,formatter: supervisorAnnouncement.TaskNameFormatter01},
		  	{id: "jakseongBuseoNm" ,name: "작성부서" ,field: "jakseongBuseoNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	},
		  	{id: "jakseongNm" 	,name: "작성자"	,field: "jakseongNm",minWidth: 100	,cssClass: "text-center"	,resizable: true		,sortable: false	},
		  	{id: "jakseongDt"	,name: "작성일자"	,field: "jakseongDt",minWidth: 100	,cssClass: "text-center"	,resizable: true		,sortable: false	},
		  	{id: "viewCnt"		,name: "조회수"	,field: "viewCnt"	,minWidth:  65	,cssClass: "text-center"	,resizable: true		,sortable: false	},
		];
		
		// instantiate SlickGrid and SlickDataView
		supervisorAnnouncement.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorAnnouncement.grid01 = new Slick.Grid("#supervisorAnnouncement-myGrid01", supervisorAnnouncement.dataView01, supervisorAnnouncement.columns01, supervisorAnnouncement.options01);
		supervisorAnnouncement.grid01.setSelectionModel(new Slick.RowSelectionModel());
		
		supervisorAnnouncement.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorAnnouncement-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorAnnouncement.grid01.registerPlugin(supervisorAnnouncement.resizer01);
		
		// 페이징 처리
	    supervisorAnnouncement.pagination01 = new tui.Pagination('#supervisorAnnouncement-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supervisorAnnouncement.dataView01.setPagingOptions({ pageSize: 20 });
	    supervisorAnnouncement.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supervisorAnnouncement.grid01.getEditController().commitCurrentEdit();
			supervisorAnnouncement.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	    
	 	// 총 건수 초기화
	    $('#supervisorAnnouncement').find('#rowCnt01').text("총 0 건");
	 	
	  	//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorAnnouncement.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorAnnouncement.grid01.updateRowCount();
			supervisorAnnouncement.grid01.render();
			
			// 총 건수 표시
			$('#supervisorAnnouncement').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supervisorAnnouncement.pagination01.reset(args.itemCount);
		});
	  	
		supervisorAnnouncement.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorAnnouncement.grid01.invalidateRows(args.rows);
			supervisorAnnouncement.grid01.render();
		});
		
		supervisorAnnouncement.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorAnnouncement.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supervisorAnnouncement.pagination01.movePageTo(1);
		});

		// 클릭 이벤트 처리
		supervisorAnnouncement.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supervisorAnnouncement.grid01.getEditController().commitCurrentEdit();

			var item = supervisorAnnouncement.dataView01.getItem(args.row);
	    	    	
	    	// 상세정보 팝업열기 버튼
	    	if (args.cell == 1) {
	    		//---------------------------------------------------
	    		// 상세보기 팝업
	    		//---------------------------------------------------
	    		// 파라미터 설정
	    		detailAnnounceModal.paramItem = item;

	    		// 글보기 모달 열기
	    		openModalPopup("detailAnnounceModal");
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/common/common/announcement/selectAnnouncementList.do",
			data : {
				jemok: $('#supervisorAnnouncement').find("#s_jemok").val(),
				boardGb: $('#supervisorAnnouncement').find("#s_boardGb").val(),
			},
			success : supervisorAnnouncement.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorAnnouncement.initGrid01();
		
		supervisorAnnouncement.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorAnnouncement.data01.length; i++){
			supervisorAnnouncement.data01[i].stat = "R";
			supervisorAnnouncement.data01[i].id = "id_" + i;
			supervisorAnnouncement.data01[i].no = i + 1;
			supervisorAnnouncement.data01[i].sort = (supervisorAnnouncement.data01[i].sort) ? supervisorAnnouncement.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorAnnouncement.dataView01.beginUpdate();
		supervisorAnnouncement.dataView01.setItems(supervisorAnnouncement.data01);
		supervisorAnnouncement.dataView01.endUpdate();
		
		supervisorAnnouncement.grid01.setFocus();
		supervisorAnnouncement.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supervisorAnnouncement.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorAnnouncement.grid01.activeRow === undefined || supervisorAnnouncement.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorAnnouncement.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supervisorAnnouncement.pagination01.getCurrentPage();
			var activeRow = supervisorAnnouncement.grid01.activeRow + (supervisorAnnouncement.pagination01._options.itemsPerPage * (supervisorAnnouncement.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (supervisorAnnouncement.grid01.data.items[activeRow].stat == "C") {
				supervisorAnnouncement.dataView01.deleteItem(supervisorAnnouncement.grid01.data.items[activeRow].id);
				supervisorAnnouncement.grid01.invalidate();
				supervisorAnnouncement.pagination01.reset(supervisorAnnouncement.grid01.data.items.length);
				supervisorAnnouncement.pagination01.movePageTo(activePage);
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supervisorAnnouncement.grid01.data.items[activeRow].no + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/common/common/announcement/deleteAnnouncement.do",
					data : supervisorAnnouncement.grid01.data.items[activeRow],
					success : supervisorAnnouncement.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorAnnouncement.selectList01();
			// 모달에서 삭제할 경우 있으므로 모달창 닫기 실행
			closeModalPopup('writeAnnounceModal');
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
		
	//---------------------------------------------------
	// 검색조건: 상세업무 select 설정
	//---------------------------------------------------
	setBoardGb : function() {
	    $('#supervisorAnnouncement').find('#s_boardGb').setCommonCodeList({
	         codeLvl     : '4'
	        ,daeCd       : 'CS110'
    	    ,soCd 		 : "1"
			,callbackFunc: function() {
				// 첫번째 선택
				$('#supervisorAnnouncement').find('#s_boardGb').prop("selectedIndex", 0).trigger("change");
			},
		});
	},
}
</script>
