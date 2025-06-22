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

<div class="page-content" id="commissionedSchoolWriteOpinion" style="padding: 0.25rem 3px 3px 3px">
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
		<div class="card-body d-flex flex-row gap-4" style="padding: 8px;">
			<!-- 좌측 -->
			<div class="d-flex flex-column align-items-left gap-2">
				<!-- 윗줄 -->
				<div class="d-flex flex-column gap-2 w-80">
					<div class="d-flex flex-row align-items-center flex-wrap gap-5 w-100">
						<div class="col-4 d-flex gap-2">
							<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
							<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
							</select>
						</div>
						<div class="d-flex flex-row col-4 flex-fill gap-2">
							<input type="text" class="form-control form-control-sm" name="s_sagwanNo" id="s_sagwanNo" placeholder="후보생 번호" title="후보생 번호">
							<button type="button" class="btn btn-sm btn-outline-primary" id="s_btnSearchCadet">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" name="s_kname" id="s_kname" placeholder="후보생 이름" title="후보생 이름" readonly disabled tabindex="-1">
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div class="d-flex flex-row align-items-center flex-wrap gap-5 w-100">
				    <!--여백용 -->
					<div class="col-4 d-flex gap-2">
						<div class="d-flex align-items-center gap-2 flex-fill">
							<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" placeholder="학군단"  title="학군단 선택"></select>
						</div> 
					</div>
					<div class="col-4 d-flex gap-2">
					 	<div class="col-md-auto">
					 		<div class="d-flex align-items-center gap-2 flex-fill">
						        <label class="form-label mb-1">제출여부</label><br />
						        <div class="form-check form-check-inline">
						          <input class="form-check-input" type="radio" name="s_jechulYn" id="s_jechulYn_ALL"  value="" checked />
						          <label class="form-check-label" for="s_jechulYn_ALL">전체</label>
						        </div>
						        <div class="form-check form-check-inline">
						          <input class="form-check-input" type="radio" name="s_jechulYn" id="s_jechulYn_Y" value="Y" />
						          <label class="form-check-label" for="s_jechulYn_Y">제출</label>
						        </div>
						        <div class="form-check form-check-inline">
						          <input class="form-check-input" type="radio" name="s_jechulYn" id="s_jechulYn_N" value="N" />
						          <label class="form-check-label" for="s_jechulYn_N">미제출</label>
						        </div>
						    </div>
				      	</div>
					</div>
				</div>
			</div>
			<!-- 조회 버튼 영역 -->
			<div class="d-flex align-items-start">
				<button type="button" class="btn btn-sm btn-outline-primary"
					id="btnSelect01">
					<i class="bx bx-search"></i> 조회
				</button>
			</div>
		</div>
	</div>
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-12">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">임관적부심의 대상자</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedSchoolWriteOpinion-myContainer01">
							<div id="commissionedSchoolWriteOpinion-myGrid01" class="slick-container alpine-theme"></div>
						</div>
						<div id="commissionedSchoolWriteOpinion-pagination01" class="tui-pagination"></div>
					</div>
				</div>
			</div>
		</div>
	</div>		
</div>

<script>
$(document).ready(function() {
	//--------------------------------------------------- 
	// 메뉴정보 설정
	//---------------------------------------------------
	// commissionedSchoolWriteOpinion.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
	$('#commissionedSchoolWriteOpinion').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
    	,item07		 : "Y"
    	,like		 : "1%"
	});

	// 학군단 셀렉트 박스 설정
	$('#commissionedSchoolWriteOpinion').find('#s_hakgundanCd').setCommonCodeList({
        url  : contextRoot + "/assessment/assessment/standard/traineeMng/selectHakgundanList.do"
       ,code : 'hakgundanCd'
       ,name : 'hakgundanNm'
  	   ,optionLabel : "전체"
    });
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 후보생 input 엔터키
	$('#commissionedSchoolWriteOpinion').find("#s_sagwanNo").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) commissionedSchoolWriteOpinion.searchCadet();
	});
	// 검색조건: 후보생 검색 버튼
	$('#commissionedSchoolWriteOpinion').find("#s_btnSearchCadet").on("click", function(e) {
		// 소속 검색 실행
		commissionedSchoolWriteOpinion.searchCadet("all");
	});

	// 검색조건: 연도 변경
	$('#commissionedSchoolWriteOpinion').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedSchoolWriteOpinion').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#commissionedSchoolWriteOpinion').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedSchoolWriteOpinion').find("#s_gwajeongGb").val()
		});
	});

	var commissionedSchoolWriteOpinion = {
		searchCadet : function(all) {
			// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
			if ($('#commissionedSchoolWriteOpinion').find('#s_sagwanNo').val().trim() != "" && all != "all") {
				$("#searchCadetModal").find("#s_sagwanNo").val($('#commissionedSchoolWriteOpinion').find('#s_sagwanNo').val().trim());
			}

			// 후보생 검색 모달 열기
			openModalPopup("searchCadetModal");
			
			$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
				if (!searchCadetModal.setReturnItem()) return;
				
				$('#commissionedSchoolWriteOpinion').find('#s_sagwanNo').val(searchCadetModal.returnItem.sagwanNo);
				$('#commissionedSchoolWriteOpinion').find('#s_kname').val(searchCadetModal.returnItem.kname);
				
				closeModalPopup("searchCadetModal");
			});
		}
	}
});
// 	//---------------------------------------------------
// 	// Form select 설정
// 	//---------------------------------------------------
// 	// 입력방법
	
// 	//---------------------------------------------------
// 	// 그리드 SelectBox 목록 할당
// 	//---------------------------------------------------
	
// 	//---------------------------------------------------
// 	// 전체 그리드 초기화
// 	//---------------------------------------------------
// 	//commissionedSchoolWriteOpinion.initGridAll();

// 	//---------------------------------------------------
// 	// 이벤트 핸들러
// 	//---------------------------------------------------
// 	// 검색조건: 후보생 input 엔터키
// 	$('#commissionedSchoolWriteOpinion').find("#s_sagwanNo").on("keydown", function(e) {
// 		// 소속 검색 실행
// 		if (e.keyCode == 13) commissionedSchoolWriteOpinion.searchCadet();
// 	});
// 	// 검색조건: 후보생 검색 버튼
// 	$('#commissionedSchoolWriteOpinion').find("#s_btnSearchCadet").on("click", function(e) {
// 		// 소속 검색 실행
// 		commissionedSchoolWriteOpinion.searchCadet("all");
// 	});
// 	// 조회
// 	$('#commissionedSchoolWriteOpinion').find("#btnSelect01").on("click", function() {
// 		commissionedSchoolWriteOpinion.selectList01();
// 	});
// 	// 기간설정
// 	$('#commissionedSchoolWriteOpinion').find("#btnGigan02").on("click", function() {
// 		commissionedSchoolWriteOpinion.rowGigan02();
// 	});
// 	//---------------------------------------------------
// 	// 화면 오픈시 조회
// 	//---------------------------------------------------
// 	//assessmentRegisterChecklist.selectList01();
// });
// </script>