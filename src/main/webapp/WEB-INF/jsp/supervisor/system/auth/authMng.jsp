<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<div class="page-content" id="supervisorAuthMng" style="padding: 10px 3px 3px 3px">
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
					<input type="text" class="form-control form-control-sm" placeholder="권한명 입력..." name="s_roleNm" id="s_roleNm" title="권한명 입력" />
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
					<div class="ms-1">권한 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supervisorAuthMng-myContainer01">
					<div id="supervisorAuthMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supervisorAuthMng-pagination01" class="tui-pagination"></div>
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
	supervisorAuthMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorAuthMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#supervisorAuthMng").find("#btnSelect01").on("click", function() {
		supervisorAuthMng.selectList01();
	});
	// 엑셀
	$("#supervisorAuthMng").find("#btnExcel01").on("click", function() {
		supervisorAuthMng.excel01();
	});
	// 신규
	$("#supervisorAuthMng").find("#btnAdd01").on("click", function() {
		supervisorAuthMng.rowAdd01();
	});
	// 저장
	$("#supervisorAuthMng").find("#btnSave01").on("click", function() {
		supervisorAuthMng.dataSave01();
	});
	// 삭제
	$("#supervisorAuthMng").find("#btnDelete01").on("click", function() {
		supervisorAuthMng.rowDelete01();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supervisorAuthMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorAuthMng = {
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
		supervisorAuthMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorAuthMng.dataView01) supervisorAuthMng.dataView01.destroy();
		if (supervisorAuthMng.grid01) supervisorAuthMng.grid01.destroy();

		supervisorAuthMng.columns01 = [
		  	{id: "no"			,name: "No."	,field: "no"			,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: true},
		  	{id: "roleCd"		,name: "권한코드"	,field: "roleCd"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: true		,editor: Slick.Editors.Text},
		  	{id: "roleNm"		,name: "권한명"	,field: "roleNm"		,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: true		,editor: Slick.Editors.Text},
		  	{id: "roleNaeyong"	,name: "권한내용"	,field: "roleNaeyong"	,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: true		,editor: Slick.Editors.Text},
		  	{id: "sayongYn"		,name: "사용여부"	,field: "sayongYn"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: true		,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "sortNo"		,name: "정렬순서"	,field: "sortNo"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: true		,editor: Slick.Editors.Integer},
		  	{id: "bigo"			,name: "비고"		,field: "bigo"			,minWidth: 400	,cssClass: ""			,resizable: true	,sortable: true		,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorAuthMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorAuthMng.grid01 = new Slick.Grid("#supervisorAuthMng-myGrid01", supervisorAuthMng.dataView01, supervisorAuthMng.columns01, supervisorAuthMng.options01);
		supervisorAuthMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorAuthMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorAuthMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorAuthMng.grid01.registerPlugin(supervisorAuthMng.resizer01);
	  	
	  	// 페이징 처리
	    supervisorAuthMng.pagination01 = new tui.Pagination('#supervisorAuthMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supervisorAuthMng.dataView01.setPagingOptions({ pageSize: 20 });
	    supervisorAuthMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supervisorAuthMng.grid01.getEditController().commitCurrentEdit();
			supervisorAuthMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	    
		// 총 건수 초기화
	    $('#supervisorAuthMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorAuthMng.createHeaderRow01) supervisorAuthMng.createHeaderRow01();	    
	  	
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorAuthMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorAuthMng.grid01.updateRowCount();
			supervisorAuthMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorAuthMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supervisorAuthMng.pagination01.reset(args.itemCount);
		});
		
		supervisorAuthMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorAuthMng.grid01.invalidateRows(args.rows);
			supervisorAuthMng.grid01.render();
		});
		
		supervisorAuthMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorAuthMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supervisorAuthMng.pagination01.movePageTo(1);
		});

		supervisorAuthMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supervisorAuthMng.pagination01.getCurrentPage();
			var activeRow = supervisorAuthMng.grid01.activeRow + (supervisorAuthMng.pagination01._options.itemsPerPage * (supervisorAuthMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supervisorAuthMng.dataView01.items[activeRow].stat = "U";
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/auth/authMng/selectAuthList.do",
			data : {
				s_roleNm	: $("#supervisorAuthMng").find("#s_roleNm").val(),
			},
			success : supervisorAuthMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorAuthMng.initGrid01();
		
		supervisorAuthMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorAuthMng.data01.length; i++){
			supervisorAuthMng.data01[i].stat 	= "R";
			supervisorAuthMng.data01[i].id 		= "id_" + i;
			supervisorAuthMng.data01[i].no 		= i + 1;
			supervisorAuthMng.data01[i].sortNo 	= (supervisorAuthMng.data01[i].sortNo) ? supervisorAuthMng.data01[i].sortNo + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorAuthMng.dataView01.beginUpdate();
		supervisorAuthMng.dataView01.setItems(supervisorAuthMng.data01);
		supervisorAuthMng.dataView01.endUpdate();
		
		supervisorAuthMng.grid01.setFocus();
		supervisorAuthMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		supervisorAuthMng.grid01.getEditController().commitCurrentEdit();

		var item = {
				stat: "C",
				id: "id_" + (new Date()).getTime(),
				sayongYn: "Y",
				};
		supervisorAuthMng.dataView01.beginUpdate();
		supervisorAuthMng.dataView01.addItem(item);
		supervisorAuthMng.dataView01.endUpdate();
		
		supervisorAuthMng.grid01.setFocus();
		supervisorAuthMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		supervisorAuthMng.pagination01.reset(supervisorAuthMng.dataView01.items.length);
		supervisorAuthMng.dataView01.setPagingOptions({ pageNum: supervisorAuthMng.pagination01._getLastPage() - 1 });
		supervisorAuthMng.pagination01.movePageTo(supervisorAuthMng.pagination01._getLastPage());
		supervisorAuthMng.grid01.scrollRowIntoView((supervisorAuthMng.dataView01.items.length - (supervisorAuthMng.pagination01._options.itemsPerPage * (supervisorAuthMng.pagination01._getLastPage() - 1))) - 1);
		supervisorAuthMng.grid01.setActiveCell((supervisorAuthMng.dataView01.items.length - (supervisorAuthMng.pagination01._options.itemsPerPage * (supervisorAuthMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supervisorAuthMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorAuthMng.grid01.activeRow === undefined || supervisorAuthMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorAuthMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supervisorAuthMng.pagination01.getCurrentPage();
			var activeRow = supervisorAuthMng.grid01.activeRow + (supervisorAuthMng.pagination01._options.itemsPerPage * (supervisorAuthMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (supervisorAuthMng.grid01.data.items[activeRow].stat == "C") {
				supervisorAuthMng.dataView01.deleteItem(supervisorAuthMng.grid01.data.items[activeRow].id);
				supervisorAuthMng.grid01.invalidate();
				supervisorAuthMng.pagination01.reset(supervisorAuthMng.grid01.data.items.length);
				supervisorAuthMng.pagination01.movePageTo(activePage);
				return;
			}
			
			// 사용중 코드 확인
			if (supervisorAuthMng.grid01.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 권한코드는 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supervisorAuthMng.grid01.data.items[activeRow].roleNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/auth/authMng/deleteAuth.do",
					data : supervisorAuthMng.grid01.data.items[activeRow],
					success : supervisorAuthMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorAuthMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		supervisorAuthMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!supervisorAuthMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/auth/authMng/saveAuth.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorAuthMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorAuthMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = supervisorAuthMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorAuthMng.grid01.scrollRowIntoView((items.length - (supervisorAuthMng.pagination01._options.itemsPerPage * (supervisorAuthMng.pagination01._getLastPage() - 1))) - 1);
			supervisorAuthMng.grid01.setActiveCell((supervisorAuthMng.dataView01.items.length - (supervisorAuthMng.pagination01._options.itemsPerPage * (supervisorAuthMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / supervisorAuthMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % supervisorAuthMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				supervisorAuthMng.pagination01.movePageTo(activePage);
				
				// 권한코드
				if (items[i].roleCd == null || items[i].roleCd.trim() === "") {
					warningModal.show("확인", "권한코드를 입력 하십시오.");
					supervisorAuthMng.grid01.scrollRowIntoView(activeRow);
					supervisorAuthMng.grid01.setActiveCell(activeRow, 1);
					return false;
				}
				// 권한명
				if (items[i].roleNm == null || items[i].roleNm.trim() === "") {
					warningModal.show("확인", "권한명을 입력 하십시오.");
					supervisorAuthMng.grid01.scrollRowIntoView(activeRow);
					supervisorAuthMng.grid01.setActiveCell(activeRow, 2);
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
		if (supervisorAuthMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("권한리스트", supervisorAuthMng.grid01.getColumns(), supervisorAuthMng.dataView01.getItems(), supervisorAuthMng.menuInfo);
		}
	},
};
</script>
