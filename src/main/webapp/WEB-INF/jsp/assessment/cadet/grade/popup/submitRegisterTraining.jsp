<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%-- 오늘날짜 yyyy-MM-dd --%>
<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>
<!-- 교관/훈육관 권한 부여 모달 -->
<div class="modal fade" id="submitRegisterTrainingModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered" style="max-width: 1200px;">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title" style="color: blue">세부과제 성적 제출</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<form class="form-valid" name="submitRegisterTrainingForm" id="submitRegisterTrainingForm">
					<input type="hidden" name="g_nyeondo" id="g_nyeondo" />
					<input type="hidden" name="g_gwajeongGb" id="g_gwajeongGb" />
					<input type="hidden" name="g_chasu" id="g_chasu" />
					<input type="hidden" name="g_jungdaeGb" id="g_jungdaeGb" />
					<input type="hidden" name="g_gwamokCd" id="g_gwamokCd" />
					<input type="hidden" name="g_gwamokNm" id="g_gwamokNm" />
					<input type="hidden" name="g_gwajeCd" id="g_gwajeCd" />
					<input type="hidden" name="g_gwajeNm" id="g_gwajeNm" />
					<input type="hidden" name="g_sebuGwajeCd" id="g_sebuGwajeCd" />
					<input type="hidden" name="g_sebuGwajeNm" id="g_sebuGwajeNm" />
					<input type="hidden" name="g_dae" id="g_dae" />
					<input type="hidden" name="g_jung" id="g_jung" />
					<input type="hidden" name="g_sodae" id="g_sodae" />
					<input type="hidden" name="g_gyogwan" id="g_gyogwan" />
					<input type="hidden" name="g_adminYn" id="g_adminYn" />
					<!-- 상단 영역 -->
					<div class="card mb-1">
						<div class="card-body" style="padding: 8px;">
							<p id="gwamokText" style="color: red"></p>
							<p id="gwajeText" style="color: red"></p>
							<p id="sebuGwajeText" style="color: red"></p>
							<p>위 세부과제의 성적을 제출하시겠습니까?</p>
							<p>제출할 경우 더 이상 성적수정이 불가능하며,</p>
							<p>부사관후보생에게 성적이 공개됩니다.</p>
						</div>
					</div>
					<div class="col-sm-auto d-flex align-items-center">
						<label class="me-2" style="white-space: nowrap;">정정신청기간</label>
						<input type="date" value="${SYSDATE}" class="form-control form-control-sm" name="s_sdate" id="s_sdate" title="시작일 입력" />
						<span class="mx-2">~</span>
						<input type="date" class="form-control form-control-sm" name="s_edate" id="s_edate" title="종료일 입력" />
					</div>
				</form>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal">닫기</button>
				<button type="button" class="btn btn-primary confirm">처리</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#submitRegisterTrainingModal").on('shown.bs.modal', function() {
		const param = submitRegisterTrainingModal.paramItem;
		// 1. input 값 세팅
		setInputFormat();

		// 모달 타이틀 설정
		let gwamokTextHtml = "과목명 : " + param.g_gwamokNm;
		let gwajeTextHtml = "과제명 : " + param.g_gwajeNm;
		let sebuGwajeTextHtml = "세부과제명 : " + param.g_sebuGwajeNm;
		$("#gwamokText").html(gwamokTextHtml);
		$("#gwajeText").html(gwajeTextHtml);
		$("#sebuGwajeText").html(sebuGwajeTextHtml);
		$('#g_nyeondo').val(param.g_year);
		$('#g_gwajeongGb').val(param.g_gwajeongGb);
		$('#g_chasu').val(param.g_chasu);
		$('#g_jungdaeGb').val(param.g_jungdaeGb);
		$('#g_gwamokNm').val(param.g_gwamokNm);
		$('#g_gwamokCd').val(param.g_gwamokCd);
		$('#g_gwajeCd').val(param.g_gwajeCd);
		$('#g_gwajeNm').val(param.g_gwajeNm);
		$('#g_sebuGwajeCd').val(param.g_sebuGwajeCd);
		$('#g_sebuGwajeNm').val(param.g_sebuGwajeNm);
		$('#g_gyogwan').val(param.g_gyogwan);
		$('#g_adminYn').val(param.g_adminYn);
		
		// 오늘 날짜 (JSP에서 세팅된 상태)
		const today = $('#s_sdate').val();
		console.log("시작일:", today);
		
		// 시작일에서 3일 더한 날짜 계산
		const startDate = new Date(today);
		startDate.setDate(startDate.getDate() + 3);

		// 날짜 포맷 (yyyy-MM-dd)
		const yyyy = startDate.getFullYear();
		const mm = String(startDate.getMonth() + 1).padStart(2, '0');
		const dd = String(startDate.getDate()).padStart(2, '0');
		const endDateStr = yyyy + "-" + mm + "-" + dd;
		console.log("종료일:", endDateStr);
		// 종료일 필드에 설정
		$('#s_edate').val(endDateStr);
	});
	

	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#submitRegisterTrainingModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#submitRegisterTrainingModal').on('hidden.bs.modal', function() {
    	submitRegisterTrainingModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
    
 	// 복사 버튼
    $("#submitRegisterTrainingModal").find(".confirm").on('click', function() {
    	submitRegisterTrainingModal.confirm();
    });
});

