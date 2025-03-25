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
<jsp:include page="./popup/detailApplyBorrowManualPopup.jsp" />

<div class="page-content" id="educationApproveBorrowManual" style="padding: 10px 3px 3px 3px">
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
					<div class="input-group input-group-sm d-flex">
						<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_sdate" id="s_sdate" title="신청시작일자" value="${fn:substring(SYSDATE, 0, 8)}01" />
						&nbsp;~&nbsp;
						<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_edate" id="s_edate" title="신청종료일자" value="${SYSDATE}" />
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
				<!--  
				<div class="col-sm-auto">
					<input type="checkbox" class="form-check-input" name="s_chk" id="s_chk" />
					<label class="form-check-label" for="s_chk">신청건만 조회</label>
				</div>
				-->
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
				<div class="col-sm-1 text-end" style="padding-right: 0px;">
					반려사유
				</div>
				<div class="col-sm-2">
					<input type="text" class="form-control form-control-sm" placeholder="반려사유 입력..." name="s_sayu" id="s_sayu" title="반려사유 입력" />
				</div>
				<div class="col-sm-2 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnApprove"><i class="bx bx-check-double"></i>승인</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnReject"><i class="bx bx-right-indent"></i>반려</button>								
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="educationApproveBorrowManual-myContainer01">
					<div id="educationApproveBorrowManual-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="educationApproveBorrowManual-pagination01" class="tui-pagination"></div>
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
	educationApproveBorrowManual.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#educationApproveBorrowManual').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 교범구분
    $('#educationApproveBorrowManual').find('#s_gyobeomGb').setCommonCodeList({
	     daeCd       : 'ES010'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "전체"
	});
	// 과정구분
    $('#educationApproveBorrowManual').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,optionLabel : "전체"
	});
	// 통제구분
    $('#educationApproveBorrowManual').find('#s_tongjeGb').setCommonCodeList({
	     daeCd       : 'ES220'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "전체"
	});
	// 대여상태
    $('#educationApproveBorrowManual').find('#s_daeyeoSangtae').setCommonCodeList({
	     daeCd       : 'ES230'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "전체"
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	educationApproveBorrowManual.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#educationApproveBorrowManual").find("#btnSelect01").on("click", function() {
		educationApproveBorrowManual.selectList01();
	});
	// 엑셀
	$("#educationApproveBorrowManual").find("#btnExcel01").on("click", function() {
		educationApproveBorrowManual.excel01();
	});
	// 신규
	$("#educationApproveBorrowManual").find("#btnAdd01").on("click", function() {
		educationApproveBorrowManual.rowAdd01();
	});
	// 승인
	$("#educationApproveBorrowManual").find("#btnApprove").on("click", function() {
		educationApproveBorrowManual.dataSave01("22", "승인");
	});
	// 반려
	$("#educationApproveBorrowManual").find("#btnReject").on("click", function() {
		educationApproveBorrowManual.dataSave01("30", "반려");
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	educationApproveBorrowManual.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var educationApproveBorrowManual = {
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
		educationApproveBorrowManual.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (educationApproveBorrowManual.dataView01) educationApproveBorrowManual.dataView01.destroy();
		if (educationApproveBorrowManual.grid01) educationApproveBorrowManual.grid01.destroy();

		// checkboxSelector 생성
		educationApproveBorrowManual.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		educationApproveBorrowManual.columns01 = [
			educationApproveBorrowManual.checkboxSelector01.getColumnDefinition(),
		  	{id: "no"					,name: "No."	,field: "no"				,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sincheongDt"			,name: "신청일자"	,field: "sincheongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sincheongNm"			,name: "신청자"	,field: "sincheongNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "suryeongGyegeupNm"	,name: "계급"		,field: "suryeongGyegeupNm"	,minWidth:  80	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "suryeongSosokNm"		,name: "소속"		,field: "suryeongSosokNm"	,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "hunryeonGwajeongNm"	,name: "과정구분"	,field: "hunryeonGwajeongNm",minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyobeomNm"			,name: "교범명"	,field: "gyobeomNm"			,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,formatter: educationApproveBorrowManual.TaskNameFormatter01},
		  	{id: "deungrokNo"			,name: "등록번호"	,field: "deungrokNo"		,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "suryang"				,name: "수량"		,field: "suryang"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "daeyeoDt"				,name: "대여일자"	,field: "daeyeoDt"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yejeongDt"			,name: "반납예정일",field: "yejeongDt"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yeoncheIlsu"			,name: "연체일수"	,field: "yeoncheIlsu"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "daeyeoSangtaeNm"		,name: "대여상태"	,field: "daeyeoSangtaeNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sayu"					,name: "반려사유"	,field: "sayu"				,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		educationApproveBorrowManual.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		educationApproveBorrowManual.grid01 = new Slick.Grid("#educationApproveBorrowManual-myGrid01", educationApproveBorrowManual.dataView01, educationApproveBorrowManual.columns01, educationApproveBorrowManual.options01);
		educationApproveBorrowManual.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		educationApproveBorrowManual.grid01.registerPlugin(educationApproveBorrowManual.checkboxSelector01);

		educationApproveBorrowManual.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#educationApproveBorrowManual-myContainer01', // DOM element selector, can be an ID or a class name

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
		educationApproveBorrowManual.grid01.registerPlugin(educationApproveBorrowManual.resizer01);
	  	
	  	// 페이징 처리
	    educationApproveBorrowManual.pagination01 = new tui.Pagination('#educationApproveBorrowManual-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    educationApproveBorrowManual.dataView01.setPagingOptions({ pageSize: 20 });
	    educationApproveBorrowManual.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			educationApproveBorrowManual.grid01.getEditController().commitCurrentEdit();
			educationApproveBorrowManual.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

			// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
			educationApproveBorrowManual.grid01.setSelectedRows([]);
	    });
	  	
		// 총 건수 초기화
	    $('#educationApproveBorrowManual').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationApproveBorrowManual.createHeaderRow01) educationApproveBorrowManual.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationApproveBorrowManual.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			educationApproveBorrowManual.grid01.updateRowCount();
			educationApproveBorrowManual.grid01.render();
			
			// 총 건수 표시
			$('#educationApproveBorrowManual').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			educationApproveBorrowManual.pagination01.reset(args.itemCount);
		});
		
		educationApproveBorrowManual.dataView01.onRowsChanged.subscribe(function (e, args) {
			educationApproveBorrowManual.grid01.invalidateRows(args.rows);
			educationApproveBorrowManual.grid01.render();
		});
		
		educationApproveBorrowManual.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationApproveBorrowManual.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			educationApproveBorrowManual.pagination01.movePageTo(1);
		});

		educationApproveBorrowManual.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = educationApproveBorrowManual.pagination01.getCurrentPage();
			var activeRow = educationApproveBorrowManual.grid01.activeRow + (educationApproveBorrowManual.pagination01._options.itemsPerPage * (educationApproveBorrowManual.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") educationApproveBorrowManual.dataView01.items[activeRow].stat = "U";
		});
		
		// 클릭 이벤트 처리
		educationApproveBorrowManual.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			educationApproveBorrowManual.grid01.getEditController().commitCurrentEdit();

			var item = educationApproveBorrowManual.dataView01.getItem(args.row);
	    	    	
	    	// 교범명
	    	if (args.cell == 7) {
	    		//---------------------------------------------------
	    		// 대여신청 상세보기 팝업
	    		//---------------------------------------------------
	    		// 파라미터 설정
	    		item.stat = "V";
	    		detailApplyBorrowManualModal.paramItem = item;

	    		// 대여신청 내역 모달 열기
	    		openModalPopup("detailApplyBorrowManualModal");
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/education/support/manual/approveBorrowManual/selectApplyBorrowList.do",
			data : {
				s_sdate			: $("#educationApproveBorrowManual").find("#s_sdate").val(),
				s_edate			: $("#educationApproveBorrowManual").find("#s_edate").val(),
				s_gyobeomGb		: $("#educationApproveBorrowManual").find("#s_gyobeomGb").val(),
				s_gwajeongGb	: $("#educationApproveBorrowManual").find("#s_gwajeongGb").val(),
				s_kname			: $("#educationApproveBorrowManual").find("#s_kname").val(),
				s_name			: $("#educationApproveBorrowManual").find("#s_name").val(),				
				s_tongjeGb		: $("#educationApproveBorrowManual").find("#s_tongjeGb").val(),
				s_daeyeoSangtae	: $("#educationApproveBorrowManual").find("#s_daeyeoSangtae").val(),
			},
			success : educationApproveBorrowManual.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		educationApproveBorrowManual.initGrid01();
		
		educationApproveBorrowManual.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationApproveBorrowManual.data01.length; i++){
			educationApproveBorrowManual.data01[i].stat 	= "R";
			educationApproveBorrowManual.data01[i].id 		= "id_" + i;
			educationApproveBorrowManual.data01[i].no 		= i + 1;
			educationApproveBorrowManual.data01[i].sort 	= (educationApproveBorrowManual.data01[i].sort) ? educationApproveBorrowManual.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationApproveBorrowManual.dataView01.beginUpdate();
		educationApproveBorrowManual.dataView01.setItems(educationApproveBorrowManual.data01);
		educationApproveBorrowManual.dataView01.endUpdate();
		
		educationApproveBorrowManual.grid01.setFocus();
		educationApproveBorrowManual.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Data 저장 (승인/반려)
	//---------------------------------------------------
	dataSave01 : function(code, name) {
		var data = [];
		var items = educationApproveBorrowManual.grid01.data.rows;
		
		var selctedIdx = educationApproveBorrowManual.grid01.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			items[selctedIdx[i]].inGubun = code;
			items[selctedIdx[i]].s_sayu = $("#educationApproveBorrowManual").find("#s_sayu").val();
			data.push(items[selctedIdx[i]]);
		}

		if (data.length == 0) {
			warningModal.show("확인", "처리할 데이터가 없습니다.");
			return;
		}

		// code에 따라 처리
		if (code == "22") {
			// 승인			
		} else {
			// 반려
			// 반려사유
			if ($("#educationApproveBorrowManual").find("#s_sayu").val() == null || $("#educationApproveBorrowManual").find("#s_sayu").val().trim() === "") {
				warningModal.show("확인", "반려사유를 입력 하십시오.");
				$("#educationApproveBorrowManual").find("#s_sayu").focus();
				return;
			}
		}

		confirmModal.show("저장확인", "선택한 " + data.length + "건을 일괄" + name + "처리 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/support/manual/approveBorrowManual/saveBatch.do",
				data : {"dataList": JSON.stringify(data)},
				success : educationApproveBorrowManual.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			educationApproveBorrowManual.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (educationApproveBorrowManual.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("교범대여신청현황", educationApproveBorrowManual.grid01.getColumns(), educationApproveBorrowManual.dataView01.getItems(), educationApproveBorrowManual.menuInfo);
		}
	},
};
</script>
