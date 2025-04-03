<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
 
<!-- 교육장비/교보재 저장 모달 -->
<div class="modal fade" id="writeEducationalEquipmentModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">교육장비 및 교육보조재료 등록</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('writeEducationalEquipmentModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="writeEducationalEquipmentForm" id="writeEducationalEquipmentForm" onSubmit="return false;">
							<input type="hidden" name="stat" id="stat" />
							<input type="hidden" name="fileId" id="fileId" />
							<input type="hidden" name="boardGb" id="boardGb" />
							<input type="hidden" name="boardNo" id="boardNo" />
							<input type="hidden" name="jakseongTel" id="jakseongTel" />
							<div class="row mb-3">
								<div class="col-sm-8">
									<label for="jakseongNm" class="form-label">등록번호</label>
									<input type="text" class="form-control form-control-sm text-center" name="deungrokNo" id="deungrokNo" readonly />
								</div>
								<div class="col-sm-4">
									<label for="jakseongBuseoNm" class="form-label">*장비상태</label>
									<select class="form-select form-select-sm" name="jangbiSangtae" id="jangbiSangtae" title="장비상태 선택"></select>
									<div class="invalid-feedback"></div>
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-8">
									<label for="jangbiCd" class="form-label">*교육장비</label>
									<div class="input-group input-group-sm d-flex">
										<input type="text" class="form-control form-control-sm text-center" name="jangbiCd" id="jangbiCd" />
										<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="btnSearchEquipment" id="btnSearchEquipment">검색</button>
										<input type="text" class="form-control form-control-sm" name="jangbiNm" id="jangbiNm" disabled />
									</div>
									<div class="invalid-feedback"></div>
								</div>
								<div class="col-sm-4">
									<label for="jangbiGbNm" class="form-label">장비구분</label>
									<input type="text" class="form-control form-control-sm" name="jangbiGbNm" id="jangbiGbNm" disabled />
									<input type="hidden" name="jangbiGb" id="jangbiGb" />
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-5">
									<label for="lotNo" class="form-label">LOT번호</label>
									<input type="text" class="form-control form-control-sm text-center" name="lotNo" id="lotNo" />
								</div>
								<div class="col-sm-3">
									<label for="suryang" class="form-label">*수량</label>
									<input type="text" class="form-control form-control-sm only-num text-center" name="suryang" id="suryang" />
									<div class="invalid-feedback"></div>
								</div>
								<div class="col-sm-4">
									<label for="jangbiBunryuNm" class="form-label">장비분류</label>
									<input type="text" class="form-control form-control-sm" name="jangbiBunryuNm" id="jangbiBunryuNm" disabled />
									<input type="hidden" name="jangbiBunryuCd" id="jangbiBunryuCd" />
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-8">
									<label for="guipcheo" class="form-label">*구입처</label>
									<input type="text" class="form-control form-control-sm" name="guipcheo" id="guipcheo" />
									<div class="invalid-feedback"></div>
								</div>
								<div class="col-sm-4">
									<label for="guipDt" class="form-label">*구입일자</label>
									<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="guipDt" id="guipDt" />
									<div class="invalid-feedback"></div>
								</div>
							</div>
							<div class="row mb-1">
								<div class="col-sm-12">
									<label for="bigo" class="form-label">비고</label>
									<input type="text" class="form-control form-control-sm" name="bigo" id="bigo" />
								</div>
							</div>
						</form>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('writeEducationalEquipmentModal');">닫기</button>
				<button type="button" class="btn btn-primary save">저장</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 장비상태 selectBox 설정
    $('#writeEducationalEquipmentModal').find('#jangbiSangtae').setCommonCodeList({
	     daeCd       : 'ES270'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "선택"
	});

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#writeEducationalEquipmentModal').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 교육장비 input 엔터키
	$('#writeEducationalEquipmentModal').find("#jangbiCd").on("keydown", function(e) {
		// 교육장비 검색 실행
		if (e.keyCode == 13) writeEducationalEquipmentModal.searchEducationalEquipment();
	});
	// 교육장비 검색 버튼
	$('#writeEducationalEquipmentModal').find("#btnSearchEquipment").on("click", function(e) {
		// 교육장비 검색 실행
		writeEducationalEquipmentModal.searchEducationalEquipment();
	});
	
	// 모달 팝업 열림 이벤트
	$("#writeEducationalEquipmentModal").on('shown.bs.modal', function() {
		//---------------------------------------------------
		// stat 값에 따라 설정
		//---------------------------------------------------
		if (writeEducationalEquipmentModal.paramItem.stat == "C") {
			// 신규
			$("#writeEducationalEquipmentModal").find("#stat").val(writeEducationalEquipmentModal.paramItem.stat);				// 상태
			$("#writeEducationalEquipmentModal").find("#deungrokNo").val(writeEducationalEquipmentModal.paramItem.deungrokNo);	// 등록번호
			$("#writeEducationalEquipmentModal").find("#guipDt").val(writeEducationalEquipmentModal.paramItem.guipDt);			// 구입일자
			$("#writeEducationalEquipmentModal").find("#jangbiSangtae").focus();
			
			// 타이틀 설정
			$("#writeEducationalEquipmentModal").find(".modal-title").text("교육장비 및 교육보조재료 등록");
		} else {
			// 수정
			$('#writeEducationalEquipmentModal').find('#writeEducationalEquipmentForm').setDataToFormModal(writeEducationalEquipmentModal.paramItem);	// 폼에 파라미터값 할당

			// 타이틀 설정
			$("#writeEducationalEquipmentModal").find(".modal-title").text("교육장비 및 교육보조재료 수정");
		}
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#writeEducationalEquipmentModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#writeEducationalEquipmentModal').on('hidden.bs.modal', function() {
    	writeEducationalEquipmentModal.reset();
    });
    
    // 저장 버튼
    $("#writeEducationalEquipmentModal").find(".save").on('click', function() {
    	writeEducationalEquipmentModal.save();
    });

    // 삭제 버튼
    $("#writeEducationalEquipmentModal").find(".delete").on('click', function() {
    	// 자료실 리스트 화면의 삭제함수 호출
    	supervisorDataroom.rowDelete01();
    	
    });
});

