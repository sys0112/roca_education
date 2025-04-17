<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<div class="page-content" id="supervisorBusinessNoticeMng" style="padding: 0.25rem 3px 3px 3px">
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
				<div class="col-sm-auto d-flex align-items-center">
					<!-- <label for="S_START_DT" class="me-2">조회기간</label> -->
					<input type="date" class="form-control form-control-sm" name="S_START_DT" id="S_START_DT" title="시작일 입력" />
					<span class="mx-2">~</span>
					<input type="date" class="form-control form-control-sm" name="S_END_DT" id="S_END_DT" title="종료일 입력" />
				</div>
	
				<div class="col-sm-3">
					<input type="text" class="form-control form-control-sm" placeholder="일정제목/내용 입력" name="S_JEMOK" id="S_JEMOK" title="일정제목/내용 입력" />
				</div>
	
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01">
						<i class="bx bx-search"></i>조회
					</button>									
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2">
				<div class="col-sm-6 d-flex">
					<div class="font-14"><i class="bx bx-list-ul"></i></div>
					<div class="ms-1">공지사항(팝업용)</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-plus"></i>신규</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-trash"></i>삭제</button>
				</div>
				<div class="col-sm-1 text-end" id="rowCnt01">총 0 건</div>
			</div>
	
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supervisorBusinessNoticeMng-myContainer01">
					<div id="supervisorBusinessNoticeMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supervisorBusinessNoticeMng-pagination01" class="tui-pagination"></div>
			</div>
		</div>
	</div>	
</div>

<script>
$(document).ready(function() {
	supervisorBusinessNoticeMng.menuInfo = ${menuInfo};
	supervisorBusinessNoticeMng.initGridAll();

	// 이벤트 핸들러
	// 조회
	$("#supervisorBusinessNoticeMng").find("#btnSelect01").on("click", function() {
		supervisorBusinessNoticeMng.selectList01();
	});
	// 신규
	$("#supervisorBusinessNoticeMng").find("#btnAdd01").on("click", function() {
		supervisorBusinessNoticeMng.rowAdd01();
	});
	// 삭제
	$("#supervisorBusinessNoticeMng").find("#btnDelete01").on("click", function() {
		supervisorBusinessNoticeMng.rowDelete01();
	});
	// 저장
	$("#supervisorBusinessNoticeMng").find("#btnSave01").on("click", function() {
		supervisorBusinessNoticeMng.dataSave01();
	});
	
	supervisorBusinessNoticeMng.selectList01();
});

