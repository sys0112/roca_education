<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 임관 의견서 모달 (com_user_p) -->
<div class="modal fade" id="haksaryeokIljeongManagementModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<div class="d-flex flex-row justify-content-between align-items-start w-100">
					<div class="d-flex flex-column gap-2">
						<h5 class="modal-title">임관적부심의 의견서 작성기간 설정</h5>
						<h5 style="font-size:0.75rem">임관종합평가 불합격자에 대한 의견서 작성기간을 설정합니다.</h6>
					</div>
					<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
				</div>
			</div>
			<div class="modal-body">
				
				<div class="card mb-1">
					<div class="d-flex flex-row gap-2">
						<div class="col-sm-6 d-flex flex-column w-50">
							<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
								<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">업무코드</div>
								<div class="col-sm-8"></div>
							</div>
							<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
								<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">년도</div>
								<div class="col-sm-8"></div>
							</div>
						</div>
						<div class="col-sm-6 d-flex flex-column w-50">
							<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
								<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">학사력코드</div>
								<div class="col-sm-8"></div>
							</div>
							<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
								<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">과정구분</div>
								<div class="col-sm-8"></div>
							</div>
						</div>
					</div>
				</div>
				
				<!-- 리스트 영역 -->
				<div class="card mb-1" style="padding: 8px;">
					<div class="d-flex flex-column">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">학사력 일정관리</div>
						</div>
						<div class="d-flex flex-column">
							<div class="col-sm-6 d-flex flex-column w-100">
								<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
									<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">사용여부</div>
									<div class="col-sm-8" style="padding: 8px;">
										<div class="form-check form-check-inline">
											<input class="form-check-input" type="radio" name="usageStatus" id="usageYes" value="yes" checked>
											<label class="form-check-label" for="usageYes">사용</label>
										</div>
										<div class="form-check form-check-inline">
											<input class="form-check-input" type="radio" name="usageStatus" id="usageNo" value="no">
											<label class="form-check-label" for="usageNo">미사용</label>
										</div>
									</div>
								</div>
							</div>
							<div class="d-flex flex-row gap-2">
								<div class="col-sm-6 d-flex flex-column w-50">
									<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
										<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">시작일자</div>
										<div class="col-sm-8">
											<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="startDate" id="startDate" title="시작일자">
										</div>
									</div>
									<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
										<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">시작시간</div>
										<div class="col-sm-8">
											<input type="text" class="form-control form-control-sm flatpickr time-num text-center" name="startTime" id="startTime" title="시작시간" placeholder="시간" value="00:00">
										</div>
									</div>
								</div>
								<div class="col-sm-6 d-flex flex-column w-50">
									<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
										<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">종료일자</div>
										<div class="col-sm-8">
											<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="endDate" id="endDate" title="종료일자">
										</div>
									</div>
									<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
										<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">종료시간</div>
										<div class="col-sm-8">
											<input type="text" class="form-control form-control-sm flatpickr time-num text-center" name="endTime" id="endTime" title="종료시간" placeholder="시간" value="00:00">
										</div>
									</div>
								</div>
							</div>
							<div class="col-sm-6 d-flex flex-column w-100">
								<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
									<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">학사력내용</div>
									<div class="col-sm-8">
										<input type="text" class="form-control" name="academicContent" id="academicContent" placeholder="학사력 내용을 입력하세요" title="학사력 내용 입력">
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>		

			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal">닫기</button>
				<button type="button" class="btn btn-primary confirm">저장</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#haksaryeokIljeongManagementModal").on('shown.bs.modal', function() {
		// 그리드 초기화
		// haksaryeokIljeongManagementModal.initGrid();

		// //---------------------------------------------------
		// // 검색조건 select 설정
		// //---------------------------------------------------
		// // 재직상태
	    // $('#haksaryeokIljeongManagementModal').find('#s_jaejikGb').setCommonCodeList({
		//      daeCd       : 'CS080'
	    //   	,optionLabel : '전체'

		// });

		// // 검색조건 있으면 조회
		// if ($("#haksaryeokIljeongManagementModal").find("input[name=s_userNm]").val()) {
		// 	haksaryeokIljeongManagementModal.selectList();
		// } else {
		// 	// 그리드 초기화
		// 	haksaryeokIljeongManagementModal.initGrid();
		// }
		// $("#haksaryeokIljeongManagementModal").find("input[name=s_userNm]").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#haksaryeokIljeongManagementModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#haksaryeokIljeongManagementModal').on('hidden.bs.modal', function() {
    	// haksaryeokIljeongManagementModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	// $("#haksaryeokIljeongManagementModal").find("#btnSearch").on("click", function() {
	// 	haksaryeokIljeongManagementModal.selectList();
	// });
	flatpickr($('#haksaryeokIljeongManagementModal').find('.date-num'), {
		dateFormat: "Y-m-d", 
		allowInput: true,
		defaultDate: new Date()
	}); 
    
    // 시간 선택기
    flatpickr($('#haksaryeokIljeongManagementModal').find('.time-num'), {
        enableTime: true,
        noCalendar: true,
        dateFormat: "H:i",
        time_24hr: true,
        minuteIncrement: 1,
        allowInput: true
    });
});

