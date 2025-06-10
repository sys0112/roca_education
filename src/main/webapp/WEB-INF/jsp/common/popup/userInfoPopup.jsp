<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 사용자 정보 모달 -->
<div class="modal fade" id="userInfoModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">사용자 정보</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('userInfoModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="userInfoForm" id="userInfoForm" onSubmit="return false;">
							<input type="hidden" name="buseoCd" id="buseoCd" />
							<input type="hidden" name="jikchaekCd" id="jikchaekCd" />
							<input type="hidden" name="bimilNo" id="bimilNo" />
							<div class="row mb-3">
								<div class="col-sm-6">
									<label for="userId" class="form-label">아이디</label>
									<input type="text" class="form-control form-control-sm" name="userId" id="userId" readonly />
								</div>
								<div class="col-sm-6">
									<label for="userNm" class="form-label">성명</label>
									<input type="text" class="form-control form-control-sm" name="userNm" id="userNm" readonly />
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-6">
									<label for="buseoNm" class="form-label">*소속</label>
									<div class="input-group input-group-sm d-flex">
										<input type="text" class="form-control form-control-sm" name="buseoNm" id="buseoNm" readonly />
										<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="s_btnSearchBuseo" id="s_btnSearchBuseo">검색</button>
									</div>
									<div class="invalid-feedback"></div>
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-6">
									<label for="gyegeupCd" class="form-label">*계급</label>
									<select class="form-select form-select-sm" name="gyegeupCd" id="gyegeupCd"></select>
									<div class="invalid-feedback"></div>
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-6">
									<label for="jikchaekNm" class="form-label">직책</label>
									<div class="input-group input-group-sm d-flex">
										<input type="text" class="form-control form-control-sm" name="jikchaekNm" id="jikchaekNm" readonly />
										<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="s_btnSearchJikchaek" id="s_btnSearchJikchaek">검색</button>
									</div>
								</div>
								<div class="col-sm-6">
									<label for="gunbeon" class="form-label">군번</label>
									<input type="text" class="form-control form-control-sm" name="gunbeon" id="gunbeon" />
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-6">
									<label for="htel" class="form-label">휴대전화</label>
									<input type="text" class="form-control form-control-sm" name="htel" id="htel" />
								</div>
								<div class="col-sm-6">
									<label for="email" class="form-label">이메일</label>
									<input type="text" class="form-control form-control-sm" name="email" id="email" />
								</div>
							</div>
						</form>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('userInfoModal');">닫기</button>
				<button type="button" class="btn btn-primary changeUserPassword">비밀번호 변경</button>
				<button type="button" class="btn btn-primary save">저장</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 계급 selectBox
    $('#userInfoModal').find('#gyegeupCd').setCommonCodeList({
	     daeCd  : 'CS020'
 	    ,optionLabel : "계급 선택"
	});
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 소속 검색 버튼
	$('#userInfoModal').find("#s_btnSearchBuseo").on("click", function(e) {
		// 소속 검색 실행
		userInfoModal.searchOrganization();
	});

	// 직책 검색 버튼
	$('#userInfoModal').find("#s_btnSearchJikchaek").on("click", function(e) {
		// 직책 검색 실행
		userInfoModal.searchDuty();
	});

	// 모달 팝업 열림 이벤트
	$("#userInfoModal").on('shown.bs.modal', function() {
		// 사용자 정보 조회
		userInfoModal.selectForm();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#userInfoModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#userInfoModal').on('hidden.bs.modal', function() {
    	userInfoModal.reset();
    });
    
    // 저장 버튼
    $("#userInfoModal").find(".save").on('click', function() {
    	userInfoModal.save();
    });

    // 비밀번호 변경 버튼
    $("#userInfoModal").find(".changeUserPassword").on('click', function() {
    	userInfoModal.changeUserPassword();
    });
});

