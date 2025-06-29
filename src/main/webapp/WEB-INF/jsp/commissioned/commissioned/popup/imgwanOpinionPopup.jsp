<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 임관 의견서 모달 (com_user_p) -->
<div class="modal fade" id="imgwanOpinionModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">사용자 검색</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<!-- 검색 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center">
							<div class="col-sm-2 text-end" style="padding-right: 0px;">사용자 성명/군번</div>
							<div class="col-sm-auto">
								<input type="text" class="form-control form-control-sm" placeholder="성명/군번 입력..." name="s_userNm" id="s_userNm" />
							</div>
							<div class="col-sm-2 text-end" style="padding-right: 0px;">재직상태</div>
							<div class="col-sm-auto">
								<select class="form-select form-select-sm" name="s_sayongYn" id="s_jaejikGb" title="재직상태 선택"></select>
							</div>
							<div class="col-sm">
								<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="btnSearch" id="btnSearch">검색</button>	
							</div>
						</div>
					</div>
				</div>
				
				<!-- 리스트 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center mb-2">
							<div class="col text-end" id="rowCnt">총 0 건</div>
						</div>
						<div class="row align-items-center">
							<div class="col-12 d-flex" id="imgwanOpinionModal-myContainer">
								<div id="imgwanOpinionModal-myGrid" class="slick-container alpine-theme w-100"></div>
							</div>
							<div id="imgwanOpinionModal-pagination" class="tui-pagination"></div>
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
		imgwanOpinionModal.initGrid();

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