//==================================================
// 자료실 글쓰기 모달 인스턴스 변수
//==================================================
var writeEducationalEquipmentModal = {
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
		writeEducationalEquipmentModal.paramItem = item;
	},

	//---------------------------------------------------
	// 저장 버튼
	//---------------------------------------------------
	save : function() {
		var items = $('#writeEducationalEquipmentModal').find('#writeEducationalEquipmentForm').serializeFormData();
		
		// 장비코드
		if (items.jangbiCd.trim() === "") {
			warningModal.show("확인", "장비코드를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeEducationalEquipmentModal').find('#jangbiCd').focus();
			});
			return;
		}
		// 장비상태
		if (items.jangbiSangtae.trim() === "") {
			warningModal.show("확인", "장비상태를 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeEducationalEquipmentModal').find('#jangbiSangtae').focus();
			});
			return;
		}
		// 수량
		if (items.suryang.trim() === "") {
			warningModal.show("확인", "수량을 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeEducationalEquipmentModal').find('#suryang').focus();
			});
			return;
		}
		// 구입처
		if (items.guipcheo.trim() === "") {
			warningModal.show("확인", "구입처를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeEducationalEquipmentModal').find('#guipcheo').focus();
			});
			return;
		}
		
		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var data = [];
			data.push(items);

			var ajaxOption = {
				url : contextRoot + "/education/support/equipment/registEquipment/saveEquipment.do",
				data : {"dataList": JSON.stringify(data)},
				success : writeEducationalEquipmentModal.saveCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 리스트 재조회
			educationRegistEquipment.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("writeEducationalEquipmentModal");
	},

	//---------------------------------------------------
	// 교육장비 검색
	//---------------------------------------------------
	searchEducationalEquipment : function() {
		// 교육장비 입력값 있으면 교육장비/교보재 검색창 조회조건 설정
		if ($('#writeEducationalEquipmentModal').find('#jangbiCd').val().trim() != "") {
			$("#searchEducationalEquipmentModal").find("#s_name").val($('#writeEducationalEquipmentModal').find('#jangbiCd').val().trim());
		}

		// 교육장비/교보재 검색 모달 열기
		openModalPopup("searchEducationalEquipmentModal");
		
		$("#searchEducationalEquipmentModal").find(".confirm").off("click").on("click", function() {
			if (!searchEducationalEquipmentModal.setReturnItem()) return;
			
			$('#writeEducationalEquipmentModal').find('#jangbiCd').val(searchEducationalEquipmentModal.returnItem.jangbiCd);
			$('#writeEducationalEquipmentModal').find('#jangbiNm').val(searchEducationalEquipmentModal.returnItem.jangbiNm);
			$('#writeEducationalEquipmentModal').find('#jangbiGb').val(searchEducationalEquipmentModal.returnItem.jangbiGb);
			$('#writeEducationalEquipmentModal').find('#jangbiGbNm').val(searchEducationalEquipmentModal.returnItem.jangbiGbNm);
			$('#writeEducationalEquipmentModal').find('#jangbiBunryuCd').val(searchEducationalEquipmentModal.returnItem.jangbiBunryuCd);
			$('#writeEducationalEquipmentModal').find('#jangbiBunryuNm').val(searchEducationalEquipmentModal.returnItem.jangbiBunryuNm);
			
			closeModalPopup("searchEducationalEquipmentModal");
		});
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		$("#writeEducationalEquipmentModal").find("#jakseongNm").removeClass("is-valid is-invalid");
		$("#writeEducationalEquipmentModal").find("#jakseongBuseoNm").removeClass("is-valid is-invalid");
		$("#writeEducationalEquipmentModal").find("#jakseongDt").removeClass("is-valid is-invalid");
		$("#writeEducationalEquipmentModal").find("#jemok").removeClass("is-valid is-invalid");
		$("#writeEducationalEquipmentModal").find("#dataroomNaeyong").removeClass("is-valid is-invalid");
		$("#writeEducationalEquipmentModal").find("#uploadFile").removeClass("is-valid is-invalid");
		
		$("#writeEducationalEquipmentModal").find("#fileId").val("");
		$("#writeEducationalEquipmentModal").find("#jakseongTel").val("");
		$("#writeEducationalEquipmentModal").find("#jakseongNm").val("");
		$("#writeEducationalEquipmentModal").find("#jakseongId").val("");
		$("#writeEducationalEquipmentModal").find("#jakseongBuseoNm").val("");
		$("#writeEducationalEquipmentModal").find("#jakseongBuseoCd").val("");
		$("#writeEducationalEquipmentModal").find("#jakseongDt").val("");
		$("#writeEducationalEquipmentModal").find("#jemok").val("");
		$("#writeEducationalEquipmentModal").find("#dataroomNaeyong").val("");

		$("#writeEducationalEquipmentModal").find(".progress").html("0%");

		writeEducationalEquipmentModal.paramItem = null;
		writeEducationalEquipmentModal.returnItem = null;
	}
};
	
</script>
