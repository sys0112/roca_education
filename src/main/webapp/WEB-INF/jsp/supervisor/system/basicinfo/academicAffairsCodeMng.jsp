<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<div class="page-content" id="supervisorAcademicAffairsCodeMng" style="padding: 10px 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_sysGb" id="s_sysGb" title="업무구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_eopmuGb" id="s_eopmuGb" title="상세업무 선택"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"  data-bs-toggle="modal"><i class="bx bx-spreadsheet"></i>엑셀</button>									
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
					<div class="ms-1">학사력 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm-1 text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supervisorAcademicAffairsCodeMng-myContainer01">
					<div id="supervisorAcademicAffairsCodeMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supervisorAcademicAffairsCodeMng-pagination01" class="tui-pagination"></div>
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
	supervisorAcademicAffairsCodeMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 select 설정
	//---------------------------------------------------
	// 업무구분
	supervisorAcademicAffairsCodeMng.setSysGb();
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorAcademicAffairsCodeMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 업무구분 변경
	$('#supervisorAcademicAffairsCodeMng').find("#s_sysGb").on("change", function(e) {
		// 상세업무 select 설정
		supervisorAcademicAffairsCodeMng.setEopmuGb();
	});
	// 검색조건: 상세업무 변경
	$('#supervisorAcademicAffairsCodeMng').find("#s_eopmuGb").on("change", function(e) {
		// 학사력 리스트 조회
		supervisorAcademicAffairsCodeMng.selectList01();
	});	

	// 조회
	$("#supervisorAcademicAffairsCodeMng").find("#btnSelect01").on("click", function() {
		supervisorAcademicAffairsCodeMng.selectList01();
	});
	// 엑셀
	$("#supervisorAcademicAffairsCodeMng").find("#btnExcel01").on("click", function() {
		supervisorAcademicAffairsCodeMng.excel01();
	});
	// 신규
	$("#supervisorAcademicAffairsCodeMng").find("#btnAdd01").on("click", function() {
		supervisorAcademicAffairsCodeMng.rowAdd01();
	});
	// 저장
	$("#supervisorAcademicAffairsCodeMng").find("#btnSave01").on("click", function() {
		supervisorAcademicAffairsCodeMng.dataSave01();
	});
	// 삭제
	$("#supervisorAcademicAffairsCodeMng").find("#btnDelete01").on("click", function() {
		supervisorAcademicAffairsCodeMng.rowDelete01();
	});
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorAcademicAffairsCodeMng = {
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
		supervisorAcademicAffairsCodeMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorAcademicAffairsCodeMng.dataView01) supervisorAcademicAffairsCodeMng.dataView01.destroy();
		if (supervisorAcademicAffairsCodeMng.grid01) supervisorAcademicAffairsCodeMng.grid01.destroy();

		supervisorAcademicAffairsCodeMng.columns01 = [
		  	{id: "no"					,name: "No."		,field: "no"				,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: true},
		  	{id: "daeGbNm"				,name: "업무구분"		,field: "daeGbNm"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "eopmuGbNm"			,name: "상세업무"		,field: "eopmuGbNm"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "haksaryeokYuhyeong"	,name: "학사력 코드"	,field: "haksaryeokYuhyeong",minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: true		,editor: Slick.Editors.Text},
		  	{id: "haksaryeokNm"			,name: "학사력 유형 명칭",field: "haksaryeokNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: true		,editor: Slick.Editors.Text},
		  	{id: "sayongYn"				,name: "사용여부"		,field: "sayongYn"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: true		,editor: Slick.Editors.Checkbox,	formatter: Slick.Formatters.Checkbox},
		  	{id: "bigo"					,name: "사용업무 및 용도",field: "bigo"				,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: true		,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorAcademicAffairsCodeMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorAcademicAffairsCodeMng.grid01 = new Slick.Grid("#supervisorAcademicAffairsCodeMng-myGrid01", supervisorAcademicAffairsCodeMng.dataView01, supervisorAcademicAffairsCodeMng.columns01, supervisorAcademicAffairsCodeMng.options01);
		supervisorAcademicAffairsCodeMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorAcademicAffairsCodeMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorAcademicAffairsCodeMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorAcademicAffairsCodeMng.grid01.registerPlugin(supervisorAcademicAffairsCodeMng.resizer01);
	  	
	  	// 페이징 처리
	    supervisorAcademicAffairsCodeMng.pagination01 = new tui.Pagination('#supervisorAcademicAffairsCodeMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supervisorAcademicAffairsCodeMng.dataView01.setPagingOptions({ pageSize: 20 });
	    supervisorAcademicAffairsCodeMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supervisorAcademicAffairsCodeMng.grid01.getEditController().commitCurrentEdit();
			supervisorAcademicAffairsCodeMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#supervisorAcademicAffairsCodeMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorAcademicAffairsCodeMng.createHeaderRow01) supervisorAcademicAffairsCodeMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorAcademicAffairsCodeMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorAcademicAffairsCodeMng.grid01.updateRowCount();
			supervisorAcademicAffairsCodeMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorAcademicAffairsCodeMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supervisorAcademicAffairsCodeMng.pagination01.reset(args.itemCount);
		});
		
		supervisorAcademicAffairsCodeMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorAcademicAffairsCodeMng.grid01.invalidateRows(args.rows);
			supervisorAcademicAffairsCodeMng.grid01.render();
		});
		
		supervisorAcademicAffairsCodeMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorAcademicAffairsCodeMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supervisorAcademicAffairsCodeMng.pagination01.movePageTo(1);
		});

		supervisorAcademicAffairsCodeMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supervisorAcademicAffairsCodeMng.pagination01.getCurrentPage();
			var activeRow = supervisorAcademicAffairsCodeMng.grid01.activeRow + (supervisorAcademicAffairsCodeMng.pagination01._options.itemsPerPage * (supervisorAcademicAffairsCodeMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supervisorAcademicAffairsCodeMng.dataView01.items[activeRow].stat = "U";
		});
		
		// 신규(C) 아닌 경우 수정불가 컬럼 처리
		supervisorAcademicAffairsCodeMng.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = supervisorAcademicAffairsCodeMng.dataView01.getItem(args.row);

	    	if (item.stat != "C") {
	    		if (args.column.field == "haksaryeokYuhyeong") return false;	// 학사력 코드
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/basicinfo/academicAffairsCodeMng/selectAffairsCodeList.do",
			data : {
				s_sysGb		: $('#supervisorAcademicAffairsCodeMng').find("#s_sysGb").val(),
				s_eopmuGb	: $('#supervisorAcademicAffairsCodeMng').find("#s_eopmuGb").val(),
			},
			success : supervisorAcademicAffairsCodeMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorAcademicAffairsCodeMng.initGrid01();
		
		supervisorAcademicAffairsCodeMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorAcademicAffairsCodeMng.data01.length; i++){
			supervisorAcademicAffairsCodeMng.data01[i].stat = "R";
			supervisorAcademicAffairsCodeMng.data01[i].id 	= "id_" + i;
			supervisorAcademicAffairsCodeMng.data01[i].no 	= i + 1;
			supervisorAcademicAffairsCodeMng.data01[i].sort = (supervisorAcademicAffairsCodeMng.data01[i].sort) ? supervisorAcademicAffairsCodeMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorAcademicAffairsCodeMng.dataView01.beginUpdate();
		supervisorAcademicAffairsCodeMng.dataView01.setItems(supervisorAcademicAffairsCodeMng.data01);
		supervisorAcademicAffairsCodeMng.dataView01.endUpdate();
		
		supervisorAcademicAffairsCodeMng.grid01.setFocus();
		supervisorAcademicAffairsCodeMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		supervisorAcademicAffairsCodeMng.grid01.getEditController().commitCurrentEdit();

		var item = {
			stat		: "C",
			id			: "id_" + (new Date()).getTime(),
			sayongYn	: "Y",
			daeGbNm		: $("#supervisorAcademicAffairsCodeMng").find("#s_sysGb option:checked").text(),	// 업무구분
			eopmuGbNm	: $("#supervisorAcademicAffairsCodeMng").find("#s_eopmuGb option:checked").text(),	// 상세업무명
			eopmuGb		: $("#supervisorAcademicAffairsCodeMng").find("#s_eopmuGb").val(),					// 상세업무코드
		};
		supervisorAcademicAffairsCodeMng.dataView01.beginUpdate();
		supervisorAcademicAffairsCodeMng.dataView01.addItem(item);
		supervisorAcademicAffairsCodeMng.dataView01.endUpdate();
		
		supervisorAcademicAffairsCodeMng.grid01.setFocus();
		supervisorAcademicAffairsCodeMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		supervisorAcademicAffairsCodeMng.pagination01.reset(supervisorAcademicAffairsCodeMng.dataView01.items.length);
		supervisorAcademicAffairsCodeMng.dataView01.setPagingOptions({ pageNum: supervisorAcademicAffairsCodeMng.pagination01._getLastPage() - 1 });
		supervisorAcademicAffairsCodeMng.pagination01.movePageTo(supervisorAcademicAffairsCodeMng.pagination01._getLastPage());
		supervisorAcademicAffairsCodeMng.grid01.scrollRowIntoView((supervisorAcademicAffairsCodeMng.dataView01.items.length - (supervisorAcademicAffairsCodeMng.pagination01._options.itemsPerPage * (supervisorAcademicAffairsCodeMng.pagination01._getLastPage() - 1))) - 1);
		supervisorAcademicAffairsCodeMng.grid01.setActiveCell((supervisorAcademicAffairsCodeMng.dataView01.items.length - (supervisorAcademicAffairsCodeMng.pagination01._options.itemsPerPage * (supervisorAcademicAffairsCodeMng.pagination01._getLastPage() - 1))) - 1, 3);	// 상세업무
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supervisorAcademicAffairsCodeMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorAcademicAffairsCodeMng.grid01.activeRow === undefined || supervisorAcademicAffairsCodeMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorAcademicAffairsCodeMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supervisorAcademicAffairsCodeMng.pagination01.getCurrentPage();
			var activeRow = supervisorAcademicAffairsCodeMng.grid01.activeRow + (supervisorAcademicAffairsCodeMng.pagination01._options.itemsPerPage * (supervisorAcademicAffairsCodeMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (supervisorAcademicAffairsCodeMng.grid01.data.items[activeRow].stat == "C") {
				supervisorAcademicAffairsCodeMng.dataView01.deleteItem(supervisorAcademicAffairsCodeMng.grid01.data.items[activeRow].id);
				supervisorAcademicAffairsCodeMng.grid01.invalidate();
				supervisorAcademicAffairsCodeMng.pagination01.reset(supervisorAcademicAffairsCodeMng.grid01.data.items.length);
				supervisorAcademicAffairsCodeMng.pagination01.movePageTo(activePage);
				return;
			}
			
			// 사용중 코드 확인
			if (supervisorAcademicAffairsCodeMng.grid01.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 학사력유형은 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supervisorAcademicAffairsCodeMng.grid01.data.items[activeRow].haksaryeokNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/basicinfo/academicAffairsCodeMng/deleteAffairsCode.do",
					data : supervisorAcademicAffairsCodeMng.grid01.data.items[activeRow],
					success : supervisorAcademicAffairsCodeMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorAcademicAffairsCodeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		supervisorAcademicAffairsCodeMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!supervisorAcademicAffairsCodeMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/academicAffairsCodeMng/saveAffairsCode.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorAcademicAffairsCodeMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorAcademicAffairsCodeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = supervisorAcademicAffairsCodeMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorAcademicAffairsCodeMng.grid01.scrollRowIntoView((items.length - (supervisorAcademicAffairsCodeMng.pagination01._options.itemsPerPage * (supervisorAcademicAffairsCodeMng.pagination01._getLastPage() - 1))) - 1);
			supervisorAcademicAffairsCodeMng.grid01.setActiveCell((supervisorAcademicAffairsCodeMng.dataView01.items.length - (supervisorAcademicAffairsCodeMng.pagination01._options.itemsPerPage * (supervisorAcademicAffairsCodeMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / supervisorAcademicAffairsCodeMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % supervisorAcademicAffairsCodeMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				supervisorAcademicAffairsCodeMng.pagination01.movePageTo(activePage);
				
				// 학사력 코드
				if (items[i].haksaryeokYuhyeong == null || items[i].haksaryeokYuhyeong.trim() === "") {
					warningModal.show("확인", "학사력 코드를 입력 하십시오.");
					supervisorAcademicAffairsCodeMng.grid01.scrollRowIntoView(activeRow);
					supervisorAcademicAffairsCodeMng.grid01.setActiveCell(activeRow, 3);
					return false;
				}
				// 학사력 명칭
				if (items[i].haksaryeokNm == null || items[i].haksaryeokNm.trim() === "") {
					warningModal.show("확인", "학사력 명칭을 입력 하십시오.");
					supervisorAcademicAffairsCodeMng.grid01.scrollRowIntoView(activeRow);
					supervisorAcademicAffairsCodeMng.grid01.setActiveCell(activeRow, 4);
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
		if (supervisorAcademicAffairsCodeMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("학사력리스트", supervisorAcademicAffairsCodeMng.grid01.getColumns(), supervisorAcademicAffairsCodeMng.dataView01.getItems(), supervisorAcademicAffairsCodeMng.menuInfo);
		}
	},
	
	//---------------------------------------------------
	// 검색조건: 업무구분 select 설정
	//---------------------------------------------------
	setSysGb : function() {
	    $('#supervisorAcademicAffairsCodeMng').find('#s_sysGb').setCommonCodeList({
	         codeLvl     : '1'
			,callbackFunc: supervisorAcademicAffairsCodeMng.setSysGbCallback
	    });
	},
	setSysGbCallback : function() {
		// 첫번째 선택
		$('#supervisorAcademicAffairsCodeMng').find('#s_sysGb').prop("selectedIndex", 0).trigger("change");
	},

	//---------------------------------------------------
	// 검색조건: 상세업무 select 설정
	//---------------------------------------------------
	setEopmuGb : function() {
	    $('#supervisorAcademicAffairsCodeMng').find('#s_eopmuGb').setCommonCodeList({
	         codeLvl     : '2'
	        ,daeCd       : $('#supervisorAcademicAffairsCodeMng').find("#s_sysGb").val()
			,callbackFunc: supervisorAcademicAffairsCodeMng.setEopmuGbCallback
		});
	},
	setEopmuGbCallback : function() {
		// 첫번째 선택
		$('#supervisorAcademicAffairsCodeMng').find('#s_eopmuGb').prop("selectedIndex", 0).trigger("change");
	},
};
</script>
