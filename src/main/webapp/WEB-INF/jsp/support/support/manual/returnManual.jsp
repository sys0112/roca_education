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

<!-- 교범 대여신청 내역 모달 -->
<jsp:include page="./popup/detailApplyBorrowManualPopup2.jsp" />

<div class="page-content" id="supportReturnManual" style="padding: 0.25rem 3px 3px 3px">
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
				<div class="col-sm-2">
					<div class="input-group input-group-sm d-flex flex-a-c">
						<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_sdate" id="s_sdate" title="반납예정시작일자" value="${fn:substring(SYSDATE, 0, 8)}01" />
						&nbsp;~&nbsp;
						<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_edate" id="s_edate" title="반납예정종료일자" value="${SYSDATE}" />
					</div>
				</div>
				<div class="col-sm-1">
					<select class="form-select form-select-sm" name="s_gyobeomGb" id="s_gyobeomGb" title="교범구분 선택"></select>
				</div>
				<div class="col-sm-2">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="신청자 입력..." name="s_kname" id="s_kname" title="신청자 입력" />
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>
				</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm-2">
					<input type="text" class="form-control form-control-sm" placeholder="교범명 입력..." name="s_name" id="s_name" title="교범명 입력" />
				</div>
				<div class="col-sm-1">
					<select class="form-select form-select-sm" name="s_tongjeGb" id="s_tongjeGb" title="통제구분 선택"></select>
				</div>
				<div class="col-sm-2">
					<select class="form-select form-select-sm" name="s_daeyeoSangtae" id="s_daeyeoSangtae" title="대여상태 선택"></select>
				</div>
				<div class="col-sm-auto">
					<input type="checkbox" class="form-check-input" name="s_chk" id="s_chk" value="Y" />
					<label class="form-check-label" for="s_chk">미반납건만 조회</label>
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
					<div class="ms-1">교범 대여신청현황</div>
				</div>
				<div class="col-sm-2 text-end" style="padding-right: 0px;">
					반납일자
				</div>
				<div class="col-sm-1">
						<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_date" id="s_date" title="반납일자" value="${SYSDATE}" />
				</div>
				<div class="col-sm-1 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnReturn"><i class="bx bx-arrow-from-top"></i>반납처리</button>
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supportReturnManual-myContainer01">
					<div id="supportReturnManual-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supportReturnManual-pagination01" class="tui-pagination"></div>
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
	supportReturnManual.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#supportReturnManual').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 교범구분
    $('#supportReturnManual').find('#s_gyobeomGb').setCommonCodeList({
	     daeCd       : 'ES010'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교범구분 선택"
	});
	// 과정구분
    $('#supportReturnManual').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,optionLabel : "과정구분 선택"
	});
	// 통제구분
    $('#supportReturnManual').find('#s_tongjeGb').setCommonCodeList({
	     daeCd       : 'ES220'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "통제구분 선택"
	});
	// 대여상태
    $('#supportReturnManual').find('#s_daeyeoSangtae').setCommonCodeList({
	     daeCd       : 'ES230'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "대여상태 선택"
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supportReturnManual.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#supportReturnManual").find("#btnSelect01").on("click", function() {
		supportReturnManual.selectList01();
	});
	// 엑셀
	$("#supportReturnManual").find("#btnExcel01").on("click", function() {
		supportReturnManual.excel01();
	});
	// 반납
	$("#supportReturnManual").find("#btnReturn").on("click", function() {
		supportReturnManual.dataSave01("40", "반납완료");
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supportReturnManual.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supportReturnManual = {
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
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 체크박스 행 선택기 할당 변수
	checkboxSelector01 : null,
	
	//---------------------------------------------------
	// Formatter 함수
	//---------------------------------------------------
	TaskNameFormatter01 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

		// 교범명 컬럼 링크표시
		if (columnDef.field == "gyobeomNm") {
			return `<a href="#">\${value}</a>`;
		}
	},

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supportReturnManual.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supportReturnManual.dataView01) supportReturnManual.dataView01.destroy();
		if (supportReturnManual.grid01) supportReturnManual.grid01.destroy();

		// checkboxSelector 생성
		supportReturnManual.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		supportReturnManual.columns01 = [
			supportReturnManual.checkboxSelector01.getColumnDefinition(),
		  	{id: "no"					,name: "No."		,field: "no"				,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sincheongDt"			,name: "신청일자"		,field: "sincheongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sincheongNm"			,name: "신청자"		,field: "sincheongNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "suryeongGyegeupNm"	,name: "계급"			,field: "suryeongGyegeupNm"	,minWidth:  80	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "suryeongSosokNm"		,name: "소속"			,field: "suryeongSosokNm"	,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "hunryeonGwajeongNm"	,name: "과정구분"		,field: "hunryeonGwajeongNm",minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyobeomNm"			,name: "교범명"		,field: "gyobeomNm"			,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,formatter: supportReturnManual.TaskNameFormatter01},
		  	{id: "deungrokNo"			,name: "등록번호"		,field: "deungrokNo"		,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "suryang"				,name: "수량"			,field: "suryang"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "daeyeoF"				,name: "대여일시"		,field: "daeyeoF"			,minWidth: 130	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yejeongF"				,name: "반납예정일시"	,field: "yejeongF"			,minWidth: 130	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yeoncheIlsu"			,name: "연체일수"		,field: "yeoncheIlsu"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yejeongDt"			,name: "반납예정일"	,field: "yejeongDt"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "bannapDt"				,name: "반납일"		,field: "bannapDt"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sayu"					,name: "반려사유"		,field: "sayu"				,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supportReturnManual.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supportReturnManual.grid01 = new Slick.Grid("#supportReturnManual-myGrid01", supportReturnManual.dataView01, supportReturnManual.columns01, supportReturnManual.options01);
		supportReturnManual.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		supportReturnManual.grid01.registerPlugin(supportReturnManual.checkboxSelector01);

		supportReturnManual.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supportReturnManual-myContainer01', // DOM element selector, can be an ID or a class name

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
		supportReturnManual.grid01.registerPlugin(supportReturnManual.resizer01);
	  	
	  	// 페이징 처리
	    supportReturnManual.pagination01 = new tui.Pagination('#supportReturnManual-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supportReturnManual.dataView01.setPagingOptions({ pageSize: 20 });
	    supportReturnManual.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supportReturnManual.grid01.getEditController().commitCurrentEdit();
			supportReturnManual.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

			// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
			supportReturnManual.grid01.setSelectedRows([]);
	    });
	  	
		// 총 건수 초기화
	    $('#supportReturnManual').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportReturnManual.createHeaderRow01) supportReturnManual.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportReturnManual.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supportReturnManual.grid01.updateRowCount();
			supportReturnManual.grid01.render();
			
			// 총 건수 표시
			$('#supportReturnManual').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supportReturnManual.pagination01.reset(args.itemCount);
		});
		
		supportReturnManual.dataView01.onRowsChanged.subscribe(function (e, args) {
			supportReturnManual.grid01.invalidateRows(args.rows);
			supportReturnManual.grid01.render();
		});
		
		supportReturnManual.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportReturnManual.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supportReturnManual.pagination01.movePageTo(1);
		});

		supportReturnManual.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supportReturnManual.pagination01.getCurrentPage();
			var activeRow = supportReturnManual.grid01.activeRow + (supportReturnManual.pagination01._options.itemsPerPage * (supportReturnManual.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supportReturnManual.dataView01.items[activeRow].stat = "U";
		});
		
		// 클릭 이벤트 처리
		supportReturnManual.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supportReturnManual.grid01.getEditController().commitCurrentEdit();

			var item = supportReturnManual.dataView01.getItem(args.row);
	    	    	
	    	// 교범명
	    	if (args.cell == 7) {
	    		//---------------------------------------------------
	    		// 대여신청 상세보기 팝업
	    		//---------------------------------------------------
	    		// 파라미터 설정
	    		item.stat = "V";
	    		detailApplyBorrowManualModal2.paramItem = item;

	    		// 대여신청 내역 모달 열기
	    		openModalPopup("detailApplyBorrowManualModal2");
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/manual/returnManual/selectApplyBorrowList.do",
			data : {
				s_sdate			: $("#supportReturnManual").find("#s_sdate").val(),
				s_edate			: $("#supportReturnManual").find("#s_edate").val(),
				s_gyobeomGb		: $("#supportReturnManual").find("#s_gyobeomGb").val(),
				s_gwajeongGb	: $("#supportReturnManual").find("#s_gwajeongGb").val(),
				s_kname			: $("#supportReturnManual").find("#s_kname").val(),
				s_name			: $("#supportReturnManual").find("#s_name").val(),				
				s_tongjeGb		: $("#supportReturnManual").find("#s_tongjeGb").val(),
				s_daeyeoSangtae	: $("#supportReturnManual").find("#s_daeyeoSangtae").val(),
				s_chk			: ($("#supportReturnManual").find("#s_chk").is(":checked")) ? "Y":"N",
			},
			success : supportReturnManual.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supportReturnManual.initGrid01();
		
		supportReturnManual.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportReturnManual.data01.length; i++){
			supportReturnManual.data01[i].stat 	= "R";
			supportReturnManual.data01[i].id 		= "id_" + i;
			supportReturnManual.data01[i].no 		= i + 1;
			supportReturnManual.data01[i].sort 	= (supportReturnManual.data01[i].sort) ? supportReturnManual.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supportReturnManual.dataView01.beginUpdate();
		supportReturnManual.dataView01.setItems(supportReturnManual.data01);
		supportReturnManual.dataView01.endUpdate();
		
		supportReturnManual.grid01.setFocus();
		supportReturnManual.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Data 저장 (승인/반려)
	//---------------------------------------------------
	dataSave01 : function(code, name) {
		var data = [];
		var items = supportReturnManual.grid01.data.rows;
		
		var selctedIdx = supportReturnManual.grid01.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			items[selctedIdx[i]].inGubun = code;
			items[selctedIdx[i]].s_date = $("#supportReturnManual").find("#s_date").val();
			data.push(items[selctedIdx[i]]);
		}

		if (data.length == 0) {
			warningModal.show("확인", "처리할 데이터가 없습니다.");
			return;
		}
		
		console.log(data);

		// 반납일자
		if ($("#supportReturnManual").find("#s_date").val() == null || $("#supportReturnManual").find("#s_date").val().trim() === "") {
			warningModal.show("확인", "반납일자를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("#supportReturnManual").find("#s_date").focus();
			});
			return;
		}

		confirmModal.show("저장확인", "선택한 " + data.length + "건을 일괄" + name + "처리 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/support/support/manual/returnManual/saveBatch.do",
				data : {"dataList": JSON.stringify(data)},
				success : supportReturnManual.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supportReturnManual.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (supportReturnManual.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("교범대여신청현황", supportReturnManual.grid01.getColumns(), supportReturnManual.dataView01.getItems(), supportReturnManual.menuInfo);
		}
	},
};
</script>
