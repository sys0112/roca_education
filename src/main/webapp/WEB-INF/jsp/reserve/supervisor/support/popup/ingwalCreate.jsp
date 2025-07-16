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
<!-- 요금산정 일괄생성 팝업 Modal -->
<div class="modal fade" id="ingwalCreateModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
  <div class="modal-dialog modal-dialog-centered" style="max-width: 600px;">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" style="color: blue;">요금산정 일괄생성</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
      </div>
      <div class="modal-body">
        <p style="color: #0066cc;">
          입력된 평가년도, 과정구분, 교육과정, 퇴실예정일자 기준으로 요금산정 됩니다.
        </p>
        <form id="feeCalcForm">
          <div class="mb-3 row">
            <label class="col-sm-3 col-form-label">평가년도</label>
            <div class="col-sm-9">
              <input type="text" class="form-control form-control-sm" id="evalYear" name="evalYear" />
            </div>
          </div>
          <div class="mb-3 row">
            <label class="col-sm-3 col-form-label">과정구분</label>
            <div class="col-sm-9">
              <input type="text" class="form-control form-control-sm" id="courseType" name="courseType" />
            </div>
          </div>
          <div class="mb-3 row">
            <label class="col-sm-3 col-form-label">교육과정</label>
            <div class="col-sm-9">
              <input type="text" class="form-control form-control-sm" id="courseName" name="courseName" />
            </div>
          </div>
          <div class="mb-3 row">
            <label class="col-sm-3 col-form-label">퇴실예정일자</label>
            <div class="col-sm-9">
              <input type="date" class="form-control form-control-sm" id="exitDate" name="exitDate" />
            </div>
          </div>
        </form>
      </div>
      <div class="modal-footer justify-content-center">
        <button type="button" class="btn btn-success btn-sm" id="confirm" name="confirm" >일괄생성</button>
        <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">취소</button>
      </div>
    </div>
  </div>
</div>


<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#ingwalCreateModal").on('shown.bs.modal', function() {
		const param = ingwalCreateModal.paramItem;
		console.log("zz", param);
		// 1. input 값 세팅
		setInputFormat();

		// 모달 타이틀 설정
		/* let gwamokTextHtml = "과목명 : " + param.g_gwamokNm;
		let gwajeTextHtml = "과제명 : " + param.g_gwajeNm;
		let sebuGwajeTextHtml = "세부과제명 : " + param.g_sebuGwajeNm; */
		/* $("#gwamokText").html(gwamokTextHtml);
		$("#gwajeText").html(gwajeTextHtml);
		$("#sebuGwajeText").html(sebuGwajeTextHtml); */
		$('#evalYear').val(param.s_year);
		$('#courseType').val(param.s_gwajeongGb);
		$('#courseName').val(param.s_hunryeonChasu);
		/* $('#g_jungdaeGb').val(param.g_jungdaeGb);
		$('#g_gwamokNm').val(param.g_gwamokNm);
		$('#g_gwamokCd').val(param.g_gwamokCd);
		$('#g_gwajeCd').val(param.g_gwajeCd);
		$('#g_gwajeNm').val(param.g_gwajeNm);
		$('#g_sebuGwajeCd').val(param.g_sebuGwajeCd);
		$('#g_sebuGwajeNm').val(param.g_sebuGwajeNm);
		$('#g_gyogwan').val(param.g_gyogwan);
		$('#g_adminYn').val(param.g_adminYn); */
		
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
	$("#ingwalCreateModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#ingwalCreateModal').on('hidden.bs.modal', function() {
    	ingwalCreateModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
    
 	// 복사 버튼
  /*   $("#ingwalCreateModal").find(".confirm").on('click', function() {
    	console.log("모다를폼");
    	ingwalCreateModal.confirm();
    }); */
	
    $(document).on("click", "#confirm", function () {
		console.log("처리");
		ingwalCreateModal.confirm();
	});
});

//커스텀 confirm 유틸
function showConfirmAsync(title, message) {
	return new Promise((resolve, reject) => {
		const $confirmModal = $("#confirmModal");
		console.log("✅ confirmModal 요소:", $confirmModal);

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
		setTimeout(() => {
			  $confirmModal.modal("show");
		}, 300);
	});
}

//==================================================
// 교관/훈육관 권한 부여 모달 인스턴스 변수
//==================================================
var ingwalCreateModal = {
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
		ingwalCreateModal.paramItem = item;
	},
	


	//---------------------------------------------------
	// 처리 버튼
	//---------------------------------------------------
	confirm : function() {
		const $modal = $('#ingwalCreateModal');
		const formData = $modal.find('#feeCalcForm').serializeFormData();
		
		if (formData.exitDate) {
		    formData.exitDate = formData.exitDate.replace(/-/g, '');
		}

		console.log("정제된 formData:", formData);
		/* if ($modal.find('#s_sdate').val() == null || $modal.find('#s_sdate').val() === "") {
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
		console.log("submitRegisterTrainingForm1 : ",$modal.find('#submitRegisterTrainingForm').serializeFormData()); */
		try {
			// 1차 체크 요청
			ajaxRequest({
				url: contextRoot + "/reserve/supervisor/support/charge/hwakjeonCheck1.do",
			    data: formData,
			    success: function(responseData) {
			    	 console.log("responseDatazz", responseData);
			         console.log("cnt 확인", responseData.resultList);
			         const cnt = responseData.resultList?.[0] ?? 0;

			         if (cnt> 0) {
			             message = "이미 요금이 계산되었습니다.\n삭제 후 재 생성하시겠습니까?\n(요금이 확정된 대상자는 제외됩니다.)";
			         } else {
			             message = "숙소 요금산정을 일괄생성 하시겠습니까? \n(확정된 대상자는 제외됩니다.)";
			         }
			         
			        confirmModal.show("확인", message);
			        $("#confirmModal").find(".confirm").off("click").on("click", function () {
			        	const ajaxOption = {
							url: contextRoot + "/reserve/supervisor/support/charge/hwakJechul.do",
							data: formData,
							type: "post",
							dataType: "json",
							success: ingwalCreateModal.submitRegisterTrainingCallback01
						}; 
			        	ajaxRequest(ajaxOption);
						/* $("#confirmModal").modal("hide"); // 혹시 안 닫혀 있으면 닫기
						setTimeout(async () => {
						ingwalCreateModal.submitRegisterTrainingCallback01(result);
						}, 100); */
			        });
			    }
			});    
		} catch (error) {
	        console.error("복사 생성 실패:", error);
	        dangerModal.show("오류", "복사 중 오류가 발생했습니다.");
	    }
	},
	submitRegisterTrainingCallback01 : function(responseData) {
		console.log(responseData.resultCode, "성공ㅅ");
		const $modal = $('#ingwalCreateModal');
		if (responseData.resultCode == "0") {
			try {
				$("#confirmModal").modal("hide"); // 혹시 안 닫혀 있으면 닫기
				showConfirmAsync("확인", responseData.resultMsg);
/* 				const copyResult = await $.ajax({
					url : contextRoot + "/assessment/cadet/grade/registerTraining/JeomsuJechul.do",
					data: $modal.find('#submitRegisterTrainingForm').serializeFormData(),
					type : "post",
					dataType : "json"
				});
				
				await ingwalCreateModal.submitRegisterTrainingCallback02(copyResult); */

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

		closeModalPopup("ingwalCreateModal");
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		ingwalCreateModal.paramItem = null;
		ingwalCreateModal.returnItem = null;
	},
	
};	
</script>
