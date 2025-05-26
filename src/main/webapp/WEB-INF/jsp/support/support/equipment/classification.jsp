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

<div class="page-content" id="supportClassification" style="padding: 0.25rem 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_jangbiGb" id="s_jangbiGb" title="장비구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="분류명 입력..." name="s_name" id="s_name" title="분류명 입력" />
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
					<div class="ms-1">교육장비/교보재 분류 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supportClassification-myContainer01">
					<div id="supportClassification-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supportClassification-pagination01" class="tui-pagination"></div>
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
	supportClassification.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 장비구분
    $('#supportClassification').find('#s_jangbiGb').setCommonCodeList({
	     daeCd       : 'ES020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "장비구분 선택"
	});

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	supportClassification.jangbiGbList = ${jangbiGbList};	// 장비구분

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supportClassification.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#supportClassification").find("#btnSelect01").on("click", function() {
		supportClassification.selectList01();
	});
	// 신규
	$("#supportClassification").find("#btnAdd01").on("click", function() {
		supportClassification.rowAdd01();
	});
	// 저장
	$("#supportClassification").find("#btnSave01").on("click", function() {
		supportClassification.dataSave01();
	});
	// 삭제
	$("#supportClassification").find("#btnDelete01").on("click", function() {
		supportClassification.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supportClassification.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supportClassification = {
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
	jangbiGbList : [],
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supportClassification.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supportClassification.dataView01) supportClassification.dataView01.destroy();
		if (supportClassification.grid01) supportClassification.grid01.destroy();

		supportClassification.columns01 = [
		  	{id: "no"				,name: "No."		,field: "no"			,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "jangbiGb"			,name: "*장비구분"		,field: "jangbiGb"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: supportClassification.jangbiGbList	},
		  	{id: "jangbiBunryuCd"	,name: "분류코드"		,field: "jangbiBunryuCd",minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jangbiBunryuNm"	,name: "*교보재 분류명"	,field: "jangbiBunryuNm",minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "sayongYn"			,name: "사용여부"		,field: "sayongYn"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "bigo"				,name: "비고"			,field: "bigo"			,minWidth: 500	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		supportClassification.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supportClassification.grid01 = new Slick.Grid("#supportClassification-myGrid01", supportClassification.dataView01, supportClassification.columns01, supportClassification.options01);
		supportClassification.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supportClassification.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supportClassification-myContainer01', // DOM element selector, can be an ID or a class name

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
		supportClassification.grid01.registerPlugin(supportClassification.resizer01);
	  	
	  	// 페이징 처리
	    supportClassification.pagination01 = new tui.Pagination('#supportClassification-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supportClassification.dataView01.setPagingOptions({ pageSize: 20 });
	    supportClassification.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supportClassification.grid01.getEditController().commitCurrentEdit();
			supportClassification.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#supportClassification').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportClassification.createHeaderRow01) supportClassification.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportClassification.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supportClassification.grid01.updateRowCount();
			supportClassification.grid01.render();
			
			// 총 건수 표시
			$('#supportClassification').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supportClassification.pagination01.reset(args.itemCount);
		});
		
		supportClassification.dataView01.onRowsChanged.subscribe(function (e, args) {
			supportClassification.grid01.invalidateRows(args.rows);
			supportClassification.grid01.render();
		});
		
		supportClassification.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportClassification.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supportClassification.pagination01.movePageTo(1);
		});

		supportClassification.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supportClassification.pagination01.getCurrentPage();
			var activeRow = supportClassification.grid01.activeRow + (supportClassification.pagination01._options.itemsPerPage * (supportClassification.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supportClassification.dataView01.items[activeRow].stat = "U";
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/equipment/classification/selectClassificationList.do",
			data : {
				s_jangbiGb	: $("#supportClassification").find("#s_jangbiGb").val(),
				s_name		: $("#supportClassification").find("#s_name").val(),
			},
			success : supportClassification.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supportClassification.initGrid01();
		
		supportClassification.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportClassification.data01.length; i++){
			supportClassification.data01[i].stat 	= "R";
			supportClassification.data01[i].id 		= "id_" + i;
			supportClassification.data01[i].no 		= i + 1;
			supportClassification.data01[i].sort 	= (supportClassification.data01[i].sort) ? supportClassification.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supportClassification.dataView01.beginUpdate();
		supportClassification.dataView01.setItems(supportClassification.data01);
		supportClassification.dataView01.endUpdate();
		
		supportClassification.grid01.setFocus();
		supportClassification.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		supportClassification.grid01.getEditController().commitCurrentEdit();

		var item = {
				stat			: "C",
				id				: "id_" + (new Date()).getTime(),
				sayongYn		: "Y",
				jangbiBunryuCd	: "자동생성",
				};
		supportClassification.dataView01.beginUpdate();
		supportClassification.dataView01.addItem(item);
		supportClassification.dataView01.endUpdate();
		
		supportClassification.grid01.setFocus();
		supportClassification.grid01.invalidate();
		
		// 마지막 페이지로 이동
		supportClassification.pagination01.reset(supportClassification.dataView01.items.length);
		supportClassification.dataView01.setPagingOptions({ pageNum: supportClassification.pagination01._getLastPage() - 1 });
		supportClassification.pagination01.movePageTo(supportClassification.pagination01._getLastPage());
		supportClassification.grid01.scrollRowIntoView((supportClassification.dataView01.items.length - (supportClassification.pagination01._options.itemsPerPage * (supportClassification.pagination01._getLastPage() - 1))) - 1);
		supportClassification.grid01.setActiveCell((supportClassification.dataView01.items.length - (supportClassification.pagination01._options.itemsPerPage * (supportClassification.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supportClassification.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supportClassification.grid01.activeRow === undefined || supportClassification.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supportClassification.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supportClassification.pagination01.getCurrentPage();
			var activeRow = supportClassification.grid01.activeRow + (supportClassification.pagination01._options.itemsPerPage * (supportClassification.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (supportClassification.grid01.data.items[activeRow].stat == "C") {
				supportClassification.dataView01.deleteItem(supportClassification.grid01.data.items[activeRow].id);
				supportClassification.grid01.invalidate();
				supportClassification.pagination01.reset(supportClassification.grid01.data.items.length);
				supportClassification.pagination01.movePageTo(activePage);
				return;
			}
			
			// 사용중 코드 확인
			if (supportClassification.grid01.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 장비분류코드는 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supportClassification.grid01.data.items[activeRow].jangbiBunryuNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/support/support/equipment/classification/deleteClassification.do",
					data : supportClassification.grid01.data.items[activeRow],
					success : supportClassification.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supportClassification.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		supportClassification.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!supportClassification.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		
		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/support/support/equipment/classification/saveClassification.do",
				data : {"dataList": JSON.stringify(data)},
				success : supportClassification.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supportClassification.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = supportClassification.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			supportClassification.grid01.scrollRowIntoView((items.length - (supportClassification.pagination01._options.itemsPerPage * (supportClassification.pagination01._getLastPage() - 1))) - 1);
			supportClassification.grid01.setActiveCell((supportClassification.dataView01.items.length - (supportClassification.pagination01._options.itemsPerPage * (supportClassification.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / supportClassification.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % supportClassification.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				supportClassification.pagination01.movePageTo(activePage);
				
				// 장비구분
				if (items[i].jangbiGb == null || items[i].jangbiGb === "") {
					warningModal.show("확인", "장비구분을 선택 하십시오.");
					supportClassification.grid01.scrollRowIntoView(activeRow);
					supportClassification.grid01.setActiveCell(activeRow, 1);
					return false;
				}
				// 장비분류명
				if (items[i].jangbiBunryuNm == null || items[i].jangbiBunryuNm.trim() === "") {
					warningModal.show("확인", "장비분류명을 입력 하십시오.");
					supportClassification.grid01.scrollRowIntoView(activeRow);
					supportClassification.grid01.setActiveCell(activeRow, 3);
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},
};
</script>
