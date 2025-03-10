<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<div class="page-content" id="supervisorAnnouncement" style="padding: 10px 3px 3px 3px">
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
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">공지사항(팝업용)</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supervisorAnnouncement-myContainer01">
					<div id="supervisorAnnouncement-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supervisorAnnouncement-pagination01" class="tui-pagination"></div>
			</div>
		</div>
	</div>	
</div>

<script>
var contextRoot = "${pageContext.request.contextPath}";

var businessNoticeMng = {
	dataView : null,
	data : [],

	initGrid : function() {
		// Grid 초기화 로직
	},

	selectBusinessNoticeMngList : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/common/common/businessNoticeMng/selectBusinessNoticeMngList.do",
			data : {
				jemok: $('#businessNoticeMng').find("#s_jemok").val(),
				S_START_DT: $('#businessNoticeMng').find("#s_start_dt").val(),
				S_END_DT: $('#businessNoticeMng').find("#s_end_dt").val()
		},
		dataType: "json",
		type: "post",
		success: function(resultMap){
			if (resultMap.resultCode === "-9999"){
			alert(resultMap.resultMsg);
			location.href = contextRoot + "/login/sessionExpired.do";
			return;
		}

			businessNoticeMng.initGrid();
			businessNoticeMng.data = resultMap.resultList;

			for (var i = 0; i < businessNoticeMng.data.length; i++){
				businessNoticeMng.data[i].stat = "R";
				businessNoticeMng.data[i].btnDetail = "조회";
			}

			businessNoticeMng.dataView.beginUpdate();
			businessNoticeMng.dataView.setItems(businessNoticeMng.data);
			businessNoticeMng.dataView.endUpdate();
		},
		error: function(xhr, status, error) {
			alert("오류가 발생했습니다: " + error);
		}
		};

		$.ajax(ajaxOption);
	}
};

$(document).ready(function(){
	businessNoticeMng.initGrid();

	$('#btnSearch').click(function(){
		businessNoticeMng.selectBusinessNoticeMngList();
	});
});
</script>