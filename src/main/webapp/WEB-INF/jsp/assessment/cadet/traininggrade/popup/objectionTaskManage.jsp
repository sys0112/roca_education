<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
 
	<!-- Bootstrap 5 Modal 성적공개 창 -->
<div class="modal fade" id="pointMngModal" tabindex="-1" aria-labelledby="gradePublishModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered" style="max-width: 500px;">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="gradePublishModalLabel">성적공개</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
      </div>
      <div class="modal-body" style="font-size: 14px;">
        <h5 style="text-align: center; font-weight: bold; color: navy;">성적공개 처리</h5>
        <div class="mb-2" style="margin-top: 10px;">
          <b>과목명 :</b> <span id="subjectName" style="color: red;"></span><br>
          <b>교육대대 :</b> <span id="educationGroup" style="color: red;"></span>
        </div>
        <p style="margin-top: 10px;">
	          위 과목의 성적을 공개하시겠습니까?<br>
	          공개할 경우 더 이상 성적수정이 불가능하며,<br>
	          사관후보생에게 성적이 공개되고, 성적확인이 진행됩니다.
        </p>
        <div class="my-3">
          <label><b>이의신청기간 :</b></label>
          <div class="d-flex gap-2">
            <input type="date" class="form-control form-control-sm" id="fromDate" >
            <span>~</span>
            <input type="date" class="form-control form-control-sm" id="toDate">
          </div>
        </div>

        <div class="text-center mt-3">
          <button type="button" class="btn btn-primary btn-sm">성적공개</button>
          <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">취소</button>
        </div>

        <div class="mt-4" style="color: red;">
          <b>✘ 주의사항</b><br>
          <ol style="margin-top: 4px; padding-left: 16px; font-size: 13px;">
            <li>공개된 성적은 사관후보생들이 로그인을 하여 조회할 수 있으며, [이성열람] 또는 [이의제기]를 할 수 있습니다.</li>
            <li>성적을 공개 후 취소할 경우 사관후보생의 성적 확인한 내역은 초기화됩니다.</li>
          </ol>
        </div>
      </div>
      <div class="modal-footer">
        <small class="text-muted">육군학생군사학교</small>
      </div>
    </div>
  </div>
</div>


<script>
$(function() {
	
	//const count = $("#btnSubmitObjection").length;
	//console.log("버튼 존재 여부:", count); // 1 이상이면 있음, 0이면 없음
	
	// 모달 팝업 열림 이벤트
	$("#pointMngModal").on('shown.bs.modal', function() {
	
		
		const param = pointMngModal.paramItem;
		setInputFormat();
		
	
		// 그리드 초기화
		//pointMngModal.initGrid();

	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#pointMngModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#pointMngModal').on('hidden.bs.modal', function() {
    	pointMngModal.reset();
    });
	
	//$("#pointMngModal").find("#btnSubmit").on("click", function() {
	//	pointMngModal.submitList();
	//});
	
	$(document).on("click", "#btnSubmit", function () {
	    pointMngModal.submitList();
	});
	
	$(document).on("click", "#btnSubmitObjection", function () {
		  console.log("사유 ㅋㅋ");
		  pointMngModal.submitObjection();
	});
	
	
	$(document).on("click", "#btnSubmitObjection", function () {
    console.log("처리");
  	});
	
	$("#pointMngModal").find("#btnCancleObjection").on("click", function() {
		pointMngModal.submitObjection(true); // '취소' 동작임을 알려주는 플래그 전달
	});
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#pointMngModal").find("#btnSearch").on("click", function() {
		//pointMngModal.selectList();
	});
});



//==================================================
// 과목검색 모달 인스턴스 변수
//==================================================
var pointMngModal = {
	//---------------------------------------------------
	// 리턴값 저장 변수
	//---------------------------------------------------
	returnItem : null,
	
	paramItem : null,

	//---------------------------------------------------
	// 이의제기 처리
	//---------------------------------------------------
	submitObjection: function () {
		console.log("//mm//");
		
		const param = pointMngModal.paramItem;
	    
	 // ✅ 입력값이 없을 경우 경고 모달 띄우기
	    const fromDate = $('#pointMngModal').find("#fromDate").val();
	    const toDate = $('#pointMngModal').find("#toDate").val();
		if (!fromDate || !fromDate.trim()) {
			dangerModal.show("확인", "성적 이의신청 시작일자를 입력하세요.");
			return;
		}else if (!fromDate || !fromDate.trim()) {
			dangerModal.show("확인", "성적 이의신청 종료일자를 입력하세요.");
			return;
		}else (fromDate > toDate){
			dangerModal.show("확인", "성적 이의신청기간을 올바르게 입력하세요.");
			return;
		}
		
		if (param.g_type = 'SB') {
			confirmModal.show("저장확인", "과목 성적을 공개하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/assessment/cadet/traininggrade/pointMng/pointMngOpen.do",
					data : {
						param,
						fromDate,
						toDate
						},
					success : pointMngModal.saveCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
		
	},
	
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			//pointMngModal.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	
	//---------------------------------------------------
	// 리턴값 설정
	//---------------------------------------------------
	setReturnItem : function() {
		if (gridCommon.activeRow === undefined || gridCommon.activeRow === null) {
			warningModal.show("확인", "과목을 선택하십시오.");
			return false;
		}
		
		var activePage = paginationCommon.getCurrentPage();
		var activeRow = gridCommon.activeRow + (paginationCommon._options.itemsPerPage * (paginationCommon.getCurrentPage() - 1));

		// 리턴값 설정
		pointMngModal.returnItem = {
			kname : gridCommon.data.items[activeRow].kname, // regusterTask 리턴값필요하여 추가
			bigo : gridCommon.data.items[activeRow].bigo,
			//gwamokNm : gridCommon.data.items[activeRow].gwamokNm,
		};
		
		return true;
	},
	
	//---------------------------------------------------
	// 파라미터 변수 설정
	//---------------------------------------------------
	setParamItem : function(item) {
		pointMngModal.paramItem = item;

		//console.log(pointMngModal.paramItem, "이의제기 파람");
	},
	
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {

		pointMngModal.paramItem = null;
		pointMngModal.returnItem = null;
	}
};
	
</script>
