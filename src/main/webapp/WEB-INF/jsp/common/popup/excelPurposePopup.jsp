<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 엑셀용도저장 모달 -->
<div class="modal fade" id="excelPurposeModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">내려받기 용도 저장</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<textarea class="form-control" name="purpose" id="purpose" placeholder="내려받기 용도 입력 ...." rows="3"></textarea>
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
	$("#excelPurposeModal").on('shown.bs.modal', function() {
		$("#excelPurposeModal").find("textarea[name=purpose]").focus();
	});
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#excelPurposeModal").on('hide.bs.modal', function() {
		returnModal = {
				purpose : $("#excelPurposeModal").find("textarea[name=purpose]").val()
		};
		$("#excelPurposeModal").find("textarea[name=purpose]").val('');
	});
});

//==================================================
// 엑셀용도저장 모달 인스턴스 변수
//==================================================
var excelPurposeModal = {
	// 리턴값 저장 변수
	returnItem : null,
	
	// 리턴값 설정
	setReturnItem : function() {
		if ($("#excelPurposeModal").find("textarea[name=purpose]").val() == "") {
			warningModal.show("확인", "내려받기 용도를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("#excelPurposeModal").find("textarea[name=purpose]").focus();
			});

			return false;
		}
		
		excelPurposeModal.returnItem = {
				purpose : $("#excelPurposeModal").find("textarea[name=purpose]").val()
		};
		
		return true;
	},
	
	// 리셋
	reset : function() {
		$("#excelPurposeModal").find("textarea[name=purpose]").val('');
		searchOrganizationModal.returnItem = null;
	}

};
</script>
