<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 과정별 시간 편성 및 배점 복사 모달 -->
<div class="modal fade" id="batchEnrollCourseModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">교육훈련대상자 일괄생성</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('batchEnrollCourseModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row mb-3">
							<div class="col-sm-12">
								<div class="small text-primary text-center">
									교육훈련대상자를 일괄생성합니다.
								</div>
							</div>
							<div class="col-sm-12">
								<div class="small text-primary text-center">
									생성하고자 하는 기수를 입력하심시오.
								</div>
							</div>
						</div>
						<div class="row mb-3">
							<div class="col-sm-8">
								<label for="s_gwajeongGb" class="form-label">학군단</label>
								<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 선택"></select>
							</div>
							<div class="col-sm-4">
								<label for="s_gisu" class="form-label">기수</label>
								<input type="text" class="form-control form-control-sm text-center only-num" placeholder="기준기수 입력..." name="s_gisu" id="s_gisu" title="기준기수 입력" />
							</div>
						</div>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('batchEnrollCourseModal');">취소</button>
				<button type="button" class="btn btn-primary confirm">확인</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#batchEnrollCourseModal").on('shown.bs.modal', function() {
		//---------------------------------------------------
		// 과정구분 Select 설정
		//---------------------------------------------------
		// 학군단
	    $('#batchEnrollCourseModal').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/rntc/rntc/mng/rntcMng/selectRntcList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,sayongYn	 : 'Y'
		    ,optionLabel : "선택"
	      	,defaultValue: batchEnrollCourseModal.paramItem.s_hakgundanCd		// 파라미터의 학군단 값으로 설정
		});
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#batchEnrollCourseModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#batchEnrollCourseModal').on('hidden.bs.modal', function() {
    	batchEnrollCourseModal.reset();
    });
    
    // 확인 버튼
    $("#batchEnrollCourseModal").find(".confirm").on('click', function() {
    	batchEnrollCourseModal.confirm();
    });
});

//==================================================
// 과정별 시간 편성 및 배점 복사 모달 인스턴스 변수
//==================================================
var batchEnrollCourseModal = {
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
		batchEnrollCourseModal.paramItem = item;
	},

	//---------------------------------------------------
	// 확인 버튼
	//---------------------------------------------------
	confirm : function() {
		// 학군사관(111)인 경우 학군단 확인
		if (batchEnrollCourseModal.paramItem.gwajeongGb == "111" && $("#batchEnrollCourseModal").find("#s_hakgundanCd").val() == "") {
			warningModal.show("확인", "생성하고자 하는 학군단을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#batchEnrollCourseModal').find('#s_hakgundanCd').focus();
			});
			return;
		}
		
		// 기수 확인
		if ($("#batchEnrollCourseModal").find("#s_gisu").val() == null || $("#batchEnrollCourseModal").find("#s_gisu").val().trim() === "") {
			warningModal.show("확인", "생성하고자 하는 기수를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#batchEnrollCourseModal').find('#s_gisu').focus();
			});
			return false;
		}
		
		// 기수 추가
		batchEnrollCourseModal.paramItem.s_gisu = $("#batchEnrollCourseModal").find("#s_gisu").val();
		
		confirmModal.show("확인", "이미 생성된 훈련대상자가 있는 경우, 삭제 후 재생성됩니다.\n훈련대상자를 일괄생성하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/training/enrollCourse/saveBatch.do",
				data : batchEnrollCourseModal.paramItem,
				success : batchEnrollCourseModal.saveBatchCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveBatchCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 성공이므로 그리드02 재조회
			var activeRow = educationEnrollCourse.grid01.activeRow;		// 그리드01 현재 Row
			var item = educationEnrollCourse.grid01.data.items[activeRow];
			educationEnrollCourse.selectList02(item);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("batchEnrollCourseModal");
	},

	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		$("#batchEnrollCourseModal").find("#s_gisu").val("");
		batchEnrollCourseModal.paramItem = null;
		batchEnrollCourseModal.returnItem = null;
	}
};
	
</script>
