<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 후보생 검색 모달 (hakjeok_p) -->
<div class="modal fade" id="seongjuckDateChangeModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered" style="max-width: 500px;">
    <div class="modal-content p-4">

      <h5 class="modal-title text-primary fw-bold mb-3">세부과제 성적 이의신청기간 변경</h5>
      <div class="mb-3">
        <label class="form-label fw-semibold">성적이의신청기간</label>
        <div class="d-flex align-items-center gap-2">
          <input type="text" class="form-control form-control-sm datepicker" id="S_SDATE" placeholder="시작일">
          <span>~</span>
          <input type="text" class="form-control form-control-sm datepicker" id="S_EDATE" placeholder="종료일">
        </div>
      </div>

      <div class="text-center mt-4">
        <button type="button" class="btn btn-success btn-sm me-2" onclick="submitPeriodChange()">처리</button>
        <button type="button" class="btn btn-secondary btn-sm" onclick="closeModalPopup('seongjuckDateChangeModal')">취소</button>
      </div>

    </div>
  </div>
</div>


<script>


    //
	function submitPeriodChange() {
    	
		var startDate = $("#S_SDATE").val();
	    var endDate = $("#S_EDATE").val();

	    if (!startDate || !endDate) {
	        alert("시작일과 종료일을 모두 입력하세요.");
	        return;
	    }
	    
	    var ajaxOption = {
	        url: contextRoot + "/assessment/assessment/grade/updateSeongjuckDateChange2.do",
	        type: "POST",
	        data: {
	        	 daedaeNm: selectedPeriodChangeData.daedaeNm,
	             nyeondo: selectedPeriodChangeData.nyeondo,
	             gwajeongGb: selectedPeriodChangeData.gwajeongGb,
	             chasu: selectedPeriodChangeData.chasu,
	             gwamokCd: selectedPeriodChangeData.gwamokCd,
	             gwajeCd: selectedPeriodChangeData.gwajeCd,
	             sebuGwajeCd: selectedPeriodChangeData.sebuGwajeCd,
	             startDate: startDate,
	             endDate: endDate
	        },
	        success: selectListCallback02
	    };
	    ajaxRequest(ajaxOption);
	}
    
    // AJAX 성공 콜백 함수
    function selectListCallback02(responseData, resultList) {
        console.log("응답 데이터_submitPeriodChange:", responseData);
        console.log("결과 리스트_submitPeriodChange:", resultList);
        alert("이의신청 기간이 성공적으로 수정되었습니다.");
        closeModalPopup('seongjuckDateChangeModal');
    }
	
	

</script>