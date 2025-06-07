<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 훈련장사용신청 모달(신청현황 상세보기용) -->
<div class="modal fade" id="writeApplyGroundModal2" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">훈련장 사용신청</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('writeApplyGroundModal2');"></button>
			</div>
			<div class="modal-body">
				<!-- 상단 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center">
							<div class="col-sm-2 text-end" style="padding-right: 0px;">신청번호</div>
							<div class="col-sm-auto">
								<input type="text" class="form-control form-control-sm text-center d-inline w-50" name="s_sincheongNo" id="s_sincheongNo" disabled />
								<span id="s_title">(자동생성)</span>
							</div>
						</div>
					</div>
				</div>
					
				<!-- 하단 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center mb-2">
							<div class="col-sm-6 d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">신청 정보</div>
							</div>
						</div>
						<form class="form-valid" name="form1" id="form1" onSubmit="return false;">
							<input type="hidden" name="stat" id="stat" />
							<input type="hidden" name="sincheongNo" id="sincheongNo" />
							<input type="hidden" name="sincheongDt" id="sincheongDt" />
							<input type="hidden" name="jinhaengSangtae" id="jinhaengSangtae" />
							<input type="hidden" name="sincheongGyegeup" id="sincheongGyegeup" />
							<input type="hidden" name="sincheongBuseo" id="sincheongBuseo" />
							<table class="table table-bordered border-secondary-subtle text-center align-middle">
								<tr>
									<td class="table-primary" rowspan="4" style="width: 40px;">신청자</td>
									<td class="table-primary" style="width: 80px;">*성명</td>
									<td class="text-start input-group input-group-sm">
										<input type="text" class="form-control form-control-sm" style="width: 100px;" name="sincheongId" id="sincheongId" readonly />
										<!--  
										<button type="button" class="font-14 btn btn-outline-info px-1" style="padding-top: 4px; padding-bottom: 4px;" name="btnSearchOrganization" id="btnSearchOrganization" disabled>검색</button>
										-->
										<input type="text" class="form-control form-control-sm" style="width: 100px;" name="sincheongNm" id="sincheongNm" disabled />
									</td>
									<td class="table-primary">신청상태</td>
									<td>
										<span id="jinhaengSangtaeNm"></span>
									</td>
								</tr>
								<tr>
									<td class="table-primary">계급</td>
									<td>
										<span id="sincheongGyegeupNm"></span>
									</td>
									<td class="table-primary">*사용시작일시</td>
									<td class="text-start input-group input-group-sm">
										<input type="text" class="form-control form-control-sm flatpickr date-num text-center" style="width: 100px;" name="sayongStartDt" id="sayongStartDt" />
										<input type="text" class="form-control form-control-sm time-num text-center" placeholder="00:00" style="width: 55px;" name="sayongStartTime" id="sayongStartTime" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">소속</td>
									<td>
										<span id="sincheongBuseoNm"></span>
									</td>
									<td class="table-primary">*사용종료일시</td>
									<td class="text-start input-group input-group-sm">
										<input type="text" class="form-control form-control-sm flatpickr date-num text-center" style="width: 100px;" name="sayongEndDt" id="sayongEndDt" />
										<input type="text" class="form-control form-control-sm time-num text-center" placeholder="00:00" style="width: 55px;" name="sayongEndTime" id="sayongEndTime" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">*연락처</td>
									<td>
										<input type="text" class="form-control form-control-sm" name="tel" id="tel" />
									</td>
									<td class="table-primary">*훈련장</td>
									<td>
										<select class="form-select form-select-sm" name="geonmulCd" id="geonmulCd"></select>
									</td>
								</tr>
								<tr>
									<td class="table-primary" colspan="2" style="width: 120px;">*사용용도</td>
									<td colspan="3">
										<input type="text" class="form-control form-control-sm" name="yongdo" id="yongdo" />
									</td>
								</tr>
							</table>
						</form>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('writeApplyGroundModal2');">닫기</button>
				<button type="button" class="btn btn-primary save d-none">저장</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 훈련장 selectBox 설정
    $('#writeApplyGroundModal2').find('#geonmulCd').setCommonCodeList({
         url  	     : contextRoot + "/support/support/ground/applyGround/selectGroundCodeList.do"
        ,valueField  : 'geonmulCd'
        ,labelField  : 'geonmulNm'
      	,optionLabel : '훈련장 선택'
	});

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 모달 팝업 열림 이벤트
	$("#writeApplyGroundModal2").on('shown.bs.modal', function() {
		// input 포맷 설정
		setInputFormat();

		// flatpickr 설정
	    flatpickr($('#writeApplyGroundModal2').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

		//---------------------------------------------------
		// stat 값에 따라 설정
		//---------------------------------------------------
		if (writeApplyGroundModal2.paramItem.stat == "C") {
			// 신규
			$("#writeApplyGroundModal2").find("#stat").val(writeApplyGroundModal2.paramItem.stat);				// 상태
			$("#writeApplyGroundModal2").find("#s_sincheongNo").val(writeApplyGroundModal2.paramItem.sincheongNo);
			$("#writeApplyGroundModal2").find("#s_title").text("(자동생성)");
			$("#writeApplyGroundModal2").find("#tel").focus();
			
			// 신청 정보 Form에 데이터 할당
			$('#writeApplyGroundModal2').find('#form1').setDataToForm(writeApplyGroundModal2.paramItem);

			// 저장버튼 활성화
			$("#writeApplyGroundModal2").find(".save").attr("disabled", false);
		} else {
			// 수정
			$("#writeApplyGroundModal2").find("#stat").val(writeApplyGroundModal2.paramItem.stat);				// 상태
			$("#writeApplyGroundModal2").find("#s_sincheongNo").val(writeApplyGroundModal2.paramItem.sincheongNo);
			$("#writeApplyGroundModal2").find("#s_title").text("");
			
			// 조회
			writeApplyGroundModal2.selectForm1();
		}
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#writeApplyGroundModal2").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#writeApplyGroundModal2').on('hidden.bs.modal', function() {
    	writeApplyGroundModal2.reset();
    });
    
    // 저장 버튼
    $("#writeApplyGroundModal2").find(".save").on('click', function() {
    	writeApplyGroundModal2.save();
    });

    // 삭제 버튼
    $("#writeApplyGroundModal2").find(".delete").on('click', function() {
    	// 삭제함수 호출
    	supervisorDataroom.rowDelete01();
    	
    });
});

