<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<script src="${contextRoot}/resources/ncoa/js/CryptoJS_v3.1.2/rollups/sha256.js"></script>
<script src="${contextRoot}/resources/ncoa/js/CryptoJS_v3.1.2/components/core-min.js"></script>

<!-- 상세정보 등록 모달 -->
<div class="modal fade" id="writeAnnounceModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">공지사항</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('writeAnnounceModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="changePasswordForm" id="changePasswordForm">
<!-- 							<div class="row mb-3"> -->
<!-- 								<div class="col-sm-4"> -->
<!-- 									<label for="jakseongNm" class="form-label">작성자</label> -->
<!-- 									<input type="text" class="form-control form-control-sm" name="jakseongNm" id="jakseongNm" /> -->
<!-- 								</div> -->
<!-- 								<div class="col-sm-4"> -->
<!-- 									<label for="jakseongBuseoNm" class="form-label">작성부서</label> -->
<!-- 									<input type="text" class="form-control form-control-sm" name="jakseongBuseoNm" id="jakseongBuseoNm" /> -->
<!-- 								</div> -->
<!-- 								<div class="col-sm-4"> -->
<!-- 									<label for="jakseongDt" class="form-label">작성일자</label> -->
<!-- 									<input type="text" class="form-control form-control-sm" name="jakseongDt" id="jakseongDt" /> -->
<!-- 								</div> -->
<!-- 							</div> -->
							<div class="row mb-3">
								<div class="col-sm-12">
									<label for="jemok" class="form-label">제목</label>
									<input type="text" class="form-control form-control-sm" name="jemok" id="jemok" />
								</div>
							</div>
<!-- 							<div class="row mb-3"> -->
<!-- 								<div class="col-sm-4"> -->
<!-- 									<label for="oldPassword" class="form-label">공지여부</label> -->
<!-- 									<input type="text" class="form-control form-control-sm" name="userNm" id="userNm" /> -->
<!-- 								</div> -->
<!-- 								<div class="col-sm-4"> -->
<!-- 									<label for="oldPassword" class="form-label">공지기간</label> -->
<!-- 									<input type="text" class="form-control form-control-sm" name="userNm" id="userNm" /> -->
<!-- 								</div> -->
<!-- 							</div> -->
							<div class="row mb-3">
								<div class="col-sm-12">
									<label for="naeyong" class="form-label">내용</label>
									<textarea type="text" class="form-control form-control-sm" style="resize: none" rows="20" name="naeyong" id="naeyong" ></textarea>
								</div>
							</div>
						</form>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('writeAnnounceModal');">닫기</button>
				<button type="button" class="btn btn-primary confirm">확인</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
 	// 모달 팝업 닫힌 이후 이벤트
    $('#writeAnnounceModal').on('hidden.bs.modal', function() {
    	writeAnnounceModal.reset();
    });
	
    // 확인 버튼
    $("#writeAnnounceModal").find(".confirm").on('click', function() {
    	writeAnnounceModal.confirm();
    });
});

//==================================================
// 모달 인스턴스 변수
//==================================================
var writeAnnounceModal = {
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
	// 확인 버튼
	//---------------------------------------------------
	confirm : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/common/common/announcement/insertAnnouncement.do",
			data : {
				jemok: $("#writeAnnounceModal").find("#jemok").val(),
				naeyong: $("#writeAnnounceModal").find("#naeyong").val(),
			},
			success : function(responseData, resultList) {
				console.log(responseData);
				console.log(resultList);
				
				closeModalPopup('writeAnnounceModal');
			},
		};
		ajaxRequest(ajaxOption);
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		$("#writeAnnounceModal").find("#jemok").val("");
		$("#writeAnnounceModal").find("#naeyong").val("");
		writeAnnounceModal.paramItem = null;
		writeAnnounceModal.returnItem = null;
	}
};
	
</script>
