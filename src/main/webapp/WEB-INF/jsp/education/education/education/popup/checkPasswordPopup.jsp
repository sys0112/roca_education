<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<script src="${contextRoot}/resources/ncoa/js/CryptoJS_v3.1.2/rollups/sha256.js"></script>
<script src="${contextRoot}/resources/ncoa/js/CryptoJS_v3.1.2/components/core-min.js"></script>

<!-- 비밀번호 확인 모달 -->
<div class="modal fade" id="checkPasswordModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">비밀번호 홛인</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('checkPasswordModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="checkPasswordForm" id="checkPasswordForm" onSubmit="return false;">
							<div class="row mb-3">
								<div class="col-sm-12">
									<label for="oldPassword" class="form-label">비밀번호</label>
									<input type="hidden" class="form-control form-control-sm" name="userPassword" id="userPassword" />
									<input type="password" class="form-control form-control-sm" name="password" id="password" />
									<div class="invalid-feedback"></div>
								</div>
							</div>
						</form>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('checkPasswordModal');">취소</button>
				<button type="button" class="btn btn-primary confirm">확인</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#checkPasswordModal").on('shown.bs.modal', function() {
		//---------------------------------------------------
		// 사용자 정보 설정
		//---------------------------------------------------
		$("#checkPasswordModal").find("#userPassword").val(checkPasswordModal.paramItem.bimilNo);
		$("#checkPasswordModal").find("#password").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#checkPasswordModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#checkPasswordModal').on('hidden.bs.modal', function() {
    	checkPasswordModal.reset();
    });
    
    // 확인 버튼
    $("#checkPasswordModal").find(".confirm").on('click', function() {
    	checkPasswordModal.confirm();
    });
});

//==================================================
// 비밀번호 변경 모달 인스턴스 변수
//==================================================
var checkPasswordModal = {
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
		checkPasswordModal.paramItem = item;
	},

	//---------------------------------------------------
	// 확인 버튼
	//---------------------------------------------------
	confirm : function() {
		var form = $("#checkPasswordModal").find("#checkPasswordForm")[0];
		constraints = {
			password: {
				presence: {
					message: "비밀번호를 입력해 주십시오."
				},
		        equality: {
		            attribute: "userPassword",
		            message: "입력한 비밀번호가 다릅니다.",
		            comparator: function (v1, v2) {
		            	if (v1 != null && v2 != null) {
		                	return CryptoJS.SHA256(v1).toString().toUpperCase() === v2;
		              	} else {
		                	return form.querySelector("#password").value === v1;
		              	}
		            },
		        },
			},
		};
		
		if (!formValid(form)) {
			return;
		}

		// 상세보기 모달 열기
		openModalPopup(checkPasswordModal.paramItem.openWin);
		
		closeModalPopup("checkPasswordModal");
	},

	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		$("#checkPasswordModal").find("#oldPassword").removeClass("is-valid is-invalid");
		$("#checkPasswordModal").find("#password").removeClass("is-valid is-invalid");
		$("#checkPasswordModal").find("#oldPassword").val("");
		$("#checkPasswordModal").find("#password").val("");
		checkPasswordModal.paramItem = null;
		checkPasswordModal.returnItem = null;
	}
};
	
</script>