var supervisorBusinessNoticeMng = {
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
		rowHeight: 30
	},
	initGridAll : function() {
		supervisorBusinessNoticeMng.initGrid01();
	},
	initGrid01 : function() {
		if (supervisorBusinessNoticeMng.dataView01) supervisorBusinessNoticeMng.dataView01.destroy();
		if (supervisorBusinessNoticeMng.grid01) supervisorBusinessNoticeMng.grid01.destroy();

		this.columns01 = [
			{id: "no", name: "No", field: "no", width: 60, cssClass: "text-center",resizable: false		,sortable: false},
			{id: "iljeongNm", name: "일정제목", field: "iljeongNm", minWidth: 200,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
			{id: "iljeongNaeyong", name: "일정내용", field: "iljeongNaeyong", minWidth: 250,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
			{id: "startDt", name: "시작일자", field: "startDt", width: 100, cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Flatpickr},
			{id: "endDt", name: "종료일자", field: "endDt", width: 100, cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Flatpickr},
			{id: "jakseongBuseoNm", name: "작성부서", field: "jakseongBuseoNm", width: 100, cssClass: "text-center",resizable: true	,sortable: false},
			{id: "jakseongNm", name: "작성자", field: "jakseongNm", width: 100, cssClass: "text-center",resizable: true	,sortable: false}
		];
		
		supervisorBusinessNoticeMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorBusinessNoticeMng.grid01 = new Slick.Grid("#supervisorBusinessNoticeMng-myGrid01", supervisorBusinessNoticeMng.dataView01, supervisorBusinessNoticeMng.columns01, supervisorBusinessNoticeMng.options01);
		supervisorBusinessNoticeMng.grid01.setSelectionModel(new Slick.RowSelectionModel());
		
		supervisorBusinessNoticeMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorBusinessNoticeMng-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 90,  // defaults to 20
	        minHeight: 180,     // defaults to 180
	        minWidth: 300,      // defaults to 300

	        // you can also add some max values (none by default)
	        // maxHeight: 1000
	        // maxWidth: 2000
	    });
		supervisorBusinessNoticeMng.grid01.registerPlugin(supervisorBusinessNoticeMng.resizer01);
		
		// 페이징 처리
	    supervisorBusinessNoticeMng.pagination01 = new tui.Pagination('#supervisorBusinessNoticeMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supervisorBusinessNoticeMng.dataView01.setPagingOptions({ pageSize: 20 });
	    supervisorBusinessNoticeMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supervisorBusinessNoticeMng.grid01.getEditController().commitCurrentEdit();
			supervisorBusinessNoticeMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	    
	 	// 총 건수 초기화
	    $('#supervisorBusinessNoticeMng').find('#rowCnt01').text("총 0 건");
	 	
	  	//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorBusinessNoticeMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorBusinessNoticeMng.grid01.updateRowCount();
			supervisorBusinessNoticeMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorBusinessNoticeMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supervisorBusinessNoticeMng.pagination01.reset(args.itemCount);
		});
	  	
		supervisorBusinessNoticeMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorBusinessNoticeMng.grid01.invalidateRows(args.rows);
			supervisorBusinessNoticeMng.grid01.render();
		});
		
		supervisorBusinessNoticeMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorBusinessNoticeMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supervisorBusinessNoticeMng.pagination01.movePageTo(1);
		});

		supervisorBusinessNoticeMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supervisorBusinessNoticeMng.pagination01.getCurrentPage();
			var activeRow = supervisorBusinessNoticeMng.grid01.activeRow + (supervisorBusinessNoticeMng.pagination01._options.itemsPerPage * (supervisorBusinessNoticeMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supervisorBusinessNoticeMng.dataView01.items[activeRow].stat = "U";
		});
	},
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/common/common/businessNoticeMng/selectBusinessNoticeMngList.do",
			data : {
				jemok: $('#supervisorBusinessNoticeMng').find("#S_JEMOK").val(),
				startDt: $('#supervisorBusinessNoticeMng').find("#S_START_DT").val(),
				endDt: $('#supervisorBusinessNoticeMng').find("#S_END_DT").val()
			},
			success : supervisorBusinessNoticeMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorBusinessNoticeMng.initGrid01();
		
		supervisorBusinessNoticeMng.data01 = resultList;
		
		for (var i = 0; i < supervisorBusinessNoticeMng.data01.length; i++){
			supervisorBusinessNoticeMng.data01[i].stat = "R";
			supervisorBusinessNoticeMng.data01[i].id = "id_" + i;
			supervisorBusinessNoticeMng.data01[i].no = i + 1;
			supervisorBusinessNoticeMng.data01[i].sort = (supervisorBusinessNoticeMng.data01[i].sort) ? supervisorBusinessNoticeMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			supervisorBusinessNoticeMng.data01[i].btnDetail = "조회"; // 버튼의 텍스트로 사용할 문구 설정
		}
		supervisorBusinessNoticeMng.dataView01.beginUpdate();
		supervisorBusinessNoticeMng.dataView01.setItems(supervisorBusinessNoticeMng.data01);
		supervisorBusinessNoticeMng.dataView01.endUpdate();
		
		supervisorBusinessNoticeMng.grid01.setFocus();
		supervisorBusinessNoticeMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		supervisorBusinessNoticeMng.grid01.getEditController().commitCurrentEdit();

		var item = {
				stat		: "C",
				id			: "id_" + (new Date()).getTime(),
				};
		supervisorBusinessNoticeMng.dataView01.beginUpdate();
		supervisorBusinessNoticeMng.dataView01.addItem(item);
		supervisorBusinessNoticeMng.dataView01.endUpdate();
		
		supervisorBusinessNoticeMng.grid01.setFocus();
		supervisorBusinessNoticeMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		supervisorBusinessNoticeMng.pagination01.reset(supervisorBusinessNoticeMng.dataView01.items.length);
		supervisorBusinessNoticeMng.dataView01.setPagingOptions({ pageNum: supervisorBusinessNoticeMng.pagination01._getLastPage() - 1 });
		supervisorBusinessNoticeMng.pagination01.movePageTo(supervisorBusinessNoticeMng.pagination01._getLastPage());
		supervisorBusinessNoticeMng.grid01.scrollRowIntoView((supervisorBusinessNoticeMng.dataView01.items.length - (supervisorBusinessNoticeMng.pagination01._options.itemsPerPage * (supervisorBusinessNoticeMng.pagination01._getLastPage() - 1))) - 1);
		supervisorBusinessNoticeMng.grid01.setActiveCell((supervisorBusinessNoticeMng.dataView01.items.length - (supervisorBusinessNoticeMng.pagination01._options.itemsPerPage * (supervisorBusinessNoticeMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		supervisorBusinessNoticeMng.grid01.getEditController().commitCurrentEdit();
		var items = supervisorBusinessNoticeMng.grid01.data.items;
		var data = [];
		if (!supervisorBusinessNoticeMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		console.log(items[0]);
		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/common/common/businessNoticeMng/saveBusinessNoticeMng.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorBusinessNoticeMng.saveCallback01
			};
			
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorBusinessNoticeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = supervisorBusinessNoticeMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorBusinessNoticeMng.grid01.scrollRowIntoView((items.length - (supervisorBusinessNoticeMng.pagination01._options.itemsPerPage * (supervisorBusinessNoticeMng.pagination01._getLastPage() - 1))) - 1);
			supervisorBusinessNoticeMng.grid01.setActiveCell((supervisorBusinessNoticeMng.dataView01.items.length - (supervisorBusinessNoticeMng.pagination01._options.itemsPerPage * (supervisorBusinessNoticeMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / supervisorBusinessNoticeMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % supervisorBusinessNoticeMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				supervisorBusinessNoticeMng.pagination01.movePageTo(activePage);
				
				// 시작일자
				if (items[i].startDt == null || items[i].startDt === "") {
					warningModal.show("확인", "시작일자를 올바르게 입력하십시오.");
					supervisorBusinessNoticeMng.grid01.scrollRowIntoView(activeRow);
					supervisorBusinessNoticeMng.grid01.setActiveCell(activeRow, 3);
					return false;
				}
				
				// 종료일자
				if (items[i].endDt == null || items[i].endDt === "") {
					warningModal.show("확인", "종료일자를 올바르게 입력하십시오.");
					supervisorBusinessNoticeMng.grid01.scrollRowIntoView(activeRow);
					supervisorBusinessNoticeMng.grid01.setActiveCell(activeRow, 4);
					return false;
				}
				
				if (items[i].startDt > items[i].endDt) {
					warningModal.show("확인", "종료일자가 시작일자보다 빠릅니다.");
					supervisorBusinessNoticeMng.grid01.scrollRowIntoView(activeRow);
					supervisorBusinessNoticeMng.grid01.setActiveCell(activeRow, 4);
					return false;
				}
				

				if (items[i].iljeongNm == null || items[i].iljeongNm.trim() === "") {
					warningModal.show("확인", "일정제목을 입력하십시오.");
					supervisorBusinessNoticeMng.grid01.scrollRowIntoView(activeRow);
					supervisorBusinessNoticeMng.grid01.setActiveCell(activeRow, 1);
					return false;
				}
				
				if (items[i].iljeongNaeyong == null || items[i].iljeongNaeyong.trim() === "") {
					warningModal.show("확인", "일정내용을 입력하십시오.");
					supervisorBusinessNoticeMng.grid01.scrollRowIntoView(activeRow);
					supervisorBusinessNoticeMng.grid01.setActiveCell(activeRow, 2);
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supervisorBusinessNoticeMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorBusinessNoticeMng.grid01.activeRow === undefined || supervisorBusinessNoticeMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorBusinessNoticeMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supervisorBusinessNoticeMng.pagination01.getCurrentPage();
			var activeRow = supervisorBusinessNoticeMng.grid01.activeRow + (supervisorBusinessNoticeMng.pagination01._options.itemsPerPage * (supervisorBusinessNoticeMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (supervisorBusinessNoticeMng.grid01.data.items[activeRow].stat == "C") {
				supervisorBusinessNoticeMng.dataView01.deleteItem(supervisorBusinessNoticeMng.grid01.data.items[activeRow].id);
				supervisorBusinessNoticeMng.grid01.invalidate();
				supervisorBusinessNoticeMng.pagination01.reset(supervisorBusinessNoticeMng.grid01.data.items.length);
				supervisorBusinessNoticeMng.pagination01.movePageTo(activePage);
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supervisorBusinessNoticeMng.grid01.data.items[activeRow].iljeongNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/common/common/businessNoticeMng/deleteBusinessNoticeMngList.do",
					data : supervisorBusinessNoticeMng.grid01.data.items[activeRow],
					success : supervisorBusinessNoticeMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorBusinessNoticeMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
};

</script>