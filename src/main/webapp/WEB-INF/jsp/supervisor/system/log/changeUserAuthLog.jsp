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

<div class="page-content" id="supervisorChangeUserAuthLog" style="padding: 0.25rem 3px 3px 3px">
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
					<input type="text" class="form-control form-control-sm" placeholder="사용자명 입력..." name="s_name" id="s_name" title="사용자명 입력" onChange="supervisorChangeUserAuthLog.initGridAll();" />
				</div>
				<div class="col-sm-auto">
					<div class="input-group input-group-sm d-flex flex-a-c">
						<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_startDt" id="s_startDt" title="시작일자" onChange="supervisorChangeUserAuthLog.initGridAll();" />
						&nbsp;~&nbsp;
						<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="s_endDt" id="s_endDt" title="종료일자" onChange="supervisorChangeUserAuthLog.initGridAll();" />
					</div>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_userGb" id="s_userGb" title="사용자구분 선택" onChange="supervisorChangeUserAuthLog.initGridAll();"></select>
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
				<div class="col-sm-8">
					<div class="row align-items-center mb-2" style="height: 32px;">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">사용자 권한변경 리스트</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="supervisorChangeUserAuthLog-myContainer01">
							<div id="supervisorChangeUserAuthLog-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-4">
					<div class="row align-items-center">
						<div class="col-sm-12">
							<div class="row align-items-center mb-2" style="height: 32px;">
								<div class="col-sm-6 d-flex">
									<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
									<div class="ms-1">프로그램 목록</div>
								</div>
								<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
							</div>
							<div class="row align-items-center">
								<div class="row">
									<div class="col-sm" id="supervisorChangeUserAuthLog-myContainer02">
										<div id="supervisorChangeUserAuthLog-myGrid02" class="slick-container alpine-theme"></div>
									</div>
								</div>
							</div>
						</div>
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
	supervisorChangeUserAuthLog.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#supervisorChangeUserAuthLog').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 기간 설정
	//---------------------------------------------------
	$('#supervisorChangeUserAuthLog').find('#s_startDt').val("${SYSDATE}");
	$('#supervisorChangeUserAuthLog').find('#s_endDt').val("${SYSDATE}");

	//---------------------------------------------------
	// 검색조건 select 설정
	//---------------------------------------------------
	// 사용자구분
    $('#supervisorChangeUserAuthLog').find('#s_userGb').setCommonCodeList({
	     daeCd       : 'CS130'
	    ,optionLabel : "사용자구분 선택"
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorChangeUserAuthLog.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$('#supervisorChangeUserAuthLog').find("#btnSelect01").on("click", function() {
		supervisorChangeUserAuthLog.selectList01();
	});
	// 엑셀
	$("#supervisorChangeUserAuthLog").find("#btnExcel01").on("click", function() {
		supervisorChangeUserAuthLog.excel01();
	});
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorChangeUserAuthLog = {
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
	data01 : [],
	data02 : [],
	columns01 : [],
	columns02 : [],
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
	options02 : {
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
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supervisorChangeUserAuthLog.initGrid01();
		supervisorChangeUserAuthLog.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorChangeUserAuthLog.dataView01) supervisorChangeUserAuthLog.dataView01.destroy();
		if (supervisorChangeUserAuthLog.grid01) supervisorChangeUserAuthLog.grid01.destroy();

		supervisorChangeUserAuthLog.columns01 = [
		  	{id: "no"			,name: "No."		,field: "no"		,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "inputDt"		,name: "변경일시"		,field: "inputDt"	,minWidth: 150	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "cheoriGbNm"	,name: "구분"		,field: "cheoriGbNm"	,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "userId"		,name: "사용자ID"		,field: "userId"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "userNm"		,name: "사용자명"		,field: "userNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "userGbNm"		,name: "사용자구분"	,field: "userGbNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "roleNm"		,name: "권한명"		,field: "roleNm"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "sayu"			,name: "변경사유"		,field: "sayu"		,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false},
		];
		
		// instantiate SlickGrid and SlickDataView
		supervisorChangeUserAuthLog.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorChangeUserAuthLog.grid01 = new Slick.Grid("#supervisorChangeUserAuthLog-myGrid01", supervisorChangeUserAuthLog.dataView01, supervisorChangeUserAuthLog.columns01, supervisorChangeUserAuthLog.options01);
		supervisorChangeUserAuthLog.grid01.setSelectionModel(new Slick.RowSelectionModel());
		
		supervisorChangeUserAuthLog.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorChangeUserAuthLog-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorChangeUserAuthLog.grid01.registerPlugin(supervisorChangeUserAuthLog.resizer01);
	  	
		// 총 건수 초기화
	    $('#supervisorChangeUserAuthLog').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorChangeUserAuthLog.createHeaderRow01) supervisorChangeUserAuthLog.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorChangeUserAuthLog.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorChangeUserAuthLog.grid01.updateRowCount();
			supervisorChangeUserAuthLog.grid01.render();
			
			// 총 건수 표시
			$('#supervisorChangeUserAuthLog').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		supervisorChangeUserAuthLog.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorChangeUserAuthLog.grid01.invalidateRows(args.rows);
			supervisorChangeUserAuthLog.grid01.render();
			
		});
		
		supervisorChangeUserAuthLog.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorChangeUserAuthLog.dataView01.sort(comparer, args.sortAsc);
		});

		supervisorChangeUserAuthLog.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = supervisorChangeUserAuthLog.dataView01.getItem(args.rows[0]);
	    	
	    	// 프로그램 리스트 조회
			setTimeout(function() {
				supervisorChangeUserAuthLog.selectList02(item);
			}, 100);
		});

	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (supervisorChangeUserAuthLog.dataView02) supervisorChangeUserAuthLog.dataView02.destroy();
		if (supervisorChangeUserAuthLog.grid02) supervisorChangeUserAuthLog.grid02.destroy();

		supervisorChangeUserAuthLog.columns02 = [
		  	{id: "menuCd"	,name: "메뉴코드"	,field: "menuCd"	,maxWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "menuNm"	,name: "화면명"	,field: "menuNm"	,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorChangeUserAuthLog.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorChangeUserAuthLog.grid02 = new Slick.Grid("#supervisorChangeUserAuthLog-myGrid02", supervisorChangeUserAuthLog.dataView02, supervisorChangeUserAuthLog.columns02, supervisorChangeUserAuthLog.options02);
		supervisorChangeUserAuthLog.grid02.setSelectionModel(new Slick.RowSelectionModel());

		supervisorChangeUserAuthLog.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#supervisorChangeUserAuthLog-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		supervisorChangeUserAuthLog.grid02.registerPlugin(supervisorChangeUserAuthLog.resizer02);
		
		// 총 건수 초기화
	    $('#supervisorChangeUserAuthLog').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorChangeUserAuthLog.createHeaderRow02) supervisorChangeUserAuthLog.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorChangeUserAuthLog.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorChangeUserAuthLog.grid02.updateRowCount();
			supervisorChangeUserAuthLog.grid02.render();
			
			// 총 건수 표시
			$('#supervisorChangeUserAuthLog').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		supervisorChangeUserAuthLog.dataView02.onRowsChanged.subscribe(function (e, args) {
			supervisorChangeUserAuthLog.grid02.invalidateRows(args.rows);
			supervisorChangeUserAuthLog.grid02.render();
		});
		
		supervisorChangeUserAuthLog.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorChangeUserAuthLog.dataView02.sort(comparer, args.sortAsc);
		});

		supervisorChangeUserAuthLog.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") supervisorChangeUserAuthLog.dataView02.items[args.row].stat = "U";
		});

		// 메뉴레벨 0, 1인 경우 체크박스 수정불가 처리
		supervisorChangeUserAuthLog.grid02.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = supervisorChangeUserAuthLog.dataView02.getItem(args.row);

	    	if (item.menuLevel < 2) {
	    		if (args.column.field == "chk") return false;	// 선택 체크박스
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/log/changeUserAuthLog/selectChangeUserAuthLogList.do",
			data : {
				s_name		: $("#supervisorChangeUserAuthLog").find("#s_name").val(),
				s_startDt	: $("#supervisorChangeUserAuthLog").find("#s_startDt").val(),
				s_endDt		: $("#supervisorChangeUserAuthLog").find("#s_endDt").val(),
				s_userGb	: $("#supervisorChangeUserAuthLog").find("#s_userGb").val(),
			},
			success : supervisorChangeUserAuthLog.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorChangeUserAuthLog.initGrid01();
		
		supervisorChangeUserAuthLog.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorChangeUserAuthLog.data01.length; i++){
			supervisorChangeUserAuthLog.data01[i].stat = "R";
			supervisorChangeUserAuthLog.data01[i].id = "id_" + i;
			supervisorChangeUserAuthLog.data01[i].no = i + 1;
			supervisorChangeUserAuthLog.data01[i].sort = (supervisorChangeUserAuthLog.data01[i].sort) ? supervisorChangeUserAuthLog.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorChangeUserAuthLog.dataView01.beginUpdate();
		supervisorChangeUserAuthLog.dataView01.setItems(supervisorChangeUserAuthLog.data01);
		supervisorChangeUserAuthLog.dataView01.endUpdate();
		
		supervisorChangeUserAuthLog.grid01.setFocus();
		supervisorChangeUserAuthLog.grid01.invalidate();
	},
	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/log/changeUserAuthLog/selectUserProgramList.do",
				data : item,
				success : supervisorChangeUserAuthLog.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorChangeUserAuthLog.initGrid02();
		
		supervisorChangeUserAuthLog.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorChangeUserAuthLog.data02.length; i++){
			supervisorChangeUserAuthLog.data02[i].stat 	= "R";
			supervisorChangeUserAuthLog.data02[i].id 	= "id_" + i;
			supervisorChangeUserAuthLog.data02[i].no 	= i + 1;
			supervisorChangeUserAuthLog.data02[i].sort 	= (supervisorChangeUserAuthLog.data02[i].sort) ? supervisorChangeUserAuthLog.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorChangeUserAuthLog.dataView02.beginUpdate();
		supervisorChangeUserAuthLog.dataView02.setItems(supervisorChangeUserAuthLog.data02);
		supervisorChangeUserAuthLog.dataView02.endUpdate();
		
		supervisorChangeUserAuthLog.grid02.setFocus();
		supervisorChangeUserAuthLog.grid02.invalidate();
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (supervisorChangeUserAuthLog.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("프로그램사용내역", supervisorChangeUserAuthLog.grid01.getColumns(), supervisorChangeUserAuthLog.dataView01.getItems(), supervisorChangeUserAuthLog.menuInfo);
		}
	},
};
</script>
