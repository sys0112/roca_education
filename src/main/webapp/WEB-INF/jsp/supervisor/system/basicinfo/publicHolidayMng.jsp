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

<div class="page-content" id="supervisorPublicHolidayMng" style="padding: 10px 3px 3px 3px">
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
					<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>									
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
					<div class="ms-1">공휴일 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supervisorPublicHolidayMng-myContainer01">
					<div id="supervisorPublicHolidayMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supervisorPublicHolidayMng-pagination01" class="tui-pagination"></div>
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
	supervisorPublicHolidayMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorPublicHolidayMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#supervisorPublicHolidayMng").find("#btnSelect01").on("click", function() {
		supervisorPublicHolidayMng.selectList01();
	});
	// 엑셀
	$("#supervisorPublicHolidayMng").find("#btnExcel01").on("click", function() {
		supervisorPublicHolidayMng.excel01();
	});
	// 신규
	$("#supervisorPublicHolidayMng").find("#btnAdd01").on("click", function() {
		supervisorPublicHolidayMng.rowAdd01();
	});
	// 저장
	$("#supervisorPublicHolidayMng").find("#btnSave01").on("click", function() {
		supervisorPublicHolidayMng.dataSave01();
	});
	// 삭제
	$("#supervisorPublicHolidayMng").find("#btnDelete01").on("click", function() {
		supervisorPublicHolidayMng.rowDelete01();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supervisorPublicHolidayMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorPublicHolidayMng = {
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
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supervisorPublicHolidayMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorPublicHolidayMng.dataView01) supervisorPublicHolidayMng.dataView01.destroy();
		if (supervisorPublicHolidayMng.grid01) supervisorPublicHolidayMng.grid01.destroy();

		supervisorPublicHolidayMng.columns01 = [
		  	{id: "no"			,name: "No."		,field: "no"			,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "jijeongDt"	,name: "지정일자"		,field: "jijeongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Flatpickr},
		  	{id: "gonghyuilNm"	,name: "공휴일명"		,field: "gonghyuilNm"	,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "banbokYn"		,name: "매년 반복여부"	,field: "banbokYn"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "sayongYn"		,name: "사용여부"		,field: "sayongYn"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "bigo"			,name: "비고"			,field: "bigo"			,minWidth: 400	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorPublicHolidayMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorPublicHolidayMng.grid01 = new Slick.Grid("#supervisorPublicHolidayMng-myGrid01", supervisorPublicHolidayMng.dataView01, supervisorPublicHolidayMng.columns01, supervisorPublicHolidayMng.options01);
		supervisorPublicHolidayMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorPublicHolidayMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorPublicHolidayMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorPublicHolidayMng.grid01.registerPlugin(supervisorPublicHolidayMng.resizer01);
	  	
	  	// 페이징 처리
	    supervisorPublicHolidayMng.pagination01 = new tui.Pagination('#supervisorPublicHolidayMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supervisorPublicHolidayMng.dataView01.setPagingOptions({ pageSize: 20 });
	    supervisorPublicHolidayMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supervisorPublicHolidayMng.grid01.getEditController().commitCurrentEdit();
			supervisorPublicHolidayMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#supervisorPublicHolidayMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorPublicHolidayMng.createHeaderRow01) supervisorPublicHolidayMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorPublicHolidayMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorPublicHolidayMng.grid01.updateRowCount();
			supervisorPublicHolidayMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorPublicHolidayMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supervisorPublicHolidayMng.pagination01.reset(args.itemCount);
		});
		
		supervisorPublicHolidayMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorPublicHolidayMng.grid01.invalidateRows(args.rows);
			supervisorPublicHolidayMng.grid01.render();
		});
		
		supervisorPublicHolidayMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorPublicHolidayMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supervisorPublicHolidayMng.pagination01.movePageTo(1);
		});

		supervisorPublicHolidayMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supervisorPublicHolidayMng.pagination01.getCurrentPage();
			var activeRow = supervisorPublicHolidayMng.grid01.activeRow + (supervisorPublicHolidayMng.pagination01._options.itemsPerPage * (supervisorPublicHolidayMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supervisorPublicHolidayMng.dataView01.items[activeRow].stat = "U";
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/basicinfo/publicHolidayMng/selectPublicHolidayList.do",
			data : {
				s_year: $("#supervisorPublicHolidayMng").find("#s_year").val(),
			},
			success : supervisorPublicHolidayMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorPublicHolidayMng.initGrid01();
		
		supervisorPublicHolidayMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorPublicHolidayMng.data01.length; i++){
			supervisorPublicHolidayMng.data01[i].stat 	= "R";
			supervisorPublicHolidayMng.data01[i].id 	= "id_" + i;
			supervisorPublicHolidayMng.data01[i].no 	= i + 1;
			supervisorPublicHolidayMng.data01[i].sort 	= (supervisorPublicHolidayMng.data01[i].sort) ? supervisorPublicHolidayMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorPublicHolidayMng.dataView01.beginUpdate();
		supervisorPublicHolidayMng.dataView01.setItems(supervisorPublicHolidayMng.data01);
		supervisorPublicHolidayMng.dataView01.endUpdate();
		
		supervisorPublicHolidayMng.grid01.setFocus();
		supervisorPublicHolidayMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		supervisorPublicHolidayMng.grid01.getEditController().commitCurrentEdit();

		var item = {
				stat	: "C",
				id		: "id_" + (new Date()).getTime(),
				sayongYn: "Y",
				nyeondo	: $('#supervisorPublicHolidayMng').find("#s_year").val(),
				};
		supervisorPublicHolidayMng.dataView01.beginUpdate();
		supervisorPublicHolidayMng.dataView01.addItem(item);
		supervisorPublicHolidayMng.dataView01.endUpdate();
		
		supervisorPublicHolidayMng.grid01.setFocus();
		supervisorPublicHolidayMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		supervisorPublicHolidayMng.pagination01.reset(supervisorPublicHolidayMng.dataView01.items.length);
		supervisorPublicHolidayMng.dataView01.setPagingOptions({ pageNum: supervisorPublicHolidayMng.pagination01._getLastPage() - 1 });
		supervisorPublicHolidayMng.pagination01.movePageTo(supervisorPublicHolidayMng.pagination01._getLastPage());
		supervisorPublicHolidayMng.grid01.scrollRowIntoView((supervisorPublicHolidayMng.dataView01.items.length - (supervisorPublicHolidayMng.pagination01._options.itemsPerPage * (supervisorPublicHolidayMng.pagination01._getLastPage() - 1))) - 1);
		supervisorPublicHolidayMng.grid01.setActiveCell((supervisorPublicHolidayMng.dataView01.items.length - (supervisorPublicHolidayMng.pagination01._options.itemsPerPage * (supervisorPublicHolidayMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supervisorPublicHolidayMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorPublicHolidayMng.grid01.activeRow === undefined || supervisorPublicHolidayMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorPublicHolidayMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supervisorPublicHolidayMng.pagination01.getCurrentPage();
			var activeRow = supervisorPublicHolidayMng.grid01.activeRow + (supervisorPublicHolidayMng.pagination01._options.itemsPerPage * (supervisorPublicHolidayMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (supervisorPublicHolidayMng.grid01.data.items[activeRow].stat == "C") {
				supervisorPublicHolidayMng.dataView01.deleteItem(supervisorPublicHolidayMng.grid01.data.items[activeRow].id);
				supervisorPublicHolidayMng.grid01.invalidate();
				supervisorPublicHolidayMng.pagination01.reset(supervisorPublicHolidayMng.grid01.data.items.length);
				supervisorPublicHolidayMng.pagination01.movePageTo(activePage);
				return;
			}
			
			// 사용중 코드 확인
			if (supervisorPublicHolidayMng.grid01.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 공휴일은 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supervisorPublicHolidayMng.grid01.data.items[activeRow].gonghyuilNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/basicinfo/publicHolidayMng/deletePublicHoliday.do",
					data : supervisorPublicHolidayMng.grid01.data.items[activeRow],
					success : supervisorPublicHolidayMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorPublicHolidayMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		supervisorPublicHolidayMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!supervisorPublicHolidayMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/publicHolidayMng/savePublicHoliday.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorPublicHolidayMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorPublicHolidayMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = supervisorPublicHolidayMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorPublicHolidayMng.grid01.scrollRowIntoView((items.length - (supervisorPublicHolidayMng.pagination01._options.itemsPerPage * (supervisorPublicHolidayMng.pagination01._getLastPage() - 1))) - 1);
			supervisorPublicHolidayMng.grid01.setActiveCell((supervisorPublicHolidayMng.dataView01.items.length - (supervisorPublicHolidayMng.pagination01._options.itemsPerPage * (supervisorPublicHolidayMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / supervisorPublicHolidayMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % supervisorPublicHolidayMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				supervisorPublicHolidayMng.pagination01.movePageTo(activePage);
				
				// 지정일자
				if (items[i].jijeongDt == null || items[i].jijeongDt.trim() === "") {
					warningModal.show("확인", "지정일자를 입력 하십시오.");
					supervisorPublicHolidayMng.grid01.scrollRowIntoView(activeRow);
					supervisorPublicHolidayMng.grid01.setActiveCell(activeRow, 1);
					return false;
				}
				// 공휴일명
				if (items[i].gonghyuilNm == null || items[i].gonghyuilNm.trim() === "") {
					warningModal.show("확인", "공휴일명을 입력 하십시오.");
					supervisorPublicHolidayMng.grid01.scrollRowIntoView(activeRow);
					supervisorPublicHolidayMng.grid01.setActiveCell(activeRow, 2);
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},

	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (supervisorPublicHolidayMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("공휴일리스트", supervisorPublicHolidayMng.grid01.getColumns(), supervisorPublicHolidayMng.dataView01.getItems(), supervisorPublicHolidayMng.menuInfo);
		}
	},
};
</script>
