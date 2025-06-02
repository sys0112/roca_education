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

<!-- 교범 대여신청 모달 -->
<jsp:include page="./popup/writeApplyBorrowManualPopup.jsp" />

<div class="page-content" id="supportApplyBorrowManual" style="padding: 0.25rem 3px 3px 3px">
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
					<div class="input-group input-group-sm d-flex flex-a-c">
						<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_sdate" id="s_sdate" title="신청시작일자" />
						&nbsp;~&nbsp;
						<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_edate" id="s_edate" title="신청종료일자" />
					</div>
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm text-center" name="s_userId" id="s_userId" title="사용자ID" readonly />
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm text-center" name="s_name" id="s_name" title="사용자명" disabled />
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm text-center" name="s_jikgeup" id="s_jikgeup" title="직급" disabled />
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
					<div class="ms-1">교범 대여현황</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>대여신청</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supportApplyBorrowManual-myContainer01">
					<div id="supportApplyBorrowManual-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supportApplyBorrowManual-pagination01" class="tui-pagination"></div>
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
	supportApplyBorrowManual.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#supportApplyBorrowManual').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 초기값 설정
	//---------------------------------------------------
//    $('#supportApplyBorrowManual').find('#s_sdate').val("2021-03-01");
//    $('#supportApplyBorrowManual').find('#s_edate').val("${SYSDATE}");
//    $('#supportApplyBorrowManual').find('#s_userId').val("1913843");

	$('#supportApplyBorrowManual').find('#s_sdate').val("${fn:substring(SYSDATE, 0, 8)}01");
    $('#supportApplyBorrowManual').find('#s_edate').val("${SYSDATE}");
    $('#supportApplyBorrowManual').find('#s_userId').val("${LoginUserVO.userId}");
    $('#supportApplyBorrowManual').find('#s_name').val("${LoginUserVO.userNm}");
    $('#supportApplyBorrowManual').find('#s_jikgeup').val("${LoginUserVO.gyegeupNm}");

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supportApplyBorrowManual.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#supportApplyBorrowManual").find("#btnSelect01").on("click", function() {
		supportApplyBorrowManual.selectList01();
	});
	// 엑셀
	$('#supportApplyBorrowManual').find("#btnExcel01").on("click", function() {
		assessmentInqueryChecklist.excel01();
	});
	// 대여신청
	$("#supportApplyBorrowManual").find("#btnAdd01").on("click", function() {
		supportApplyBorrowManual.rowAdd01();
	});
	// 삭제
	$("#supportApplyBorrowManual").find("#btnDelete01").on("click", function() {
		supportApplyBorrowManual.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supportApplyBorrowManual.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supportApplyBorrowManual = {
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
		forceFitColumns: false,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	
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
		supportApplyBorrowManual.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supportApplyBorrowManual.dataView01) supportApplyBorrowManual.dataView01.destroy();
		if (supportApplyBorrowManual.grid01) supportApplyBorrowManual.grid01.destroy();

		supportApplyBorrowManual.columns01 = [
		  	{id: "no"					,name: "No."		,field: "no"				,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sincheongDt"			,name: "신청일자"		,field: "sincheongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sincheongNm"			,name: "신청자"		,field: "sincheongNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "suryeongGyegeupNm"	,name: "계급"			,field: "suryeongGyegeupNm"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "suryeongSosokNm"		,name: "소속"			,field: "suryeongSosokNm"	,minWidth: 200	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hunryeonGwajeongNm"	,name: "과정구분"		,field: "hunryeonGwajeongNm",minWidth: 150	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyobeomNm"			,name: "교범명"		,field: "gyobeomNm"			,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,formatter: supportApplyBorrowManual.TaskNameFormatter01},
		  	{id: "deungrokNo"			,name: "등록번호"		,field: "deungrokNo"		,minWidth: 150	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "suryang"				,name: "수량"			,field: "suryang"			,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false},
		  	{id: "daeyeoF"				,name: "대여일시"		,field: "daeyeoF"			,minWidth: 130	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yejeongF"				,name: "반납예정일시"	,field: "yejeongF"			,minWidth: 130	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yeoncheIlsu"			,name: "연체일수"		,field: "yeoncheIlsu"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "daeyeoSangtaeNm"		,name: "상태"			,field: "daeyeoSangtaeNm"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sayu"					,name: "반려사유"		,field: "sayu"				,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supportApplyBorrowManual.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supportApplyBorrowManual.grid01 = new Slick.Grid("#supportApplyBorrowManual-myGrid01", supportApplyBorrowManual.dataView01, supportApplyBorrowManual.columns01, supportApplyBorrowManual.options01);
		supportApplyBorrowManual.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supportApplyBorrowManual.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supportApplyBorrowManual-myContainer01', // DOM element selector, can be an ID or a class name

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
		supportApplyBorrowManual.grid01.registerPlugin(supportApplyBorrowManual.resizer01);
	  	
	  	// 페이징 처리
	    supportApplyBorrowManual.pagination01 = new tui.Pagination('#supportApplyBorrowManual-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supportApplyBorrowManual.dataView01.setPagingOptions({ pageSize: 20 });
	    supportApplyBorrowManual.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supportApplyBorrowManual.grid01.getEditController().commitCurrentEdit();
			supportApplyBorrowManual.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#supportApplyBorrowManual').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportApplyBorrowManual.createHeaderRow01) supportApplyBorrowManual.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportApplyBorrowManual.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supportApplyBorrowManual.grid01.updateRowCount();
			supportApplyBorrowManual.grid01.render();
			
			// 총 건수 표시
			$('#supportApplyBorrowManual').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supportApplyBorrowManual.pagination01.reset(args.itemCount);
		});
		
		supportApplyBorrowManual.dataView01.onRowsChanged.subscribe(function (e, args) {
			supportApplyBorrowManual.grid01.invalidateRows(args.rows);
			supportApplyBorrowManual.grid01.render();
		});
		
		supportApplyBorrowManual.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportApplyBorrowManual.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supportApplyBorrowManual.pagination01.movePageTo(1);
		});

		supportApplyBorrowManual.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supportApplyBorrowManual.pagination01.getCurrentPage();
			var activeRow = supportApplyBorrowManual.grid01.activeRow + (supportApplyBorrowManual.pagination01._options.itemsPerPage * (supportApplyBorrowManual.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supportApplyBorrowManual.dataView01.items[activeRow].stat = "U";
		});

		// 클릭 이벤트 처리
		supportApplyBorrowManual.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supportApplyBorrowManual.grid01.getEditController().commitCurrentEdit();

			var item = supportApplyBorrowManual.dataView01.getItem(args.row);
	    	    	
	    	// 교범명
	    	if (args.cell == 6) {
	    		//---------------------------------------------------
	    		// 대여신청 상세보기 팝업
	    		//---------------------------------------------------
	    		// 파라미터 설정
	    		item.stat = "U";
	    		writeApplyBorrowManualModal.paramItem = item;

	    		// 대여신청 모달 열기
	    		openModalPopup("writeApplyBorrowManualModal");
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/manual/applyBorrowManual/selectBorrowList.do",
			data : {
				s_sdate	: $("#supportApplyBorrowManual").find("#s_sdate").val(),
				s_edate	: $("#supportApplyBorrowManual").find("#s_edate").val(),
				s_userId: $("#supportApplyBorrowManual").find("#s_userId").val(),
			},
			success : supportApplyBorrowManual.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supportApplyBorrowManual.initGrid01();
		
		supportApplyBorrowManual.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportApplyBorrowManual.data01.length; i++){
			supportApplyBorrowManual.data01[i].stat 	= "R";
			supportApplyBorrowManual.data01[i].id 	= "id_" + i;
			supportApplyBorrowManual.data01[i].no 	= i + 1;
			supportApplyBorrowManual.data01[i].sort 	= (supportApplyBorrowManual.data01[i].sort) ? supportApplyBorrowManual.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supportApplyBorrowManual.dataView01.beginUpdate();
		supportApplyBorrowManual.dataView01.setItems(supportApplyBorrowManual.data01);
		supportApplyBorrowManual.dataView01.endUpdate();
		
		supportApplyBorrowManual.grid01.setFocus();
		supportApplyBorrowManual.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가 (대여신청)
	//---------------------------------------------------
	rowAdd01 : function() {
		// 파라미터 설정
		var item = {
			stat				: "C",
			sincheongDt			: "",
			sunbeon				: "",
			sincheongId			: "${LoginUserVO.userId}",
			sincheongNm			: "${LoginUserVO.userNm}",
			suryeongGyegeup		: "${LoginUserVO.gyegeupCd}",
			suryeongGyegeupNm	: "${LoginUserVO.gyegeupNm}",
			suryeongSosokCd		: "${LoginUserVO.buseoCd}",
			suryeongSosokNm		: "${LoginUserVO.buseoNm}",
			daeyeoSangtae		: "01",
			daeyeoSangtaeNm		: "대출신청",
			daeyeoDt			: "${SYSDATE}"
		};
		writeApplyBorrowManualModal.paramItem = item;
		
		// 교범 대여신청 모달 열기
		openModalPopup("writeApplyBorrowManualModal");
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supportApplyBorrowManual.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supportApplyBorrowManual.grid01.activeRow === undefined || supportApplyBorrowManual.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supportApplyBorrowManual.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supportApplyBorrowManual.pagination01.getCurrentPage();
			var activeRow = supportApplyBorrowManual.grid01.activeRow + (supportApplyBorrowManual.pagination01._options.itemsPerPage * (supportApplyBorrowManual.pagination01.getCurrentPage() - 1));
			
			confirmModal.show("삭제확인", "선택하신 교범대여신청서를 삭제하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/support/support/manual/applyBorrowManual/deleteBorrow.do",
					data : supportApplyBorrowManual.grid01.data.items[activeRow],
					success : supportApplyBorrowManual.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supportApplyBorrowManual.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		supportApplyBorrowManual.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!supportApplyBorrowManual.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		
		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/support/support/manual/registManualClass/saveManualClass.do",
				data : {"dataList": JSON.stringify(data)},
				success : supportApplyBorrowManual.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supportApplyBorrowManual.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = supportApplyBorrowManual.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			supportApplyBorrowManual.grid01.scrollRowIntoView((items.length - (supportApplyBorrowManual.pagination01._options.itemsPerPage * (supportApplyBorrowManual.pagination01._getLastPage() - 1))) - 1);
			supportApplyBorrowManual.grid01.setActiveCell((supportApplyBorrowManual.dataView01.items.length - (supportApplyBorrowManual.pagination01._options.itemsPerPage * (supportApplyBorrowManual.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / supportApplyBorrowManual.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % supportApplyBorrowManual.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				supportApplyBorrowManual.pagination01.movePageTo(activePage);
				
				// 교범구분
				if (items[i].gyobeomGb == null || items[i].gyobeomGb === "") {
					warningModal.show("확인", "교범구분을 선택 하십시오.");
					supportApplyBorrowManual.grid01.scrollRowIntoView(activeRow);
					supportApplyBorrowManual.grid01.setActiveCell(activeRow, 1);
					return false;
				}
				// 교범분류명
				if (items[i].gyobeomBunryuNm == null || items[i].gyobeomBunryuNm.trim() === "") {
					warningModal.show("확인", "교범분류명을 입력 하십시오.");
					supportApplyBorrowManual.grid01.scrollRowIntoView(activeRow);
					supportApplyBorrowManual.grid01.setActiveCell(activeRow, 3);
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
		if (supportApplyBorrowManual.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("교범대여현황", supportApplyBorrowManual.grid01.getColumns(), supportApplyBorrowManual.dataView01.getItems(), supportApplyBorrowManual.menuInfo);
		}
	},
};
</script>
