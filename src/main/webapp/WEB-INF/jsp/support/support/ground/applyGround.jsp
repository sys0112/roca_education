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

<!-- 훈련장 사용신청 모달 -->
<jsp:include page="./popup/writeApplyGroundPopup.jsp" />

<div class="page-content" id="supportApplyGround" style="padding: 0.25rem 3px 3px 3px">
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
					<div class="ms-1">훈련장 사용신청현황</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>사용신청</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supportApplyGround-myContainer01">
					<div id="supportApplyGround-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supportApplyGround-pagination01" class="tui-pagination"></div>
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
	supportApplyGround.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#supportApplyGround').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 초기값 설정
	//---------------------------------------------------
//    $('#supportApplyGround').find('#s_sdate').val("2021-03-01");
//    $('#supportApplyGround').find('#s_edate').val("${SYSDATE}");
//    $('#supportApplyGround').find('#s_userId').val("1913843");

	$('#supportApplyGround').find('#s_sdate').val("${fn:substring(SYSDATE, 0, 8)}01");
    $('#supportApplyGround').find('#s_edate').val("${SYSDATE}");
    $('#supportApplyGround').find('#s_userId').val("${LoginUserVO.userId}");
    $('#supportApplyGround').find('#s_name').val("${LoginUserVO.userNm}");
    $('#supportApplyGround').find('#s_jikgeup').val("${LoginUserVO.gyegeupNm}");

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supportApplyGround.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#supportApplyGround").find("#btnSelect01").on("click", function() {
		supportApplyGround.selectList01();
	});
	// 엑셀
	$('#supportApplyGround').find("#btnExcel01").on("click", function() {
		supportApplyGround.excel01();
	});
	// 사용신청
	$("#supportApplyGround").find("#btnAdd01").on("click", function() {
		supportApplyGround.rowAdd01();
	});
	// 삭제
	$("#supportApplyGround").find("#btnDelete01").on("click", function() {
		supportApplyGround.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supportApplyGround.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supportApplyGround = {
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
	
	//---------------------------------------------------
	// Formatter 함수
	//---------------------------------------------------
	TaskNameFormatter01 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

		// 사용용도 링크표시
		if (columnDef.field == "yongdo") {
			return `<a href="#">\${value}</a>`;
		}
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supportApplyGround.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supportApplyGround.dataView01) supportApplyGround.dataView01.destroy();
		if (supportApplyGround.grid01) supportApplyGround.grid01.destroy();

		supportApplyGround.columns01 = [
		  	{id: "no"					,name: "No."		,field: "no"				,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sincheongDt"			,name: "신청일자"		,field: "sincheongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sincheongNm"			,name: "신청자"		,field: "sincheongNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sincheongGyegeupNm"	,name: "계급"			,field: "sincheongGyegeupNm",minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sincheongBuseoNm"		,name: "소속"			,field: "sincheongBuseoNm"	,minWidth: 200	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "geonmulNm"			,name: "훈련장"		,field: "geonmulNm"			,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "sayongStartF"			,name: "사용시작일시"	,field: "sayongStartF"		,minWidth: 130	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sayongEndF"			,name: "사용종료일시"	,field: "sayongEndF"		,minWidth: 130	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yongdo"				,name: "사용용도"		,field: "yongdo"			,minWidth: 400	,cssClass: ""			,resizable: true	,sortable: false	,formatter: supportApplyGround.TaskNameFormatter01},
		];

		// instantiate SlickGrid and SlickDataView
		supportApplyGround.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supportApplyGround.grid01 = new Slick.Grid("#supportApplyGround-myGrid01", supportApplyGround.dataView01, supportApplyGround.columns01, supportApplyGround.options01);
		supportApplyGround.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supportApplyGround.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supportApplyGround-myContainer01', // DOM element selector, can be an ID or a class name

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
		supportApplyGround.grid01.registerPlugin(supportApplyGround.resizer01);
	  	
	  	// 페이징 처리
	    supportApplyGround.pagination01 = new tui.Pagination('#supportApplyGround-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supportApplyGround.dataView01.setPagingOptions({ pageSize: 20 });
	    supportApplyGround.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supportApplyGround.grid01.getEditController().commitCurrentEdit();
			supportApplyGround.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#supportApplyGround').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportApplyGround.createHeaderRow01) supportApplyGround.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportApplyGround.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supportApplyGround.grid01.updateRowCount();
			supportApplyGround.grid01.render();
			
			// 총 건수 표시
			$('#supportApplyGround').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supportApplyGround.pagination01.reset(args.itemCount);
		});
		
		supportApplyGround.dataView01.onRowsChanged.subscribe(function (e, args) {
			supportApplyGround.grid01.invalidateRows(args.rows);
			supportApplyGround.grid01.render();
		});
		
		supportApplyGround.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportApplyGround.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supportApplyGround.pagination01.movePageTo(1);
		});

		supportApplyGround.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supportApplyGround.pagination01.getCurrentPage();
			var activeRow = supportApplyGround.grid01.activeRow + (supportApplyGround.pagination01._options.itemsPerPage * (supportApplyGround.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supportApplyGround.dataView01.items[activeRow].stat = "U";
		});

		// 클릭 이벤트 처리
		supportApplyGround.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supportApplyGround.grid01.getEditController().commitCurrentEdit();

			var item = supportApplyGround.dataView01.getItem(args.row);
	    	    	
	    	// 사용용도
	    	if (args.cell == 8) {
	    		//---------------------------------------------------
	    		// 사용신청 상세보기 팝업
	    		//---------------------------------------------------
	    		// 파라미터 설정
	    		item.stat = "U";
	    		writeApplyGroundModal.paramItem = item;

	    		// 훈련장사용신청 모달 열기
	    		openModalPopup("writeApplyGroundModal");
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/ground/applyGround/selectApplyGroundList.do",
			data : {
				s_sdate	: $("#supportApplyGround").find("#s_sdate").val(),
				s_edate	: $("#supportApplyGround").find("#s_edate").val(),
				s_userId: $("#supportApplyGround").find("#s_userId").val(),
			},
			success : supportApplyGround.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supportApplyGround.initGrid01();
		
		supportApplyGround.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportApplyGround.data01.length; i++){
			supportApplyGround.data01[i].stat 	= "R";
			supportApplyGround.data01[i].id 	= "id_" + i;
			supportApplyGround.data01[i].no 	= i + 1;
			supportApplyGround.data01[i].sort 	= (supportApplyGround.data01[i].sort) ? supportApplyGround.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supportApplyGround.dataView01.beginUpdate();
		supportApplyGround.dataView01.setItems(supportApplyGround.data01);
		supportApplyGround.dataView01.endUpdate();
		
		supportApplyGround.grid01.setFocus();
		supportApplyGround.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가 (사용신청)
	//---------------------------------------------------
	rowAdd01 : function() {
		// 파라미터 설정
		var item = {
			stat				: "C",
			sincheongDt			: "",
			sincheongNo			: "",
			sincheongId			: "${LoginUserVO.userId}",
			sincheongNm			: "${LoginUserVO.userNm}",
			sincheongGyegeup	: "${LoginUserVO.gyegeupCd}",
			sincheongGyegeupNm	: "${LoginUserVO.gyegeupNm}",
			sincheongBuseo		: "${LoginUserVO.buseoCd}",
			sincheongBuseoNm	: "${LoginUserVO.buseoNm}",
			jinhaengSangtae		: "01",
			jinhaengSangtaeNm	: "신청",
			sayongStartDt		: "${SYSDATE}"
		};
		writeApplyGroundModal.paramItem = item;
		
		// 훈련장사용신청 모달 열기
		openModalPopup("writeApplyGroundModal");
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supportApplyGround.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supportApplyGround.grid01.activeRow === undefined || supportApplyGround.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supportApplyGround.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supportApplyGround.pagination01.getCurrentPage();
			var activeRow = supportApplyGround.grid01.activeRow + (supportApplyGround.pagination01._options.itemsPerPage * (supportApplyGround.pagination01.getCurrentPage() - 1));
			
			confirmModal.show("삭제확인", "선택하신 훈련장사용신청서를 삭제하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/support/support/ground/applyGround/deleteApplyGround.do",
					data : supportApplyGround.grid01.data.items[activeRow],
					success : supportApplyGround.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supportApplyGround.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (supportApplyGround.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("훈련장사용신청리스트", supportApplyGround.grid01.getColumns(), supportApplyGround.dataView01.getItems(), supportApplyGround.menuInfo);
		}
	},
};
</script>
