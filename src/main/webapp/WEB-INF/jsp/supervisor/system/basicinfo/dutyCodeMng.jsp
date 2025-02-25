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

<div class="page-content" id="supervisorDutyCodeMng" style="padding: 10px 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_bojikGb" id="s_bojikGb" title="직책구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="직책명 입력..." name="s_bojikNm" id="s_bojikNm" title="직책명 입력" />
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
					<div class="ms-1">직책코드 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supervisorDutyCodeMng-myContainer01">
					<div id="supervisorDutyCodeMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supervisorDutyCodeMng-pagination01" class="tui-pagination"></div>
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
	supervisorDutyCodeMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 직책구분
	supervisorDutyCodeMng.setBojikGb();

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	supervisorDutyCodeMng.bojikGbList = ${bojikGbList};

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorDutyCodeMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#supervisorDutyCodeMng").find("#btnSelect01").on("click", function() {
		supervisorDutyCodeMng.selectList01();
	});
	// 엑셀
	$("#supervisorDutyCodeMng").find("#btnExcel01").on("click", function() {
		supervisorDutyCodeMng.excel01();
	});
	// 신규
	$("#supervisorDutyCodeMng").find("#btnAdd01").on("click", function() {
		supervisorDutyCodeMng.rowAdd01();
	});
	// 저장
	$("#supervisorDutyCodeMng").find("#btnSave01").on("click", function() {
		supervisorDutyCodeMng.dataSave01();
	});
	// 삭제
	$("#supervisorDutyCodeMng").find("#btnDelete01").on("click", function() {
		supervisorDutyCodeMng.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supervisorDutyCodeMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorDutyCodeMng = {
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
	bojikGbList : [],
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supervisorDutyCodeMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorDutyCodeMng.dataView01) supervisorDutyCodeMng.dataView01.destroy();
		if (supervisorDutyCodeMng.grid01) supervisorDutyCodeMng.grid01.destroy();

		supervisorDutyCodeMng.columns01 = [
		  	{id: "no"			,name: "No."		,field: "no"			,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "bojikCd"		,name: "직책코드"		,field: "bojikCd"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "bojikNm"		,name: "직책명"		,field: "bojikNm"		,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "bojikGb"		,name: "직책구분"		,field: "bojikGb"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: true		,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: supervisorDutyCodeMng.bojikGbList	},
		  	{id: "sort"			,name: "정렬순서"		,field: "sort"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: true		,editor: Slick.Editors.Integer	},
		  	{id: "sayongYn"		,name: "사용여부"		,field: "sayongYn"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "bigo"			,name: "비고"			,field: "bigo"			,minWidth: 400	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorDutyCodeMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorDutyCodeMng.grid01 = new Slick.Grid("#supervisorDutyCodeMng-myGrid01", supervisorDutyCodeMng.dataView01, supervisorDutyCodeMng.columns01, supervisorDutyCodeMng.options01);
		supervisorDutyCodeMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorDutyCodeMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorDutyCodeMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorDutyCodeMng.grid01.registerPlugin(supervisorDutyCodeMng.resizer01);
	  	
	  	// 페이징 처리
	    supervisorDutyCodeMng.pagination01 = new tui.Pagination('#supervisorDutyCodeMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supervisorDutyCodeMng.dataView01.setPagingOptions({ pageSize: 20 });
	    supervisorDutyCodeMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supervisorDutyCodeMng.grid01.getEditController().commitCurrentEdit();
			supervisorDutyCodeMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#supervisorDutyCodeMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorDutyCodeMng.createHeaderRow01) supervisorDutyCodeMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorDutyCodeMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorDutyCodeMng.grid01.updateRowCount();
			supervisorDutyCodeMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorDutyCodeMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supervisorDutyCodeMng.pagination01.reset(args.itemCount);
		});
		
		supervisorDutyCodeMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorDutyCodeMng.grid01.invalidateRows(args.rows);
			supervisorDutyCodeMng.grid01.render();
		});
		
		supervisorDutyCodeMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorDutyCodeMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supervisorDutyCodeMng.pagination01.movePageTo(1);
		});

		supervisorDutyCodeMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supervisorDutyCodeMng.pagination01.getCurrentPage();
			var activeRow = supervisorDutyCodeMng.grid01.activeRow + (supervisorDutyCodeMng.pagination01._options.itemsPerPage * (supervisorDutyCodeMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supervisorDutyCodeMng.dataView01.items[activeRow].stat = "U";
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/basicinfo/dutyCodeMng/selectDutyCodeList.do",
			data : {
				s_bojikGb: $("#supervisorDutyCodeMng").find("#s_bojikGb").val(),
				s_bojikNm: $("#supervisorDutyCodeMng").find("#s_bojikNm").val(),
			},
			success : supervisorDutyCodeMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorDutyCodeMng.initGrid01();
		
		supervisorDutyCodeMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorDutyCodeMng.data01.length; i++){
			supervisorDutyCodeMng.data01[i].stat 	= "R";
			supervisorDutyCodeMng.data01[i].id 		= "id_" + i;
			supervisorDutyCodeMng.data01[i].no 		= i + 1;
			supervisorDutyCodeMng.data01[i].sort 	= (supervisorDutyCodeMng.data01[i].sort) ? supervisorDutyCodeMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorDutyCodeMng.dataView01.beginUpdate();
		supervisorDutyCodeMng.dataView01.setItems(supervisorDutyCodeMng.data01);
		supervisorDutyCodeMng.dataView01.endUpdate();
		
		supervisorDutyCodeMng.grid01.setFocus();
		supervisorDutyCodeMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		supervisorDutyCodeMng.grid01.getEditController().commitCurrentEdit();

		var item = {
				stat	: "C",
				id		: "id_" + (new Date()).getTime(),
				sayongYn: "Y",
				bojikCd	: "자동생성",
				};
		supervisorDutyCodeMng.dataView01.beginUpdate();
		supervisorDutyCodeMng.dataView01.addItem(item);
		supervisorDutyCodeMng.dataView01.endUpdate();
		
		supervisorDutyCodeMng.grid01.setFocus();
		supervisorDutyCodeMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		supervisorDutyCodeMng.pagination01.reset(supervisorDutyCodeMng.dataView01.items.length);
		supervisorDutyCodeMng.dataView01.setPagingOptions({ pageNum: supervisorDutyCodeMng.pagination01._getLastPage() - 1 });
		supervisorDutyCodeMng.pagination01.movePageTo(supervisorDutyCodeMng.pagination01._getLastPage());
		supervisorDutyCodeMng.grid01.scrollRowIntoView((supervisorDutyCodeMng.dataView01.items.length - (supervisorDutyCodeMng.pagination01._options.itemsPerPage * (supervisorDutyCodeMng.pagination01._getLastPage() - 1))) - 1);
		supervisorDutyCodeMng.grid01.setActiveCell((supervisorDutyCodeMng.dataView01.items.length - (supervisorDutyCodeMng.pagination01._options.itemsPerPage * (supervisorDutyCodeMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supervisorDutyCodeMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorDutyCodeMng.grid01.activeRow === undefined || supervisorDutyCodeMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorDutyCodeMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supervisorDutyCodeMng.pagination01.getCurrentPage();
			var activeRow = supervisorDutyCodeMng.grid01.activeRow + (supervisorDutyCodeMng.pagination01._options.itemsPerPage * (supervisorDutyCodeMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (supervisorDutyCodeMng.grid01.data.items[activeRow].stat == "C") {
				supervisorDutyCodeMng.dataView01.deleteItem(supervisorDutyCodeMng.grid01.data.items[activeRow].id);
				supervisorDutyCodeMng.grid01.invalidate();
				supervisorDutyCodeMng.pagination01.reset(supervisorDutyCodeMng.grid01.data.items.length);
				supervisorDutyCodeMng.pagination01.movePageTo(activePage);
				return;
			}
			
			// 사용중 코드 확인
			if (supervisorDutyCodeMng.grid01.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 직책코드는 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supervisorDutyCodeMng.grid01.data.items[activeRow].bojikNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/basicinfo/dutyCodeMng/deleteDutyCode.do",
					data : supervisorDutyCodeMng.grid01.data.items[activeRow],
					success : supervisorDutyCodeMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorDutyCodeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		supervisorDutyCodeMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!supervisorDutyCodeMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/dutyCodeMng/saveDutyCode.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorDutyCodeMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorDutyCodeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = supervisorDutyCodeMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorDutyCodeMng.grid01.scrollRowIntoView((items.length - (supervisorDutyCodeMng.pagination01._options.itemsPerPage * (supervisorDutyCodeMng.pagination01._getLastPage() - 1))) - 1);
			supervisorDutyCodeMng.grid01.setActiveCell((supervisorDutyCodeMng.dataView01.items.length - (supervisorDutyCodeMng.pagination01._options.itemsPerPage * (supervisorDutyCodeMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / supervisorDutyCodeMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % supervisorDutyCodeMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				supervisorDutyCodeMng.pagination01.movePageTo(activePage);
				
				// 직책명
				if (items[i].bojikNm == null || items[i].bojikNm.trim() === "") {
					warningModal.show("확인", "직책명을 입력 하십시오.");
					supervisorDutyCodeMng.grid01.scrollRowIntoView(activeRow);
					supervisorDutyCodeMng.grid01.setActiveCell(activeRow, 2);
					return false;
				}
				// 직책구분
				if (items[i].bojikGb == null || items[i].bojikGb === "") {
					warningModal.show("확인", "직책구분을 선택 하십시오.");
					businessMng.grid01.scrollRowIntoView(activeRow);
					businessMng.grid01.setActiveCell(activeRow, 3);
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
		if (supervisorDutyCodeMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("직책리스트", supervisorDutyCodeMng.grid01.getColumns(), supervisorDutyCodeMng.dataView01.getItems(), supervisorDutyCodeMng.menuInfo);
		}
	},
	
	//---------------------------------------------------
	// 검색조건: 보직구분 SelectBox 설정
	//---------------------------------------------------
	setBojikGb : function() {
	    $('#supervisorDutyCodeMng').find('#s_bojikGb').setCommonCodeList({
	         daeCd       : 'CS030'
	        ,sayongYn    : 'Y'
	        ,optionLabel : '전체'
			,callbackFunc: supervisorDutyCodeMng.setBojikGbCallback
	    });
	},
	setBojikGbCallback : function() {
	},
};
</script>
