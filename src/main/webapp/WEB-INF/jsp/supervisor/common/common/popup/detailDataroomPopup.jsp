<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="ckeditor" uri="http://ckeditor.com" %>

<!-- ckeditor -->
<script src="${contextRoot}/html/egovframework/com/cmm/utl/ckeditor/ckeditor.js?t=B37D54V"></script>

<!-- 자료실 상세보기 모달 -->
<div class="modal fade" id="detailDataroomModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable modal-xl">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">자료실 상세보기</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('detailDataroomModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="detailDataroomForm" id="detailDataroomForm" onSubmit="return false;">
							<input type="hidden" name="stat" id="stat" />
							<input type="hidden" name="fileId" id="fileId" />
							<input type="hidden" name="boardGb" id="boardGb" />
							<input type="hidden" name="boardNo" id="boardNo" />
							<input type="hidden" name="jakseongTel" id="jakseongTel" />
							<div class="row mb-3">
								<div class="col-sm-4">
									<label for="jakseongNm" class="form-label">작성자</label>
									<input type="text" class="form-control form-control-sm" name="jakseongNm" id="jakseongNm" readonly />
									<input type="hidden" class="form-control form-control-sm" name="jakseongId" id="jakseongId" />
								</div>
								<div class="col-sm-4">
									<label for="jakseongBuseoNm" class="form-label">작성부서</label>
									<input type="text" class="form-control form-control-sm" name="jakseongBuseoNm" id="jakseongBuseoNm" readonly />
									<input type="hidden" class="form-control form-control-sm" name="jakseongBuseoCd" id="jakseongBuseoCd" />
								</div>
								<div class="col-sm-4">
									<label for="jakseongDt" class="form-label">작성일자</label>
									<input type="text" class="form-control form-control-sm" name="jakseongDt" id="jakseongDt" value="" readonly />
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-12">
									<label for="jemok" class="form-label">제목</label>
									<input type="text" class="form-control form-control-sm" name="jemok" id="jemok" readonly />
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-12">
									<label for="dataroomNaeyong" class="form-label">내용</label>
									<div class="form-control font-14" id="dataroomNaeyong"></div>
								</div>
							</div>
						</form>
						<div class="row mb-3">
							<div class="col-sm-12">
								<label for="uploadfile" class="form-label">첨부파일</label>
								<div class="form-control">
									<div id="fileList"></div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('detailDataroomModal');">닫기</button>
				<button type="button" class="btn btn-primary modify d-none">수정</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#detailDataroomModal").on('shown.bs.modal', function() {
		//---------------------------------------------------
		// 파라미터 값 설정
		//---------------------------------------------------
		$("#detailDataroomModal").find("#boardGb").val(detailDataroomModal.paramItem.boardGb);
		$("#detailDataroomModal").find("#boardNo").val(detailDataroomModal.paramItem.boardNo);
		$("#detailDataroomModal").find("#fileId").val(detailDataroomModal.paramItem.fileId);

		// 상세내용 조회
		detailDataroomModal.selectDetail();
		
		// 첨부파일 리스트 가져오기
		detailDataroomModal.selectFileList();
		
		// 작성자/로그인사용자 같은지 확인하여 수정버튼 처리
		if (detailDataroomModal.paramItem.jakseongId != "${LoginUserVO.userId}") {
			$("#detailDataroomModal").find(".modify").addClass("d-none");
		} else {
			$("#detailDataroomModal").find(".modify").removeClass("d-none");
		}
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#detailDataroomModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#detailDataroomModal').on('hidden.bs.modal', function() {
    	detailDataroomModal.reset();
    });
    
    // 수정 버튼
    $("#detailDataroomModal").find(".modify").on('click', function() {
    	detailDataroomModal.modify();
    });
});

//==================================================
// 자료실 상세보기 모달 인스턴스 변수
//==================================================
var detailDataroomModal = {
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
		detailDataroomModal.paramItem = item;
	},

	//---------------------------------------------------
	// 상세내용 조회
	//---------------------------------------------------
	selectDetail : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/common/common/dataroom/selectDataroomDetail.do",
			data : {
				boardGb	: $("#detailDataroomModal").find("#boardGb").val(),
				boardNo	: $("#detailDataroomModal").find("#boardNo").val(),
			},
			success : detailDataroomModal.selectDetailCallback
		};
		ajaxRequest(ajaxOption);
	},
	selectDetailCallback : function(responseData, resultList) {
		console.log(resultList);
		
		// 폼에 데이터 매핑
		$('#detailDataroomModal').find('#detailDataroomForm').setDataToFormModal(resultList);
		
		// 내용컬럼 수동 매핑
		$('#detailDataroomModal').find('#dataroomNaeyong').html(resultList.dataroomNaeyong);
		detailDataroomModal.returnItem = resultList;	// 조회값 인스턴스 변수에 임시저장(수정시 넘겨줘야 함)
	},
	
	//---------------------------------------------------
	// 첨부파일 리스트 가져오기
	//---------------------------------------------------
	selectFileList: function() {
		var ajaxOption = {
			url : contextRoot + "/common/selectFileList.do",
			data : {
				fileId: $("#detailDataroomModal").find("#fileId").val()
			},
			success : detailDataroomModal.selectFileListCallback
		};
		ajaxRequest(ajaxOption);
	},
	selectFileListCallback : function(responseData, resultList) {
		var html = "";
		for (var i=0; i < resultList.length; i++) {
			html += `<div class="font-14 mb-1">`;
			html += `<a href="#" onclick="javascript:location.href='\${contextRoot}/cmm/fms/FileDown.do?atchFileId=\${resultList[i].atchFileId}&fileSn=\${resultList[i].fileSn}';">\${resultList[i].orignlFileNm}</a> (\${resultList[i].fileMg.replace(/\B(?<!\.\d*)(?=(\d{3})+(?!\d))/g, ",")} byte)&nbsp;&nbsp;`;
			html += `</div>`;
		}
		$("#detailDataroomModal").find("#fileList").html(html);
	},

	//---------------------------------------------------
	// 수정 버튼
	//---------------------------------------------------
	modify : function() {
		// 파라미터 설정
		writeDataroomModal.paramItem = detailDataroomModal.returnItem;
		writeDataroomModal.paramItem.stat = "U"	// 상태값 U

		// 글쓰기 모달 열기
		openModalPopup("writeDataroomModal");
		
		// 상세보기 모달 닫기
		closeModalPopup('detailDataroomModal');
	},

	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		$("#detailDataroomModal").find("#fileId").val("");
		$("#writeDataroomModal").find("#jakseongTel").val("");
		$("#detailDataroomModal").find("#jakseongNm").val("");
		$("#detailDataroomModal").find("#jakseongId").val("");
		$("#detailDataroomModal").find("#jakseongBuseoNm").val("");
		$("#detailDataroomModal").find("#jakseongBuseoCd").val("");
		$("#detailDataroomModal").find("#jakseongDt").val("");
		$("#detailDataroomModal").find("#jemok").val("");
		$("#detailDataroomModal").find("#dataroomNaeyong").html("");
		
		detailDataroomModal.paramItem = null;
		detailDataroomModal.returnItem = null;
	}
};
	
</script>
