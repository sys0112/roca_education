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

<div class="page-content" id="supervisorOrganizationMng" style="padding: 10px 3px 3px 3px">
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
					<input type="text" class="form-control form-control-sm" placeholder="부서명 입력..." name="s_buseoNm" id="s_buseoNm" title="부서명 입력" />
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
			<div class="row">
				<div class="col-sm-3">
					<div class="row align-items-center mb-2" style="height: 32px;">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">부서 리스트</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="supervisorOrganizationMng-myContainer01">
							<div id="supervisorOrganizationMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-9">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">부서 상세내역</div>
						</div>
						<div class="col-sm-5 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd02"><i class="bx bx-book-add"></i>신규</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-eraser"></i>삭제</button>									
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="row">
							<div class="col-sm-12" id="supervisorOrganizationMng-myContainer02">
								<div id="supervisorOrganizationMng-myGrid02" class="slick-container alpine-theme"></div>
							</div>
						</div>
					</div>
					<!-- 그리드와 동기화할 폼 영역 -->
					<div class="row align-items-center" id="detailArea">
						<form class="col-sm-12" name="detailForm" id="detailForm">
							<input type="hidden" name="id" id="id" />
							<input type="hidden" name="stat" id="stat" />
							<!-- SQL 모든 컬럼 존재해야 함 -->
							<input type="hidden" name="orgSangwiBuseo" id="orgSangwiBuseo" />
							<table class="table table-bordered border-secondary-subtle text-center align-middle">
								<tr>
									<td class="table-primary">부서구분</td>
									<td>
										<select class="form-select form-select-sm" name="buseoGb" id="buseoGb" onChange="supervisorOrganizationMng.formDataToGrid();"></select>
									</td>
									<td class="table-primary">*부서코드</td>
									<td>
										<input class="form-control form-control-sm" name="buseoCd" id="buseoCd" onChange="supervisorOrganizationMng.formDataToGrid();" />
									</td>
									<td class="table-primary">설치일자</td>
									<td>
										<input type="text" class="form-control form-control-sm flatpickr date-num" name="seolchiDt" id="seolchiDt" onChange="supervisorOrganizationMng.formDataToGrid();" />
									</td>
									<td class="table-primary">폐지일자</td>
									<td>
										<input type="text" class="form-control form-control-sm flatpickr date-num" name="pyejiDt" id="pyejiDt" onChange="supervisorOrganizationMng.formDataToGrid();" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">*한글부서명</td>
									<td colspan="3">
										<input class="form-control form-control-sm" name="buseoNm" id="buseoNm" onChange="supervisorOrganizationMng.formDataToGrid();" />
									</td>
									<td class="table-primary">한글약어명</td>
									<td>
										<input class="form-control form-control-sm" name="buseoYakeoNm" id="buseoYakeoNm" onChange="supervisorOrganizationMng.formDataToGrid();" />
									</td>
									<td class="table-primary">*사용여부</td>
									<td>
										<select class="form-select form-select-sm" name="sayongYn" id="sayongYn" onChange="supervisorOrganizationMng.formDataToGrid();">
											<option value="Y">사용</option>
											<option value="N">미사용</option>
										</select>
									</td>
								</tr>
								<tr>
									<td class="table-primary">영문부서명</td>
									<td colspan="3">
										<input class="form-control form-control-sm" name="buseoEnm" id=buseoEnm onChange="supervisorOrganizationMng.formDataToGrid();" />
									</td>
									<td class="table-primary">영문약어명</td>
									<td>
										<input class="form-control form-control-sm" name="buseoYakeoEnm" id="buseoYakeoEnm" onChange="supervisorOrganizationMng.formDataToGrid();" />
									</td>
									<td class="table-primary">*코드레벨</td>
									<td>
										<select class="form-select form-select-sm" name="codeLvl" id="codeLvl" onChange="supervisorOrganizationMng.formDataToGrid();">
											<option value="0">0레벨</option>
											<option value="1">1레벨</option>
											<option value="2">2레벨</option>
											<option value="3">3레벨</option>
											<option value="4">4레벨</option>
											<option value="5">5레벨</option>
										</select>
									</td>
								</tr>
								<tr>
									<td class="table-primary">*상위부서</td>
									<td colspan="3" class="text-start">
										<input class="form-control form-control-sm w-25 d-inline" name="sangwiBuseo" id="sangwiBuseo" onChange="supervisorOrganizationMng.formDataToGrid();" readonly />
										<button type="button" class="font-14 btn btn-outline-info px-1" style="padding-top: 4px; padding-bottom: 4px;" name="btnSearchOrganization" id="btnSearchOrganization">검색</button>
										<input class="form-control form-control-sm w-auto d-inline" name="sangwiBuseoNm" id="sangwiBuseoNm" onChange="supervisorOrganizationMng.formDataToGrid();" readonly />
									</td>
									<td class="table-primary">교정구분</td>
									<td>
										<select class="form-select form-select-sm" name="gyojeongGb" id="gyojeongGb" onChange="supervisorOrganizationMng.formDataToGrid();"></select>
									</td>
									<td class="table-primary">정렬순서</td>
									<td>
										<input class="form-control form-control-sm only-num" name="sort" id="sort" onChange="supervisorOrganizationMng.formDataToGrid();" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">비고</td>
									<td colspan="7">
										<input class="form-control form-control-sm" name="bigo" id="bigo" onChange="supervisorOrganizationMng.formDataToGrid();" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">최종변경자</td>
									<td colspan="3">
										<input class="form-control form-control-sm w-auto" name="updateId" id="updateId" onChange="supervisorOrganizationMng.formDataToGrid();" readonly />
									</td>
									<td class="table-primary">최종변경일</td>
									<td colspan="3">
										<input type="text" class="form-control form-control-sm w-auto" name="updateDt" id="updateDt" onChange="supervisorOrganizationMng.formDataToGrid();" readonly />
									</td>
								</tr>
							</table>
						</form>
					</div>
				</div>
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
	supervisorOrganizationMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	// 부서구분
    $('#supervisorOrganizationMng').find('#detailForm').find('#buseoGb').setCommonCodeList({
         codeLvl     : '4'
        ,daeCd       : 'CS300'
        ,sayongYn    : 'Y'
      	,optionLabel : '-선택-'
	});
	// 교정구분
    $('#supervisorOrganizationMng').find('#detailForm').find('#gyojeongGb').setCommonCodeList({
         codeLvl     : '4'
        ,daeCd       : 'CS290'
        ,sayongYn    : 'Y'
      	,optionLabel : '-선택-'
	});
	
	//---------------------------------------------------
	// Form flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#supervisorOrganizationMng').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorOrganizationMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$('#supervisorOrganizationMng').find("#btnSelect01").on("click", function() {
		supervisorOrganizationMng.selectList01();
	});
	// 엑셀
	$('#supervisorOrganizationMng').find("#btnExcel01").on("click", function() {
		supervisorOrganizationMng.excel01();
	});
	// 신규
	$('#supervisorOrganizationMng').find("#btnAdd02").on("click", function() {
		supervisorOrganizationMng.rowAdd02();
	});
	// 저장
	$('#supervisorOrganizationMng').find("#btnSave02").on("click", function() {
		supervisorOrganizationMng.dataSave02();
	});
	// 삭제
	$('#supervisorOrganizationMng').find("#btnDelete02").on("click", function() {
		supervisorOrganizationMng.rowDelete02();
	});
	// 부서검색
	$('#supervisorOrganizationMng').find("#btnSearchOrganization").on("click", function() {
		supervisorOrganizationMng.searchOrganization();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supervisorOrganizationMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorOrganizationMng = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	resizer02 : null,
	grid01 : null,
	grid02 : null,
	dataView01 : null,
	dataView02 : null,
	data01 : {},
	data02 : {},
	columns01 : [],
	columns02 : [],
	options01 : {
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		//createPreHeaderPanel: true,	// 헤더 grouping 사용하는 경우 true (default: false)
	    //showPreHeaderPanel: true,		// 단일행 헤더 grouping 사용인 경우 false, 2개행 헤더인 경우 true (default: false)
	    //preHeaderPanelHeight: 30,		// 2개행 헤더 사용하는 경우 상단 행 높이
	},
	options02 : {
		editable: false,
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

	  	value = value.replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;");
	  	var spacer = "<span style='display:inline-block;height:1px;width:" + (15 * (dataContext["codeLvl"])) + "px'></span>";
	  	var idx = supervisorOrganizationMng.dataView01.getIdxById(dataContext.id);
	  	if (supervisorOrganizationMng.data01[idx + 1] && supervisorOrganizationMng.data01[idx + 1].codeLvl > supervisorOrganizationMng.data01[idx].codeLvl) {
	    	if (dataContext._collapsed) {
	      		return spacer + " <span class='toggleMenu sgi sgi-plus-box-outline'></span>&nbsp;" + value;
	    	} else {
	      		return spacer + " <span class='toggleMenu sgi sgi-minus-box-outline'></span>&nbsp;" + value;
	    	}
	  	} else {
	    	return spacer + " <span class='toggleMenu'></span>&nbsp;" + value;
	  	}
	},
	TaskNameFormatter02 : function (row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

		value = value.replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;");
	  	var spacer = "<span style='display:inline-block;height:1px;width:" + (15 * (dataContext["codeLvl"])) + "px'></span>";
	  	var idx = supervisorOrganizationMng.dataView02.getIdxById(dataContext.id);
	  	if (supervisorOrganizationMng.data02[idx + 1] && supervisorOrganizationMng.data02[idx + 1].codeLvl > supervisorOrganizationMng.data02[idx].codeLvl) {
	    	if (dataContext._collapsed) {
	      		return spacer + " <span class='toggleMenu sgi sgi-plus-box-outline'></span>&nbsp;" + value;
	    	} else {
	      		return spacer + " <span class='toggleMenu sgi sgi-minus-box-outline'></span>&nbsp;" + value;
	    	}
	  	} else {
	    	return spacer + " <span class='toggleMenu'></span>&nbsp;" + value;
	  	}
	},
	
	//---------------------------------------------------
	// Filter 함수
	//---------------------------------------------------
	myFilter01 : function(item) {
	  	if (typeof item.sangwiBuseo != -1 && item.sangwiBuseo != "") {
	    	var parent = supervisorOrganizationMng.data01[parentIdx(supervisorOrganizationMng.data01, "buseoCd", item.sangwiBuseo)];

	    	while (parent) {
	      		if (parent._collapsed) {
	       			return false;
	      		}

	      		parent = supervisorOrganizationMng.data01[parentIdx(supervisorOrganizationMng.data01, "buseoCd", parent.sangwiBuseo)];
	    	}
	  	}

	  	return true;
	},
	myFilter02 : function(item) {
	  	if (typeof item.sangwiBuseo != -1 && item.sangwiBuseo != "") {
	    	var parent = supervisorOrganizationMng.data02[parentIdx(supervisorOrganizationMng.data02, "buseoCd", item.sangwiBuseo)];

	    	while (parent) {
	      		if (parent._collapsed) {
	       			return false;
	      		}

	      		parent = supervisorOrganizationMng.data02[parentIdx(supervisorOrganizationMng.data02, "buseoCd", parent.sangwiBuseo)];
	    	}
	  	}

	  	return true;
	},
	
	//---------------------------------------------------
	// Form 요소 변경사항 그리드에 반영
	//---------------------------------------------------
	formDataToGrid : function() {
		// 해당 데이터의 stat="R" 이면 "U"로 변경
		if ($('#supervisorOrganizationMng').find('#detailForm').find('#stat').val() == "R") $('#supervisorOrganizationMng').find('#detailForm').find('#stat').val('U');

		supervisorOrganizationMng.dataView02.updateItem($('#supervisorOrganizationMng').find('#detailForm').find('#id').val() , $('#supervisorOrganizationMng').find('#detailForm').serializeFormData());
		supervisorOrganizationMng.grid02.render();
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supervisorOrganizationMng.initGrid01();
		supervisorOrganizationMng.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorOrganizationMng.dataView01) supervisorOrganizationMng.dataView01.destroy();
		if (supervisorOrganizationMng.grid01) supervisorOrganizationMng.grid01.destroy();

		supervisorOrganizationMng.columns01 = [
		  	{id: "buseoNm"	,name: "부서명"	,field: "buseoNm"	,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text		,formatter: supervisorOrganizationMng.TaskNameFormatter01},
		  	{id: "sayongYn"	,name: "사용여부"	,field: "sayongYn"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorOrganizationMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorOrganizationMng.grid01 = new Slick.Grid("#supervisorOrganizationMng-myGrid01", supervisorOrganizationMng.dataView01, supervisorOrganizationMng.columns01, supervisorOrganizationMng.options01);
		supervisorOrganizationMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorOrganizationMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorOrganizationMng-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 30,  // defaults to 20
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
		supervisorOrganizationMng.grid01.registerPlugin(supervisorOrganizationMng.resizer01);
	  	
		// 총 건수 초기화
	    $('#supervisorOrganizationMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorOrganizationMng.createHeaderRow01) supervisorOrganizationMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorOrganizationMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorOrganizationMng.grid01.updateRowCount();
			supervisorOrganizationMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorOrganizationMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		supervisorOrganizationMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorOrganizationMng.grid01.invalidateRows(args.rows);
			supervisorOrganizationMng.grid01.render();
		});
		
		supervisorOrganizationMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorOrganizationMng.dataView01.sort(comparer, args.sortAsc);
		});

		supervisorOrganizationMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorOrganizationMng.dataView01.items[args.row].stat = "U";
		});
		
		supervisorOrganizationMng.grid01.onClick.subscribe(function (e, args) {
	    	var item = supervisorOrganizationMng.dataView01.getItem(args.row);
		  	if (e.getNativeEvent().target.classList.contains("toggleMenu")) {
		    	if (item) {
		      		if (!item._collapsed) {
		        		item._collapsed = true;
		      		} else {
		        		item._collapsed = false;
		      		}

		      		supervisorOrganizationMng.dataView01.updateItem(item.id, item);
		    	}
		    	e.stopImmediatePropagation();
		  	} else {
		  	}
		});
		
		supervisorOrganizationMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = supervisorOrganizationMng.dataView01.getItem(args.rows[0]);
			
	    	// 부서 하위리스트 조회
			setTimeout(function() {
		    	supervisorOrganizationMng.selectList02(item);
			}, 100);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (supervisorOrganizationMng.dataView02) supervisorOrganizationMng.dataView02.destroy();
		if (supervisorOrganizationMng.grid02) supervisorOrganizationMng.grid02.destroy();

		supervisorOrganizationMng.columns02 = [
		  	{id: "buseoNm"		,name: "부서명"	,field: "buseoNm"		,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text		,formatter: supervisorOrganizationMng.TaskNameFormatter02	},
		  	{id: "buseoYakeoNm"	,name: "한글약어명",field: "buseoYakeoNm"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "buseoEnm"		,name: "영문부서명",field: "buseoEnm"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "buseoYakeoEnm",name: "영문약어명",field: "buseoYakeoEnm"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "sangwiBuseo"	,name: "상위부서"	,field: "sangwiBuseo"	,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "buseoCd"		,name: "부서코드"	,field: "buseoCd"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "sort"			,name: "정렬순서"	,field: "sort"			,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "sayongYn"		,name: "사용여부"	,field: "sayongYn"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox	},
		  	{id: "seolchiDt"	,name: "설치일자"	,field: "seolchiDt"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr	},
		  	{id: "pyejiDt"		,name: "폐지일자"	,field: "pyejiDt"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr	},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorOrganizationMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorOrganizationMng.grid02 = new Slick.Grid("#supervisorOrganizationMng-myGrid02", supervisorOrganizationMng.dataView02, supervisorOrganizationMng.columns02, supervisorOrganizationMng.options02);
		supervisorOrganizationMng.grid02.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#supervisorOrganizationMng').find('#detailArea').height();
		supervisorOrganizationMng.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#supervisorOrganizationMng-myContainer02', // DOM element selector, can be an ID or a class name
		
		     // optionally define some padding and dimensions
		     rightPadding: 0,    // defaults to 0
		     bottomPadding: 23 + detailAreaHeight,  // defaults to 20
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
		supervisorOrganizationMng.grid02.registerPlugin(supervisorOrganizationMng.resizer02);
		
		// 총 건수 초기화
	    $('#supervisorOrganizationMng').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorOrganizationMng.createHeaderRow02) supervisorOrganizationMng.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorOrganizationMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorOrganizationMng.grid02.updateRowCount();
			supervisorOrganizationMng.grid02.render();
			
			// 총 건수 표시
			$('#supervisorOrganizationMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		supervisorOrganizationMng.dataView02.onRowsChanged.subscribe(function (e, args) {
			supervisorOrganizationMng.grid02.invalidateRows(args.rows);
			supervisorOrganizationMng.grid02.render();
		});
		
		supervisorOrganizationMng.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorOrganizationMng.dataView02.sort(comparer, args.sortAsc);
		});

		supervisorOrganizationMng.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorOrganizationMng.dataView02.items[args.row].stat = "U";
		});
		
		supervisorOrganizationMng.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = supervisorOrganizationMng.dataView02.getItem(args.rows[0]);
			
	    	// 부서 하위리스트 조회
			// 현재 Row의 상세정보 표출
			$('#supervisorOrganizationMng').find('#detailForm').setDataToForm(item);
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/organizationMng/selectBuseoList.do",
				data : {
					s_buseoNm: $('#supervisorOrganizationMng').find("#s_buseoNm").val(),
				},
				success : supervisorOrganizationMng.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorOrganizationMng.initGrid01();
		
		supervisorOrganizationMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorOrganizationMng.data01.length; i++){
			supervisorOrganizationMng.data01[i].stat 	= "R";
			supervisorOrganizationMng.data01[i].id 		= "id_" + i;
			supervisorOrganizationMng.data01[i].no 		= i + 1;
			supervisorOrganizationMng.data01[i].sort 	= (supervisorOrganizationMng.data01[i].sort) ? supervisorOrganizationMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorOrganizationMng.dataView01.beginUpdate();
		supervisorOrganizationMng.dataView01.setItems(supervisorOrganizationMng.data01);
		supervisorOrganizationMng.dataView01.setFilter(supervisorOrganizationMng.myFilter01);
		supervisorOrganizationMng.dataView01.endUpdate();
		
		supervisorOrganizationMng.grid01.setFocus();
		supervisorOrganizationMng.grid01.invalidate();
		
		// 첫번째 Row 선택
		supervisorOrganizationMng.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/organizationMng/selectBuseoDetailList.do",
				data : item,
				success : supervisorOrganizationMng.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorOrganizationMng.initGrid02();
		
		supervisorOrganizationMng.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorOrganizationMng.data02.length; i++){
			supervisorOrganizationMng.data02[i].stat 	= "R";
			supervisorOrganizationMng.data02[i].id 		= "id_" + i;
			supervisorOrganizationMng.data02[i].no 		= i + 1;
			supervisorOrganizationMng.data02[i].sort 	= (supervisorOrganizationMng.data02[i].sort) ? supervisorOrganizationMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorOrganizationMng.dataView02.beginUpdate();
		supervisorOrganizationMng.dataView02.setItems(supervisorOrganizationMng.data02);
		// 필터 설정된 dataView는 addItem 등 오류 발생함 (조회 그리드에만 사용해야 함)
		//supervisorOrganizationMng.dataView02.setFilter(supervisorOrganizationMng.myFilter02);
		supervisorOrganizationMng.dataView02.endUpdate();
		
		supervisorOrganizationMng.grid02.setFocus();
		supervisorOrganizationMng.grid02.invalidate();
		
		// 첫번째 Row 선택
		supervisorOrganizationMng.grid02.setActiveCell(0, 0);
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd02 : function() {
		var item = {
				stat			: "C",
				id				: "id_" + (new Date()).getTime(),
				sayongYn		: "Y",
				seolchiDt		: "${SYSDATE}",										// 오늘날짜
				sangwiBuseo		: supervisorOrganizationMng.data02[0].buseoCd,		// 상위부서코드(첫번째 Row의 부서코드)
				sangwiBuseoNm	: supervisorOrganizationMng.data02[0].buseoNm,		// 상위부서명(첫번째 Row의 부서명)
				codeLvl			: supervisorOrganizationMng.data02[0].codeLvl + 1,	// 코드레벨(첫번째 Row의 코드레벨+1)
				};
		supervisorOrganizationMng.dataView02.beginUpdate();
		supervisorOrganizationMng.dataView02.addItem(item);
		supervisorOrganizationMng.dataView02.endUpdate();

		supervisorOrganizationMng.grid02.setFocus();
		supervisorOrganizationMng.grid02.invalidate();
		
		// 마지막 Row로 이동
		supervisorOrganizationMng.grid02.scrollRowIntoView(supervisorOrganizationMng.dataView02.items.length - 1);
		supervisorOrganizationMng.grid02.setActiveCell(supervisorOrganizationMng.dataView02.items.length - 1, 0);
		
		// detailForm에 값 표출
		$('#supervisorOrganizationMng').find('#detailForm').setDataToForm(supervisorOrganizationMng.dataView02.items[supervisorOrganizationMng.dataView02.items.length - 1]);
		$('#supervisorOrganizationMng').find('#detailForm').find('#buseoCd').focus();
	},

	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete02 : function() {
		if (supervisorOrganizationMng.grid02.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorOrganizationMng.grid02.activeRow === undefined || supervisorOrganizationMng.grid02.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorOrganizationMng.grid02.getEditController().commitCurrentEdit();
			
			var activeRow = supervisorOrganizationMng.grid02.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (supervisorOrganizationMng.grid02.data.items[activeRow].stat == "C") {
				supervisorOrganizationMng.dataView02.deleteItem(supervisorOrganizationMng.grid02.data.items[activeRow].id);
				supervisorOrganizationMng.grid02.invalidate();

				// 활성 Row 데이터 detailForm에 값 표출
				if (activeRow == supervisorOrganizationMng.dataView02.items.length) activeRow--;
				supervisorOrganizationMng.grid02.scrollRowIntoView(activeRow);
				supervisorOrganizationMng.grid02.setActiveCell(activeRow, 0);
				$('#supervisorOrganizationMng').find('#detailForm').setDataToForm(supervisorOrganizationMng.dataView02.items[activeRow]);
				return;
			}
			
			// 사용중 코드 확인
			if (supervisorOrganizationMng.grid02.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 업무코드는 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supervisorOrganizationMng.grid02.data.items[activeRow].buseoNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/basicinfo/organizationMng/deleteOrganization.do",
					data : supervisorOrganizationMng.grid02.data.items[activeRow],
					success : supervisorOrganizationMng.deleteCallback02
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorOrganizationMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
		
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : function() {
		// 변경사항 반영
		supervisorOrganizationMng.grid02.getEditController().commitCurrentEdit();

		var data = [];
		if (!supervisorOrganizationMng.checkValid02(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/organizationMng/saveOrganization.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorOrganizationMng.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorOrganizationMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid02 : function(data) {
		var items = supervisorOrganizationMng.grid02.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorOrganizationMng.grid02.scrollRowIntoView(items.length - 1);
			supervisorOrganizationMng.grid02.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 부서코드
				if (items[i].buseoCd == null || items[i].buseoCd.trim() === "") {
					warningModal.show("확인", "부서코드를 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorOrganizationMng.grid02.scrollRowIntoView(i);
						supervisorOrganizationMng.grid02.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#supervisorOrganizationMng').find('#detailForm').setDataToForm(items[i]);
						$('#supervisorOrganizationMng').find('#detailForm').find('#buseoCd').focus();
					});
					return false;
				}
				// 한글부서명
				if (items[i].buseoNm == null || items[i].buseoNm.trim() === "") {
					warningModal.show("확인", "한글부서명을 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorOrganizationMng.grid02.scrollRowIntoView(i);
						supervisorOrganizationMng.grid02.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#supervisorOrganizationMng').find('#detailForm').setDataToForm(items[i]);
						$('#supervisorOrganizationMng').find('#detailForm').find('#buseoNm').focus();
					});
					return false;
				}
				// 코드레벨
				if (items[i].codeLvl == null || items[i].codeLvl === "") {
					warningModal.show("확인", "코드레벨을 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorOrganizationMng.grid02.scrollRowIntoView(i);
						supervisorOrganizationMng.grid02.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#supervisorOrganizationMng').find('#detailForm').setDataToForm(items[i]);
						$('#supervisorOrganizationMng').find('#detailForm').find('#codeLvl').focus();
					});
					return false;
				}
				// 신규이고, 코드레벨 '0' 선택인지 확인
				if (items[i].stat == "C" && items[i].codeLvl == "0") {
					warningModal.show("확인", "코드레벨 [0]은 선택할 수 없습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorOrganizationMng.grid02.scrollRowIntoView(i);
						supervisorOrganizationMng.grid02.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#supervisorOrganizationMng').find('#detailForm').setDataToForm(items[i]);
						$('#supervisorOrganizationMng').find('#detailForm').find('#codeLvl').focus();
					});
					return false;
				}
				// 코드레벨 '0'이고, 상위부서 입력했는지 확인
				if (items[i].codeLvl == "0" && (items[i].sangwiBuseo == null || items[i].sangwiBuseo === "")) {
					warningModal.show("확인", "상위부서를 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						supervisorOrganizationMng.grid02.scrollRowIntoView(i);
						supervisorOrganizationMng.grid02.setActiveCell(i, 0);
						
						// 해당 Row 데이터 detailForm에 값 표출
						$('#supervisorOrganizationMng').find('#detailForm').setDataToForm(items[i]);
						$('#supervisorOrganizationMng').find('#detailForm').find('#sangwiBuseo').focus();
					});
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
		if (supervisorOrganizationMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("부서리스트", supervisorOrganizationMng.grid01.getColumns(), supervisorOrganizationMng.dataView01.getItems(), supervisorOrganizationMng.menuInfo);
		}
	},
		
	//---------------------------------------------------
	// 부서검색
	//---------------------------------------------------
	searchOrganization : function() {
		// 부서검색 모달 열기
		openModalPopup("searchOrganizationModal");
		
		$("#searchOrganizationModal").find(".confirm").off("click").on("click", function() {
			if (!searchOrganizationModal.setReturnItem()) return;
			
			$('#supervisorOrganizationMng').find("#sangwiBuseo").val(searchOrganizationModal.returnItem.buseoCd);
			$('#supervisorOrganizationMng').find("#sangwiBuseoNm").val(searchOrganizationModal.returnItem.buseoNm);
			$('#supervisorOrganizationMng').find("#sangwiBuseoNm").trigger("change");
			
			closeModalPopup("searchOrganizationModal");
		});
	},
};
</script>