//커스텀 confirm 유틸
function showConfirmAsync(title, message) {
	return new Promise((resolve, reject) => {
		const $confirmModal = $("#confirmModal");

		// 항상 기존 이벤트 제거
		$confirmModal.find(".confirm").off("click");
		$confirmModal.find(".cancel, .btn-close, .btn-secondary").off("click");

		// 텍스트 세팅
		$confirmModal.find(".modal-title").text(title);
		$confirmModal.find(".modal-body").html(message);

		// 이벤트 등록
		$confirmModal.find(".confirm").on("click", function () {
			$confirmModal.modal("hide");
			resolve(true);
		});
		$confirmModal.find(".cancel, .btn-close, .btn-secondary").on("click", function () {
			$confirmModal.modal("hide");
			reject(false);
		});

		// 모달 열기
		$confirmModal.modal("show");
	});
}

//커스텀 confirm 유틸
function showConfirmAsync(title, message) {
	return new Promise((resolve, reject) => {
		const $confirmModal = $("#confirmModal");

		// 항상 기존 이벤트 제거
		$confirmModal.find(".confirm").off("click");
		$confirmModal.find(".cancel, .btn-close, .btn-secondary").off("click");

		// 텍스트 세팅
		$confirmModal.find(".modal-title").text(title);
		$confirmModal.find(".modal-body").html(message);

		// 이벤트 등록
		$confirmModal.find(".confirm").on("click", function () {
			$confirmModal.modal("hide");
			resolve(true);
		});
		$confirmModal.find(".cancel, .btn-close, .btn-secondary").on("click", function () {
			$confirmModal.modal("hide");
			reject(false);
		});

		// 모달 열기
		$confirmModal.modal("show");
	});
}

//==================================================
// 교관/훈육관 권한 부여 모달 인스턴스 변수
//==================================================
var submitRegisterTrainingModal = {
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
		submitRegisterTrainingModal.paramItem = item;
	},
	


	//---------------------------------------------------
	// 처리 버튼
	//---------------------------------------------------
	confirm : async function() {
		const $modal = $('#submitRegisterTrainingModal');
		if ($modal.find('#s_sdate').val() == null || $modal.find('#s_sdate').val() === "") {
			warningModal.show("확인", "성적 이의신청 시작일자를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$modal.find('#s_sdate').focus();
			});
			return;
		}
		if ($modal.find('#s_edate').val() == null || $modal.find('#s_edate').val() === "") {
			warningModal.show("확인", "성적 이의신청 종료일자를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$modal.find('#s_edate').focus();
			});
			return;
		}
		if ($modal.find('#s_sdate').val().replace(/-/g, "") > $modal.find('#s_edate').val().replace(/-/g, "")) {
			warningModal.show("확인", "성적 이의신청기간을 올바르게 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$modal.find('#s_sdate').focus();
			});
			return;
		}
		console.log("submitRegisterTrainingForm1 : ",$modal.find('#submitRegisterTrainingForm').serializeFormData());
		try {
			// 1차 체크 요청
			const result = await $.ajax({
				url: contextRoot + "/assessment/cadet/grade/registerTraining/checkCnt.do",
				data: $modal.find('#submitRegisterTrainingForm').serializeFormData(),
				type: "post",
				dataType: "json"
			});
			$("#confirmModal").modal("hide"); // 혹시 안 닫혀 있으면 닫기
			setTimeout(async () => {
			await submitRegisterTrainingModal.submitRegisterTrainingCallback01(result);
			}, 100);
			    
		} catch (error) {
	        console.error("복사 생성 실패:", error);
	        dangerModal.show("오류", "복사 중 오류가 발생했습니다.");
	    }
	},
	submitRegisterTrainingCallback01 : async function(responseData) {
		const $modal = $('#submitRegisterTrainingModal');
		if (responseData.resultCode == "1") {
			try {
				$("#confirmModal").modal("hide"); // 혹시 안 닫혀 있으면 닫기
				await showConfirmAsync("확인", responseData.resultMsg);
				const copyResult = await $.ajax({
					url : contextRoot + "/assessment/cadet/grade/registerTraining/JeomsuJechul.do",
					data: $modal.find('#submitRegisterTrainingForm').serializeFormData(),
					type : "post",
					dataType : "json"
				});
				
				await submitRegisterTrainingModal.submitRegisterTrainingCallback02(copyResult);

			} catch (error){
				console.error("성적 제출 실패:", error);
		        dangerModal.show("오류", "성적 제출 중 오류가 발생했습니다.");
			}
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	submitRegisterTrainingCallback02 : async function(responseData) {
		try {
	        if (responseData.resultCode == "0") {
	            await alertModal.show("확인", responseData.resultMsg);
	            setTimeout(function() {
	            	assessmentRegisterTraining.selectList01();
	            }, 100);
	        } else {
	            await dangerModal.show("확인", responseData.resultMsg);
	        }
	    } catch (error) {
	    	console.error("복사 생성 실패:", error);
	        dangerModal.show("오류", "복사 중 오류가 발생했습니다.");
	    }

		closeModalPopup("submitRegisterTrainingModal");
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		submitRegisterTrainingModal.paramItem = null;
		submitRegisterTrainingModal.returnItem = null;
	},
	
};	
</script>
