<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<script src="${contextRoot}/resources/ncoa/js/CryptoJS_v3.1.2/rollups/sha256.js"></script>
<script src="${contextRoot}/resources/ncoa/js/CryptoJS_v3.1.2/components/core-min.js"></script>

<!-- 비밀번호 확인 모달 -->
<div class="modal fade" id="checkPassword${boardInfo.boardGb}Modal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">비밀번호 홛인</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('checkPassword${boardInfo.boardGb}Modal');"></button>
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
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('checkPassword${boardInfo.boardGb}Modal');">취소</button>
				<button type="button" class="btn btn-primary confirm">확인</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#checkPassword${boardInfo.boardGb}Modal").on('shown.bs.modal', function() {
		//---------------------------------------------------
		// 사용자 정보 설정
		//---------------------------------------------------
		$("#checkPassword${boardInfo.boardGb}Modal").find("#userPassword").val(checkPassword${boardInfo.boardGb}Modal.paramItem.bimilNo);
		$("#checkPassword${boardInfo.boardGb}Modal").find("#password").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#checkPassword${boardInfo.boardGb}Modal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#checkPassword${boardInfo.boardGb}Modal').on('hidden.bs.modal', function() {
    	checkPassword${boardInfo.boardGb}Modal.reset();
    });
    
    // 확인 버튼
    $("#checkPassword${boardInfo.boardGb}Modal").find(".confirm").on('click', function() {
    	checkPassword${boardInfo.boardGb}Modal.confirm();
    });
});

//==================================================
// 비밀번호 변경 모달 인스턴스 변수
//==================================================
var checkPassword${boardInfo.boardGb}Modal = {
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
		checkPassword${boardInfo.boardGb}Modal.paramItem = item;
	},

	//---------------------------------------------------
	// 확인 버튼
	//---------------------------------------------------
	confirm : function() {
		var form = $("#checkPassword${boardInfo.boardGb}Modal").find("#checkPasswordForm")[0];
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
			return false;
		}

		if (checkPassword${boardInfo.boardGb}Modal.paramItem.stat == "D") {
			closeModalPopup("checkPassword${boardInfo.boardGb}Modal");
			return true;
		} else {
			// 상세보기 모달 열기
			openModalPopup(checkPassword${boardInfo.boardGb}Modal.paramItem.openWin);
		}
		
		closeModalPopup("checkPassword${boardInfo.boardGb}Modal");
	},

	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		$("#checkPassword${boardInfo.boardGb}Modal").find("#oldPassword").removeClass("is-valid is-invalid");
		$("#checkPassword${boardInfo.boardGb}Modal").find("#password").removeClass("is-valid is-invalid");
		$("#checkPassword${boardInfo.boardGb}Modal").find("#oldPassword").val("");
		$("#checkPassword${boardInfo.boardGb}Modal").find("#password").val("");
		checkPassword${boardInfo.boardGb}Modal.paramItem = {};
		checkPassword${boardInfo.boardGb}Modal.returnItem = {};
	}
};
	
</script>
