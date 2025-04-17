<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!--  
<style>
.slick-group-header {
	border-top: 1px solid #d3d3d3;
	border-bottom: 1px solid #d3d3d3;
}
</style>
-->

<div class="page-content" id="supervisorOfficialSealMng" style="padding: 0.25rem 3px 3px 3px">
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
					<input type="text" class="form-control form-control-sm" placeholder="직인용도 입력..." name="s_yongdo" id="s_yongdo" title="직인용도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_sayongYn" id="s_sayongYn" title="사용여부 선택">
						<option value="">전체</option>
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
			<div class="row align-items-center mb-2">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">직인 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supervisorOfficialSealMng-myContainer01">
					<div id="supervisorOfficialSealMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supervisorOfficialSealMng-pagination01" class="tui-pagination"></div>
			</div>
		</div>
	</div>
	
	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".png,.jpg,.jpeg,.gif,.bmp" onchange="supervisorOfficialSealMng.searchFile(this);" />		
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
	supervisorOfficialSealMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorOfficialSealMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#supervisorOfficialSealMng").find("#btnSelect01").on("click", function() {
		supervisorOfficialSealMng.selectList01();
	});
	// 신규
	$("#supervisorOfficialSealMng").find("#btnAdd01").on("click", function() {
		supervisorOfficialSealMng.rowAdd01();
	});
	// 저장
	$("#supervisorOfficialSealMng").find("#btnSave01").on("click", function() {
		supervisorOfficialSealMng.dataSave01();
	});
	// 삭제
	$("#supervisorOfficialSealMng").find("#btnDelete01").on("click", function() {
		supervisorOfficialSealMng.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	supervisorOfficialSealMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorOfficialSealMng = {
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
		rowHeight: 100,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 true (default: false)
	},
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = supervisorOfficialSealMng.grid01.getHeader();
	    var headerColumnWidthDiff = supervisorOfficialSealMng.grid01.getHeaderColumnWidthDiff();
	    const columns = supervisorOfficialSealMng.grid01.getColumns();

		var preHeaderPanelElm = supervisorOfficialSealMng.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${supervisorOfficialSealMng.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#supervisorOfficialSealMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#supervisorOfficialSealMng").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ supervisorOfficialSealMng.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ supervisorOfficialSealMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ supervisorOfficialSealMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		supervisorOfficialSealMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorOfficialSealMng.dataView01) supervisorOfficialSealMng.dataView01.destroy();
		if (supervisorOfficialSealMng.grid01) supervisorOfficialSealMng.grid01.destroy();

		supervisorOfficialSealMng.columns01 = [
		  	{id: "jikinCd"		,name: "직인코드"	,field: "jikinCd"		,minWidth: 	80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jikinYongdo"	,name: "직인용도"	,field: "jikinYongdo"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "buseoCd"		,name: ""		,field: "buseoCd"		,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false																					,columnGroup: "관련부서"	,columnGroupText: "관련부서"	,headerColspan: true	},
		  	{id: "btnSearch"	,name: ""		,field: "btnSearch"		,minWidth: 	40	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "관련부서"	,columnGroupText: "관련부서"	,headerColspan: true	},
		  	{id: "buseoNm"		,name: ""		,field: "buseoNm"		,minWidth: 120	,cssClass: "text-center",resizable: false	,sortable: false																					,columnGroup: "관련부서"	,columnGroupText: "관련부서"	,headerColspan: true	},
		  	{id: "jikinFileId"	,name: "직인이미지",field: "jikinFileId"	,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.Image	},
		  	{id: "btnSearch1"	,name: "선택"		,field: "btnSearch1"	,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonFileSearch	},
		  	{id: "ejikinFileId"	,name: "영문직인"	,field: "ejikinFileId"	,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.Image	},
		  	{id: "btnSearch2"	,name: "선택"		,field: "btnSearch2"	,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonFileSearch	},
		  	{id: "sayongYn"		,name: "사용여부"	,field: "sayongYn"		,minWidth: 	80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox	},
		  	{id: "bigo"			,name: "비고"		,field: "bigo"			,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		];
		
		// instantiate SlickGrid and SlickDataView
		supervisorOfficialSealMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorOfficialSealMng.grid01 = new Slick.Grid("#supervisorOfficialSealMng-myGrid01", supervisorOfficialSealMng.dataView01, supervisorOfficialSealMng.columns01, supervisorOfficialSealMng.options01);
		supervisorOfficialSealMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorOfficialSealMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorOfficialSealMng-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 70,  // defaults to 20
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
		supervisorOfficialSealMng.grid01.registerPlugin(supervisorOfficialSealMng.resizer01);
		
		// 페이징 처리
	    supervisorOfficialSealMng.pagination01 = new tui.Pagination('#supervisorOfficialSealMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 10,
	        visiblePages: 10
	    });
	    supervisorOfficialSealMng.dataView01.setPagingOptions({ pageSize: 10 });
	    supervisorOfficialSealMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supervisorOfficialSealMng.grid01.getEditController().commitCurrentEdit();
			supervisorOfficialSealMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#supervisorOfficialSealMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorOfficialSealMng.createHeaderRow01) supervisorOfficialSealMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorOfficialSealMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorOfficialSealMng.grid01.updateRowCount();
			supervisorOfficialSealMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorOfficialSealMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supervisorOfficialSealMng.pagination01.reset(args.itemCount);
		});
		
		supervisorOfficialSealMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorOfficialSealMng.grid01.invalidateRows(args.rows);
			supervisorOfficialSealMng.grid01.render();
		});
		
		supervisorOfficialSealMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorOfficialSealMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supervisorOfficialSealMng.pagination01.movePageTo(1);
		});

		supervisorOfficialSealMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supervisorOfficialSealMng.pagination01.getCurrentPage();
			var activeRow = supervisorOfficialSealMng.grid01.activeRow + (supervisorOfficialSealMng.pagination01._options.itemsPerPage * (supervisorOfficialSealMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supervisorOfficialSealMng.dataView01.items[activeRow].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		supervisorOfficialSealMng.grid01.onRendered.subscribe(function (e, args) {
			supervisorOfficialSealMng.createHeaderRow01();
		});
		
		// 클릭 이벤트 처리
		supervisorOfficialSealMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supervisorOfficialSealMng.grid01.getEditController().commitCurrentEdit();

			var item = supervisorOfficialSealMng.dataView01.getItem(args.row);
	    	    	
	    	// 부서검색 버튼
	    	if (args.cell == 3) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		supervisorOfficialSealMng.searchOrganization(item);
			  	}
	    	}

	    	// 직인 파일선택 버튼
	    	if (args.cell == 6 || args.cell == 8) {
			  	if (e.getNativeEvent().target.classList.contains("btnFileSearch")) {
					// 파일 선택창 열기
					$("#supervisorOfficialSealMng").find("#uploadFile").trigger("click");
			  	}
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/basicinfo/officialSealMng/selectJikinList.do",
			data : {
				s_yongdo	: $("#supervisorOfficialSealMng").find("#s_yongdo").val(),
				s_sayongYn	: $("#supervisorOfficialSealMng").find("#s_sayongYn").val(),
			},
			success : supervisorOfficialSealMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorOfficialSealMng.initGrid01();
		
		supervisorOfficialSealMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorOfficialSealMng.data01.length; i++){
			supervisorOfficialSealMng.data01[i].stat 		= "R";
			supervisorOfficialSealMng.data01[i].id 			= "id_" + i;
			supervisorOfficialSealMng.data01[i].no			= i + 1;
			supervisorOfficialSealMng.data01[i].sort 		= (supervisorOfficialSealMng.data01[i].sort) ? supervisorOfficialSealMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			supervisorOfficialSealMng.data01[i].btnSearch 	= "검색";	// 버튼의 텍스트로 사용할 문구 설정
		}
		supervisorOfficialSealMng.dataView01.beginUpdate();
		supervisorOfficialSealMng.dataView01.setItems(supervisorOfficialSealMng.data01);
		supervisorOfficialSealMng.dataView01.endUpdate();
		
		supervisorOfficialSealMng.grid01.setFocus();
		supervisorOfficialSealMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		supervisorOfficialSealMng.grid01.getEditController().commitCurrentEdit();

		var item = {
				stat		: "C",
				id			: "id_" + (new Date()).getTime(),
				sayongYn	: "Y",
				jikinCd		: "자동생성",
				btnSearch	: "검색",		// 버튼의 텍스트로 사용할 문구 설정
				};
		supervisorOfficialSealMng.dataView01.beginUpdate();
		supervisorOfficialSealMng.dataView01.addItem(item);
		supervisorOfficialSealMng.dataView01.endUpdate();
		
		supervisorOfficialSealMng.grid01.setFocus();
		supervisorOfficialSealMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		supervisorOfficialSealMng.pagination01.reset(supervisorOfficialSealMng.dataView01.items.length);
		supervisorOfficialSealMng.dataView01.setPagingOptions({ pageNum: supervisorOfficialSealMng.pagination01._getLastPage() - 1 });
		supervisorOfficialSealMng.pagination01.movePageTo(supervisorOfficialSealMng.pagination01._getLastPage());
		supervisorOfficialSealMng.grid01.scrollRowIntoView((supervisorOfficialSealMng.dataView01.items.length - (supervisorOfficialSealMng.pagination01._options.itemsPerPage * (supervisorOfficialSealMng.pagination01._getLastPage() - 1))) - 1);
		supervisorOfficialSealMng.grid01.setActiveCell((supervisorOfficialSealMng.dataView01.items.length - (supervisorOfficialSealMng.pagination01._options.itemsPerPage * (supervisorOfficialSealMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supervisorOfficialSealMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorOfficialSealMng.grid01.activeRow === undefined || supervisorOfficialSealMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorOfficialSealMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supervisorOfficialSealMng.pagination01.getCurrentPage();
			var activeRow = supervisorOfficialSealMng.grid01.activeRow + (supervisorOfficialSealMng.pagination01._options.itemsPerPage * (supervisorOfficialSealMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (supervisorOfficialSealMng.grid01.data.items[activeRow].stat == "C") {
				supervisorOfficialSealMng.dataView01.deleteItem(supervisorOfficialSealMng.grid01.data.items[activeRow].id);
				supervisorOfficialSealMng.grid01.invalidate();
				supervisorOfficialSealMng.pagination01.reset(supervisorOfficialSealMng.grid01.data.items.length);
				supervisorOfficialSealMng.pagination01.movePageTo(activePage);
				return;
			}
			
			// 사용중 코드 확인
			if (supervisorOfficialSealMng.grid01.data.items[activeRow].sayongYn == "Y") {
				warningModal.show("확인", "사용중인 직인코드는 삭제할 수 없습니다.");
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supervisorOfficialSealMng.grid01.data.items[activeRow].jikinCd + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/basicinfo/officialSealMng/deleteJikin.do",
					data : supervisorOfficialSealMng.grid01.data.items[activeRow],
					success : supervisorOfficialSealMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorOfficialSealMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		supervisorOfficialSealMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!supervisorOfficialSealMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/officialSealMng/saveJikin.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorOfficialSealMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorOfficialSealMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = supervisorOfficialSealMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorOfficialSealMng.grid01.scrollRowIntoView((items.length - (supervisorOfficialSealMng.pagination01._options.itemsPerPage * (supervisorOfficialSealMng.pagination01._getLastPage() - 1))) - 1);
			supervisorOfficialSealMng.grid01.setActiveCell((supervisorOfficialSealMng.dataView01.items.length - (supervisorOfficialSealMng.pagination01._options.itemsPerPage * (supervisorOfficialSealMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / supervisorOfficialSealMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % supervisorOfficialSealMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				supervisorOfficialSealMng.pagination01.movePageTo(activePage);
				
				// 직인용도
				if (items[i].jikinYongdo == null || items[i].jikinYongdo.trim() === "") {
					warningModal.show("확인", "직인용도를 입력 하십시오.");
					supervisorOfficialSealMng.grid01.scrollRowIntoView(activeRow);
					supervisorOfficialSealMng.grid01.setActiveCell(activeRow, 1);
					return false;
				}
				// 관련부서
				if (items[i].buseoCd == null || items[i].buseoCd.trim() === "") {
					warningModal.show("확인", "관련부서를 입력 하십시오.");
					supervisorOfficialSealMng.grid01.scrollRowIntoView(activeRow);
					supervisorOfficialSealMng.grid01.setActiveCell(activeRow, 3);
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// 부서검색
	//---------------------------------------------------
	searchOrganization : function(item) {
		// 부서검색 모달 열기
		openModalPopup("searchOrganizationModal");
		
		$("#searchOrganizationModal").find(".confirm").off("click").on("click", function() {
			if (!searchOrganizationModal.setReturnItem()) return;
			
			// 현재 페이지 변수
			var activePage = supervisorOfficialSealMng.pagination01._currentPage;
			
			item.buseoCd = searchOrganizationModal.returnItem.buseoCd;
			item.buseoNm = searchOrganizationModal.returnItem.buseoNm;
			if (item.stat == "R") item.stat = "U";
			supervisorOfficialSealMng.dataView01.updateItem(item.id, item);
			
			// 현재 페이지로 이동
			supervisorOfficialSealMng.pagination01.movePageTo(activePage);
			
			closeModalPopup("searchOrganizationModal");
		});
	},

	//---------------------------------------------------
	// 파일선택 버튼
	//---------------------------------------------------
	searchFile : function(obj) {
		var item = supervisorOfficialSealMng.dataView01.getItem(supervisorOfficialSealMng.grid01.activeRow);
		var cell = supervisorOfficialSealMng.grid01.activeCell;
		var regexp = new RegExp("(.*?)\.(png|jpg|jpeg|gif|bmp$)");
		var maxSize = 1048576; // 1MB
		
		var formData = new FormData();
		var jsonData = { fileId: "" };
		var inputFile = $("#supervisorOfficialSealMng").find("#uploadFile");
		var files = inputFile[0].files;
		
		if (files.length == 0) return;
		
		// 확장자, 사이즈 검사
		if(!regexp.test(files[0].name)){
			warningModal.show("확인", "해당 종류의 파일은 업로드할 수 없습니다.");
			return;
		}
		if(files[0].size > maxSize){
			warningModal.show("확인", "파일 용량이 1MB를 초과하였습니다.");
			return;
		}
		
		formData.append("file", files[0]);
		formData.append("jsonData", new Blob([JSON.stringify(jsonData)], {type: "application/json"}));
		
		$.ajax({
			url : contextRoot + "/supervisor/system/basicinfo/officialSealMng/uploadFile.do",
			processData : false,
			contentType : false,
			data : formData,
			type : 'POST',
			success : function(responseData){
				//----------------------------------------
				// 세션 종료 체크
				//----------------------------------------
				if (responseData.resultCode == '-9999') {
					dangerModal.show("시스템 알림", responseData.resultMsg);
					$("#dangerModal").find(".confirm").off("click").on("click", function() {
						location.href= contextRoot + "/";
					});	
					return;
				}

				// 현재 페이지 변수
				var activePage = supervisorOfficialSealMng.pagination01._currentPage;

				// 한글직인 파일찾기
				if (cell == 6) item.jikinFileId = responseData.fileId;
				// 영문직인 파일찾기
				if (cell == 8) item.ejikinFileId = responseData.fileId;

				if (item.stat == "R") item.stat = "U";
				supervisorOfficialSealMng.dataView01.updateItem(item.id, item);
				
				// 현재 페이지로 이동
				supervisorOfficialSealMng.pagination01.movePageTo(activePage);
			}
		});
	},
};
</script>