//==================================================
// 인스턴스 변수
//==================================================
var haksaryeokIljeongManagementModal = {
	//---------------------------------------------------
	// 파라미터 저장 변수
	//---------------------------------------------------
	paramItem : {},

	//---------------------------------------------------
	// 리턴값 저장 변수
	//---------------------------------------------------
	returnItem : {},

	//---------------------------------------------------
	// 그리드 초기화
	//---------------------------------------------------
	initForm : function() {
		
	},
	
	
	// //---------------------------------------------------
	// // 리턴값 설정
	// //---------------------------------------------------
	// setReturnItem : function() {
	// 	if (gridCommon.activeRow === undefined || gridCommon.activeRow === null) {
	// 		warningModal.show("확인", "사용자를 선택하십시오.");
	// 		return false;
	// 	}
		
	// 	var activePage = paginationCommon.getCurrentPage();
	// 	var activeRow = gridCommon.activeRow + (paginationCommon._options.itemsPerPage * (paginationCommon.getCurrentPage() - 1));

	// 	// 리턴값 설정
	// 	haksaryeokIljeongManagementModal.returnItem = {
	// 		userGb 		: gridCommon.data.items[activeRow].userGb,		// 사용자구분
	// 		userGbNm	: gridCommon.data.items[activeRow].userGbNm,	// 사용자구분명
	// 		userId 		: gridCommon.data.items[activeRow].userId,		// 사용자ID
	// 		userNm 		: gridCommon.data.items[activeRow].userNm,		// 사용자명
	// 		gunbeon		: gridCommon.data.items[activeRow].gunbeon,		// 군번
	// 		birthDt		: gridCommon.data.items[activeRow].birthDt,		// 생년월일
	// 		sexCd 		: gridCommon.data.items[activeRow].sexCd,		// 성별코드
	// 		sexNm 		: gridCommon.data.items[activeRow].sexNm,		// 성별명
	// 		htel 		: gridCommon.data.items[activeRow].htel,		// 휴대폰번호
	// 		email 		: gridCommon.data.items[activeRow].email,		// 이메일주소
	// 		buseoCd 	: gridCommon.data.items[activeRow].buseoCd,		// 부서코드
	// 		buseoNm 	: gridCommon.data.items[activeRow].buseoNm,		// 부서명
	// 		jikchaekCd 	: gridCommon.data.items[activeRow].jikchaekCd,	// 직책코드
	// 		jikchaekNm 	: gridCommon.data.items[activeRow].jikchaekNm,	// 직책명
	// 		gyegeupCd 	: gridCommon.data.items[activeRow].gyegeupCd,	// 계급코드
	// 		gyegeupNm 	: gridCommon.data.items[activeRow].gyegeupNm,	// 계급명
	// 		jaejikGb 	: gridCommon.data.items[activeRow].jajikGb,		// 재직상태코드
	// 		jaejikNm 	: gridCommon.data.items[activeRow].jaejikNm,	// 재직상태명
	// 	};
		
	// 	return true;
	// },
};
	
</script>