//==================================================
// 비밀번호 변경 모달 인스턴스 변수
//==================================================
var userInfoModal = {
	//---------------------------------------------------
	// 파라미터 저장 변수
	//---------------------------------------------------
	paramItem : {},

	//---------------------------------------------------
	// 리턴값 저장 변수
	//---------------------------------------------------
	returnItem : {},
		
	//---------------------------------------------------
	// 리턴값 설정
	//---------------------------------------------------
	setReturnItem : function() {
		return true;
	},
	
	//---------------------------------------------------
	// 파라미터 변수 설정
	//---------------------------------------------------
	setParamItem : function(item) {
		userInfoModal.paramItem = item;
	},

	//---------------------------------------------------
	// 사용자 정보 조회
	//---------------------------------------------------
	selectForm : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/user/userMng/selectUserInfo.do",
			data : {
				s_userId : "${LoginUserVO.userId}",
			},
			success : userInfoModal.selectFormCallback
		};
		ajaxRequest(ajaxOption);
	},
	selectFormCallback : function(responseData, resultList) {
		// 사용자 정보 Form에 데이터 할당
		$('#userInfoModal').find('#userInfoForm').setDataToForm(resultList);
	},
	
	//---------------------------------------------------
	// 소속 검색
	//---------------------------------------------------
	searchOrganization : function() {
		// 부서검색 모달 열기
		openModalPopup("searchOrganizationModal");
		
		$("#searchOrganizationModal").find(".confirm").off("click").on("click", function() {
			if (!searchOrganizationModal.setReturnItem()) return;
			
			$('#userInfoModal').find('#buseoCd').val(searchOrganizationModal.returnItem.buseoCd);
			$('#userInfoModal').find('#buseoNm').val(searchOrganizationModal.returnItem.buseoNm);
			
			closeModalPopup("searchOrganizationModal");
		});
	},

	//---------------------------------------------------
	// 직책 검색
	//---------------------------------------------------
	searchDuty : function() {
		// 직책검색 모달 열기
		openModalPopup("searchDutyModal");
		
		$("#searchDutyModal").find(".confirm").off("click").on("click", function() {
			if (!searchDutyModal.setReturnItem()) return;
			
			$('#userInfoModal').find('#jikchaekCd').val(searchDutyModal.returnItem.dutyCd);
			$('#userInfoModal').find('#jikchaekNm').val(searchDutyModal.returnItem.dutyNm);
			
			closeModalPopup("searchDutyModal");
		});
	},
	
	//---------------------------------------------------
	// 비밀번호 변경
	//---------------------------------------------------
	changeUserPassword : function(item) {
		// 파라미터 설정
		changeUserPasswordModal.paramItem = $('#userInfoModal').find('#userInfoForm').serializeFormData();

		// 비밀번호 변경 모달 열기
		openModalPopup("changeUserPasswordModal");
	},

	//---------------------------------------------------
	// 저장 버튼
	//---------------------------------------------------
	save : function() {
		var buseoNm = $("#userInfoModal").find("#buseoNm").val();
		var gyegeupCd = $("#userInfoModal").find("#gyegeupCd").val();
		var form = $("#userInfoModal").find("#userInfoForm")[0];
		constraints = {
			buseoNm: {
				presence: {
					message: "소속을 입력해 주십시오."
				},
			},
			gyegeupCd: {
				presence: {
					message: "계급을 선택해 주십시오."
				},
			},
		};
		
		if (!formValid(form)) {
			return;
		}
		
		var item = $('#userInfoModal').find('#userInfoForm').serializeFormData();
		
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/user/userMng/saveUserInfo.do",
			data : item,
			success : userInfoModal.saveCallback
		};
		ajaxRequest(ajaxOption);
	},
	saveCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("userInfoModal");
	},

	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		$("#userInfoModal").find("#userId").removeClass("is-valid is-invalid");
		$("#userInfoModal").find("#userNm").removeClass("is-valid is-invalid");
		$("#userInfoModal").find("#buseoNm").removeClass("is-valid is-invalid");
		$("#userInfoModal").find("#gyegeupCd").removeClass("is-valid is-invalid");
		$("#userInfoModal").find("#jikchaekNm").removeClass("is-valid is-invalid");
		$("#userInfoModal").find("#gunbeon").removeClass("is-valid is-invalid");
		$("#userInfoModal").find("#htel").removeClass("is-valid is-invalid");
		$("#userInfoModal").find("#email").removeClass("is-valid is-invalid");
		userInfoModal.paramItem = {};
		userInfoModal.returnItem = {};
	}
};
	
</script>
