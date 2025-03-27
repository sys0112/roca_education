<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 교범 등록 및 수정 모달 -->
<div class="modal fade" id="writeManualMngModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">교범 등록 및 수정</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('writeManualMngModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="form1" id="form1" onSubmit="return false;">
							<input type="hidden" name="stat" id="stat" />
							<table class="table table-bordered border-secondary-subtle text-center align-middle">
								<tr>
									<td class="table-primary" style="width: 100px;">등록번호</td>
									<td colspan="3">
										<input type="text" class="form-control form-control-sm text-center" name="deungrokNo" id="deungrokNo" readonly />
									</td>
									<td class="table-primary" style="width: 100px;">*교범상태</td>
									<td>
										<select class="form-select form-select-sm" name="jaryoSangtae" id="jaryoSangtae"></select>
									</td>
								</tr>
								<tr>
									<td class="table-primary">*교범명</td>
									<td colspan="3">
										<input type="text" class="form-control form-control-sm" name="gyobeomNm" id="gyobeomNm" />
									</td>
									<td class="table-primary">*교범구분</td>
									<td>
										<select class="form-select form-select-sm" name="gyobeomGb" id="gyobeomGb"></select>
									</td>
								</tr>
								<tr>
									<td class="table-primary">교범번호</td>
									<td>
										<input type="text" class="form-control form-control-sm" name="gyobeomNo" id="gyobeomNo" />
									</td>
									<td class="table-primary" style="width: 60px;">*수량</td>
									<td>
										<input type="number" class="form-control form-control-sm text-end" name="suryang" id="suryang" style="width: 80px;" />
									</td>
									<td class="table-primary">*교범분류</td>
									<td>
										<select class="form-select form-select-sm" name="gyobeomBunryuCd" id="gyobeomBunryuCd"></select>
									</td>
								</tr>
								<tr>
									<td class="table-primary">저작자</td>
									<td colspan="3">
										<input type="text" class="form-control form-control-sm" name="jeoja" id="jeoja" />
									</td>
									<td class="table-primary">*발행일자</td>
									<td>
										<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="balhaengDt" id="balhaengDt" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">발행자</td>
									<td colspan="3">
										<input type="text" class="form-control form-control-sm" name="balhaengja" id="balhaengja" />
									</td>
									<td class="table-primary">*발행형태</td>
									<td>
										<select class="form-select form-select-sm" name="balhaengHyeongtae" id="balhaengHyeongtae"></select>
									</td>
								</tr>
								<tr>
									<td class="table-primary">ISBN</td>
									<td colspan="3">
										<input type="text" class="form-control form-control-sm" name="isbn" id="isbn" />
									</td>
									<td class="table-primary">*통제구분</td>
									<td>
										<select class="form-select form-select-sm" name="tongjeGb" id="tongjeGb"></select>
									</td>
								</tr>
								<tr>
									<td class="table-primary">ISSN</td>
									<td colspan="3">
										<input type="text" class="form-control form-control-sm" name="issn" id="issn" />
									</td>
									<td class="table-primary">최초등록자</td>
									<td>
										<input type="text" class="form-control form-control-sm text-center" name="inputId" id="inputId" disabled />
									</td>
								</tr>
								<tr>
									<td class="table-primary">교범위치</td>
									<td colspan="3">
										<input type="text" class="form-control form-control-sm" name="gyobeomWichi" id="gyobeomWichi" />
									</td>
									<td class="table-primary">최초등록일</td>
									<td>
										<input type="text" class="form-control form-control-sm text-center" name="inputDt" id="inputDt" disabled />
									</td>
								</tr>
								<tr>
									<td class="table-primary">비고</td>
									<td colspan="5">
										<input type="text" class="form-control form-control-sm" name="bigo" id="bigo" />
									</td>
								</tr>
							</table>
						</form>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('writeManualMngModal');">닫기</button>
				<button type="button" class="btn btn-primary save">저장</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 교범상태 selectBox 설정
    $('#writeManualMngModal').find('#jaryoSangtae').setCommonCodeList({
	     daeCd       : 'ES210'
	    ,sayongYn	 : 'Y'
      	,optionLabel : '선택'
	});
	// 교범구분 selectBox 설정
    $('#writeManualMngModal').find('#gyobeomGb').setCommonCodeList({
	     daeCd       : 'ES010'
	    ,sayongYn	 : 'Y'
      	,optionLabel : '선택'
	});
	// 발행형태 selectBox 설정
    $('#writeManualMngModal').find('#balhaengHyeongtae').setCommonCodeList({
	     daeCd       : 'ES200'
	    ,sayongYn	 : 'Y'
      	,optionLabel : '선택'
	});
	// 통제구분 selectBox 설정
    $('#writeManualMngModal').find('#tongjeGb').setCommonCodeList({
	     daeCd       : 'ES220'
	    ,sayongYn	 : 'Y'
      	,optionLabel : '선택'
	});

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 교범구분 변경
	$('#writeManualMngModal').find("#gyobeomGb").on("change", function(e) {
		// 교범분류 selectBox 설정
	    $('#writeManualMngModal').find('#gyobeomBunryuCd').setCommonCodeList({
	    	 url   : contextRoot + "/education/support/manual/registManualClass/selectManualClassList.do"
		    ,valueField  : 'gyobeomBunryuCd'
		    ,labelField  : 'gyobeomBunryuNm'
		    ,s_gyobeomGb : $('#writeManualMngModal').find("#gyobeomGb").val()
	      	,optionLabel : '선택'
		});
	});
	
	// 모달 팝업 열림 이벤트
	$("#writeManualMngModal").on('shown.bs.modal', function() {
		// input 포맷 설정
		setInputFormat();

		// flatpickr 설정
	    flatpickr($('#writeManualMngModal').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

		//---------------------------------------------------
		// stat 값에 따라 설정
		//---------------------------------------------------
		if (writeManualMngModal.paramItem.stat == "C") {
			// 신규
			$("#writeManualMngModal").find("#stat").val(writeManualMngModal.paramItem.stat);				// 상태
			$("#writeManualMngModal").find("#deungrokNo").val(writeManualMngModal.paramItem.deungrokNo);	// 등록번호
			$("#writeManualMngModal").find("#gyobeomNm").focus();
			
			// 타이틀 설정
			$("#writeManualMngModal").find(".modal-title").text("교범 등록");
		} else {
			// 수정
			$('#writeManualMngModal').find('#form1').setDataToFormModal(writeManualMngModal.paramItem);	// 폼에 파라미터값 할당
			
			// 교범분류 selectBox 설정
		    $('#writeManualMngModal').find('#gyobeomBunryuCd').setCommonCodeList({
		    	 url   : contextRoot + "/education/support/manual/registManualClass/selectManualClassList.do"
			    ,valueField  : 'gyobeomBunryuCd'
			    ,labelField  : 'gyobeomBunryuNm'
			    ,s_gyobeomGb : $('#writeManualMngModal').find("#gyobeomGb").val()
		      	,optionLabel : '선택'
	    	    ,callbackFunc : function() {
	    	    	// 파라미터의 교범분류 할당
	    	    	$('#writeManualMngModal').find('#gyobeomBunryuCd').val(writeManualMngModal.paramItem.gyobeomBunryuCd);
	    	    }
			});
						
			// 타이틀 설정
			$("#writeManualMngModal").find(".modal-title").text("교범 수정");
		}
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#writeManualMngModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#writeManualMngModal').on('hidden.bs.modal', function() {
    	writeManualMngModal.reset();
    });
    
    // 저장 버튼
    $("#writeManualMngModal").find(".save").on('click', function() {
    	writeManualMngModal.save();
    });
});

