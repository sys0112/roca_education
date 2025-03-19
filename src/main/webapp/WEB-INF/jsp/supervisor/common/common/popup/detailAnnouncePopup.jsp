<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="ckeditor" uri="http://ckeditor.com" %>

<!-- ckeditor -->
<script src="${contextRoot}/html/egovframework/com/cmm/utl/ckeditor/ckeditor.js?t=B37D54V"></script>

<script src="${contextRoot}/resources/ncoa/js/CryptoJS_v3.1.2/rollups/sha256.js"></script>
<script src="${contextRoot}/resources/ncoa/js/CryptoJS_v3.1.2/components/core-min.js"></script>

<!-- 상세정보 조회 모달 -->
<div class="modal fade" id="detailAnnounceModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable modal-xl">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">공지사항</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('detailAnnounceModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="detailAnnounceForm" id="detailAnnounceForm">
							<input type="hidden" name="stat" id="stat" />
							<div class="row mb-3">
								<div class="col-sm-4">
									<label for="jakseongNm" class="form-label">작성자</label>
									<input type="text" class="form-control form-control-sm" name="jakseongNm" id="jakseongNm" disabled />
								</div>
								<div class="col-sm-4">
									<label for="jakseongBuseoNm" class="form-label">작성부서</label>
									<input type="text" class="form-control form-control-sm" name="jakseongBuseoNm" id="jakseongBuseoNm" disabled />
								</div>
								<div class="col-sm-4">
									<label for="jakseongDt" class="form-label">작성일자</label>
									<input type="text" class="form-control form-control-sm" name="jakseongDt" id="jakseongDt" disabled />
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-12">
									<label for="jemok" class="form-label">제목</label>
									<input type="text" class="form-control form-control-sm" name="jemok" id="jemok" disabled />
								</div>
							</div>
<!-- 							<div class="row mb-3"> -->
<!-- 								<div class="col-sm-4"> -->
<!-- 									<label for="oldPassword" class="form-label">공지여부</label> -->
<!-- 									<input type="text" class="form-control form-control-sm" name="userNm" id="userNm" disabled /> -->
<!-- 								</div> -->
<!-- 								<div class="col-sm-4"> -->
<!-- 									<label for="oldPassword" class="form-label">공지기간</label> -->
<!-- 									<input type="text" class="form-control form-control-sm" name="userNm" id="userNm" disabled /> -->
<!-- 								</div> -->
<!-- 							</div> -->
							<div class="row mb-3">
								<div class="col-sm-12">
									<label for="announceNaeyong" class="form-label">내용</label>
									<div class="form-control font-14" id="announceNaeyong"></div>
								</div>
							</div>
						</form>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('detailAnnounceModal');">닫기</button>
				<button type="button" class="btn btn-primary modify d-none">수정</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#detailAnnounceModal").on('shown.bs.modal', function() {
		//---------------------------------------------------
		// 상세 정보 설정
		//---------------------------------------------------
		$("#detailAnnounceModal").find("#jakseongNm").val(detailAnnounceModal.paramItem.jakseongNm);
		$("#detailAnnounceModal").find("#jakseongBuseoNm").val(detailAnnounceModal.paramItem.jakseongBuseoNm);
		$("#detailAnnounceModal").find("#jakseongDt").val(detailAnnounceModal.paramItem.jakseongDt);
		$("#detailAnnounceModal").find("#jemok").val(detailAnnounceModal.paramItem.jemok);
		
		detailAnnounceModal.selectDetail();
		
		// 작성자/로그인사용자 같은지 확인하여 수정버튼 처리
		if (detailAnnounceModal.paramItem.jakseongId != "${LoginUserVO.userId}") {
			$("#detailAnnounceModal").find(".modify").addClass("d-none");
		} else {
			$("#detailAnnounceModal").find(".modify").removeClass("d-none");
		}
		
		// 모달 팝업 닫힌 이후 이벤트
	    $('#detailAnnounceModal').on('hidden.bs.modal', function() {
	    	detailAnnounceModal.reset();
	    });
	    
	    // 수정 버튼
	    $("#detailAnnounceModal").find(".modify").on('click', function() {
	    	detailAnnounceModal.modify();
	    });
	});	
});

//==================================================
// 모달 인스턴스 변수
//==================================================
var detailAnnounceModal = {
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
		detailAnnounceModal.paramItem = item;
	},
	
	//---------------------------------------------------
	// 상세내용 조회
	//---------------------------------------------------
	selectDetail : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/common/common/announcement/selectAnnouncementDetail.do",
			data : {
				boardGb: detailAnnounceModal.paramItem.boardGb,
				boardNo: detailAnnounceModal.paramItem.boardNo,
			},
			success : function(responseData, resultList) {
				console.log(resultList);
				
				// 폼에 데이터 매핑
				$('#detailAnnounceModal').find('#detailAnnounceForm').setDataToFormModal(resultList);
				
				// 내용컬럼 수동 매핑
				$('#detailAnnounceModal').find('#announceNaeyong').html(resultList.announceNaeyong);
				detailAnnounceModal.returnItem = resultList;	// 조회값 인스턴스 변수에 임시저장(수정시 넘겨줘야 함)
			},
		};
		ajaxRequest(ajaxOption);
	},
	
	//---------------------------------------------------
	// 수정 버튼
	//---------------------------------------------------
	modify : function() {
		// 파라미터 설정
		writeAnnounceModal.paramItem = detailAnnounceModal.returnItem;
		writeAnnounceModal.paramItem.stat = "U"	// 상태값 U

		// 글쓰기 모달 열기
		openModalPopup("writeAnnounceModal");
		
		// 상세보기 모달 닫기
		closeModalPopup('detailAnnounceModal');
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		$("#detailAnnounceModal").find("#fileId").val("");
		$("#detailAnnounceModal").find("#jakseongNm").val("");
		$("#detailAnnounceModal").find("#jakseongId").val("");
		$("#detailAnnounceModal").find("#jakseongBuseoNm").val("");
		$("#detailAnnounceModal").find("#jakseongBuseoCd").val("");
		$("#detailAnnounceModal").find("#jakseongDt").val("");
		$("#detailAnnounceModal").find("#jemok").val("");
		$("#detailAnnounceModal").find("#announceNaeyong").html("");
		
		detailAnnounceModal.paramItem = null;
		detailAnnounceModal.returnItem = null;
	}
};
	
</script>
