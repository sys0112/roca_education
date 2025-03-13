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
						<form class="form-valid" name="writeDataroomForm" id="writeDataroomForm" onSubmit="return false;">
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
									<input type="text" class="form-control form-control-sm" name="jemok" id="jemok" />
									<div class="invalid-feedback"></div>
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-12">
									<label for="dataroomNaeyong" class="form-label">내용</label>
									<textarea class="form-control" name="dataroomNaeyong" id="dataroomNaeyong" title="내용을 입력하십시오." rows="10"></textarea>
									<div class="invalid-feedback"></div>
								</div>
							</div>
						</form>
						<div class="row mb-3">
							<div class="col-sm-12">
								<label for="uploadfile" class="form-label">첨부파일</label>
								<div class="form-control">
									<div id="fileList"></div>
			                        <input class="form-control form-control-sm mb-1" type="file" id="uploadFile" name="uploadFile" onchange="writeDataroomModal.uploadFile();" /> 
			                        <div class="progress">
									    <div class="bar"></div>
									    <div class="percent">0%</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('writeDataroomModal');">닫기</button>
				<button type="button" class="btn btn-primary delete d-none">삭제</button>
				<button type="button" class="btn btn-primary save">저장</button>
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
		// stat 값에 따라 설정
		//---------------------------------------------------
		if (writeDataroomModal.paramItem.stat == "C") {
			// 신규 작성
			$("#writeDataroomModal").find("#stat").val(writeDataroomModal.paramItem.stat);
			$("#writeDataroomModal").find("#jakseongTel").val(writeDataroomModal.paramItem.jakseongTel);
			$("#writeDataroomModal").find("#jakseongId").val(writeDataroomModal.paramItem.jakseongId);
			$("#writeDataroomModal").find("#jakseongNm").val(writeDataroomModal.paramItem.jakseongNm);
			$("#writeDataroomModal").find("#jakseongBuseoCd").val(writeDataroomModal.paramItem.jakseongBuseoCd);
			$("#writeDataroomModal").find("#jakseongBuseoNm").val(writeDataroomModal.paramItem.jakseongBuseoNm);
			$("#writeDataroomModal").find("#jakseongDt").val(writeDataroomModal.paramItem.jakseongDt);
			$("#writeDataroomModal").find("#jemok").focus();
			
			// 타이틀 설정
			$("#writeDataroomModal").find(".modal-title").text("자료실 글쓰기");			
			// 삭제버튼 숨기기
			$("#writeDataroomModal").find(".delete").addClass("d-none");
		} else {
			// 게시글 수정
			$('#writeDataroomModal').find('#writeDataroomForm').setDataToFormModal(writeDataroomModal.paramItem);	// 폼에 파라미터값 할당
			CKEDITOR.instances.dataroomNaeyong.setData(writeDataroomModal.paramItem.dataroomNaeyong);				// 내용 재할당

			// 타이틀 설정
			$("#writeDataroomModal").find(".modal-title").text("자료실 글수정");
			// 삭제버튼 보이기
			$("#writeDataroomModal").find(".delete").removeClass("d-none");
		}
		
		// 첨부파일 리스트 가져오기
		writeDataroomModal.selectFileList();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#writeDataroomModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#writeDataroomModal').on('hidden.bs.modal', function() {
    	writeDataroomModal.reset();
    });
    
    // 저장 버튼
    $("#writeDataroomModal").find(".save").on('click', function() {
    	writeDataroomModal.save();
    });

    // 삭제 버튼
    $("#writeDataroomModal").find(".delete").on('click', function() {
    	// 자료실 리스트 화면의 삭제함수 호출
    	supervisorDataroom.rowDelete01();
    	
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
		CKEDITOR.replace("dataroomNaeyong", ckeditor_config);
	},

	//---------------------------------------------------
	// 첨부파일 리스트 가져오기
	//---------------------------------------------------
	selectFileList: function() {
		// 첨부파일 input 클리어
		$("#writeDataroomModal").find("#uploadFile").val("");
		
		var ajaxOption = {
			url : contextRoot + "/common/selectFileList.do",
			data : {
				fileId: $("#writeDataroomModal").find("#fileId").val()
			},
			success : writeDataroomModal.selectFileListCallback
		};
		ajaxRequest(ajaxOption);
	},
	selectFileListCallback : function(responseData, resultList) {
		var html = "";
		for (var i=0; i < resultList.length; i++) {
			html += `<div class="font-14 mb-1">`;
			html += `<a href="#" onclick="javascript:location.href='\${contextRoot}/cmm/fms/FileDown.do?atchFileId=\${resultList[i].atchFileId}&fileSn=\${resultList[i].fileSn}';">\${resultList[i].orignlFileNm}</a> (\${resultList[i].fileMg.replace(/\B(?<!\.\d*)(?=(\d{3})+(?!\d))/g, ",")} byte)&nbsp;&nbsp;`;
			html += `<button type="button" class="font-14 btn btn-outline-info" style="padding-top: 2px; padding-bottom: 2px;" onClick="writeDataroomModal.deleteFile('\${resultList[i].atchFileId}','\${resultList[i].fileSn}','\${resultList[i].orignlFileNm}')">파일삭제</button>`;
			html += `</div>`;
		}
		$("#writeDataroomModal").find("#fileList").html(html);
	},

	//---------------------------------------------------
	// 첨부파일 업로드
	//---------------------------------------------------
	uploadFile : function() {
		var regexp = new RegExp("(.*?)\.(png|jpg|jpeg|gif|bmp|hwp|xls|xlsx|doc|docx|pdf|ppt|pptx|txt|hwp|hwpx|cell$)");
		var maxSize = 1048576*10; // 10MB
		
		var formData = new FormData();
		var jsonData = { fileId: $("#writeDataroomModal").find("#fileId").val() };
		var inputFile = $("#writeDataroomModal").find("#uploadFile");
		var files = inputFile[0].files;
		
		if (files.length == 0) return;
		
		// 확장자, 사이즈 검사
		if(!regexp.test(files[0].name)){
			warningModal.show("확인", "해당 종류의 파일은 업로드할 수 없습니다.");
			return;
		}
		if(files[0].size > maxSize){
			warningModal.show("확인", "파일 용량이 10MB를 초과하였습니다.");
			return;
		}
		
		formData.append("file", files[0]);
		formData.append("jsonData", new Blob([JSON.stringify(jsonData)], {type: "application/json"}));
		
	    var bar = $('.bar');
	    var percent = $('.percent');

		var ajaxReq = $.ajax({
			url : contextRoot + "/supervisor/common/common/dataroom/uploadFile.do",
			processData : false,
			contentType : false,
			data : formData,
			type : 'POST',
			xhr : function() {
				//Get XmlHttpRequest object
				var xhr = $.ajaxSettings.xhr();

				//Set onprogress event handler 
				xhr.upload.onprogress = function(event) {
					var percentVal = Math.round((event.loaded / event.total) * 100);
		            bar.width(percentVal + '%');
		            percent.html(percentVal + '%');
		            if(percentVal > 48){
		            	percent.css('color', 'white');
		            }

				};
				return xhr;
			},
			beforeSend : function(xhr) {
				//Reset alert message and progress bar
	            var percentVal = '0%';
	            bar.width(percentVal);
	            percent.html(percentVal);
			},
			success : function(responseData){
				//----------------------------------------
				// 세션 종료 체크
				//----------------------------------------
				if (responseData.resultCode == '-9999') {
					dangerModal.show("시스템 알림", responseData.resultMsg);
					$("#dangerModal").find(".confirm").off("click").on("click", function() {
						location.href= contextRoot + "/";
					});	
					return;
				}
				
				// 파일ID 설정
				$("#writeDataroomModal").find("#fileId").val(responseData.fileId);
				
				// 첨부파일 리스트 가져오기
				writeDataroomModal.selectFileList();
			}
		});
		
		// Called on success of file upload
		ajaxReq.done(function(xhr) {
			$('.progress').html('파일이 정상 업로드 되었습니다.');
		});

		// Called on failure of file upload
		ajaxReq.fail(function(xhr) {
			$('.progress').html('파일이 업로드중 오류가 발생 하였습니다.');
		});
	},

	//---------------------------------------------------
	// 첨부파일 삭제
	//---------------------------------------------------
	deleteFile: function(fileId, fileSn, orignlFileNm) {
		confirmModal.show("삭제확인", "선택하신 '" + orignlFileNm +"'을 삭제 하시겠습니까?\n삭제 후 복구가 불가합니다.");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/cmm/fms/deleteFileInfs.do",
				data : {
					atchFileId: fileId,
					fileSn: fileSn
				},
				success : writeDataroomModal.deleteFileCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	deleteFileCallback : function(responseData, resultList) {
		// 첨부파일 리스트 가져오기
		writeDataroomModal.selectFileList();
	},

	//---------------------------------------------------
	// 저장 버튼
	//---------------------------------------------------
	save : function() {
		var form = $("#writeDataroomModal").find("#writeDataroomForm")[0];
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
		CKEDITOR.instances.dataroomNaeyong.updateElement();
		
		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var data = [];
			data.push($('#writeDataroomModal').find('#writeDataroomForm').serializeFormData());

			var ajaxOption = {
				url : contextRoot + "/supervisor/common/common/dataroom/saveDataroom.do",
				data : {"dataList": JSON.stringify(data)},
				success : writeDataroomModal.saveCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 리스트 재조회
			supervisorDataroom.selectList01();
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
		$("#writeDataroomModal").find("#dataroomNaeyong").removeClass("is-valid is-invalid");
		$("#writeDataroomModal").find("#uploadFile").removeClass("is-valid is-invalid");
		
		$("#writeDataroomModal").find("#fileId").val("");
		$("#writeDataroomModal").find("#jakseongTel").val("");
		$("#writeDataroomModal").find("#jakseongNm").val("");
		$("#writeDataroomModal").find("#jakseongId").val("");
		$("#writeDataroomModal").find("#jakseongBuseoNm").val("");
		$("#writeDataroomModal").find("#jakseongBuseoCd").val("");
		$("#writeDataroomModal").find("#jakseongDt").val("");
		$("#writeDataroomModal").find("#jemok").val("");
		$("#writeDataroomModal").find("#dataroomNaeyong").val("");

		$("#writeDataroomModal").find(".progress").html("0%");

		// CKEDITOR 내용 초기화
		CKEDITOR.instances.dataroomNaeyong.setData("");

		writeDataroomModal.paramItem = null;
		writeDataroomModal.returnItem = null;
	}
};
	
</script>
