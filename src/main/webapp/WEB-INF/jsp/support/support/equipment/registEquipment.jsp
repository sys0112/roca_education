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

<!-- 장비 등록/수정 모달 -->
<jsp:include page="./popup/writeEducationalEquipmentPopup.jsp" />

<div class="page-content" id="supportRegistEquipment" style="padding: 0.25rem 3px 3px 3px">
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
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_jangbiSangtae" id="s_jangbiSangtae" title="장비상태 선택"></select>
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
					<div class="ms-1">교육장비/교보재 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDiscard"><i class="bx bx-trash"></i>폐기처리</button>
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supportRegistEquipment-myContainer01">
					<div id="supportRegistEquipment-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supportRegistEquipment-pagination01" class="tui-pagination"></div>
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
	supportRegistEquipment.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 장비구분
    $('#supportRegistEquipment').find('#s_jangbiGb').setCommonCodeList({
	     daeCd       : 'ES020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "장비구분 선택"
	    ,callbackFunc : function() {
	    	// 장비분류 select 설정
		    $('#supportRegistEquipment').find('#s_jangbiBunryuCd').setCommonCodeList({
		        url  	     : contextRoot + "/support/support/equipment/classification/selectClassificationList.do"
		        ,valueField  : 'jangbiBunryuCd'
		        ,labelField  : 'jangbiBunryuNm'
		        ,s_jangbiGb	 : $('#supportRegistEquipment').find("#s_jangbiGb").val()
			    ,optionLabel : "장비분류 선택"
			});
	    }
	});
	// 장비상태
    $('#supportRegistEquipment').find('#s_jangbiSangtae').setCommonCodeList({
	     daeCd       : 'ES270'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "장비상태 선택"
	});

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	supportRegistEquipment.jangbiGbList 	    = ${jangbiGbList};			// 장비구분
	supportRegistEquipment.jangbiBunryuCdList = ${jangbiBunryuCdList};	// 장비분류
	supportRegistEquipment.tongjeGbList       = ${tongjeGbList};			// 통제구분
	supportRegistEquipment.jangbiSangtaeList  = ${jangbiSangtaeList};		// 장비상태
	
	// 장비분류 Json 객체의 분류코드, 분류명 키 명칭 code, name으로 변경
	supportRegistEquipment.jangbiBunryuCdList.forEach(function(item) {
		delete Object.assign(item, {code: item.jangbiBunryuCd})['jangbiBunryuCd'];
		delete Object.assign(item, {name: item.jangbiBunryuNm})['jangbiBunryuNm'];
	});
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supportRegistEquipment.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 장비구분 변경
	$('#supportRegistEquipment').find("#s_jangbiGb").on("change", function(e) {
    	// 장비분류 select 설정
	    $('#supportRegistEquipment').find('#s_jangbiBunryuCd').setCommonCodeList({
	        url  	     : contextRoot + "/support/support/equipment/classification/selectClassificationList.do"
	        ,valueField  : 'jangbiBunryuCd'
	        ,labelField  : 'jangbiBunryuNm'
	        ,s_jangbiGb	 : $('#supportRegistEquipment').find("#s_jangbiGb").val()
		    ,optionLabel : "장비분류 선택"
		});
	});

	// 조회
	$("#supportRegistEquipment").find("#btnSelect01").on("click", function() {
		supportRegistEquipment.selectList01();
	});
	// 신규
	$("#supportRegistEquipment").find("#btnAdd01").on("click", function() {
		supportRegistEquipment.rowAdd01();
	});
	// 삭제
	$("#supportRegistEquipment").find("#btnDelete01").on("click", function() {
		supportRegistEquipment.rowDelete01();
	});
	// 폐기처리
	$("#supportRegistEquipment").find("#btnDiscard").on("click", function() {
		supportRegistEquipment.discard();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supportRegistEquipment.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supportRegistEquipment = {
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
	// 그리드 SelectBox 목록 저장할 변수
	jangbiGbList : [],
	jangbiBunryuCdList : [],
	tongjeGbList : [],
	jangbiSangtaeList : [],
	
	//---------------------------------------------------
	// Formatter 함수
	//---------------------------------------------------
	TaskNameFormatter01 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

		// 장비명 컬럼 링크표시
		if (columnDef.field == "jangbiNm") {
			return `<a href="#">\${value}</a>`;
		}
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		supportRegistEquipment.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supportRegistEquipment.dataView01) supportRegistEquipment.dataView01.destroy();
		if (supportRegistEquipment.grid01) supportRegistEquipment.grid01.destroy();

		// checkboxSelector 생성
		supportRegistEquipment.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		supportRegistEquipment.columns01 = [
			supportRegistEquipment.checkboxSelector01.getColumnDefinition(),
		  	{id: "no"				,name: "No."	,field: "no"			,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "deungrokNo"		,name: "등록번호"	,field: "deungrokNo"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jangbiGb"			,name: "장비구분"	,field: "jangbiGb"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text	,formatter: SelectFormatter	,dataSource: supportRegistEquipment.jangbiGbList	},
		  	{id: "jangbiBunryuCd"	,name: "장비분류"	,field: "jangbiBunryuCd",minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text	,formatter: SelectFormatter	,dataSource: supportRegistEquipment.jangbiBunryuCdList},
		  	{id: "jangbiNm"			,name: "장비명"	,field: "jangbiNm"		,minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,formatter: supportRegistEquipment.TaskNameFormatter01},
		  	{id: "guipcheo"			,name: "구입처"	,field: "guipcheo"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "guipDt"			,name: "구입일자"	,field: "guipDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "suryang"			,name: "수량"		,field: "suryang"		,minWidth: 100	,cssClass: "text-end"	,resizable: true	,sortable: false},
		  	{id: "tongjeGb"			,name: "통제구분"	,field: "tongjeGb"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text	,formatter: SelectFormatter	,dataSource: supportRegistEquipment.tongjeGbList	},
		  	{id: "jangbiSangtae"	,name: "장비상태"	,field: "jangbiSangtae"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text	,formatter: SelectFormatter	,dataSource: supportRegistEquipment.jangbiSangtaeList	},
		];

		// instantiate SlickGrid and SlickDataView
		supportRegistEquipment.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supportRegistEquipment.grid01 = new Slick.Grid("#supportRegistEquipment-myGrid01", supportRegistEquipment.dataView01, supportRegistEquipment.columns01, supportRegistEquipment.options01);
		supportRegistEquipment.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		supportRegistEquipment.grid01.registerPlugin(supportRegistEquipment.checkboxSelector01);

		supportRegistEquipment.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supportRegistEquipment-myContainer01', // DOM element selector, can be an ID or a class name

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
		supportRegistEquipment.grid01.registerPlugin(supportRegistEquipment.resizer01);
	  	
	  	// 페이징 처리
	    supportRegistEquipment.pagination01 = new tui.Pagination('#supportRegistEquipment-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supportRegistEquipment.dataView01.setPagingOptions({ pageSize: 20 });
	    supportRegistEquipment.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supportRegistEquipment.grid01.getEditController().commitCurrentEdit();
			supportRegistEquipment.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
			
			// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
			supportRegistEquipment.grid01.setSelectedRows([]);
	    });
	  	
		// 총 건수 초기화
	    $('#supportRegistEquipment').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supportRegistEquipment.createHeaderRow01) supportRegistEquipment.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supportRegistEquipment.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supportRegistEquipment.grid01.updateRowCount();
			supportRegistEquipment.grid01.render();
			
			// 총 건수 표시
			$('#supportRegistEquipment').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supportRegistEquipment.pagination01.reset(args.itemCount);
		});
		
		supportRegistEquipment.dataView01.onRowsChanged.subscribe(function (e, args) {
			supportRegistEquipment.grid01.invalidateRows(args.rows);
			supportRegistEquipment.grid01.render();
		});
		
		supportRegistEquipment.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supportRegistEquipment.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supportRegistEquipment.pagination01.movePageTo(1);
		});

		supportRegistEquipment.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supportRegistEquipment.pagination01.getCurrentPage();
			var activeRow = supportRegistEquipment.grid01.activeRow + (supportRegistEquipment.pagination01._options.itemsPerPage * (supportRegistEquipment.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supportRegistEquipment.dataView01.items[activeRow].stat = "U";
		});

		// 클릭 이벤트 처리
		supportRegistEquipment.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supportRegistEquipment.grid01.getEditController().commitCurrentEdit();

			var item = supportRegistEquipment.dataView01.getItem(args.row);
	    	    	
	    	// 제목
	    	if (args.cell == 5) {
	    		//---------------------------------------------------
	    		// 교육장비/교보재 수정 팝업
	    		//---------------------------------------------------
	    		// 파라미터 설정
	    		item.stat = "U";
	    		supportRegistEquipment.writeEducationalEquipment(item);
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/equipment/registEquipment/selectEquipmentList.do",
			data : {
				s_jangbiGb		: $("#supportRegistEquipment").find("#s_jangbiGb").val(),
				s_jangbiBunryuCd: $("#supportRegistEquipment").find("#s_jangbiBunryuCd").val(),
				s_name			: $("#supportRegistEquipment").find("#s_name").val(),
				s_jangbiSangtae	: $("#supportRegistEquipment").find("#s_jangbiSangtae").val(),
			},
			success : supportRegistEquipment.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supportRegistEquipment.initGrid01();
		
		supportRegistEquipment.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supportRegistEquipment.data01.length; i++){
			supportRegistEquipment.data01[i].stat 	= "R";
			supportRegistEquipment.data01[i].id 		= "id_" + i;
			supportRegistEquipment.data01[i].no 		= i + 1;
			supportRegistEquipment.data01[i].sort 	= (supportRegistEquipment.data01[i].sort) ? supportRegistEquipment.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		supportRegistEquipment.dataView01.beginUpdate();
		supportRegistEquipment.dataView01.setItems(supportRegistEquipment.data01);
		supportRegistEquipment.dataView01.endUpdate();
		
		supportRegistEquipment.grid01.setFocus();
		supportRegistEquipment.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가(신규)
	//---------------------------------------------------
	rowAdd01 : function() {
		var item = {
			stat			: "C",
			deungrokNo		: "(저장시 자동생성)",
			guipDt			: "${SYSDATE}",
		};

		supportRegistEquipment.writeEducationalEquipment(item);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supportRegistEquipment.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supportRegistEquipment.grid01.activeRow === undefined || supportRegistEquipment.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supportRegistEquipment.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supportRegistEquipment.pagination01.getCurrentPage();
			var activeRow = supportRegistEquipment.grid01.activeRow + (supportRegistEquipment.pagination01._options.itemsPerPage * (supportRegistEquipment.pagination01.getCurrentPage() - 1));
			
			confirmModal.show("삭제확인", "[" + supportRegistEquipment.grid01.data.items[activeRow].jangbiNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/support/support/equipment/registEquipment/deleteEquipment.do",
					data : supportRegistEquipment.grid01.data.items[activeRow],
					success : supportRegistEquipment.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supportRegistEquipment.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 폐기처리
	//---------------------------------------------------
	discard : function() {
		var data = [];
		var items = supportRegistEquipment.grid01.data.rows;
		
		var selctedIdx = supportRegistEquipment.grid01.getSelectedRows();
		
		// 선택한 데이터 담기
		for (var i = 0; i < selctedIdx.length; i++) {
			items[selctedIdx[i]].stat = "D";
			data.push(items[selctedIdx[i]]);
		}

		if (data.length == 0) {
			warningModal.show("확인", "폐기처리할 데이터가 없습니다.");
			return;
		}
		
		// 유효성 체크
		for (var i = 0; i < data.length; i++) {
			// 장비상태
			if (data[i].jangbiSangtae == "99") {
				warningModal.show("확인", "[" + data[i].jangbiNm + "] 이미 폐기처리된 장비(교보재)입니다.");
				return;
			}
		}

		confirmModal.show("저장확인", "선택한 " + data.length + "건의 장비(교보재)를 폐기처리 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/support/support/equipment/registEquipment/discardEquipment.do",
				data : {"dataList": JSON.stringify(data)},
				success : supportRegistEquipment.discardCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	discardCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 처리 성공이므로 재조회
			supportRegistEquipment.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 장비 등록/수정
	//---------------------------------------------------
	writeEducationalEquipment : function(item) {
		// 파라미터 설정
		writeEducationalEquipmentModal.paramItem = item;

		// 장비 등록/수정 모달 열기
		openModalPopup("writeEducationalEquipmentModal");
	},

};
</script>
