<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 이의제기 모달 -->
<div class="modal fade" id="objectionTaskModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">이의제기 신청</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('objectionTaskModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="objectionTaskModalForm" id="objectionTaskModalForm">
						  <div class="mb-3">
						    <label for="studentName" class="form-label">학생명</label>
						    <input type="text" class="form-control form-control-sm" id="studentName" name="studentName" readonly />
						  </div>
						
						  <div class="mb-3">
							<label for="s_gwajeongGb" class="form-label">과목명</label>
							<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과목명 선택"></select>
						  </div>
						
						  <div class="mb-3">
						    <label for="objectionReason" class="form-label">이의제기 사유 <span class="text-danger">*</span></label>
						    <textarea class="form-control form-control-sm" id="objectionReason" name="objectionReason" rows="4"
						      placeholder="이의제기 내용을 입력하세요" required></textarea>
						  </div>

						  
						  <div class="text-center">
						    <button type="button" class="btn btn-primary btn-sm" id="btnSubmitObjection">이의제기 제출</button>
						    <button type="button" class="btn btn-dark  btn-sm" id="btnCancleObjection">이의제기 취소</button>
						  </div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>


<!-- 모달 오픈 함수가 필요할 경우 (이미 프로젝트에 있을 수도 있음) -->
<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#objectionTaskModal").on('shown.bs.modal', function() {
		const param = objectionTaskModal.paramItem;
		setInputFormat();
		// 현재 활성화된 탭의 DOM이 완전히 렌더링된 후 모달 처리
		$('#objectionTaskModal').find('#studentName').val(param.userNm);
		
	});	

	//---------------------------------------------------
	// 과정구분 Select 설정
	//---------------------------------------------------
	// 기준과정구분
    $('#objectionTaskModal').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	});
	// 기준과정구분
   
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#objectionTaskModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#objectionTaskModal').on('hidden.bs.modal', function() {
    	objectionTaskModal.reset();
    });
    

	$("#objectionTaskModal").find("#btnSubmitObjection").on("click", function() {
		objectionTaskModal.submitObjection();
	});
	
	$("#objectionTaskModal").find("#btnCancleObjection").on("click", function() {
	    objectionTaskModal.submitObjection(true); // '취소' 동작임을 알려주는 플래그 전달
	});
   
});

//커스텀 confirm 유틸
function showConfirmAsync(title, message, hideCancel = false) {
	return new Promise((resolve, reject) => {
		const $confirmModal = $("#confirmModal");

		// 버튼 초기화
		$confirmModal.find(".confirm").off("click").show();
		$confirmModal.find(".cancel, .btn-close, .btn-secondary").off("click").show(); // 기본은 다 보여줌

		// 텍스트 세팅
		$confirmModal.find(".modal-title").text(title);
		$confirmModal.find(".modal-body").html(message);

		// 취소 숨기기 모드인 경우
		if (hideCancel) {
			$confirmModal.find(".cancel, .btn-close, .btn-secondary").hide(); // ❌ 취소, X 버튼 숨김
		}

		// 이벤트 등록
		$confirmModal.find(".confirm").on("click", function () {
			$confirmModal.modal("hide");
			resolve(true);
		});
		$confirmModal.find(".cancel, .btn-close, .btn-secondary").on("click", function () {
			$confirmModal.modal("hide");
			reject(false);
		});

		$confirmModal.modal("show");
	});
}


//==================================================
// 과정별 시간 편성 및 배점 복사 모달 인스턴스 변수
//==================================================
var objectionTaskModal = {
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
		objectionTaskModal.paramItem = item;
		console.log(item);
	},

	//---------------------------------------------------
	// 확인 버튼
	//---------------------------------------------------
	confirm : async function() {
		const $modal = $('#objectionTaskModal');
		// 값 설정
		$modal.find('#s_gwajeongGbNm').val($modal.find('#s_gwajeongGb option:checked').text());
		$modal.find('#c_gwajeongGbNm').val($modal.find('#c_gwajeongGb option:checked').text());
		$modal.find('#s_chasu').val($modal.find('#s_hunryeonChasu option:checked').text());
		$modal.find('#c_chasu').val($modal.find('#c_hunryeonChasu option:checked').text());
	},
	
	
	submitObjection: function (isCancel = false) {
	    const title = isCancel ? "이의제기 취소" : "이의제기 제출";
	    const message = isCancel ? "이의제기를 취소하시겠습니까?" : "이의제기를 제출하시겠습니까?";
	    const reasonValue = isCancel ? null : $('#objectionTaskModal').find("#objectionReason").val();

	    showConfirmAsync(title, message)
	        .then(() => {
	            var ajaxOption = {
	                url: contextRoot + "/assessment/cadet/standard/updateSubmitObjection.do",
	                data: {
	                    studentName: $('#objectionTaskModal').find("#studentName").val(),
	                    objectionReason: reasonValue,
	                },
	                success: function (responseData, resultList) {
	                    objectionTaskModal.submitCallback01(responseData, resultList);

	                    setTimeout(() => {
	                        showConfirmAsync("안내", responseData.resultMsg || (isCancel ? "이의제기가 취소되었습니다." : "제출되었습니다."), true)
	                            .then(() => {
	                                closeModalPopup('objectionTaskModal');
	                            });
	                    }, 300);
	                }
	            };
	            ajaxRequest(ajaxOption);
	        })
	        .catch(() => {
	            console.log(isCancel ? "이의제기 취소가 중단되었습니다." : "이의제기 제출이 취소되었습니다.");
	        });
	},


	
	submitCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터000:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트000:", resultList);    // 결과 리스트 확인
		
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {

		objectionTaskModal.paramItem = null;
		objectionTaskModal.returnItem = null;
	}
};
	
</script>
