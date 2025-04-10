<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 교육대대 일괄생성 모달 -->
<div class="modal fade" id="batchCreateTrainingBattalionModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">교육대대 일괄생성</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('batchCreateTrainingBattalionModal');"></button>
			</div>
			<div class="modal-body">
			<form name="form1" id="form1">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row mb-3">
							<div class="col-sm-12">
								<div class="small text-primary text-center">
									교육대대를 일괄적으로 생성합니다.
								</div>
							</div>
							<div class="col-sm-12">
								<div class="small text-primary text-center">
									편성할 대대, 중대, 소대, 분대의 개수를 입력하십시오.
								</div>
							</div>
						</div>
						<div class="row mb-3">
							<div class="col-sm-3">
								<label for="s_gwajeongGb" class="form-label">대대</label>
									<input type="number" size="2" maxlength="2" value="0" class="form-control form-control-sm text-center" name="s_dCnt" id="s_dCnt" title="대대수 입력" />
							</div>
							<div class="col-sm-3">
								<label for="s_gisu" class="form-label">중대</label>
									<input type="number" size="2" maxlength="2" value="0" class="form-control form-control-sm text-center" name="s_jCnt" id="s_jCnt" title="중대수 입력" />
							</div>
							<div class="col-sm-3">
								<label for="s_gisu" class="form-label">소대</label>
									<input type="number" size="2" maxlength="2" value="0" class="form-control form-control-sm text-center" name="s_sCnt" id="s_sCnt" title="소대수 입력" />
							</div>
							<div class="col-sm-3">
								<label for="s_gisu" class="form-label">분대</label>
									<input type="number" size="2" maxlength="2" value="0" class="form-control form-control-sm text-center" name="s_bCnt" id="s_bCnt" title="분대수 입력" />
							</div>
						</div>
					</div>
				</div>
			</form>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('batchCreateTrainingBattalionModal');">취소</button>
				<button type="button" class="btn btn-primary confirm">확인</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#batchCreateTrainingBattalionModal").on('shown.bs.modal', function() {
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#batchCreateTrainingBattalionModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#batchCreateTrainingBattalionModal').on('hidden.bs.modal', function() {
    	batchCreateTrainingBattalionModal.reset();
    });
    
    // 확인 버튼
    $("#batchCreateTrainingBattalionModal").find(".confirm").on('click', function() {
    	batchCreateTrainingBattalionModal.confirm();
    });
});

//==================================================
// 교육대대 일괄생성 모달 인스턴스 변수
//==================================================
var batchCreateTrainingBattalionModal = {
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
		batchCreateTrainingBattalionModal.paramItem = item;
	},

	//---------------------------------------------------
	// 확인 버튼
	//---------------------------------------------------
	confirm : async function() {
		var item = $('#batchCreateTrainingBattalionModal').find('#form1').serializeFormData();	// 입력폼 데이터
		
		// 대대 수
		if (item.s_dCnt == "" || item.s_dCnt == "0") {
			warningModal.show("확인", "일괄생성할 대대 개수를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#batchCreateTrainingBattalionModal').find('#s_dCnt').focus();
			});
			return;
		}
		// 중대 수
		if (item.s_jCnt == "" || item.s_jCnt == "0") {
			warningModal.show("확인", "일괄생성할 중대 개수를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#batchCreateTrainingBattalionModal').find('#s_jCnt').focus();
			});
			return;
		}
		// 소대 수
		if (item.s_sCnt == "" || item.s_sCnt == "0") {
			warningModal.show("확인", "일괄생성할 소대 개수를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#batchCreateTrainingBattalionModal').find('#s_sCnt').focus();
			});
			return;
		}
		// 분대 수
		if (item.s_bCnt == "" || item.s_bCnt == "0") {
			warningModal.show("확인", "일괄생성할 분대 개수를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#batchCreateTrainingBattalionModal').find('#s_bCnt').focus();
			});
			return;
		}
		
		// 교육대대 편성여부 가져오기
		var result = await $.ajax({
			url : contextRoot + "/education/education/training/createTrainingBattalion/checkExist.do",
			data : batchCreateTrainingBattalionModal.paramItem,	// 파라미터로 전달 받은 값
			type : "post",
			dataType : "json"
		});

		//----------------------------------------
		// 세션 종료 체크
		//----------------------------------------
		if (result.resultCode == '-9999') {
			dangerModal.show("시스템 알림", result.resultMsg);
			$("#dangerModal").find(".confirm").off("click").on("click", function() {
				location.href= contextRoot + "/";
			});	
			return;
		}
		
		if (result.resultDetail.existYn == "Y") {
			confirmModal.show("확인", "이미 교육대대가 생성되어있습니다.\n삭제 후 재생성 하시겠습니까?\n(후보생별 교육대대편성 내역도 초기화됩니다.)");
		} else {
			confirmModal.show("확인", "교육대대를 일괄 생성하시겠습니까?");
		}
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			// 파라미터 전달값과 입력폼 데이터 합치기
			var paramData = Object.assign(item, batchCreateTrainingBattalionModal.paramItem);
				
			var ajaxOption = {					
				url : contextRoot + "/education/education/training/createTrainingBattalion/saveBatch.do",
				data : paramData,
				success : batchCreateTrainingBattalionModal.saveBatchCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveBatchCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 성공이므로 그리드01 재조회
			educationCreateTrainingBattalion.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("batchCreateTrainingBattalionModal");
	},

	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		$("#batchCreateTrainingBattalionModal").find("#s_gisu").val("");
		batchCreateTrainingBattalionModal.paramItem = null;
		batchCreateTrainingBattalionModal.returnItem = null;
	}
};
	
</script>
