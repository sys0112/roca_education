<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 임관 의견서 모달 (com_user_p) -->
<div class="modal fade" id="imgwanOpinionModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">임관적부심의 의견서</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body d-flex flex-column gap-2">	
				<div class="col-sm-6 d-flex flex-row align-items-center w-100 justify-content-between">
					<div class="d-flex flex-row align-items-center">
						<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
						<div class="ms-1">후보생 인적사항</div>
					</div>
					<!-- <button type="button" class="btn btn-sm btn-secondary cancel" data-bs-dismiss="modal">닫기</button> -->
				</div>
				<div class="d-flex flex-row gap-2">
					<div class="col-sm-6 d-flex flex-column w-100 gap-2">
						<div class="col-sm-6 d-flex flex-column w-100">
							<!--후보생 인적사항-->
							<!--첫번째줄-->
							<div class="d-flex flex-row w-100 align-items-center">
								<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
									<div class="col-sm-6 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">소속(학군단)</div>
									<div class="col-sm-6"></div>
								</div>
								<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
									<div class="col-sm-6 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">성명</div>
									<div class="col-sm-6"></div>
								</div>
								<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
									<div class="col-sm-6 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">생년월일</div>
									<div class="col-sm-6"></div>
								</div>
							</div>
							<!--두번째줄-->
							<div class="d-flex flex-row w-100 align-items-center">
								<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
									<div class="col-sm-6 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">후호생 관리번호</div>
									<div class="col-sm-6"></div>
								</div>
								<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
									<div class="col-sm-6 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">성별</div>
									<div class="col-sm-6"></div>
								</div>
								<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
									<div class="col-sm-6 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">학과</div>
									<div class="col-sm-6"></div>
								</div>
							</div>
							<!--세번째줄-->
							<div class="d-flex flex-row w-100 align-items-center">
								<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
									<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">불합격 과목</div>
									<div class="col-sm-8"></div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">의견서</div>
				</div>
				<div class="d-flex flex-row gap-2">
					<div class="col-sm-6 d-flex flex-column w-100 gap-2">
						<div class="col-sm-6 d-flex flex-column w-100">
							<!--헤더-->
							<div class="d-flex flex-row w-100 align-items-center">
								<div class="col-sm-6 d-flex flex-column w-100">
									<div class="d-flex flex-row w-100 align-items-center text-center" style="background-color: #f8f9fa; height: 40px;">
										<h5 class="text-center w-100" style="font-size: 1rem; margin-top:0.5rem;">잠재역량 / 체력측정 결과</h5>
									</div>
									<div class="col-sm-6 d-flex flex-column w-100">
										<div class="col-sm-6 d-flex flex-row w-100">
											<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
												<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">자격증</div>
												<div class="col-sm-8"></div>
											</div>
											<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
												<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">체력</div>
												<div class="col-sm-8"></div>
											</div>
										</div>
										<div class="col-sm-6 d-flex flex-row w-100">
											<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
												<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">수상경력</div>
												<div class="col-sm-8"></div>
											</div>
											<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
												<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">건강상태</div>
												<div class="col-sm-8"></div>
											</div>
										</div>
									</div>
								</div>
							</div>
							<!--헤더-->
							<div class="d-flex flex-column w-100 align-items-center" style="height: 120px;">
								<div class="d-flex flex-row w-100 align-items-center text-center" style="background-color: #f8f9fa; height: 40px;">
									<h5 class="text-center w-100" style="font-size: 1rem; margin-top:0.5rem;">인성검사 결과 : 복무 적응도 검사(반기1회)</h5>
								</div>
								<div class="d-flex flex-row w-100 align-items-center text-center" style="background-color: #f8f9fa; height: 40px;">
									<div class="d-flex flex-column w-100 align-items-center" style="height: 40px;">
										<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">구분</div>
										<div class="col-sm-4 h-100">내용</div>
									</div>
									<div class="d-flex flex-column w-100 align-items-center" style="height: 40px;">
										<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center">횟수</div>
										<div class="col-sm-4 h-100"></div>
									</div>
									<div class="d-flex flex-column w-100 align-items-center" style="height: 40px;">
										<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center">양호</div>
										<div class="col-sm-4 h-100"></div>
									</div>
									<div class="d-flex flex-column w-100 align-items-center" style="height: 40px;">
										<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center">관심</div>
										<div class="col-sm-4 h-100"></div>
									</div>
									<div class="d-flex flex-column w-100 align-items-center" style="height: 40px;">
										<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center">위험</div>
										<div class="col-sm-4 h-100"></div>
									</div>
									<div class="d-flex flex-column w-100 align-items-center" style="height: 40px;">
										<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center"></div>
										<div class="col-sm-4 h-100"></div>
									</div>
								</div>
							</div>
							<!--헤더-->
							<div class="d-flex flex-column w-100 align-items-center">
								<div class="d-flex flex-row w-100 align-items-center text-center" style="background-color: #f8f9fa; height: 40px;">
									<h5 class="text-center w-100" style="font-size: 1rem; margin-top:0.5rem;">다면평가 결과</h5>
								</div>
								<div class="col-sm-6 d-flex flex-row w-100">
									<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
										<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">내용(특이사항 기술)</div>
										<div class="col-sm-8"></div>
									</div>
								</div>
							</div>
							<!--헤더-->
							<div class="d-flex flex-column w-100 align-items-center">
								<div class="d-flex flex-row w-100 align-items-center text-center" style="background-color: #f8f9fa; height: 40px;">
									<h5 class="text-center w-100" style="font-size: 1rem; margin-top:0.5rem;">비행사실 *폭력,금전,성,보안,음주 등에 대한 훈육심의 결과(2급이상)</h5>
								</div>
								<div class="col-sm-6 d-flex flex-row w-100">
									<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
										<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">내용(6하원칙 기술)</div>
										<div class="col-sm-8"></div>
									</div>
								</div>
							</div>
							<!--헤더-->
							<div class="d-flex flex-column w-100 align-items-center">
								<div class="d-flex flex-row w-100 align-items-center text-center" style="background-color: #f8f9fa; height: 40px;">
									<h5 class="text-center w-100" style="font-size: 1rem; margin-top:0.5rem;">종합 의견</h5>
								</div>
								<div class="col-sm-6 d-flex flex-row w-100">
									<div class="d-flex flex-row w-100 align-items-center" style="height: 80px;">
										<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">주요내용</div>
										<div class="col-sm-8"></div>
									</div>
								</div>
								<div class="col-sm-6 d-flex flex-row w-100">
									<div class="d-flex flex-row w-100 align-items-center" style="height: 80px;">
										<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">종합의견</div>
										<div class="col-sm-8"></div>
									</div>
								</div>
								<div class="col-sm-6 d-flex flex-row w-100">
									<div class="d-flex flex-row w-100 align-items-center" style="height: 40px;">
										<div class="col-sm-4 text-center h-100 d-flex align-items-center justify-content-center" style="background-color: #f8f9fa;">의견서 임관 건의</div>
										<div class="col-sm-8"></div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal">취소</button>
				<button type="button" class="btn btn-primary confirm">확인</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#imgwanOpinionModal").on('shown.bs.modal', function() {
		// 그리드 초기화
		// imgwanOpinionModal.initGrid();

		// //---------------------------------------------------
		// // 검색조건 select 설정
		// //---------------------------------------------------
		// // 재직상태
	    // $('#imgwanOpinionModal').find('#s_jaejikGb').setCommonCodeList({
		//      daeCd       : 'CS080'
	    //   	,optionLabel : '전체'
		// });

		// // 검색조건 있으면 조회
		// if ($("#imgwanOpinionModal").find("input[name=s_userNm]").val()) {
		// 	imgwanOpinionModal.selectList();
		// } else {
		// 	// 그리드 초기화
		// 	imgwanOpinionModal.initGrid();
		// }
		// $("#imgwanOpinionModal").find("input[name=s_userNm]").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#imgwanOpinionModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#imgwanOpinionModal').on('hidden.bs.modal', function() {
    	// imgwanOpinionModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	// $("#imgwanOpinionModal").find("#btnSearch").on("click", function() {
	// 	imgwanOpinionModal.selectList();
	// });
});

//==================================================
// 인스턴스 변수
//==================================================
var imgwanOpinionModal = {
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
	// 	imgwanOpinionModal.returnItem = {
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
