<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 과정별 시간 편성 및 배점 복사 모달 -->
<div class="modal fade" id="copyCurriculumModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">과정별 시간 편성 및 배점 복사</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('copyCurriculumModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="copyCurriculumForm" id="copyCurriculumForm">
							<input type="hidden" name="s_gwajeongGbNm" id="s_gwajeongGbNm" />
							<input type="hidden" name="c_gwajeongGbNm" id="c_gwajeongGbNm" />
							<div class="row mb-3">
								<div class="col-sm-8">
									<label for="s_gwajeongGb" class="form-label">기준과정구분</label>
									<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="기준과정구분 선택"></select>
								</div>
								<div class="col-sm-4">
									<label for="s_gisu" class="form-label">기준기수</label>
									<input type="text" class="form-control form-control-sm text-center only-num" placeholder="기준기수 입력..." name="s_gisu" id="s_gisu" title="기준기수 입력" />
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-8">
									<label for="c_gwajeongGb" class="form-label">복사과정구분</label>
									<select class="form-select form-select-sm" name="c_gwajeongGb" id="c_gwajeongGb" title="복사과정구분 선택"></select>
								</div>
								<div class="col-sm-4">
									<label for="c_gisu" class="form-label">복사기수</label>
									<input type="text" class="form-control form-control-sm text-center only-num" placeholder="복사기수 입력..." name="c_gisu" id="c_gisu" title="복사기수 입력" />
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-12">
									<div class="small text-primary text-center">
										기준과정구분, 기수의 시간편성과 배점 모두 복사됩니다.
									</div>
								</div>
							</div>
						</form>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('copyCurriculumModal');">취소</button>
				<button type="button" class="btn btn-primary confirm">복사</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#copyCurriculumModal").on('shown.bs.modal', function() {
		//---------------------------------------------------
		// 과정구분 Select 설정
		//---------------------------------------------------
		// 기준과정구분
	    $('#copyCurriculumModal').find('#s_gwajeongGb').setCommonCodeList({
		     daeCd  	 : 'DC010'
		    ,item02 	 : "Y"
		});
		// 복사과정구분
	    $('#copyCurriculumModal').find('#c_gwajeongGb').setCommonCodeList({
		     daeCd  	 : 'DC010'
		    ,item02 	 : "Y"
		});
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#copyCurriculumModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#copyCurriculumModal').on('hidden.bs.modal', function() {
    	copyCurriculumModal.reset();
    });
    
    // 복사 버튼
    $("#copyCurriculumModal").find(".confirm").on('click', function() {
    	copyCurriculumModal.confirm();
    });
});

//==================================================
// 과정별 시간 편성 및 배점 복사 모달 인스턴스 변수
//==================================================
var copyCurriculumModal = {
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
		copyCurriculumModal.paramItem = item;
	},

	//---------------------------------------------------
	// 확인 버튼
	//---------------------------------------------------
	confirm : function() {
		// 과정구분명 설정
		$('#copyCurriculumModal').find('#s_gwajeongGbNm').val($('#copyCurriculumModal').find('#s_gwajeongGb option:checked').text());
		$('#copyCurriculumModal').find('#c_gwajeongGbNm').val($('#copyCurriculumModal').find('#c_gwajeongGb option:checked').text());
		
		confirmModal.show("확인", $('#copyCurriculumModal').find('#s_gwajeongGb option:checked').text() + " " + $("#copyCurriculumModal").find("#s_gisu").val() + "기수의 시간편성 및 배점을 복사하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/basicinfo/curriculumMng/copyCurriculum.do",
				data : $('#copyCurriculumModal').find('#copyCurriculumForm').serializeFormData(),
				success : copyCurriculumModal.copyCurriculumCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	copyCurriculumCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 복사 성공이므로 재조회
			educationCurriculumMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("copyCurriculumModal");
	},

	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		$("#copyCurriculumModal").find("#s_gisu").val("");
		$("#copyCurriculumModal").find("#c_gisu").val("");
		copyCurriculumModal.paramItem = null;
		copyCurriculumModal.returnItem = null;
	}
};
	
</script>