//==================================================
// 교범 등록 및 수정 모달 인스턴스 변수
//==================================================
var writeManualMngModal = {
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
		writeManualMngModal.paramItem = item;
	},

	//---------------------------------------------------
	// 저장 버튼
	//---------------------------------------------------
	save : function() {
		var items = $('#writeManualMngModal').find('#form1').serializeFormData();
		
		// 교범상태
		if (items.jaryoSangtae.trim() === "") {
			warningModal.show("확인", "교범상태를 확인 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeManualMngModal').find('#jaryoSangtae').focus();
			});
			return;
		}
		// 교범명
		if (items.gyobeomNm.trim() === "") {
			warningModal.show("확인", "교범명을 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeManualMngModal').find('#gyobeomNm').focus();
			});
			return;
		}
		// 교범구분
		if (items.gyobeomGb.trim() === "") {
			warningModal.show("확인", "교범구분을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeManualMngModal').find('#gyobeomGb').focus();
			});
			return;
		}
		// 수량
		if (items.suryang.trim() === "" || parseInt(items.suryang) <= 0) {
			warningModal.show("확인", "수량을 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeManualMngModal').find('#suryang').focus();
			});
			return;
		}
		// 교범분류
		if (items.gyobeomBunryuCd.trim() === "") {
			warningModal.show("확인", "교범분류를 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeManualMngModal').find('#gyobeomBunryuCd').focus();
			});
			return;
		}
		// 발행일자
		if (items.balhaengDt.trim() === "") {
			warningModal.show("확인", "발행일자를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeManualMngModal').find('#balhaengDt').focus();
			});
			return;
		}
		// 발행형태
		if (items.balhaengHyeongtae.trim() === "") {
			warningModal.show("확인", "발행형태를 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeManualMngModal').find('#balhaengHyeongtae').focus();
			});
			return;
		}
		// 통제구분
		if (items.tongjeGb.trim() === "") {
			warningModal.show("확인", "통제구분을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeManualMngModal').find('#tongjeGb').focus();
			});
			return;
		}
		
		confirmModal.show("저장확인", "교범을 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var data = [];
			data.push(items);

			var ajaxOption = {
				url : contextRoot + "/education/support/manual/manualMng/saveManual.do",
				data : {"dataList": JSON.stringify(data)},
				success : writeManualMngModal.saveCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 리스트 재조회
			educationManualMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("writeManualMngModal");
	},

	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// Form 초기화
		$('#writeManualMngModal').find('#form1').clearForm();
		
		writeManualMngModal.paramItem = null;
		writeManualMngModal.returnItem = null;
	}
};
	
</script>
