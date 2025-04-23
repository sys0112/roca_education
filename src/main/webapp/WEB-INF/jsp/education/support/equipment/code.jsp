<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!-- Multi Row 헤더인 경우 주석처리 -->
<!--
<style>
.slick-group-header {
	border-top: 1px solid #d3d3d3;
	border-bottom: 1px solid #d3d3d3;
}
</style>
-->

<%-- 오늘날짜 yyyy-MM-dd --%>
<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<div class="page-content" id="educationCode" style="padding: 0.25rem 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_jangbiBunryuCd" id="s_jangbiBunryuCd" title="장비분류 선택"></select>
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="교육장비/교보재명 입력..." name="s_name" id="s_name" title="교육장비/교보재명 입력" />
				</div>
				<div class="col-sm">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-3">
					<div class="row align-items-center mb-2" style="height: 31px;">
						<div class="col-sm-8 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">교육장비/교보재 분류 리스트</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="educationCode-myContainer01">
							<div id="educationCode-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-9">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">교육장비/교보재 리스트</div>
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
							<div class="col-sm-12" id="educationCode-myContainer02">
								<div id="educationCode-myGrid02" class="slick-container alpine-theme"></div>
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
	educationCode.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 장비구분
    $('#educationCode').find('#s_jangbiGb').setCommonCodeList({
	     daeCd       : 'ES020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "장비구분 선택"
	    ,callbackFunc : function() {
	    	// 장비분류 select 설정
		    $('#educationCode').find('#s_jangbiBunryuCd').setCommonCodeList({
		        url  	     : contextRoot + "/education/support/equipment/classification/selectClassificationList.do"
		        ,valueField  : 'jangbiBunryuCd'
		        ,labelField  : 'jangbiBunryuNm'
		        ,s_jangbiGb	 : $('#educationCode').find("#s_jangbiGb").val()
			    ,optionLabel : "장비분류 선택"
			});
	    }
	});

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	educationCode.tongjeGbList = ${tongjeGbList};	// 통제구분

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	educationCode.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 장비구분 변경
	$('#educationCode').find("#s_jangbiGb").on("change", function(e) {
    	// 장비분류 select 설정
	    $('#educationCode').find('#s_jangbiBunryuCd').setCommonCodeList({
	        url  	     : contextRoot + "/education/support/equipment/classification/selectClassificationList.do"
	        ,valueField  : 'jangbiBunryuCd'
	        ,labelField  : 'jangbiBunryuNm'
	        ,s_jangbiGb	 : $('#educationCode').find("#s_jangbiGb").val()
		    ,optionLabel : "장비분류 선택"
		});
	});

	// 조회
	$('#educationCode').find("#btnSelect01").on("click", function() {
		educationCode.selectList01();
	});
	// 신규
	$('#educationCode').find("#btnAdd02").on("click", function() {
		educationCode.rowAdd02();
	});
	// 저장
	$('#educationCode').find("#btnSave02").on("click", function() {
		educationCode.dataSave02();
	});
	// 삭제
	$('#educationCode').find("#btnDelete02").on("click", function() {
		educationCode.rowDelete02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	educationCode.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var educationCode = {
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
	// 그리드 SelectBox 목록 저장할 변수
	tongjeGbList : [],

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		educationCode.initGrid01();
		educationCode.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (educationCode.dataView01) educationCode.dataView01.destroy();
		if (educationCode.grid01) educationCode.grid01.destroy();

		educationCode.columns01 = [
		  	{id: "no"				,name: "No."	,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "jangbiGbNm"		,name: "장비구분"	,field: "jangbiGbNm"	,minWidth:  80	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jangbiBunryuNm"	,name: "장비분류"	,field: "jangbiBunryuNm",minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "sayongYn"			,name: "사용여부"	,field: "sayongYn"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox	},
		];

		// instantiate SlickGrid and SlickDataView
		educationCode.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		educationCode.grid01 = new Slick.Grid("#educationCode-myGrid01", educationCode.dataView01, educationCode.columns01, educationCode.options01);
		educationCode.grid01.setSelectionModel(new Slick.RowSelectionModel());

		educationCode.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#educationCode-myContainer01', // DOM element selector, can be an ID or a class name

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
		educationCode.grid01.registerPlugin(educationCode.resizer01);
	  	
		// 총 건수 초기화
	    $('#educationCode').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationCode.createHeaderRow01) educationCode.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationCode.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			educationCode.grid01.updateRowCount();
			educationCode.grid01.render();
			
			// 총 건수 표시
			$('#educationCode').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		educationCode.dataView01.onRowsChanged.subscribe(function (e, args) {
			educationCode.grid01.invalidateRows(args.rows);
			educationCode.grid01.render();
		});
		
		educationCode.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationCode.dataView01.sort(comparer, args.sortAsc);
		});

		educationCode.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") educationCode.dataView01.items[args.row].stat = "U";
		});
		
		educationCode.grid01.onClick.subscribe(function (e, args) {
	    	var item = educationCode.dataView01.getItem(args.row);
		  	if (e.getNativeEvent().target.classList.contains("toggleMenu")) {
		    	if (item) {
		      		if (!item._collapsed) {
		        		item._collapsed = true;
		      		} else {
		        		item._collapsed = false;
		      		}

		      		educationCode.dataView01.updateItem(item.id, item);
		    	}
		    	e.stopImmediatePropagation();
		  	}
		});

		educationCode.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = educationCode.dataView01.getItem(args.rows[0]);
	    	
	    	// 선택한 분류에 대한 교육장비/교보재 리스트 조회
	    	item.s_name = $("#educationCode").find("#s_name").val();
			setTimeout(function() {
				educationCode.selectList02(item);
			}, 100);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (educationCode.dataView02) educationCode.dataView02.destroy();
		if (educationCode.grid02) educationCode.grid02.destroy();

		educationCode.columns02 = [
		  	{id: "no"			,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "jangbiCd"		,name: "장비코드"		,field: "jangbiCd"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jangbiNm"		,name: "*한글 장비명"	,field: "jangbiNm"		,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "jangbiYakeoNm",name: "약어 한글명"	,field: "jangbiYakeoNm"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "jangbiNo"		,name: "장비번호"		,field: "jangbiNo"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "tongjeGb"		,name: "통제구분"		,field: "tongjeGb"		,minWidth:  80	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: educationCode.tongjeGbList	},
		  	{id: "sayongYn"		,name: "사용여부"		,field: "sayongYn"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox	},
		  	{id: "bigo"			,name: "비고"			,field: "bigo"			,minWidth: 500	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		educationCode.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		educationCode.grid02 = new Slick.Grid("#educationCode-myGrid02", educationCode.dataView02, educationCode.columns02, educationCode.options02);
		educationCode.grid02.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#educationCode').find('#detailArea').height();
		educationCode.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#educationCode-myContainer02', // DOM element selector, can be an ID or a class name
		
		     // optionally define some padding and dimensions
		     rightPadding: 0,    // defaults to 0
		     bottomPadding: 30, //23 + detailAreaHeight,  // defaults to 20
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
		educationCode.grid02.registerPlugin(educationCode.resizer02);
		
		// 총 건수 초기화
	    $('#educationCode').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationCode.createHeaderRow02) educationCode.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationCode.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			educationCode.grid02.updateRowCount();
			educationCode.grid02.render();
			
			// 총 건수 표시
			$('#educationCode').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		educationCode.dataView02.onRowsChanged.subscribe(function (e, args) {
			educationCode.grid02.invalidateRows(args.rows);
			educationCode.grid02.render();
		});
		
		educationCode.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationCode.dataView02.sort(comparer, args.sortAsc);
		});

		educationCode.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") educationCode.dataView02.items[args.row].stat = "U";
		});
		
		educationCode.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = educationCode.dataView02.getItem(args.rows[0]);
		});
	},

	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
				url : contextRoot + "/education/support/equipment/classification/selectClassificationList.do",
				data : {
					s_jangbiGb		: $("#educationCode").find("#s_jangbiGb").val(),
					s_jangbiBunryuCd: $("#educationCode").find("#s_jangbiBunryuCd").val(),
				},
				success : educationCode.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		educationCode.initGrid01();
		
		educationCode.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationCode.data01.length; i++){
			educationCode.data01[i].stat 	= "R";
			educationCode.data01[i].id 	= "id_" + i;
			educationCode.data01[i].no 	= i + 1;
			educationCode.data01[i].sort 	= (educationCode.data01[i].sort) ? educationCode.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationCode.dataView01.beginUpdate();
		educationCode.dataView01.setItems(educationCode.data01);
		educationCode.dataView01.endUpdate();
		
		educationCode.grid01.setFocus();
		educationCode.grid01.invalidate();
		
		// 첫번째 Row 선택
		educationCode.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/education/support/equipment/code/selectCodeList.do",
				data : item,
				success : educationCode.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		educationCode.initGrid02();
		
		educationCode.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationCode.data02.length; i++){
			educationCode.data02[i].stat 	= "R";
			educationCode.data02[i].id 	= "id_" + i;
			educationCode.data02[i].no	= i + 1;
			educationCode.data02[i].sort 	= (educationCode.data02[i].sort) ? educationCode.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationCode.dataView02.beginUpdate();
		educationCode.dataView02.setItems(educationCode.data02);
		educationCode.dataView02.endUpdate();
		
		educationCode.grid02.setFocus();
		educationCode.grid02.invalidate();

		// 첫번째 Row 선택
		educationCode.grid02.setActiveCell(0, 0);
	},

	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd02 : function() {
		var item = {
			stat			: "C",
			id				: "id_" + (new Date()).getTime(),
			sayongYn		: "Y",
			jangbiCd		: "자동생성",
			jangbiBunryuCd	: educationCode.dataView01.items[educationCode.grid01.activeRow].jangbiBunryuCd,	// 좌측 분류 리스트의 분류코드
		};
		educationCode.dataView02.beginUpdate();
		educationCode.dataView02.addItem(item);
		educationCode.dataView02.endUpdate();

		educationCode.grid02.setFocus();
		educationCode.grid02.invalidate();
		
		// 마지막 Row로 이동
		educationCode.grid02.scrollRowIntoView(educationCode.dataView02.items.length - 1);
		educationCode.grid02.setActiveCell(educationCode.dataView02.items.length - 1, 2);
	},

	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete02 : function() {
		if (educationCode.grid02.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (educationCode.grid02.activeRow === undefined || educationCode.grid02.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			educationCode.grid02.getEditController().commitCurrentEdit();
			
			var activeRow = educationCode.grid02.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (educationCode.grid02.data.items[activeRow].stat == "C") {
				educationCode.dataView02.deleteItem(educationCode.grid02.data.items[activeRow].id);
				educationCode.grid02.invalidate();
				return;
			}
			
			// 사용중 코드 확인
			if (educationCode.grid02.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 장비코드는 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + educationCode.grid02.data.items[activeRow].jangbiNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/education/support/equipment/code/deleteCode.do",
					data : educationCode.grid02.data.items[activeRow],
					success : educationCode.deleteCallback02
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			educationCode.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : function() {
		// 변경사항 반영
		educationCode.grid02.getEditController().commitCurrentEdit();

		var data = [];
		if (!educationCode.checkValid02(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/support/equipment/code/saveCode.do",
				data : {"dataList": JSON.stringify(data)},
				success : educationCode.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			educationCode.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid02 : function(data) {
		var items = educationCode.grid02.data.items;
		for (var i = 0; i < items.length; i++) {
			educationCode.grid02.scrollRowIntoView(items.length - 1);
			educationCode.grid02.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 장비명
				if (items[i].jangbiNm == null || items[i].jangbiNm.trim() === "") {
					warningModal.show("확인", "장비명을 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationCode.grid02.scrollRowIntoView(i);
						educationCode.grid02.setActiveCell(i, 2);
					});
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},

};
</script>
