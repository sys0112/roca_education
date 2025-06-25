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

<div class="page-content" id="commissionedSchoolInqueryResult" style="padding: 0.25rem 3px 3px 3px">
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
		<div class="card-body d-flex flex-row" style="padding: 8px;">
				<!-- 검색 영역 -->
				<div class="d-flex flex-row align-items-left gap-2">
					<!-- 좌측 -->
					<div class="d-flex flex-column gap-2 col-2">
						<div class="d-flex gap-2">
							<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
						</div>
					</div>
					<!-- 중간 -->
					<div class="d-flex flex-column gap-2 col-3">
						<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
						</select>
						<select class="form-select form-select-sm" name="s_gwonyeokGb" id="s_gwonyeokGb" title="권역구분 선택">
						</select>
					</div>
					<!-- 우측 -->
					<div class="d-flex flex-column gap-2 col-5">
						<div class="d-flex flex-row flex-fill gap-2">
							<input type="text" class="form-control form-control-sm" name="s_sagwanNo" id="s_sagwanNo" placeholder="후보생 번호" title="후보생 번호">
							<button type="button" class="btn btn-sm btn-outline-primary" id="s_btnSearchCadet">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" name="s_kname" id="s_kname" placeholder="후보생 이름" title="후보생 이름" readonly disabled tabindex="-1">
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
				<!-- 조회 버튼 영역 -->
				<div class="d-flex align-items-start">
					<button type="button" class="btn btn-sm btn-outline-primary"
						id="btnSelect01">
						<i class="bx bx-search"></i> 조회
					</button>
				</div>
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
							<div class="ms-1">학군사관 임관 적부 심의 대상자</div>
						</div>
						<div class="col-sm-auto">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnGigan02"><i class="bx bx-check-square"></i>기간설정</button>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedSchoolInqueryResult-myContainer01">
							<div id="commissionedSchoolInqueryResult-myGrid01" class="slick-container alpine-theme"></div>
						</div>
						<div id="commissionedSchoolInqueryResult-pagination01" class="tui-pagination"></div>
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
	// commissionedSchoolInqueryResult.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#commissionedSchoolInqueryResult').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
    	,item07		 : "Y"
    	,like		 : "1%"
	});
	// 권역구분
	$('#commissionedSchoolInqueryResult').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
    	 ,sayongYn 	 : "Y"
	    ,optionLabel : "전체"
	});
	// 학군단 셀렉트 박스 설정
    $('#commissionedSchoolInqueryResult').find('#s_hakgundanCd').setCommonCodeList({
        url  : contextRoot + "/assessment/assessment/standard/traineeMng/selectHakgundanList.do"
       ,code : 'hakgundanCd'
       ,name : 'hakgundanNm'
    ,optionLabel : "전체"
    });
	
	$('#commissionedSchoolInqueryResult').find("#s_sagwanNo").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) commissionedSchoolInqueryResult.searchCadet();
	});
	// 검색조건: 후보생 검색 버튼
	$('#commissionedSchoolInqueryResult').find("#s_btnSearchCadet").on("click", function(e) {
		// 소속 검색 실행
		commissionedSchoolInqueryResult.searchCadet("all");
	});

	// 검색조건: 연도 변경
	$('#commissionedSchoolInqueryResult').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedSchoolInqueryResult').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#commissionedSchoolInqueryResult').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedSchoolInqueryResult').find("#s_gwajeongGb").val()
		});
	});

	var commissionedSchoolInqueryResult = {
			//---------------------------------------------------
			// 검색조건 : 후보생 검색
			//---------------------------------------------------
			searchCadet : function(all) {
				// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
				if ($('#commissionedSchoolInqueryResult').find('#s_sagwanNo').val().trim() != "" && all != "all") {
					$("#searchCadetModal").find("#s_sagwanNo").val($('#commissionedSchoolInqueryResult').find('#s_sagwanNo').val().trim());
				}
	
				// 후보생 검색 모달 열기
				openModalPopup("searchCadetModal");
				
				$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
					if (!searchCadetModal.setReturnItem()) return;
					
					$('#commissionedSchoolInqueryResult').find('#s_sagwanNo').val(searchCadetModal.returnItem.sagwanNo);
					$('#commissionedSchoolInqueryResult').find('#s_kname').val(searchCadetModal.returnItem.kname);
					
					closeModalPopup("searchCadetModal");
				});
			}
	}
});	
// $(document).ready(function() {
// 	//--------------------------------------------------- 
// 	// 메뉴정보 설정
// 	//---------------------------------------------------
// 	commissionedResultMng.menuInfo = ${menuInfo};

// 	//---------------------------------------------------
// 	// 검색조건 SelectBox 설정
// 	//---------------------------------------------------
// 	// 과정구분
//     $('#commissionedSchoolInqueryResult').find('#s_gwajeongGb').setCommonCodeList({
// 	     daeCd  	 : 'DC010'
// 	    ,sayongYn 	 : "Y"
// 	    ,item02		 : "Y"
//     	,item07		 : "Y"
//     	,like		 : "1%"
// 	});
// 	// 학군단 셀렉트 박스 설정
//     $('#commissionedSchoolInqueryResult').find('#s_hakgundanCd').setCommonCodeList({
//         url  : contextRoot + "/assessment/assessment/standard/traineeMng/selectHakgundanList.do"
//        ,code : 'hakgundanCd'
//        ,name : 'hakgundanNm'
//     ,optionLabel : "전체"
//     });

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
// 	//commissionedSchoolInqueryResult.initGridAll();

// 	//---------------------------------------------------
// 	// 이벤트 핸들러
// 	//---------------------------------------------------
// 	// 검색조건: 후보생 input 엔터키
// 	$('#commissionedSchoolInqueryResult').find("#s_sagwanNo").on("keydown", function(e) {
// 		// 소속 검색 실행
// 		if (e.keyCode == 13) commissionedSchoolInqueryResult.searchCadet();
// 	});
// 	// 검색조건: 후보생 검색 버튼
// 	$('#commissionedSchoolInqueryResult').find("#s_btnSearchCadet").on("click", function(e) {
// 		// 소속 검색 실행
// 		commissionedSchoolInqueryResult.searchCadet("all");
// 	});
// 	// 조회
// 	$('#commissionedSchoolInqueryResult').find("#btnSelect01").on("click", function() {
// 		commissionedSchoolInqueryResult.selectList01();
// 	});
// 	// 기간설정
// 	$('#commissionedSchoolInqueryResult').find("#btnGigan02").on("click", function() {
// 		commissionedSchoolInqueryResult.rowGigan02();
// 	});
// 	//---------------------------------------------------
// 	// 화면 오픈시 조회
// 	//---------------------------------------------------
// 	//assessmentRegisterChecklist.selectList01();
// });
// </script>