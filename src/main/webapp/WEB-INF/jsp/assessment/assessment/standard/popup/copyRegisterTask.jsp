<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 과정별 시간 편성 및 배점 복사 모달 -->
<div class="modal fade" id="copyRegisterTaskModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">평가 과목, 과제, 세부과제 복사</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('copyRegisterTaskModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="copyRegisterTaskForm" id="copyRegisterTaskForm">
							<!-- Hidden inputs to receive values -->
							<input type="hidden" id="s_year" name="s_year" />
							<input type="hidden" id="s_gwajeongGb" name="s_gwajeongGb" />
							<input type="hidden" id="s_hunryeonChasu" name="s_hunryeonChasu" />
							<input type="hidden" id="c_year" name="c_year" />
							<input type="hidden" id="c_gwajeongGb" name="c_gwajeongGb" />
							<input type="hidden" id="c_hunryeonChasu" name="c_hunryeonChasu" />
							<div class="row mb-3">
								<div class="col-sm-4">
									<label for="s_year" class="form-label">기준 훈련년도</label>
									<input type="number" size="4" maxlength="4" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="기준 훈련년도 선택" />
								</div>
								<div class="col-sm-4">
									<label for="s_gwajeongGb" class="form-label">과정구분</label>
									<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="기준 과정구분 선택"></select>
								</div>
								<div class="col-sm-4">
									<label for="s_hunryeonChasu" class="form-label">훈련명</label>
									<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="기준 훈련명 선택"></select>
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-4">
									<label for="c_year" class="form-label">복사 훈련년도</label>
									<input type="number" size="4" maxlength="4" class="form-control form-control-sm text-center" name="c_year" id="c_year" title="기준 훈련년도 선택" />
								</div>
								<div class="col-sm-4">
									<label for="c_gwajeongGb" class="form-label">과정구분</label>
									<select class="form-select form-select-sm" name="c_gwajeongGb" id="c_gwajeongGb" title="복사 과정구분 선택"></select>
								</div>
								<div class="col-sm-4">
									<label for="c_hunryeonChasu" class="form-label">훈련명</label>
									<select class="form-select form-select-sm" name="c_hunryeonChasu" id="c_hunryeonChasu" title="복사 훈련명 선택"></select>
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-12">
									<div class="small text-primary text-center">
										기준 훈련년도, 과정구분, 훈련명의 과목, 과제, 세부과제 모두 복사됩니다.
									</div>
								</div>
							</div>
						</form>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('copyRegisterTaskModal');">취소</button>
				<button type="button" class="btn btn-primary confirm">복사</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#copyRegisterTaskModal").on('shown.bs.modal', function() {
		const param = copyRegisterTaskModal.paramItem;

		// 1. input 값 세팅
        $("#copyRegisterTaskModal #s_year").val(param.s_year);
        $("#copyRegisterTaskModal #c_year").val(param.c_year);
		//---------------------------------------------------
		// 과정구분 Select 설정
		//---------------------------------------------------
		// 기준과정구분
	    $('#copyRegisterTaskModal').find('#s_gwajeongGb').setCommonCodeList({
		     daeCd  	 : 'DC010'
		    ,sayongYn 	 : "Y"
		    ,item02		 : "Y"
		    ,callbackFunc : function() {
		    	// 훈련명 조회
			    $('#copyRegisterTaskModal').find('#s_hunryeonChasu').setCommonCodeList({
			        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
			        ,valueField  : 'chasu'
			        ,labelField  : 'hunryeonNm'
			        ,s_year      : param.s_year
			        ,s_gwajeongGb: param.s_gwajeongGb
				});
	   		}
		});
	 	// 검색조건: 기준 연도 변경
		$('#copyRegisterTaskModal').find("#s_year").on("change", function(e) {
			// 훈련명 select 설정
		    $('#copyRegisterTaskModal').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
	        	,s_year      : param.s_year
		        ,s_gwajeongGb: param.s_gwajeongGb
			});
		});
		// 검색조건: 기준 과정구분 변경
		$('#copyRegisterTaskModal').find("#s_gwajeongGb").on("change", function(e) {
			// 훈련명 select 설정
		    $('#copyRegisterTaskModal').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
	        	,s_year      : param.s_year
		        ,s_gwajeongGb: param.s_gwajeongGb
			});
		});
		// 복사과정구분
	    $('#copyRegisterTaskModal').find('#c_gwajeongGb').setCommonCodeList({
		     daeCd  	 : 'DC010'
		    ,sayongYn 	 : "Y"
		    ,item02		 : "Y"
		    ,callbackFunc : function() {
		    	// 훈련명 조회
			    $('#copyRegisterTaskModal').find('#c_hunryeonChasu').setCommonCodeList({
			        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
			        ,valueField  : 'chasu'
			        ,labelField  : 'hunryeonNm'
		        	,s_year      : param.c_year
			        ,s_gwajeongGb: param.c_gwajeongGb
				});
	   		}
		});
	 	// 검색조건: 복사 연도 변경
		$('#copyRegisterTaskModal').find("#c_year").on("change", function(e) {
			// 훈련명 select 설정
		    $('#copyRegisterTaskModal').find('#c_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
	        	,s_year      : param.c_year
		        ,s_gwajeongGb: param.c_gwajeongGb
			});
		});
		// 검색조건: 복사 과정구분 변경
		$('#copyRegisterTaskModal').find("#c_gwajeongGb").on("change", function(e) {
			// 훈련명 select 설정
		    $('#copyRegisterTaskModal').find('#c_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
	        	,s_year      : param.c_year
		        ,s_gwajeongGb: param.c_gwajeongGb
			});
		});

	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#copyRegisterTaskModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#copyRegisterTaskModal').on('hidden.bs.modal', function() {
    	copyRegisterTaskModal.reset();
    });
    
    // 복사 버튼
    $("#copyRegisterTaskModal").find(".confirm").on('click', function() {
    	copyRegisterTaskModal.confirm();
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
		$('#copyRegisterTaskModal').find('#s_gwajeongGbNm').val($('#copyRegisterTaskModal').find('#s_gwajeongGb option:checked').text());
		$('#copyRegisterTaskModal').find('#c_gwajeongGbNm').val($('#copyRegisterTaskModal').find('#c_gwajeongGb option:checked').text());
		
		confirmModal.show("확인", $('#copyRegisterTaskModal').find('#s_gwajeongGb option:checked').text() + " " + $("#copyRegisterTaskModal").find("#s_gisu").val() + "기수의 시간편성 및 배점을 복사하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/basicinfo/curriculumMng/copyCurriculum.do",
				data : $('#copyRegisterTaskModal').find('#copyRegisterTaskForm').serializeFormData(),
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
		$("#copyRegisterTaskModal").find("#s_gisu").val("");
		$("#copyRegisterTaskModal").find("#c_gisu").val("");
		copyCurriculumModal.paramItem = null;
		copyCurriculumModal.returnItem = null;
	}
};
	
</script>
