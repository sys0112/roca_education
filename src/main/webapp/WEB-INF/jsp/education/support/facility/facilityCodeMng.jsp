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

<div class="page-content" id="educationFacilityCodeMng" style="padding: 0.25rem 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_geonmulGb" id="s_geonmulGb" title="시설구분 선택"></select> 
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="시설물명 입력..." name="s_name" id="s_name" title="시설물명 입력" />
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
					<div class="ms-1">시설물 코드 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="educationFacilityCodeMng-myContainer01">
					<div id="educationFacilityCodeMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="educationFacilityCodeMng-pagination01" class="tui-pagination"></div>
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
	educationFacilityCodeMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 시설구분
    $('#educationFacilityCodeMng').find('#s_geonmulGb').setCommonCodeList({
	     daeCd  	 : 'ES040'
	    ,sayongYn 	 : "Y"
	    ,soCd		 : "2"	// 시설물
	    ,callbackFunc : function() {
	    	// 조회
	    	educationFacilityCodeMng.selectList01();
    	}
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	educationFacilityCodeMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#educationFacilityCodeMng").find("#btnSelect01").on("click", function() {
		educationFacilityCodeMng.selectList01();
	});
	// 신규
	$("#educationFacilityCodeMng").find("#btnAdd01").on("click", function() {
		educationFacilityCodeMng.rowAdd01();
	});
	// 저장
	$("#educationFacilityCodeMng").find("#btnSave01").on("click", function() {
		educationFacilityCodeMng.dataSave01();
	});
	// 삭제
	$("#educationFacilityCodeMng").find("#btnDelete01").on("click", function() {
		educationFacilityCodeMng.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//educationFacilityCodeMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var educationFacilityCodeMng = {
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
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		educationFacilityCodeMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (educationFacilityCodeMng.dataView01) educationFacilityCodeMng.dataView01.destroy();
		if (educationFacilityCodeMng.grid01) educationFacilityCodeMng.grid01.destroy();

		educationFacilityCodeMng.columns01 = [
		  	{id: "no"				,name: "No."		,field: "no"			,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "geonmulCd"		,name: "코드"			,field: "geonmulCd"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "geonmulNm"		,name: "*시설물명"		,field: "geonmulNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "geonmulYakNm"		,name: "표준명칭"		,field: "geonmulYakNm"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "sincheongYn"		,name: "사용신청여부"	,field: "sincheongYn"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "sayongYn"			,name: "사용여부"		,field: "sayongYn"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "bigo"				,name: "비고"			,field: "bigo"			,minWidth: 500	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		educationFacilityCodeMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		educationFacilityCodeMng.grid01 = new Slick.Grid("#educationFacilityCodeMng-myGrid01", educationFacilityCodeMng.dataView01, educationFacilityCodeMng.columns01, educationFacilityCodeMng.options01);
		educationFacilityCodeMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		educationFacilityCodeMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#educationFacilityCodeMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		educationFacilityCodeMng.grid01.registerPlugin(educationFacilityCodeMng.resizer01);
	  	
	  	// 페이징 처리
	    educationFacilityCodeMng.pagination01 = new tui.Pagination('#educationFacilityCodeMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    educationFacilityCodeMng.dataView01.setPagingOptions({ pageSize: 20 });
	    educationFacilityCodeMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			educationFacilityCodeMng.grid01.getEditController().commitCurrentEdit();
			educationFacilityCodeMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#educationFacilityCodeMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationFacilityCodeMng.createHeaderRow01) educationFacilityCodeMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationFacilityCodeMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			educationFacilityCodeMng.grid01.updateRowCount();
			educationFacilityCodeMng.grid01.render();
			
			// 총 건수 표시
			$('#educationFacilityCodeMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			educationFacilityCodeMng.pagination01.reset(args.itemCount);
		});
		
		educationFacilityCodeMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			educationFacilityCodeMng.grid01.invalidateRows(args.rows);
			educationFacilityCodeMng.grid01.render();
		});
		
		educationFacilityCodeMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationFacilityCodeMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			educationFacilityCodeMng.pagination01.movePageTo(1);
		});

		educationFacilityCodeMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = educationFacilityCodeMng.pagination01.getCurrentPage();
			var activeRow = educationFacilityCodeMng.grid01.activeRow + (educationFacilityCodeMng.pagination01._options.itemsPerPage * (educationFacilityCodeMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") educationFacilityCodeMng.dataView01.items[activeRow].stat = "U";
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/education/support/facility/facilityCodeMng/selectFacilityCodeList.do",
			data : {
				s_geonmulGb	: $("#educationFacilityCodeMng").find("#s_geonmulGb").val(),
				s_name		: $("#educationFacilityCodeMng").find("#s_name").val(),
			},
			success : educationFacilityCodeMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		educationFacilityCodeMng.initGrid01();
		
		educationFacilityCodeMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationFacilityCodeMng.data01.length; i++){
			educationFacilityCodeMng.data01[i].stat 	= "R";
			educationFacilityCodeMng.data01[i].id 		= "id_" + i;
			educationFacilityCodeMng.data01[i].no 		= i + 1;
			educationFacilityCodeMng.data01[i].sort 	= (educationFacilityCodeMng.data01[i].sort) ? educationFacilityCodeMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationFacilityCodeMng.dataView01.beginUpdate();
		educationFacilityCodeMng.dataView01.setItems(educationFacilityCodeMng.data01);
		educationFacilityCodeMng.dataView01.endUpdate();
		
		educationFacilityCodeMng.grid01.setFocus();
		educationFacilityCodeMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		educationFacilityCodeMng.grid01.getEditController().commitCurrentEdit();

		var item = {
				stat			: "C",
				id				: "id_" + (new Date()).getTime(),
				sayongYn		: "Y",
				geonmulGb		: $("#educationFacilityCodeMng").find("#s_geonmulGb").val(),	// 검색조건의 시설구분
				geonmulCd		: "자동생성",
				};
		educationFacilityCodeMng.dataView01.beginUpdate();
		educationFacilityCodeMng.dataView01.addItem(item);
		educationFacilityCodeMng.dataView01.endUpdate();
		
		educationFacilityCodeMng.grid01.setFocus();
		educationFacilityCodeMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		educationFacilityCodeMng.pagination01.reset(educationFacilityCodeMng.dataView01.items.length);
		educationFacilityCodeMng.dataView01.setPagingOptions({ pageNum: educationFacilityCodeMng.pagination01._getLastPage() - 1 });
		educationFacilityCodeMng.pagination01.movePageTo(educationFacilityCodeMng.pagination01._getLastPage());
		educationFacilityCodeMng.grid01.scrollRowIntoView((educationFacilityCodeMng.dataView01.items.length - (educationFacilityCodeMng.pagination01._options.itemsPerPage * (educationFacilityCodeMng.pagination01._getLastPage() - 1))) - 1);
		educationFacilityCodeMng.grid01.setActiveCell((educationFacilityCodeMng.dataView01.items.length - (educationFacilityCodeMng.pagination01._options.itemsPerPage * (educationFacilityCodeMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (educationFacilityCodeMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (educationFacilityCodeMng.grid01.activeRow === undefined || educationFacilityCodeMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			educationFacilityCodeMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = educationFacilityCodeMng.pagination01.getCurrentPage();
			var activeRow = educationFacilityCodeMng.grid01.activeRow + (educationFacilityCodeMng.pagination01._options.itemsPerPage * (educationFacilityCodeMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (educationFacilityCodeMng.grid01.data.items[activeRow].stat == "C") {
				educationFacilityCodeMng.dataView01.deleteItem(educationFacilityCodeMng.grid01.data.items[activeRow].id);
				educationFacilityCodeMng.grid01.invalidate();
				educationFacilityCodeMng.pagination01.reset(educationFacilityCodeMng.grid01.data.items.length);
				educationFacilityCodeMng.pagination01.movePageTo(activePage);
				return;
			}
			
			confirmModal.show("삭제확인", "[" + educationFacilityCodeMng.grid01.data.items[activeRow].geonmulNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/education/support/facility/facilityCodeMng/deleteFacilityCode.do",
					data : educationFacilityCodeMng.grid01.data.items[activeRow],
					success : educationFacilityCodeMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			educationFacilityCodeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		educationFacilityCodeMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!educationFacilityCodeMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		
		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/support/facility/facilityCodeMng/saveFacilityCode.do",
				data : {"dataList": JSON.stringify(data)},
				success : educationFacilityCodeMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			educationFacilityCodeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = educationFacilityCodeMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			educationFacilityCodeMng.grid01.scrollRowIntoView((items.length - (educationFacilityCodeMng.pagination01._options.itemsPerPage * (educationFacilityCodeMng.pagination01._getLastPage() - 1))) - 1);
			educationFacilityCodeMng.grid01.setActiveCell((educationFacilityCodeMng.dataView01.items.length - (educationFacilityCodeMng.pagination01._options.itemsPerPage * (educationFacilityCodeMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / educationFacilityCodeMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % educationFacilityCodeMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				educationFacilityCodeMng.pagination01.movePageTo(activePage);
				
				// 시설물명
				if (items[i].geonmulNm == null || items[i].geonmulNm.trim() === "") {
					warningModal.show("확인", "시설물명을 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						educationFacilityCodeMng.grid01.scrollRowIntoView(activeRow);
						educationFacilityCodeMng.grid01.setActiveCell(activeRow, 2);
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
