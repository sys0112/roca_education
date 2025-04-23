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

<div class="page-content" id="supervisorAuthProgram" style="padding: 0.25rem 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_roleCd" id="s_roleCd" title="권한명 선택" onChange="supervisorAuthProgram.initGridAll();"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_eopmuGb" id="s_eopmuGb" title="업무구분 선택" onChange="supervisorAuthProgram.initGridAll();"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_eopmuCd" id="s_eopmuCd" title="상세업무 선택" onChange="supervisorAuthProgram.initGridAll();">
						<option value="">-선택-</option>
					</select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_sayongYn" id="s_sayongYn" title="사용여부 선택" onChange="supervisorAuthProgram.initGridAll();">
						<option value="Y">사용</option>
						<option value="N">미사용</option>
					</select>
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
			<div class="row align-items-center mb-2" style="height: 32px;">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">권한 부여된 프로그램 목록</div>
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supervisorAuthProgram-myContainer01">
					<div id="supervisorAuthProgram-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supervisorAuthProgram-pagination01" class="tui-pagination"></div>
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
	supervisorAuthProgram.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 select 설정
	//---------------------------------------------------
	// 권한명
    $('#supervisorAuthProgram').find('#s_roleCd').setCommonCodeList({
    	 url		 : contextRoot + "/supervisor/system/auth/authMng/selectAuthList.do"
        ,valueField  : 'roleCd'
        ,labelField  : 'roleNm'
      	,optionLabel : '권한명 선택''
	});
	// 업무구분
    $('#supervisorAuthProgram').find('#s_eopmuGb').setCommonCodeList({
    	 codeLvl	 : '4'
	    ,daeCd       : 'CS210'
	 	,sayongYn	 : 'Y'
      	,optionLabel : '업무구분 선택'
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorAuthProgram.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 업무구분 변경
	$('#supervisorAuthProgram').find("#s_eopmuGb").on("change", function(e) {
		// 상세업무 select 설정
		supervisorAuthProgram.setEopmuCd();
	});

	// 조회
	$('#supervisorAuthProgram').find("#btnSelect01").on("click", function() {
		supervisorAuthProgram.selectList01();
	});
	// 엑셀
	$('#supervisorAuthProgram').find("#btnExcel").on("click", function() {
		supervisorAuthProgram.excel01();
	});
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorAuthProgram = {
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
	// 그리드 SelectBox 목록 저장할 변수
	eopmuGbList : [],
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supervisorAuthProgram.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorAuthProgram.dataView01) supervisorAuthProgram.dataView01.destroy();
		if (supervisorAuthProgram.grid01) supervisorAuthProgram.grid01.destroy();

		supervisorAuthProgram.columns01 = [
		  	{id: "no"			,name: "No."	,field: "no"			,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "roleCd"		,name: "권한코드"	,field: "roleCd"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "roleNm"		,name: "권한명"	,field: "roleNm"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "eopmuGb"		,name: "업무구분"	,field: "eopmuGb"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "eopmuCd"		,name: "상세업무"	,field: "eopmuCd"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "eopmuGbNm"	,name: "업무구분명",field: "eopmuGbNm"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "eopmuNm"		,name: "상세업무명",field: "eopmuNm"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "menuNmLevel1"	,name: "중메뉴"	,field: "menuNmLevel1"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "menuNm"		,name: "메뉴"		,field: "menuNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "menuPath"		,name: "접속경로"	,field: "menuPath"		,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "sayongYn"		,name: "사용여부"	,field: "sayongYn"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorAuthProgram.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorAuthProgram.grid01 = new Slick.Grid("#supervisorAuthProgram-myGrid01", supervisorAuthProgram.dataView01, supervisorAuthProgram.columns01, supervisorAuthProgram.options01);
		supervisorAuthProgram.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorAuthProgram.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorAuthProgram-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorAuthProgram.grid01.registerPlugin(supervisorAuthProgram.resizer01);
	  	
	  	// 페이징 처리
	    supervisorAuthProgram.pagination01 = new tui.Pagination('#supervisorAuthProgram-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supervisorAuthProgram.dataView01.setPagingOptions({ pageSize: 20 });
	    supervisorAuthProgram.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supervisorAuthProgram.grid01.getEditController().commitCurrentEdit();
			supervisorAuthProgram.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#supervisorAuthProgram').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorAuthProgram.createHeaderRow01) supervisorAuthProgram.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorAuthProgram.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorAuthProgram.grid01.updateRowCount();
			supervisorAuthProgram.grid01.render();
			
			// 총 건수 표시
			$('#supervisorAuthProgram').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supervisorAuthProgram.pagination01.reset(args.itemCount);
		});
		
		supervisorAuthProgram.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorAuthProgram.grid01.invalidateRows(args.rows);
			supervisorAuthProgram.grid01.render();
		});
		
		supervisorAuthProgram.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorAuthProgram.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supervisorAuthProgram.pagination01.movePageTo(1);
		});

		supervisorAuthProgram.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supervisorAuthProgram.pagination01.getCurrentPage();
			var activeRow = supervisorAuthProgram.grid01.activeRow + (supervisorAuthProgram.pagination01._options.itemsPerPage * (supervisorAuthProgram.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supervisorAuthProgram.dataView01.items[activeRow].stat = "U";
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		// 검색조건 : 권한명
		if ($('#supervisorAuthProgram').find("#s_roleCd").val() == null || $('#supervisorAuthProgram').find("#s_roleCd").val() === "") {
			warningModal.show("확인", "권한명을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#supervisorAuthProgram').find("#s_roleCd").focus();
			});
			return;
		}
		// 검색조건 : 업무구분
		if ($('#supervisorAuthProgram').find("#s_eopmuGb").val() == null || $('#supervisorAuthProgram').find("#s_eopmuGb").val() === "") {
			warningModal.show("확인", "업무구분을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#supervisorAuthProgram').find("#s_eopmuGb").focus();
			});
			return;
		}
		// 검색조건 : 상세업무
		if ($('#supervisorAuthProgram').find("#s_eopmuGb").val() == null || $('#supervisorAuthProgram').find("#s_eopmuGb").val() === "") {
			warningModal.show("확인", "상세업무를 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#supervisorAuthProgram').find("#s_eopmuGb").focus();
			});
			return;
		}
		
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/auth/authProgram/selectAuthProgramList.do",
			data : {
				s_roleCd	: $('#supervisorAuthProgram').find("#s_roleCd").val(),
				s_eopmuGb	: $('#supervisorAuthProgram').find("#s_eopmuGb").val(),
				s_eopmuCd	: $('#supervisorAuthProgram').find("#s_eopmuCd").val(),
				s_sayongYn	: $('#supervisorAuthProgram').find("#s_sayongYn").val()
			},
			success : supervisorAuthProgram.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorAuthProgram.initGrid01();
		
		supervisorAuthProgram.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorAuthProgram.data01.length; i++){
			supervisorAuthProgram.data01[i].stat 	= "R";
			supervisorAuthProgram.data01[i].id 		= "id_" + i;
			supervisorAuthProgram.data01[i].no 		= i + 1;
			supervisorAuthProgram.data01[i].sort 	= (supervisorAuthProgram.data01[i].sort) ? supervisorAuthProgram.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorAuthProgram.dataView01.beginUpdate();
		supervisorAuthProgram.dataView01.setItems(supervisorAuthProgram.data01);
		supervisorAuthProgram.dataView01.endUpdate();
		
		supervisorAuthProgram.grid01.setFocus();
		supervisorAuthProgram.grid01.invalidate();

		$("#tabHeaderLinkIdx0").get(0).click();				// 일정탭 이동
		window.dispatchEvent(new Event("resize"));			// resize 이벤트 발생
		$("#tabHeaderLinkIdx" + currentIdx).get(0).click();	// 현재탭 이동
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (supervisorAuthProgram.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("권한별프로그램조회리스트", supervisorAuthProgram.grid01.getColumns(), supervisorAuthProgram.dataView01.getItems(), supervisorAuthProgram.menuInfo);
		}
	},

	//---------------------------------------------------
	// 검색조건: 상세업무 select 설정
	//---------------------------------------------------
	setEopmuCd : function() {
	    $('#supervisorAuthProgram').find('#s_eopmuCd').setCommonCodeList({
	         url  	     : contextRoot + '/supervisor/system/menu/programMng/selectEopmuGbList.do'
	        ,valueField  : 'eopmuCd'
	        ,labelField  : 'eopmuNm'
          	,optionLabel : '상세업무 선택'
	        ,s_sysGb     : $('#supervisorAuthProgram').find("#s_eopmuGb").val()
			,callbackFunc: supervisorAuthProgram.setEopmuCdCallback
		});
	},
	setEopmuCdCallback : function() {
	},
};
</script>
