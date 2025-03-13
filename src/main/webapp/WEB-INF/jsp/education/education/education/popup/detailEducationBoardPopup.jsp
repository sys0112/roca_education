<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- ${boardInfo.title} 상세보기 모달 -->
<div class="modal fade" id="detailEducationBoard${boardInfo.boardGb}Modal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable modal-xl">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">${boardInfo.title} 상세보기</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('detailEducationBoard${boardInfo.boardGb}Modal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="detailEducationBoardForm" id="detailEducationBoardForm" onSubmit="return false;">
							<input type="hidden" name="stat" id="stat" />
							<input type="hidden" name="fileId" id="fileId" />
							<input type="hidden" name="boardGb" id="boardGb" />
							<input type="hidden" name="boardNo" id="boardNo" />
							<input type="hidden" name="jakseongId" id="jakseongId" />
							<input type="hidden" name="jakseongBuseoCd" id="jakseongBuseoCd" />
							<input type="hidden" name="jakseongDt" id="jakseongDt" />
							<input type="hidden" name="gwajeongGb" id="gwajeongGb" />
							<input type="hidden" name="chasu" id="chasu" />
							<div class="row mb-3">
								<div class="col-sm-1">
									<label for="jakseongNm" class="form-label">훈련년도</label>
									<input type="text" class="form-control form-control-sm" name="nyeondo" id="nyeondo" readonly />
								</div>
								<div class="col-sm-4">
									<label for="jakseongBuseoNm" class="form-label">과정구분</label>
									<input type="text" class="form-control form-control-sm" name="gwajeongGbNm" id="gwajeongGbNm" readonly />
								</div>
								<div class="col-sm-5">
									<label for="jakseongDt" class="form-label">훈련명</label>
									<input type="text" class="form-control form-control-sm" name="hunryeonNm" id="hunryeonNm" value="" readonly />
								</div>
								<div class="col-sm-2">
									<label for="jakseongDt" class="form-label">작성자</label>
									<input type="text" class="form-control form-control-sm" name="jakseongNm" id="jakseongNm" value="" readonly />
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
									<div class="form-control font-14" id="naeyong"></div>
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
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('detailEducationBoard${boardInfo.boardGb}Modal');">닫기</button>
				<button type="button" class="btn btn-primary modify d-none">수정</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#detailEducationBoard${boardInfo.boardGb}Modal").on('shown.bs.modal', function() {
		//---------------------------------------------------
		// 파라미터 값 설정
		//---------------------------------------------------
		$('#detailEducationBoard${boardInfo.boardGb}Modal').find('#detailEducationBoardForm').setDataToFormModal(detailEducationBoard${boardInfo.boardGb}Modal.paramItem);	// 폼에 파라미터값 할당

		// 상세내용 조회
		detailEducationBoard${boardInfo.boardGb}Modal.selectDetail();
		
		// 첨부파일 리스트 가져오기
		detailEducationBoard${boardInfo.boardGb}Modal.selectFileList();
		
		// 작성자/로그인사용자 같은지 확인하여 수정버튼 처리
		if (detailEducationBoard${boardInfo.boardGb}Modal.paramItem.jakseongId != "${LoginUserVO.userId}") {
			$("#detailEducationBoard${boardInfo.boardGb}Modal").find(".modify").addClass("d-none");
		} else {
			$("#detailEducationBoard${boardInfo.boardGb}Modal").find(".modify").removeClass("d-none");
		}
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#detailEducationBoard${boardInfo.boardGb}Modal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#detailEducationBoard${boardInfo.boardGb}Modal').on('hidden.bs.modal', function() {
    	detailEducationBoard${boardInfo.boardGb}Modal.reset();
    });
    
    // 수정 버튼
    $("#detailEducationBoard${boardInfo.boardGb}Modal").find(".modify").on('click', function() {
    	detailEducationBoard${boardInfo.boardGb}Modal.modify();
    });
});

//==================================================
// 자료실 상세보기 모달 인스턴스 변수
//==================================================
var detailEducationBoard${boardInfo.boardGb}Modal = {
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
		detailEducationBoard${boardInfo.boardGb}Modal.paramItem = item;
	},

	//---------------------------------------------------
	// 상세내용 조회
	//---------------------------------------------------
	selectDetail : function() {
		var ajaxOption = {
			url : contextRoot + "/education/education/education/educationBoard/selectBoardDetail.do",
			data : detailEducationBoard${boardInfo.boardGb}Modal.paramItem,
			success : detailEducationBoard${boardInfo.boardGb}Modal.selectDetailCallback
		};
		ajaxRequest(ajaxOption);
	},
	selectDetailCallback : function(responseData, resultList) {
		// 폼에 데이터 매핑
		$('#detailEducationBoard${boardInfo.boardGb}Modal').find('#detailEducationBoardForm').setDataToFormModal(resultList);
		
		// 내용컬럼 수동 매핑
		$('#detailEducationBoard${boardInfo.boardGb}Modal').find('#naeyong').html(resultList.naeyong${boardInfo.boardGb});
		detailEducationBoard${boardInfo.boardGb}Modal.returnItem = resultList;	// 조회값 인스턴스 변수에 임시저장(수정시 넘겨줘야 함)
	},
	
	//---------------------------------------------------
	// 첨부파일 리스트 가져오기
	//---------------------------------------------------
	selectFileList: function() {
		var ajaxOption = {
			url : contextRoot + "/common/selectFileList.do",
			data : {
				fileId: $("#detailEducationBoard${boardInfo.boardGb}Modal").find("#fileId").val()
			},
			success : detailEducationBoard${boardInfo.boardGb}Modal.selectFileListCallback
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
		$("#detailEducationBoard${boardInfo.boardGb}Modal").find("#fileList").html(html);
	},

	//---------------------------------------------------
	// 수정 버튼
	//---------------------------------------------------
	modify : function() {
		// 파라미터 설정
		writeEducationBoard${boardInfo.boardGb}Modal.paramItem = detailEducationBoard${boardInfo.boardGb}Modal.returnItem;
		writeEducationBoard${boardInfo.boardGb}Modal.paramItem.stat = "U"	// 상태값 U

		// 글쓰기 모달 열기
		openModalPopup("writeEducationBoard${boardInfo.boardGb}Modal");
		
		// 상세보기 모달 닫기
		closeModalPopup('detailEducationBoard${boardInfo.boardGb}Modal');
	},

	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		$("#detailEducationBoard${boardInfo.boardGb}Modal").find("#fileId").val("");
		$("#detailEducationBoard${boardInfo.boardGb}Modal").find("#jakseongNm").val("");
		$("#detailEducationBoard${boardInfo.boardGb}Modal").find("#jakseongId").val("");
		$("#detailEducationBoard${boardInfo.boardGb}Modal").find("#jakseongBuseoNm").val("");
		$("#detailEducationBoard${boardInfo.boardGb}Modal").find("#jakseongBuseoCd").val("");
		$("#detailEducationBoard${boardInfo.boardGb}Modal").find("#jakseongDt").val("");
		$("#detailEducationBoard${boardInfo.boardGb}Modal").find("#jemok").val("");
		
		detailEducationBoard${boardInfo.boardGb}Modal.paramItem = null;
		detailEducationBoard${boardInfo.boardGb}Modal.returnItem = null;
	}
};
	
</script>
