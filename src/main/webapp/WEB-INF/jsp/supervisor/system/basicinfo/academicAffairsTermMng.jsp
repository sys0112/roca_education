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

<div class="page-content" id="supervisorAcademicAffairsTermMng" style="padding: 10px 3px 3px 3px">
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
				<div class="col-sm-1">
					<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gubun" id="s_gubun" title="훈련구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_sysGb" id="s_sysGb" title="업무구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_eopmuGb" id="s_eopmuGb" title="상세업무 선택"></select>
				</div>
				<div class="col-sm">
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
					<div class="ms-1">학사력 달력 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="academicAffairsCodeMng-myContainer01">
					<div id="supervisorAcademicAffairsTermMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supervisorAcademicAffairsTermMng-pagination01" class="tui-pagination"></div>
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
	supervisorAcademicAffairsTermMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
	supervisorAcademicAffairsTermMng.setGwajeongGb();
	// 훈련구분
	supervisorAcademicAffairsTermMng.setGubun();
	// 업무구분
	supervisorAcademicAffairsTermMng.setSysGb();
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorAcademicAffairsTermMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 업무구분 변경
	$('#supervisorAcademicAffairsTermMng').find("#s_sysGb").on("change", function(e) {
		// 상세업무 SelectBox 설정
		supervisorAcademicAffairsTermMng.setEopmuGb();
	});
	// 검색조건: 상세업무 변경
	$('#supervisorAcademicAffairsTermMng').find("#s_eopmuGb").on("change", function(e) {
		// 학사력 리스트 조회
		supervisorAcademicAffairsTermMng.selectList01();
	});	

	// 조회
	$("#supervisorAcademicAffairsTermMng").find("#btnSelect01").on("click", function() {
		supervisorAcademicAffairsTermMng.selectList01();
	});
	// 엑셀
	$("#supervisorAcademicAffairsTermMng").find("#btnExcel01").on("click", function() {
		supervisorAcademicAffairsTermMng.excel01();
	});
	// 신규
	$("#supervisorAcademicAffairsTermMng").find("#btnAdd01").on("click", function() {
		supervisorAcademicAffairsTermMng.rowAdd01();
	});
	// 저장
	$("#supervisorAcademicAffairsTermMng").find("#btnSave01").on("click", function() {
		supervisorAcademicAffairsTermMng.dataSave01();
	});
	// 삭제
	$("#supervisorAcademicAffairsTermMng").find("#btnDelete01").on("click", function() {
		supervisorAcademicAffairsTermMng.rowDelete01();
	});
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorAcademicAffairsTermMng = {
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
		autoCommitEdit: true,
		rowHeight: 30,
		//createPreHeaderPanel: true,	// 헤더 grouping 사용하는 경우 true (default: false)
	    //showPreHeaderPanel: true,		// 단일행 헤더 grouping 사용인 경우 false, 2개행 헤더인 경우 true (default: false)
	    //preHeaderPanelHeight: 30,		// 2개행 헤더 사용하는 경우 상단 행 높이
	},
	// 그리드 SelectBox 목록 저장할 변수
	haksaryeokYuhyeongList : [],
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supervisorAcademicAffairsTermMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorAcademicAffairsTermMng.dataView01) supervisorAcademicAffairsTermMng.dataView01.destroy();
		if (supervisorAcademicAffairsTermMng.grid01) supervisorAcademicAffairsTermMng.grid01.destroy();

		supervisorAcademicAffairsTermMng.columns01 = [
		  	{id: "no"						,name: "No."		,field: "no"						,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "eopmuGb"					,name: "업무구분"		,field: "eopmuGb"					,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "nyeondo"					,name: "년도"			,field: "nyeondo"					,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "hunryeonGb"				,name: "훈련구분"		,field: "hunryeonGb"				,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gwajeongGb"				,name: "과정구분"		,field: "gwajeongGb"				,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "haksaryeokYuhyeongTemp"	,name: "학사력 유형"	,field: "haksaryeokYuhyeong"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "haksaryeokYuhyeong"		,name: "학사력 유형명"	,field: "haksaryeokYuhyeong"		,minWidth: 250	,cssClass: ""			,resizable: false	,sortable: false	,editor: SelectEditor				,formatter: SelectFormatter	,dataSource: supervisorAcademicAffairsTermMng.haksaryeokYuhyeongList},
		  	{id: "startDt"					,name: "시작일자"		,field: "startDt"					,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr},
		  	{id: "startTime"				,name: "시작시간"		,field: "startTime"					,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Timepickr},
		  	{id: "endDt"					,name: "종료일자"		,field: "endDt"						,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr},
		  	{id: "endTime"					,name: "종료시간"		,field: "endTime"					,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Timepickr},
		  	{id: "sayongYn"					,name: "사용여부"		,field: "sayongYn"					,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Checkbox		,formatter: Slick.Formatters.Checkbox},
		  	{id: "haksaIljeongNaeyong"		,name: "학사력 내용"	,field: "haksaIljeongNaeyong"		,minWidth: 300	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorAcademicAffairsTermMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorAcademicAffairsTermMng.grid01 = new Slick.Grid("#supervisorAcademicAffairsTermMng-myGrid01", supervisorAcademicAffairsTermMng.dataView01, supervisorAcademicAffairsTermMng.columns01, supervisorAcademicAffairsTermMng.options01);
		supervisorAcademicAffairsTermMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorAcademicAffairsTermMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorAcademicAffairsTermMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorAcademicAffairsTermMng.grid01.registerPlugin(supervisorAcademicAffairsTermMng.resizer01);
	  	
	  	// 페이징 처리
	    supervisorAcademicAffairsTermMng.pagination01 = new tui.Pagination('#supervisorAcademicAffairsTermMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supervisorAcademicAffairsTermMng.dataView01.setPagingOptions({ pageSize: 20 });
	    supervisorAcademicAffairsTermMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supervisorAcademicAffairsTermMng.grid01.getEditController().commitCurrentEdit();
			supervisorAcademicAffairsTermMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#supervisorAcademicAffairsTermMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorAcademicAffairsTermMng.createHeaderRow01) supervisorAcademicAffairsTermMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorAcademicAffairsTermMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorAcademicAffairsTermMng.grid01.updateRowCount();
			supervisorAcademicAffairsTermMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorAcademicAffairsTermMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supervisorAcademicAffairsTermMng.pagination01.reset(args.itemCount);
		});
		
		supervisorAcademicAffairsTermMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorAcademicAffairsTermMng.grid01.invalidateRows(args.rows);
			supervisorAcademicAffairsTermMng.grid01.render();
		});
		
		supervisorAcademicAffairsTermMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorAcademicAffairsTermMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supervisorAcademicAffairsTermMng.pagination01.movePageTo(1);
		});

		supervisorAcademicAffairsTermMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supervisorAcademicAffairsTermMng.pagination01.getCurrentPage();
			var activeRow = supervisorAcademicAffairsTermMng.grid01.activeRow + (supervisorAcademicAffairsTermMng.pagination01._options.itemsPerPage * (supervisorAcademicAffairsTermMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supervisorAcademicAffairsTermMng.dataView01.items[activeRow].stat = "U";
		});
		
		// 신규(C) 아닌 경우 수정불가 컬럼 처리
		supervisorAcademicAffairsTermMng.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = supervisorAcademicAffairsTermMng.dataView01.getItem(args.row);

	    	if (item.stat != "C") {
	    		if (args.column.field == "haksaryeokYuhyeong") return false;	// 학사력 유형명
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : async function() {
		// 학사력 유형 SelectBox 리스트 가져오기
		await supervisorAcademicAffairsTermMng.selectHaksaryeokYuhyeongList();
		
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/basicinfo/academicAffairsTermMng/selectAffairsTermList.do",
			data : {
				s_year		: $('#supervisorAcademicAffairsTermMng').find("#s_year").val(),
				s_gwajeongGb: $('#supervisorAcademicAffairsTermMng').find("#s_gwajeongGb").val(),
				s_gubun		: $('#supervisorAcademicAffairsTermMng').find("#s_gubun").val(),
				s_sysGb		: $('#supervisorAcademicAffairsTermMng').find("#s_sysGb").val(),
				s_eopmuGb	: $('#supervisorAcademicAffairsTermMng').find("#s_eopmuGb").val(),
			},
			success : supervisorAcademicAffairsTermMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorAcademicAffairsTermMng.initGrid01();
		
		supervisorAcademicAffairsTermMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorAcademicAffairsTermMng.data01.length; i++){
			supervisorAcademicAffairsTermMng.data01[i].stat = "R";
			supervisorAcademicAffairsTermMng.data01[i].id 	= "id_" + i;
			supervisorAcademicAffairsTermMng.data01[i].no 	= i + 1;
			supervisorAcademicAffairsTermMng.data01[i].sort = (supervisorAcademicAffairsTermMng.data01[i].sort) ? supervisorAcademicAffairsTermMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supervisorAcademicAffairsTermMng.dataView01.beginUpdate();
		supervisorAcademicAffairsTermMng.dataView01.setItems(supervisorAcademicAffairsTermMng.data01);
		supervisorAcademicAffairsTermMng.dataView01.endUpdate();
		
		supervisorAcademicAffairsTermMng.grid01.setFocus();
		supervisorAcademicAffairsTermMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 추가전 서버 체크사항 처리
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/basicinfo/academicAffairsTermMng/checkHaksaryeokCnt.do",
			data : {
				s_eopmuGb: $('#supervisorAcademicAffairsTermMng').find("#s_eopmuGb").val(),
			},
			success : supervisorAcademicAffairsTermMng.addCallback01
		};
		ajaxRequest(ajaxOption);
	},
	addCallback01: function(responseData) {
		if (responseData.resultCode != "0") {
			warningModal.show("확인", responseData.resultMsg);
			return;
		}
		
		// 변경사항 반영
		supervisorAcademicAffairsTermMng.grid01.getEditController().commitCurrentEdit();

		var item = {
			stat		: "C",
			id			: "id_" + (new Date()).getTime(),
			sayongYn	: "Y",
			eopmuGb		: $('#supervisorAcademicAffairsTermMng').find("#s_eopmuGb").val(),
			nyeondo		: $('#supervisorAcademicAffairsTermMng').find("#s_year").val(),
			hunryeonGb	: $('#supervisorAcademicAffairsTermMng').find("#s_gubun").val(),
			gwajeongGb	: $('#supervisorAcademicAffairsTermMng').find("#s_gwajeongGb").val(),
			calYn		: "Y",
		};
		supervisorAcademicAffairsTermMng.dataView01.beginUpdate();
		supervisorAcademicAffairsTermMng.dataView01.addItem(item);
		supervisorAcademicAffairsTermMng.dataView01.endUpdate();
		
		supervisorAcademicAffairsTermMng.grid01.setFocus();
		supervisorAcademicAffairsTermMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		supervisorAcademicAffairsTermMng.pagination01.reset(supervisorAcademicAffairsTermMng.dataView01.items.length);
		supervisorAcademicAffairsTermMng.dataView01.setPagingOptions({ pageNum: supervisorAcademicAffairsTermMng.pagination01._getLastPage() - 1 });
		supervisorAcademicAffairsTermMng.pagination01.movePageTo(supervisorAcademicAffairsTermMng.pagination01._getLastPage());
		supervisorAcademicAffairsTermMng.grid01.scrollRowIntoView((supervisorAcademicAffairsTermMng.dataView01.items.length - (supervisorAcademicAffairsTermMng.pagination01._options.itemsPerPage * (supervisorAcademicAffairsTermMng.pagination01._getLastPage() - 1))) - 1);
		supervisorAcademicAffairsTermMng.grid01.setActiveCell((supervisorAcademicAffairsTermMng.dataView01.items.length - (supervisorAcademicAffairsTermMng.pagination01._options.itemsPerPage * (supervisorAcademicAffairsTermMng.pagination01._getLastPage() - 1))) - 1, 6);	// 학사력 유형명
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supervisorAcademicAffairsTermMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorAcademicAffairsTermMng.grid01.activeRow === undefined || supervisorAcademicAffairsTermMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorAcademicAffairsTermMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supervisorAcademicAffairsTermMng.pagination01.getCurrentPage();
			var activeRow = supervisorAcademicAffairsTermMng.grid01.activeRow + (supervisorAcademicAffairsTermMng.pagination01._options.itemsPerPage * (supervisorAcademicAffairsTermMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (supervisorAcademicAffairsTermMng.grid01.data.items[activeRow].stat == "C") {
				supervisorAcademicAffairsTermMng.dataView01.deleteItem(supervisorAcademicAffairsTermMng.grid01.data.items[activeRow].id);
				supervisorAcademicAffairsTermMng.grid01.invalidate();
				supervisorAcademicAffairsTermMng.pagination01.reset(supervisorAcademicAffairsTermMng.grid01.data.items.length);
				supervisorAcademicAffairsTermMng.pagination01.movePageTo(activePage);
				return;
			}
			
			// 사용중 코드 확인
			if (supervisorAcademicAffairsTermMng.grid01.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 학사력은 삭제할 수 없습니다.");
				return;
			}
			
			// 삭제 대상건 학사력 유형명 가져오기
			var obj = supervisorAcademicAffairsTermMng.haksaryeokYuhyeongList.filter(function(e) {
				return e.soCd == supervisorAcademicAffairsTermMng.grid01.data.items[activeRow].haksaryeokYuhyeong;
			});
			confirmModal.show("삭제확인", "[" + obj[0].codeNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/basicinfo/academicAffairsTermMng/deleteAffairsTerm.do",
					data : supervisorAcademicAffairsTermMng.grid01.data.items[activeRow],
					success : supervisorAcademicAffairsTermMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorAcademicAffairsTermMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		supervisorAcademicAffairsTermMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!supervisorAcademicAffairsTermMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/academicAffairsTermMng/saveAffairsTerm.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorAcademicAffairsTermMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorAcademicAffairsTermMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = supervisorAcademicAffairsTermMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorAcademicAffairsTermMng.grid01.scrollRowIntoView((items.length - (supervisorAcademicAffairsTermMng.pagination01._options.itemsPerPage * (supervisorAcademicAffairsTermMng.pagination01._getLastPage() - 1))) - 1);
			supervisorAcademicAffairsTermMng.grid01.setActiveCell((supervisorAcademicAffairsTermMng.dataView01.items.length - (supervisorAcademicAffairsTermMng.pagination01._options.itemsPerPage * (supervisorAcademicAffairsTermMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / supervisorAcademicAffairsTermMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % supervisorAcademicAffairsTermMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				supervisorAcademicAffairsTermMng.pagination01.movePageTo(activePage);
				
				// 학사력 유형
				if (items[i].haksaryeokYuhyeong == null || items[i].haksaryeokYuhyeong === "") {
					warningModal.show("확인", "학사력 유형을 선택 하십시오.");
					businessMng.grid01.scrollRowIntoView(activeRow);
					businessMng.grid01.setActiveCell(activeRow, 6);
					return false;
				}
				// 입력한 학사력 유형이 리스트에 존재하는지 확인
				var count = items.reduce((acc, curr) => {
					if (curr["haksaryeokYuhyeong"] == items[i].haksaryeokYuhyeong) {
						return (acc + 1);
					}
					return acc;
				}, 0);
				if (count > 1) {
					warningModal.show("확인", "중복값이 존재합니다.");
					return false;
				}				
				// 시작일자
				if (items[i].startDt == null || items[i].startDt.trim() === "") {
					warningModal.show("확인", "시작일자를 입력 하십시오.");
					supervisorAcademicAffairsTermMng.grid01.scrollRowIntoView(activeRow);
					supervisorAcademicAffairsTermMng.grid01.setActiveCell(activeRow, 7);
					return false;
				}
				// 시작시간
				if (items[i].startTime == null || items[i].startTime.trim() === "") {
					warningModal.show("확인", "시작시간을 입력 하십시오.");
					supervisorAcademicAffairsTermMng.grid01.scrollRowIntoView(activeRow);
					supervisorAcademicAffairsTermMng.grid01.setActiveCell(activeRow, 8);
					return false;
				}
				// 종료일자
				if (items[i].endDt == null || items[i].endDt.trim() === "") {
					warningModal.show("확인", "종료일자를 입력 하십시오.");
					supervisorAcademicAffairsTermMng.grid01.scrollRowIntoView(activeRow);
					supervisorAcademicAffairsTermMng.grid01.setActiveCell(activeRow, 9);
					return false;
				}
				// 종료시간
				if (items[i].endTime == null || items[i].endTime.trim() === "") {
					warningModal.show("확인", "종료시간을 입력 하십시오.");
					supervisorAcademicAffairsTermMng.grid01.scrollRowIntoView(activeRow);
					supervisorAcademicAffairsTermMng.grid01.setActiveCell(activeRow, 10);
					return false;
				}
				// 시작일자 > 종료일자 체크
				if (items[i].startDt.replace(/-/g, "") > items[i].endDt.replace(/-/g, "")) {
					warningModal.show("확인", "종료일자가 시작일자보다 빠릅니다.");
					supervisorAcademicAffairsTermMng.grid01.scrollRowIntoView(activeRow);
					supervisorAcademicAffairsTermMng.grid01.setActiveCell(activeRow, 9);
					return false;
				}
				// 같은 날인 경우 시작시간 >= 종료시간 체크
				if (items[i].startDt.replace(/-/g, "") == items[i].endDt.replace(/-/g, "") && items[i].startTime.replace(/:/g, "") >= items[i].endTime.replace(/:/g, "")) {
					warningModal.show("확인", "시작시간이 종료시간보다 크거나 같을수 없습니다.");
					supervisorAcademicAffairsTermMng.grid01.scrollRowIntoView(activeRow);
					supervisorAcademicAffairsTermMng.grid01.setActiveCell(activeRow, 10);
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
		if (supervisorAcademicAffairsTermMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("학사력달력리스트", supervisorAcademicAffairsTermMng.grid01.getColumns(), supervisorAcademicAffairsTermMng.dataView01.getItems(), supervisorAcademicAffairsTermMng.menuInfo);
		}
	},
	
	//---------------------------------------------------
	// 검색조건: 과정구분 SelectBox 설정
	//---------------------------------------------------
	setGwajeongGb : function() {
	    $('#supervisorAcademicAffairsTermMng').find('#s_gwajeongGb').setCommonCodeList({
	         daeCd       : 'DC010'
	        ,sayongYn    : 'Y'
	        ,item02      : 'Y'
			,callbackFunc: supervisorAcademicAffairsTermMng.setGwajeongGbCallback
	    });
	},
	setGwajeongGbCallback : function() {
		// 첫번째 선택
		$('#supervisorAcademicAffairsTermMng').find('#s_gwajeongGb').prop("selectedIndex", 0).trigger("change");
	},

	//---------------------------------------------------
	// 검색조건: 훈련구분 SelectBox 설정
	//---------------------------------------------------
	setGubun : function() {
	    $('#supervisorAcademicAffairsTermMng').find('#s_gubun').setCommonCodeList({
	         codeLvl     : '4'
	        ,daeCd       : 'EE020'
	        ,sayongYn    : 'Y'
			,callbackFunc: supervisorAcademicAffairsTermMng.setGubunCallback
	    });
	},
	setGubunCallback : function() {
		// 첫번째 선택
		$('#supervisorAcademicAffairsTermMng').find('#s_gubun').prop("selectedIndex", 0).trigger("change");
	},

	//---------------------------------------------------
	// 검색조건: 업무구분 SelectBox 설정
	//---------------------------------------------------
	setSysGb : function() {
	    $('#supervisorAcademicAffairsTermMng').find('#s_sysGb').setCommonCodeList({
	         codeLvl     : '1'
			,callbackFunc: supervisorAcademicAffairsTermMng.setSysGbCallback
	    });
	},
	setSysGbCallback : function() {
		// 첫번째 선택
		$('#supervisorAcademicAffairsTermMng').find('#s_sysGb').prop("selectedIndex", 0).trigger("change");
	},

	//---------------------------------------------------
	// 검색조건: 상세업무 SelectBox 설정
	//---------------------------------------------------
	setEopmuGb : function() {
	    $('#supervisorAcademicAffairsTermMng').find('#s_eopmuGb').setCommonCodeList({
	         codeLvl     : '2'
	        ,daeCd       : $('#supervisorAcademicAffairsTermMng').find("#s_sysGb").val()
			,callbackFunc: supervisorAcademicAffairsTermMng.setEopmuGbCallback
		});
	},
	setEopmuGbCallback : function() {
		// 첫번째 선택
		$('#supervisorAcademicAffairsTermMng').find('#s_eopmuGb').prop("selectedIndex", 0).trigger("change");
	},

	//---------------------------------------------------
	// 학사력 유형 SelectBox 리스트 가져오기
	//---------------------------------------------------
	selectHaksaryeokYuhyeongList : async function() {
		var result = await $.ajax({
			url : contextRoot + "/supervisor/system/basicinfo/academicAffairsTermMng/selectHaksaryeokYuhyeongList.do",
			data : {
				s_eopmuGb: $('#supervisorAcademicAffairsTermMng').find("#s_eopmuGb").val(),
			},
			type : "post",
			dataType : "json"
		});

		// 학사력 유형 SelectBox 리스트 설정
		supervisorAcademicAffairsTermMng.haksaryeokYuhyeongList = result.resultList;
	},
};
</script>
