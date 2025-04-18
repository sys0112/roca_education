<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="ckeditor" uri="http://ckeditor.com" %>

<!-- ckeditor -->
<script src="${contextRoot}/html/egovframework/com/cmm/utl/ckeditor/ckeditor.js?t=B37D54V"></script>

<script src="${contextRoot}/resources/ncoa/js/CryptoJS_v3.1.2/rollups/sha256.js"></script>
<script src="${contextRoot}/resources/ncoa/js/CryptoJS_v3.1.2/components/core-min.js"></script>

<!-- 상세정보 등록 모달 -->
<div class="modal fade" id="writeAnnounceModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable modal-xl">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">공지사항</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('writeAnnounceModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="writeAnnounceForm" id="writeAnnounceForm">
							<input type="hidden" name="stat" id="stat" />
							<input type="hidden" name="fileId" id="fileId" />
							<input type="hidden" name="boardGb" id="boardGb" />
							<input type="hidden" name="boardNo" id="boardNo" />
							<input type="hidden" name="jakseongTel" id="jakseongTel" />
							<div class="row mb-3">
								<div class="col-sm-4">
									<label for="jakseongNm" class="form-label">작성자</label>
									<input type="text" class="form-control form-control-sm" name="jakseongNm" id="jakseongNm" />
									<input type="hidden" class="form-control form-control-sm" name="jakseongId" id="jakseongId" />
								</div>
								<div class="col-sm-4">
									<label for="jakseongBuseoNm" class="form-label">작성부서</label>
									<input type="text" class="form-control form-control-sm" name="jakseongBuseoNm" id="jakseongBuseoNm" />
									<input type="hidden" class="form-control form-control-sm" name="jakseongBuseoCd" id="jakseongBuseoCd" />
								</div>
								<div class="col-sm-4">
									<label for="jakseongDt" class="form-label">작성일자</label>
									<input type="text" class="form-control form-control-sm" name="jakseongDt" id="jakseongDt" />
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-12">
									<label for="jemok" class="form-label">제목</label>
									<input type="text" class="form-control form-control-sm" name="jemok" id="jemok" />
									<div class="invalid-feedback"></div>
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
									<label for="announceNaeyong" class="form-label">내용</label>
									<textarea type="text" class="form-control form-control-sm" style="resize: none" rows="20" name="announceNaeyong" id="announceNaeyong" ></textarea>
									<div class="invalid-feedback"></div>
								</div>
							</div>
						</form>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('writeAnnounceModal');">닫기</button>
				<button type="button" class="btn btn-primary delete d-none">삭제</button>
				<button type="button" class="btn btn-primary save">저장</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// CKEDITOR 설정
	writeAnnounceModal.ckeditorConfig();
	
	// 모달 팝업 열림 이벤트
	$("#writeAnnounceModal").on('shown.bs.modal', function() {
		//---------------------------------------------------
		// stat 값에 따라 설정
		//---------------------------------------------------
		if (writeAnnounceModal.paramItem.stat == "C") {
			// 신규 작성
			$("#writeAnnounceModal").find("#stat").val(writeAnnounceModal.paramItem.stat);
			$("#writeAnnounceModal").find("#jakseongTel").val(writeAnnounceModal.paramItem.jakseongTel);
			$("#writeAnnounceModal").find("#jakseongId").val(writeAnnounceModal.paramItem.jakseongId);
			$("#writeAnnounceModal").find("#jakseongNm").val(writeAnnounceModal.paramItem.jakseongNm);
			$("#writeAnnounceModal").find("#jakseongBuseoCd").val(writeAnnounceModal.paramItem.jakseongBuseoCd);
			$("#writeAnnounceModal").find("#jakseongBuseoNm").val(writeAnnounceModal.paramItem.jakseongBuseoNm);
			$("#writeAnnounceModal").find("#jakseongDt").val(writeAnnounceModal.paramItem.jakseongDt);
			$("#writeAnnounceModal").find("#jemok").focus();
			
			// 타이틀 설정
			$("#writeAnnounceModal").find(".modal-title").text("공지사항 글쓰기");			
			// 삭제버튼 숨기기
			$("#writeAnnounceModal").find(".delete").addClass("d-none");
		} else {
			console.log(writeAnnounceModal.paramItem);
			
			// 게시글 수정
			$('#writeAnnounceModal').find('#writeAnnounceForm').setDataToFormModal(writeAnnounceModal.paramItem);	// 폼에 파라미터값 할당
			CKEDITOR.instances.announceNaeyong.setData(writeAnnounceModal.paramItem.announceNaeyong);				// 내용 재할당

			// 타이틀 설정
			$("#writeAnnounceModal").find(".modal-title").text("공지사항 글수정");
			// 삭제버튼 보이기
			$("#writeAnnounceModal").find(".delete").removeClass("d-none");
		}
		
		// 첨부파일 리스트 가져오기
// 		writeAnnounceModal.selectFileList();
	});	
	
 	// 모달 팝업 닫힌 이후 이벤트
    $('#writeAnnounceModal').on('hidden.bs.modal', function() {
    	writeAnnounceModal.reset();
    });
	
    // 확인 버튼
    $("#writeAnnounceModal").find(".save").on('click', function() {
    	writeAnnounceModal.save();
    });
    
 // 삭제 버튼
    $("#writeAnnounceModal").find(".delete").on('click', function() {
    	// 자료실 리스트 화면의 삭제함수 호출
    	supervisorAnnouncement.rowDelete01();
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
	// CKEDITOR 설정
	//---------------------------------------------------
	ckeditorConfig: function() {
		var ckeditor_config = {
			filebrowserImageUploadUrl: "${contextRoot}/ckUploadImage", // 파일 업로드를 처리 할 경로 설정(CK필터)
			toolbarCanCollapse: true,
			font_names: "맑은 고딕/Malgun Gothic;굴림/Gulim;돋움/Dotum;바탕/Batang;궁서/Gungsuh;",
			toolbar: [
				{ name: 'document', items: [ 'Source', 'NewPage', 'ExportPdf', 'Preview', 'Print', '-', 'Templates' ] },
				{ name: 'clipboard', items: [ 'Cut', 'Copy', 'Paste', 'PasteText', '-', 'Undo', 'Redo' ] },
				{ name: 'editing', items: [ 'Find', 'Replace' ] },
				{ name: 'links', items: [ 'Link', 'Unlink' ] },
				{ name: 'insert', items: [ 'Image', 'Table', 'HorizontalRule', 'SpecialChar' ] },
				{ name: 'tools', items: [ 'Maximize' ] },
				{ name: 'about', items: [ 'About' ] },
		        '/',
				{ name: 'styles', items: [ 'Font', 'FontSize' ] },
				{ name: 'colors', items: [ 'TextColor', 'BGColor' ] },
				{ name: 'basicstyles', items: [ 'Bold', 'Italic', 'Underline', 'Strike' ] },
				{ name: 'paragraph', items: [ 'NumberedList', 'BulletedList', '-', 'Outdent', 'Indent', '-', 'JustifyLeft', 'JustifyCenter', 'JustifyRight', 'JustifyBlock' ] }
			],
			disallowedContent : 'img{width,height}',
		};
		CKEDITOR.replace("announceNaeyong", ckeditor_config);
	},
	
	//---------------------------------------------------
	// 저장 버튼
	//---------------------------------------------------
	save : function() {
		var form = $("#writeAnnounceModal").find("#writeAnnounceForm")[0];
		constraints = {
			jemok: {
				presence: {
					message: "제목을 입력해 주십시오."
				},
			},
		};
		
		if (!formValid(form)) {
			return;
		}
		
		// CKEDITOR 내용 동기화
		CKEDITOR.instances.announceNaeyong.updateElement();
		
		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var data = [];
			data.push($('#writeAnnounceModal').find('#writeAnnounceForm').serializeFormData());
			
			console.log(data);
			
			var ajaxOption = {
				url : contextRoot + "/supervisor/common/common/announcement/saveAnnouncement.do",
				data : {"dataList": JSON.stringify(data)},
				success : function(responseData, resultList) {
					if (responseData.resultCode == "0") {
						alertModal.show("확인", responseData.resultMsg);
						// 리스트 재조회
						supervisorAnnouncement.selectList01();
					} else {
						dangerModal.show("확인", responseData.resultMsg);
					}
					
					closeModalPopup('writeAnnounceModal');
				},
			};
			ajaxRequest(ajaxOption);
		});
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		$("#writeAnnounceModal").find("#jakseongNm").removeClass("is-valid is-invalid");
		$("#writeAnnounceModal").find("#jakseongBuseoNm").removeClass("is-valid is-invalid");
		$("#writeAnnounceModal").find("#jakseongDt").removeClass("is-valid is-invalid");
		$("#writeAnnounceModal").find("#jemok").removeClass("is-valid is-invalid");
		$("#writeAnnounceModal").find("#dataroomNaeyong").removeClass("is-valid is-invalid");
		$("#writeAnnounceModal").find("#uploadFile").removeClass("is-valid is-invalid");
		
		$("#writeAnnounceModal").find("#fileId").val("");
		$("#writeAnnounceModal").find("#jakseongTel").val("");
		$("#writeAnnounceModal").find("#jakseongNm").val("");
		$("#writeAnnounceModal").find("#jakseongId").val("");
		$("#writeAnnounceModal").find("#jakseongBuseoNm").val("");
		$("#writeAnnounceModal").find("#jakseongBuseoCd").val("");
		$("#writeAnnounceModal").find("#jakseongDt").val("");
		$("#writeAnnounceModal").find("#jemok").val("");
		$("#writeAnnounceModal").find("#announceNaeyong").val("");
		
		// CKEDITOR 내용 초기화
		CKEDITOR.instances.announceNaeyong.setData("");

		writeAnnounceModal.paramItem = null;
		writeAnnounceModal.returnItem = null;
	}
};
	
</script>
