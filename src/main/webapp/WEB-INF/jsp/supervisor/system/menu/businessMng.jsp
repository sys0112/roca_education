<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<div class="page-content" id="supervisorBusinessMng" style="padding: 10px 3px 3px 3px">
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
					<input type="text" class="form-control form-control-sm" placeholder="업무명 입력..." name="s_eopmuNm" id="s_eopmuNm" title="업무명 입력" />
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
					<div class="ms-1">업무 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supervisorBusinessMng-myContainer01">
					<div id="supervisorBusinessMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supervisorBusinessMng-pagination01" class="tui-pagination"></div>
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
	supervisorBusinessMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	supervisorBusinessMng.eopmuGbList = ${eopmuGbList};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorBusinessMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#supervisorBusinessMng").find("#btnSelect01").on("click", function() {
		supervisorBusinessMng.selectList01();
	});
	// 엑셀
	$("#supervisorBusinessMng").find("#btnExcel01").on("click", function() {
		supervisorBusinessMng.excel01();
	});
	// 신규
	$("#supervisorBusinessMng").find("#btnAdd01").on("click", function() {
		supervisorBusinessMng.rowAdd01();
	});
	// 저장
	$("#supervisorBusinessMng").find("#btnSave01").on("click", function() {
		supervisorBusinessMng.dataSave01();
	});
	// 삭제
	$("#supervisorBusinessMng").find("#btnDelete01").on("click", function() {
		supervisorBusinessMng.rowDelete01();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supervisorBusinessMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorBusinessMng = {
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
	// 그리드 SelectBox 목록 저장할 변수
	eopmuGbList : [],
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supervisorBusinessMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorBusinessMng.dataView01) supervisorBusinessMng.dataView01.destroy();
		if (supervisorBusinessMng.grid01) supervisorBusinessMng.grid01.destroy();

		supervisorBusinessMng.columns01 = [
		  	{id: "no"		,name: "No."	,field: "no"		,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "eopmuGb"	,name: "업무구분"	,field: "eopmuGb"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false		,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: supervisorBusinessMng.eopmuGbList	},
		  	{id: "eopmuCd"	,name: "업무코드"	,field: "eopmuCd"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false		,editor: Slick.Editors.Text	},
		  	{id: "eopmuEcd"	,name: "업무영문명",field: "eopmuEcd"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false		,editor: Slick.Editors.Text	},
		  	{id: "eopmuNm"	,name: "업무명"	,field: "eopmuNm"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false		,editor: Slick.Editors.Text	},
		  	{id: "sort"		,name: "정렬순서"	,field: "sort"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false		,editor: Slick.Editors.Integer	},
		  	{id: "sayongYn"	,name: "사용여부"	,field: "sayongYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false		,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox	},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorBusinessMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorBusinessMng.grid01 = new Slick.Grid("#supervisorBusinessMng-myGrid01", supervisorBusinessMng.dataView01, supervisorBusinessMng.columns01, supervisorBusinessMng.options01);
		supervisorBusinessMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorBusinessMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorBusinessMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorBusinessMng.grid01.registerPlugin(supervisorBusinessMng.resizer01);
	  	
	  	// 페이징 처리
	    supervisorBusinessMng.pagination01 = new tui.Pagination('#supervisorBusinessMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supervisorBusinessMng.dataView01.setPagingOptions({ pageSize: 20 });
	    supervisorBusinessMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supervisorBusinessMng.grid01.getEditController().commitCurrentEdit();
			supervisorBusinessMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
	    // 총 건수 초기화
	    $('#supervisorBusinessMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorBusinessMng.createHeaderRow01) supervisorBusinessMng.createHeaderRow01();	    
	    
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorBusinessMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorBusinessMng.grid01.updateRowCount();
			supervisorBusinessMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorBusinessMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supervisorBusinessMng.pagination01.reset(args.itemCount);
		});
		
		supervisorBusinessMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorBusinessMng.grid01.invalidateRows(args.rows);
			supervisorBusinessMng.grid01.render();
		});
		
		supervisorBusinessMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorBusinessMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supervisorBusinessMng.pagination01.movePageTo(1);
		});

		supervisorBusinessMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supervisorBusinessMng.pagination01.getCurrentPage();
			var activeRow = supervisorBusinessMng.grid01.activeRow + (supervisorBusinessMng.pagination01._options.itemsPerPage * (supervisorBusinessMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supervisorBusinessMng.dataView01.items[activeRow].stat = "U";
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/menu/businessMng/selectBusinessList.do",
			data : {
				s_eopmuNm: $("#supervisorBusinessMng").find("#s_eopmuNm").val(),
			},
			success : supervisorBusinessMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorBusinessMng.initGrid01();
		
		supervisorBusinessMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorBusinessMng.data01.length; i++){
			supervisorBusinessMng.data01[i].stat 	= "R";
			supervisorBusinessMng.data01[i].id 		= "id_" + i;
			supervisorBusinessMng.data01[i].no 		= i + 1;
			supervisorBusinessMng.data01[i].sort 	= (supervisorBusinessMng.data01[i].sort) ? supervisorBusinessMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorBusinessMng.dataView01.beginUpdate();
		supervisorBusinessMng.dataView01.setItems(supervisorBusinessMng.data01);
		supervisorBusinessMng.dataView01.endUpdate();
		
		supervisorBusinessMng.grid01.setFocus();
		supervisorBusinessMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		supervisorBusinessMng.grid01.getEditController().commitCurrentEdit();

		var item = {
				stat	: "C",
				id		: "id_" + (new Date()).getTime(),
				sayongYn: "Y",
				};
		supervisorBusinessMng.dataView01.beginUpdate();
		supervisorBusinessMng.dataView01.addItem(item);
		supervisorBusinessMng.dataView01.endUpdate();
		
		supervisorBusinessMng.grid01.setFocus();
		supervisorBusinessMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		supervisorBusinessMng.pagination01.reset(supervisorBusinessMng.dataView01.items.length);
		supervisorBusinessMng.dataView01.setPagingOptions({ pageNum: supervisorBusinessMng.pagination01._getLastPage() - 1 });
		supervisorBusinessMng.pagination01.movePageTo(supervisorBusinessMng.pagination01._getLastPage());
		supervisorBusinessMng.grid01.scrollRowIntoView((supervisorBusinessMng.dataView01.items.length - (supervisorBusinessMng.pagination01._options.itemsPerPage * (supervisorBusinessMng.pagination01._getLastPage() - 1))) - 1);
		supervisorBusinessMng.grid01.setActiveCell((supervisorBusinessMng.dataView01.items.length - (supervisorBusinessMng.pagination01._options.itemsPerPage * (supervisorBusinessMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supervisorBusinessMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorBusinessMng.grid01.activeRow === undefined || supervisorBusinessMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorBusinessMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supervisorBusinessMng.pagination01.getCurrentPage();
			var activeRow = supervisorBusinessMng.grid01.activeRow + (supervisorBusinessMng.pagination01._options.itemsPerPage * (supervisorBusinessMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (supervisorBusinessMng.grid01.data.items[activeRow].stat == "C") {
				supervisorBusinessMng.dataView01.deleteItem(supervisorBusinessMng.grid01.data.items[activeRow].id);
				supervisorBusinessMng.grid01.invalidate();
				supervisorBusinessMng.pagination01.reset(supervisorBusinessMng.grid01.data.items.length);
				supervisorBusinessMng.pagination01.movePageTo(activePage);
				return;
			}
			
			// 사용중 코드 확인
			if (supervisorBusinessMng.grid01.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 업무코드는 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supervisorBusinessMng.grid01.data.items[activeRow].eopmuNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/menu/businessMng/deleteBusiness.do",
					data : supervisorBusinessMng.grid01.data.items[activeRow],
					success : supervisorBusinessMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorBusinessMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		supervisorBusinessMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!supervisorBusinessMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/menu/businessMng/saveBusiness.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorBusinessMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorBusinessMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = supervisorBusinessMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorBusinessMng.grid01.scrollRowIntoView((items.length - (supervisorBusinessMng.pagination01._options.itemsPerPage * (supervisorBusinessMng.pagination01._getLastPage() - 1))) - 1);
			supervisorBusinessMng.grid01.setActiveCell((supervisorBusinessMng.dataView01.items.length - (supervisorBusinessMng.pagination01._options.itemsPerPage * (supervisorBusinessMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / supervisorBusinessMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % supervisorBusinessMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				supervisorBusinessMng.pagination01.movePageTo(activePage);
				
				// 업무구분
				if (items[i].eopmuGb == null || items[i].eopmuGb === "") {
					warningModal.show("확인", "업무구분을 선택 하십시오.");
					supervisorBusinessMng.grid01.scrollRowIntoView(activeRow);
					supervisorBusinessMng.grid01.setActiveCell(activeRow, 1);
					return false;
				}
				// 업무코드
				if (items[i].eopmuCd == null || items[i].eopmuCd === "" || items[i].eopmuCd.trim().length != 3) {
					warningModal.show("확인", "업무코드를 3자리로 입력 하십시오.");
					supervisorBusinessMng.grid01.scrollRowIntoView(activeRow);
					supervisorBusinessMng.grid01.setActiveCell(activeRow, 2);
					return false;
				}
				// 업무영문명
				if (items[i].eopmuEcd == null || items[i].eopmuEcd.trim() === "") {
					warningModal.show("확인", "업무영문명을 입력 하십시오.");
					supervisorBusinessMng.grid01.scrollRowIntoView(activeRow);
					supervisorBusinessMng.grid01.setActiveCell(activeRow, 3);
					return false;
				}
				// 업무명
				if (items[i].eopmuNm == null || items[i].eopmuNm.trim() === "") {
					warningModal.show("확인", "업무명을 입력 하십시오.");
					supervisorBusinessMng.grid01.scrollRowIntoView(activeRow);
					supervisorBusinessMng.grid01.setActiveCell(activeRow, 4);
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
		if (supervisorBusinessMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("업무리스트", supervisorBusinessMng.grid01.getColumns(), supervisorBusinessMng.dataView01.getItems(), supervisorBusinessMng.menuInfo);
		}
	},
};
</script>