//==================================================
// 훈련장 사용신청 모달 인스턴스 변수
//==================================================
var writeApplyGroundModal2 = {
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
		writeApplyGroundModal2.paramItem = item;
	},

	//---------------------------------------------------
	// 신청 정보 Form 조회
	//---------------------------------------------------
	selectForm1 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/ground/applyGround/selectApplyGround.do",
			data : {
				s_sincheongNo : $("#writeApplyGroundModal2").find("#s_sincheongNo").val(),
			},
			success : writeApplyGroundModal2.selectForm1Callback
		};
		ajaxRequest(ajaxOption);
	},
	selectForm1Callback : function(responseData, resultList) {
		// 진행상태 '01'(신청) 아니면 저장버튼 비활성화
		if (resultList.jinhaengSangtae != "01") {
			$("#writeApplyGroundModal2").find(".save").attr("disabled", true);
		} else {
			$("#writeApplyGroundModal2").find(".save").attr("disabled", false);
		}
	
		// 파라미터 stat = 'V'인 경우 저장버튼 비활성화
		if (writeApplyGroundModal2.paramItem.stat == "V") $("#writeApplyGroundModal2").find(".save").attr("disabled", true);
		
		// 관리자인 경우 저장버튼 보이기
		if ("${LoginUserVO.adminYn}" == "Y") {
			$("#writeApplyGroundModal2").find(".save").removeClass("d-none");
		} else {
			$("#writeApplyGroundModal2").find(".save").addClass("d-none");
		}

		
		// 신청 정보 Form에 데이터 할당
		$('#writeApplyGroundModal2').find('#form1').setDataToForm(resultList);
	},
	
	//---------------------------------------------------
	// 저장 버튼
	//---------------------------------------------------
	save : async function() {
		var items = $('#writeApplyGroundModal2').find('#form1').serializeFormData();
		// 상태
		items.stat = writeApplyGroundModal2.paramItem.stat;	// 화면 오픈시 파라미터로 받은 값
		
		// 신청자 연락처
		if (items.tel.trim() === "") {
			warningModal.show("확인", "신청자 연락처를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyGroundModal2').find('#tel').focus();
			});
			return;
		}
		// 사용시작일자
		if (items.sayongStartDt.trim() === "") {
			warningModal.show("확인", "사용시작일자를 올바르게 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyGroundModal2').find('#sayongStartDt').focus();
			});
			return;
		}
		// 사용시작시간
		if (items.sayongStartTime.trim() === "" || items.sayongStartTime.trim().length != 5) {
			warningModal.show("확인", "사용시작시간을 올바르게 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyGroundModal2').find('#sayongStartTime').focus();
			});
			return false;
		}
		// 사용종료일자
		if (items.sayongEndDt.trim() === "") {
			warningModal.show("확인", "사용종료일자를 올바르게 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyGroundModal2').find('#sayongEndDt').focus();
			});
			return;
		}
		// 사용종료시간
		if (items.sayongEndTime.trim() === "" || items.sayongEndTime.trim().length != 5) {
			warningModal.show("확인", "사용종료시간을 올바르게 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyGroundModal2').find('#sayongEndTime').focus();
			});
			return false;
		}
		// 사용종료일시 < 사용시작일시 체크
		if (items.sayongEndDt.replace(/-/g, "")+items.sayongEndTime.replace(/:/g, "") < items.sayongStartDt.replace(/-/g, "")+items.sayongStartTime.replace(/:/g, "")) {
			warningModal.show("확인", "사용시작일시, 사용종료일시를 확인 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyGroundModal2').find('#sayongEndDt').focus();
			});
			return ;
		}
		// 훈련장
		if (items.geonmulCd.trim() === "") {
			warningModal.show("확인", "훈련장을 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyGroundModal2').find('#geonmulCd').focus();
			});
			return;
		}
		// 사용용도
		if (items.yongdo.trim() === "") {
			warningModal.show("확인", "사용용도를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyGroundModal2').find('#yongdo').focus();
			});
			return;
		}
		
		// 해당 훈련장 사용불가기간 확인
		var result = await $.ajax({
			url : contextRoot + "/support/support/ground/applyGround/checkGround.do",
			data : items,
			type : "post",
			dataType : "json"
		});

		console.log(result);
		
		if (result.resultDetail != null) {
			// 훈련장 사용불가기간에 해당하는 경우임
			dangerModal.show("확인", "사용불가기간 : " + result.resultDetail.bulgaStartDt + " ~ " + result.resultDetail.bulgaEndDt + "\r\r" + result.resultDetail.bulgaSayu);
			return;
		}
		
		confirmModal.show("저장확인", "훈련장 사용신청서를 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var data = [];
			data.push(items);

			var ajaxOption = {
				url : contextRoot + "/support/support/ground/applyGround/saveApplyGround.do",
				data : {"dataList": JSON.stringify(data)},
				success : writeApplyGroundModal2.saveCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 사용현황 재조회
			updateStatusGround();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("writeApplyGroundModal2");
	},

	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// Form 초기화
		$('#writeApplyGroundModal2').find('#form1').clearForm();
		
		writeApplyGroundModal2.paramItem = null;
		writeApplyGroundModal2.returnItem = null;
	}
};
	
</script>
