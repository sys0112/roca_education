<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<div class="page-content" id="reserveOrderMng" style="padding: 0.25rem 3px 3px 3px">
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
					<input type="text" class="form-control form-control-sm" placeholder="업무명 입력..." name="s_eopmuNm" id="s_eopmuNm" title="업무명 입력" />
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
					<div class="ms-1">교육과정별 기수관리</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="reserveOrderMng-myContainer01">
					<div id="reserveOrderMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="reserveOrderMng-pagination01" class="tui-pagination"></div>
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
	reserveOrderMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	reserveOrderMng.gwajeongGbList = ${gwajeongGbList};
	reserveOrderMng.sinbunGbList = ${sinbunGbList};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	reserveOrderMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#reserveOrderMng").find("#btnSelect01").on("click", function() {
		reserveOrderMng.selectList01();
	});
	// 엑셀
	$("#reserveOrderMng").find("#btnExcel01").on("click", function() {
		reserveOrderMng.excel01();
	});
	// 신규
	$("#reserveOrderMng").find("#btnAdd01").on("click", function() {
		reserveOrderMng.rowAdd01();
	});
	// 저장
	$("#reserveOrderMng").find("#btnSave01").on("click", function() {
		reserveOrderMng.dataSave01();
	});
	// 삭제
	$("#reserveOrderMng").find("#btnDelete01").on("click", function() {
		reserveOrderMng.rowDelete01();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	reserveOrderMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var reserveOrderMng = {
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
		headerHeight: headerHeight*2,	// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 그리드 SelectBox 목록 저장할 변수
	gwajeongGbList : [],
	sinbunGbList : [],
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = reserveOrderMng.grid01.getHeader();
	    var headerColumnWidthDiff = reserveOrderMng.grid01.getHeaderColumnWidthDiff();
	    const columns = reserveOrderMng.grid01.getColumns();

		var preHeaderPanelElm = reserveOrderMng.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${reserveOrderMng.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#reserveOrderMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#reserveOrderMng").find("#" + m.id + "_colspan")[0]);
	    	}
	    	
    		if (m) {
        		if (lastColumnGroup === m.columnGroup && i>0) {
          			widthTotal += m.width;
          			headerElm.style.width = `\${widthTotal - headerColumnWidthDiff}px`;
        		} else {
            		widthTotal = m.width;
		            headerElm = document.createElement("div");
		            headerElm.className = "slick-group-header-span slick-group-header-cell slick-header-column";
		            headerElm.style.width = `\${m.width - headerColumnWidthDiff}px`;
		            headerElm.dataset.group = m.columnGroup || "";
	
		            const spanElm = document.createElement("span");
		            spanElm.className = "slick-column-name";
		            spanElm.textContent = m.columnGroupText || "";
		            headerElm.appendChild(spanElm);
		            if (spanElm.textContent == "") headerElm.classList.remove("slick-group-header-span");
		            preHeaderPanelElm.appendChild(headerElm);
		        }
		        
        		// 헤더 Merge 처리 시작
		        if (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup) {
		        	// 병합 대상 첫번째 컬럼 정보
		        	var info = {"id": m.id, "left": $("#"+ reserveOrderMng.grid01.getHeaderColumn(m.id).id).position().left};
		        	mergeStartInfo.push(info);
		        }
		        
		        if (m.headerColspan && (i == (columns.length-1) || m.columnGroup != columns[i+1].columnGroup)) {
		        	var mergeCol = headerElm.cloneNode(true);
		        	mergeCol.id = m.id + "_colspan";
		        	//mergeCol.classList.remove("slick-group-header-span");
		        	mergeCol.style.position = "absolute";
		        	//mergeCol.style.backgroundColor = "var(--alpine-header-bg-color,#f8f8f8)";
		        	mergeCol.style.left = mergeStartInfo.pop().left + "px";
		        	header.appendChild(mergeCol);
		        }
		        
		        if (m.headerColspan) {
		        	// 헤더 Merge 대상 컬럼인 경우  height, top 조정
		        	$("#"+ reserveOrderMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ reserveOrderMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		reserveOrderMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (reserveOrderMng.dataView01) reserveOrderMng.dataView01.destroy();
		if (reserveOrderMng.grid01) reserveOrderMng.grid01.destroy();

		reserveOrderMng.columns01 = [
		  	{id: "no"			,name: "No."		,field: "no"		,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gwajeongGb"	,name: "*과정구분"		,field: "gwajeongGb",minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: reserveOrderMng.gwajeongGbList	},
		  	{id: "sinbunGb"		,name: "*세부과정"		,field: "sinbunGb"	,minWidth: 150	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: reserveOrderMng.sinbunGbList	},
		  	{id: "gisu"			,name: "*기수"		,field: "gisu"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "hunryeonNm"	,name: "*교육과정명"	,field: "hunryeonNm",minWidth: 250	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "startDt"		,name: "*시작일자"		,field: "startDt"	,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr,columnGroup: "교육기간"	,columnGroupText: "교육기간"	,headerColspan: true},
		  	{id: "endDt"		,name: "*종료일자"		,field: "endDt"		,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr,columnGroup: "교육기간"	,columnGroupText: "교육기간"	,headerColspan: true},
		  	{id: "jusu"			,name: "교육<br>주수"	,field: "jusu"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "bigo"			,name: "비고"			,field: "bigo"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		];

		// instantiate SlickGrid and SlickDataView
		reserveOrderMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		reserveOrderMng.grid01 = new Slick.Grid("#reserveOrderMng-myGrid01", reserveOrderMng.dataView01, reserveOrderMng.columns01, reserveOrderMng.options01);
		reserveOrderMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		reserveOrderMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#reserveOrderMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		reserveOrderMng.grid01.registerPlugin(reserveOrderMng.resizer01);
	  	
	  	// 페이징 처리
	    reserveOrderMng.pagination01 = new tui.Pagination('#reserveOrderMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    reserveOrderMng.dataView01.setPagingOptions({ pageSize: 20 });
	    reserveOrderMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			reserveOrderMng.grid01.getEditController().commitCurrentEdit();
			reserveOrderMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
	    // 총 건수 초기화
	    $('#reserveOrderMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (reserveOrderMng.createHeaderRow01) reserveOrderMng.createHeaderRow01();	    
	    
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		reserveOrderMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			reserveOrderMng.grid01.updateRowCount();
			reserveOrderMng.grid01.render();
			
			// 총 건수 표시
			$('#reserveOrderMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			reserveOrderMng.pagination01.reset(args.itemCount);
		});
		
		reserveOrderMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			reserveOrderMng.grid01.invalidateRows(args.rows);
			reserveOrderMng.grid01.render();
		});
		
		reserveOrderMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    reserveOrderMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			reserveOrderMng.pagination01.movePageTo(1);
		});

		reserveOrderMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = reserveOrderMng.pagination01.getCurrentPage();
			var activeRow = reserveOrderMng.grid01.activeRow + (reserveOrderMng.pagination01._options.itemsPerPage * (reserveOrderMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") reserveOrderMng.dataView01.items[activeRow].stat = "U";
		});

		// 헤더 grouping 관련 다시 그리기
		reserveOrderMng.grid01.onRendered.subscribe(function (e, args) {
			reserveOrderMng.createHeaderRow01();
		});
		
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/reserve/supervisor/academic/orderMng/selectOrderList.do",
			data : {
				s_eopmuNm: $("#reserveOrderMng").find("#s_eopmuNm").val(),
			},
			success : reserveOrderMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		reserveOrderMng.initGrid01();
		
		reserveOrderMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < reserveOrderMng.data01.length; i++){
			reserveOrderMng.data01[i].stat 	= "R";
			reserveOrderMng.data01[i].id 		= "id_" + i;
			reserveOrderMng.data01[i].no 		= i + 1;
			reserveOrderMng.data01[i].sort 	= (reserveOrderMng.data01[i].sort) ? reserveOrderMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		reserveOrderMng.dataView01.beginUpdate();
		reserveOrderMng.dataView01.setItems(reserveOrderMng.data01);
		reserveOrderMng.dataView01.endUpdate();
		
		reserveOrderMng.grid01.setFocus();
		reserveOrderMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		reserveOrderMng.grid01.getEditController().commitCurrentEdit();

		var item = {
				stat	: "C",
				id		: "id_" + (new Date()).getTime(),
				sayongYn: "Y",
				};
		reserveOrderMng.dataView01.beginUpdate();
		reserveOrderMng.dataView01.addItem(item);
		reserveOrderMng.dataView01.endUpdate();
		
		reserveOrderMng.grid01.setFocus();
		reserveOrderMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		reserveOrderMng.pagination01.reset(reserveOrderMng.dataView01.items.length);
		reserveOrderMng.dataView01.setPagingOptions({ pageNum: reserveOrderMng.pagination01._getLastPage() - 1 });
		reserveOrderMng.pagination01.movePageTo(reserveOrderMng.pagination01._getLastPage());
		reserveOrderMng.grid01.scrollRowIntoView((reserveOrderMng.dataView01.items.length - (reserveOrderMng.pagination01._options.itemsPerPage * (reserveOrderMng.pagination01._getLastPage() - 1))) - 1);
		reserveOrderMng.grid01.setActiveCell((reserveOrderMng.dataView01.items.length - (reserveOrderMng.pagination01._options.itemsPerPage * (reserveOrderMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (reserveOrderMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (reserveOrderMng.grid01.activeRow === undefined || reserveOrderMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			reserveOrderMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = reserveOrderMng.pagination01.getCurrentPage();
			var activeRow = reserveOrderMng.grid01.activeRow + (reserveOrderMng.pagination01._options.itemsPerPage * (reserveOrderMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (reserveOrderMng.grid01.data.items[activeRow].stat == "C") {
				reserveOrderMng.dataView01.deleteItem(reserveOrderMng.grid01.data.items[activeRow].id);
				reserveOrderMng.grid01.invalidate();
				reserveOrderMng.pagination01.reset(reserveOrderMng.grid01.data.items.length);
				reserveOrderMng.pagination01.movePageTo(activePage);
				return;
			}
			
			// 사용중 코드 확인
			if (reserveOrderMng.grid01.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 업무코드는 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + reserveOrderMng.grid01.data.items[activeRow].eopmuNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/menu/businessMng/deleteBusiness.do",
					data : reserveOrderMng.grid01.data.items[activeRow],
					success : reserveOrderMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			reserveOrderMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		reserveOrderMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!reserveOrderMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/menu/businessMng/saveBusiness.do",
				data : {"dataList": JSON.stringify(data)},
				success : reserveOrderMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			reserveOrderMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = reserveOrderMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			reserveOrderMng.grid01.scrollRowIntoView((items.length - (reserveOrderMng.pagination01._options.itemsPerPage * (reserveOrderMng.pagination01._getLastPage() - 1))) - 1);
			reserveOrderMng.grid01.setActiveCell((reserveOrderMng.dataView01.items.length - (reserveOrderMng.pagination01._options.itemsPerPage * (reserveOrderMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / reserveOrderMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % reserveOrderMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				reserveOrderMng.pagination01.movePageTo(activePage);
				
				// 업무구분
				if (items[i].eopmuGb == null || items[i].eopmuGb === "") {
					warningModal.show("확인", "업무구분을 선택 하십시오.");
					reserveOrderMng.grid01.scrollRowIntoView(activeRow);
					reserveOrderMng.grid01.setActiveCell(activeRow, 1);
					return false;
				}
				// 업무코드
				if (items[i].eopmuCd == null || items[i].eopmuCd === "" || items[i].eopmuCd.trim().length != 3) {
					warningModal.show("확인", "업무코드를 3자리로 입력 하십시오.");
					reserveOrderMng.grid01.scrollRowIntoView(activeRow);
					reserveOrderMng.grid01.setActiveCell(activeRow, 2);
					return false;
				}
				// 업무영문명
				if (items[i].eopmuEcd == null || items[i].eopmuEcd.trim() === "") {
					warningModal.show("확인", "업무영문명을 입력 하십시오.");
					reserveOrderMng.grid01.scrollRowIntoView(activeRow);
					reserveOrderMng.grid01.setActiveCell(activeRow, 3);
					return false;
				}
				// 업무명
				if (items[i].eopmuNm == null || items[i].eopmuNm.trim() === "") {
					warningModal.show("확인", "업무명을 입력 하십시오.");
					reserveOrderMng.grid01.scrollRowIntoView(activeRow);
					reserveOrderMng.grid01.setActiveCell(activeRow, 4);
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
		if (reserveOrderMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("업무리스트", reserveOrderMng.grid01.getColumns(), reserveOrderMng.dataView01.getItems(), reserveOrderMng.menuInfo);
		}
	},
};
</script>
