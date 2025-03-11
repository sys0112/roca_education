<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<div class="page-content" id="supervisorBusinessNoticeMng" style="padding: 10px 3px 3px 3px">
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
					<label for="S_START_DT" class="me-2">조회기간</label>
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
	$("#businessNoticeMng").find("#btnSelect01").on("click", function() {
		supervisorBusinessNoticeMng.selectBusinessNoticeMngList();
	});

	$("#businessNoticeMng").find("#btnAdd01").on("click", function() {
		openModalPopup("writeBusinessNoticeModal");
	});

	$("#businessNoticeMng").find("#btnDelete01").on("click", function() {
		supervisorBusinessNoticeMng.rowDelete01();
	});

	supervisorBusinessNoticeMng.selectBusinessNoticeMngList();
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
			{id: "no", name: "No", field: "no", width: 60, cssClass: "text-center"},
			{id: "iljeongNm", name: "일정제목", field: "iljeongNm", minWidth: 200},
			{id: "iljeongNaeyong", name: "일정내용", field: "iljeongNaeyong", minWidth: 250},
			{id: "startDt", name: "시작일자", field: "startDt", width: 100, cssClass: "text-center"},
			{id: "endDt", name: "종료일자", field: "endDt", width: 100, cssClass: "text-center"},
			{id: "jakseongBuseoNm", name: "작성부서", field: "jakseongBuseoNm", width: 100, cssClass: "text-center"},
			{id: "jakseongNm", name: "작성자", field: "jakseongNm", width: 100, cssClass: "text-center"}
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
	},

	selectBusinessNoticeMngList : function() {
		$.ajax({
			url : contextRoot + "/supervisor/common/common/businessNoticeMng/selectBusinessNoticeMngList.do",
			data : {
				jemok: $('#businessNoticeMng').find("#s_jemok").val(),
				S_START_DT: $('#businessNoticeMng').find("#s_start_dt").val(),
				S_END_DT: $('#businessNoticeMng').find("#s_end_dt").val()
			},
			dataType: "json",
			type: "post",
			success: function(resultMap){
				supervisorBusinessNoticeMng.initGrid();
				supervisorBusinessNoticeMng.data01 = resultMap.resultList;
				supervisorBusinessNoticeMng.dataView01.beginUpdate();
				supervisorBusinessNoticeMng.dataView01.setItems(supervisorBusinessNoticeMng.data01);
				supervisorBusinessNoticeMng.dataView01.endUpdate();
			},
			error: function(xhr, status, error) {
				alert("오류가 발생했습니다: " + error);
			}
		});
	}
	
	
};

</script>