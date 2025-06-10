<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<script src="${contextRoot}/resources/ncoa/js/CryptoJS_v3.1.2/rollups/sha256.js"></script>
<script src="${contextRoot}/resources/ncoa/js/CryptoJS_v3.1.2/components/core-min.js"></script>

<!-- 비밀번호 변경 모달(사용자 정보 팝업용) -->
<div class="modal fade" id="changeUserPasswordModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">비밀번호 변경</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('changeUserPasswordModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="changePasswordForm" id="changePasswordForm" onSubmit="return false;">
							<div class="row mb-3">
								<div class="col-sm-6">
									<label for="userId" class="form-label">아이디</label>
									<input type="text" class="form-control form-control-sm" name="userId" id="userId" disabled />
								</div>
								<div class="col-sm-6">
									<label for="userNm" class="form-label">성명</label>
									<input type="text" class="form-control form-control-sm" name="userNm" id="userNm" disabled />
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-12">
									<label for="oldPassword" class="form-label">기존 비밀번호</label>
									<input type="hidden" class="form-control form-control-sm" name="userPassword" id="userPassword" />
									<input type="password" class="form-control form-control-sm" name="oldPassword" id="oldPassword" />
									<div class="invalid-feedback"></div>
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-12">
									<label for="newPassword" class="form-label">신규 비밀번호</label>
									<input type="password" class="form-control form-control-sm" name="newPassword" id="newPassword" />
									<div class="small text-primary align-baseline font-size-14 mt-1">
										영문자+숫자+특수문자 조합으로 8~16자리로 입력해 주십시오.
									</div>
									<div class="invalid-feedback"></div>
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-12">
									<label for="chkPassword" class="form-label">신규 비밀번호 재입력</label>
									<input type="password" class="form-control form-control-sm" name="chkPassword" id="chkPassword" />
									<div class="invalid-feedback"></div>
								</div>
							</div>
						</form>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('changeUserPasswordModal');">취소</button>
				<button type="button" class="btn btn-primary confirm">확인</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#changeUserPasswordModal").on('shown.bs.modal', function() {
		//---------------------------------------------------
		// 사용자 정보 설정
		//---------------------------------------------------
		$("#changeUserPasswordModal").find("#userId").val(changeUserPasswordModal.paramItem.userId);
		$("#changeUserPasswordModal").find("#userNm").val(changeUserPasswordModal.paramItem.userNm);
		$("#changeUserPasswordModal").find("#userPassword").val(changeUserPasswordModal.paramItem.bimilNo);
		$("#changeUserPasswordModal").find("#oldPassword").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#changeUserPasswordModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#changeUserPasswordModal').on('hidden.bs.modal', function() {
    	changeUserPasswordModal.reset();
    });
    
    // 확인 버튼
    $("#changeUserPasswordModal").find(".confirm").on('click', function() {
    	changeUserPasswordModal.confirm();
    });
});

//==================================================
// 비밀번호 변경 모달 인스턴스 변수
//==================================================
var changeUserPasswordModal = {
	//---------------------------------------------------
	// 파라미터 저장 변수
	//---------------------------------------------------
	paramItem : null,

	//---------------------------------------------------
	// 리턴값 저장 변수
	//---------------------------------------------------
	returnItem : null,
		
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
		changeUserPasswordModal.paramItem = item;
	},

	//---------------------------------------------------
	// 확인 버튼
	//---------------------------------------------------
	confirm : function() {
		var oldPassword = $("#changeUserPasswordModal").find("#oldPassword").val();
		var newPassword = $("#changeUserPasswordModal").find("#newPassword").val();
		var chkPassword = $("#changeUserPasswordModal").find("#chkPassword").val();
		var form = $("#changeUserPasswordModal").find("#changePasswordForm")[0];
		constraints = {
			oldPassword: {
				presence: {
					message: "기존 비밀번호를 입력해 주십시오."
				},
		        equality: {
		            attribute: "userPassword",
		            message: "입력한 비밀번호가 다릅니다.",
		            comparator: function (v1, v2) {
		            	if (v1 != null && v2 != null) {
		                	return CryptoJS.SHA256(v1).toString().toUpperCase() === v2;
		              	} else {
		                	return form.querySelector("#oldPassword").value === v1;
		              	}
		            },
		        },
			},
			newPassword: {
				presence: {
					message: "신규 비밀번호를 입력해 주십시오."
				},
		        length: {
		            minimum: 8,
		            tooShort: "비밀번호를 8자 이상으로 입력하십시오.",
		            maximum: 16,
		            tooLong: "비밀번호를 16자 이하로 입력하십시오."
		        },
		        format: {
		            pattern: passwordRegex,
		            message: "비밀번호 형식을 확인해 주십시오."
		        },
			},
			chkPassword: {
				presence: {
					message: "신규 비밀번호를 재입력해 주십시오."
				},
		        length: {
		            minimum: 8,
		            tooShort: "비밀번호를 8자 이상으로 입력하십시오.",
		            maximum: 16,
		            tooLong: "비밀번호를 16자 이하로 입력하십시오."
		        },
		        equality: {
		            attribute: "newPassword",
		            message: "입력한 비밀번호가 다릅니다.",
		            comparator: function (v1, v2) {
		            	if (v1 != null && v2 != null) {
		                	return v1 === v2
		              	} else {
		                	return form.querySelector("#chkPassword").value === v1
		              	}
		            },
		        },
			},
		};
		
		if (!formValid(form)) {
			return;
		}
		
		// 신규 비밀번호
		changeUserPasswordModal.paramItem.bimilNo = $("#changeUserPasswordModal").find("#newPassword").val();
		
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/user/userMng/changePassword.do",
			data : changeUserPasswordModal.paramItem,
			success : changeUserPasswordModal.changePasswordCallback
		};
		ajaxRequest(ajaxOption);
	},
	changePasswordCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("changeUserPasswordModal");
	},

	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		$("#changeUserPasswordModal").find("#userId").removeClass("is-valid is-invalid");
		$("#changeUserPasswordModal").find("#userNm").removeClass("is-valid is-invalid");
		$("#changeUserPasswordModal").find("#oldPassword").removeClass("is-valid is-invalid");
		$("#changeUserPasswordModal").find("#newPassword").removeClass("is-valid is-invalid");
		$("#changeUserPasswordModal").find("#chkPassword").removeClass("is-valid is-invalid");
		$("#changeUserPasswordModal").find("#userId").val("");
		$("#changeUserPasswordModal").find("#userNm").val("");
		$("#changeUserPasswordModal").find("#oldPassword").val("");
		$("#changeUserPasswordModal").find("#newPassword").val("");
		$("#changeUserPasswordModal").find("#chkPassword").val("");
		changeUserPasswordModal.paramItem = null;
		changeUserPasswordModal.returnItem = null;
	}
};
	
</script>
