<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="ckeditor" uri="http://ckeditor.com" %>

<!-- ckeditor -->
<script src="${contextRoot}/html/egovframework/com/cmm/utl/ckeditor/ckeditor.js?t=B37D54V"></script>

<!-- 자료실 글쓰기 모달 -->
<div class="modal fade" id="writeDataroomModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable modal-xl">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">자료실 글쓰기</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('writeDataroomModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="writeDataroomForm" id="writeDataroomForm">
							<div class="row mb-3">
								<div class="col-sm-4">
									<label for="jakseongNm" class="form-label">작성자</label>
									<input type="text" class="form-control form-control-sm" name="jakseongNm" id="jakseongNm" disabled />
									<input type="hidden" class="form-control form-control-sm" name="jakseongId" id="jakseongId" />
								</div>
								<div class="col-sm-4">
									<label for="jakseongBuseoNm" class="form-label">작성부서</label>
									<input type="text" class="form-control form-control-sm" name="jakseongBuseoNm" id="jakseongBuseoNm" disabled />
									<input type="hidden" class="form-control form-control-sm" name="jakseongBuseoCd" id="jakseongBuseoCd" />
								</div>
								<div class="col-sm-4">
									<label for="jakseongDt" class="form-label">작성일자</label>
									<input type="text" class="form-control form-control-sm" name="jakseongDt" id="jakseongDt" value="" disabled />
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-12">
									<label for="jemok" class="form-label">제목</label>
									<input type="text" class="form-control form-control-sm" name="jemok" id="jemok" />
									<div class="invalid-feedback"></div>
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-12">
									<label for="oldPassword" class="form-label">내용</label>
									<textarea class="form-control" name="writeDataroomModal-naeyong" id="writeDataroomModal-naeyong" title="내용을 입력하십시오." rows="10"></textarea>
									<div class="invalid-feedback"></div>
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-12">
									<label for="uploadfile" class="form-label">첨부파일</label>
									<div class="form-control">
				                        <input class="form-control form-control-sm mb-1" type="file" id="uploadfile" name="file" onchange="" /> 
				                        <div class="progress">
										    <div class="bar"></div>
										    <div class="percent">0%</div>
										</div>
									</div>
								</div>
							</div>
						</form>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('writeDataroomModal');">취소</button>
				<button type="button" class="btn btn-primary confirm">확인</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// CKEDITOR 설정
	writeDataroomModal.ckeditorConfig();
	
	// 모달 팝업 열림 이벤트
	$("#writeDataroomModal").on('shown.bs.modal', function() {
		//---------------------------------------------------
		// 사용자 정보 설정
		//---------------------------------------------------
		$("#writeDataroomModal").find("#jakseongId").val(writeDataroomModal.paramItem.jakseongId);
		$("#writeDataroomModal").find("#jakseongNm").val(writeDataroomModal.paramItem.jakseongNm);
		$("#writeDataroomModal").find("#jakseongBuseoCd").val(writeDataroomModal.paramItem.jakseongBuseoCd);
		$("#writeDataroomModal").find("#jakseongBuseoNm").val(writeDataroomModal.paramItem.jakseongBuseoNm);
		$("#writeDataroomModal").find("#jakseongDt").val(writeDataroomModal.paramItem.jakseongDt);
		$("#writeDataroomModal").find("#jemok").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#writeDataroomModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#writeDataroomModal').on('hidden.bs.modal', function() {
    	writeDataroomModal.reset();
    });
    
    // 확인 버튼
    $("#writeDataroomModal").find(".confirm").on('click', function() {
    	writeDataroomModal.confirm();
    });
});

//==================================================
// 자료실 글쓰기 모달 인스턴스 변수
//==================================================
var writeDataroomModal = {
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
		writeDataroomModal.paramItem = item;
	},

	//---------------------------------------------------
	// CKEDITOR 설정
	//---------------------------------------------------
	ckeditorConfig: function() {
		var ckeditor_config = {
			filebrowserImageUploadUrl: "${contextRoot}/ckUploadImage", // 파일 업로드를 처리 할 경로 설정(CK필터)
			toolbarCanCollapse: true,
			font_names: "맑은 고딕/Malgun Gothic;굴림/Gulim;돋움/Dotum;바탕/Batang;궁서/Gungsuh;",
		};
		CKEDITOR.replace("writeDataroomModal-naeyong", ckeditor_config);
	},

	//---------------------------------------------------
	// 확인 버튼
	//---------------------------------------------------
	confirm : function() {
		var form = $("#writeDataroomModal").find("#writeDataroomForm")[0];
		constraints = {
			jemok: {
				presence: {
					message: "제목을 입력해 주십시오."
				},
			},
			naeyong: {
				presence: {
					message: "내용을 입력해 주십시오."
				},
			},
		};
		
		if (!formValid(form)) {
			return;
		}
		
//		var ajaxOption = {
//			url : contextRoot + "/supervisor/system/user/userMng/changePassword.do",
//			data : writeDataroomModal.paramItem,
//			success : writeDataroomModal.changePasswordCallback
//		};
//		ajaxRequest(ajaxOption);
	},
	changePasswordCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("writeDataroomModal");
	},

	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		$("#writeDataroomModal").find("#jakseongNm").removeClass("is-valid is-invalid");
		$("#writeDataroomModal").find("#jakseongBuseoNm").removeClass("is-valid is-invalid");
		$("#writeDataroomModal").find("#jakseongDt").removeClass("is-valid is-invalid");
		$("#writeDataroomModal").find("#jemok").removeClass("is-valid is-invalid");
		$("#writeDataroomModal").find("#writeDataroomModal-naeyong").removeClass("is-valid is-invalid");
		$("#writeDataroomModal").find("#jakseongNm").val("");
		$("#writeDataroomModal").find("#jakseongId").val("");
		$("#writeDataroomModal").find("#jakseongBuseoNm").val("");
		$("#writeDataroomModal").find("#jakseongCd").val("");
		$("#writeDataroomModal").find("#jakseongDt").val("");
		$("#writeDataroomModal").find("#jemok").val("");
		$("#writeDataroomModal").find("#writeDataroomModal-naeyong").val("");
		writeDataroomModal.paramItem = null;
		writeDataroomModal.returnItem = null;
	}
};
	
</script>
