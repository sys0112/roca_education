<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 후보생 검색 모달 (hakjeok_p) -->
<div class="modal fade" id="seongjuckDateChangeModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered" style="max-width: 500px;">
    <div class="modal-content p-4">

      <h5 class="modal-title text-primary fw-bold mb-3">세부과제 성적 이의신청기간 변경</h5>
      <div class="mb-3">
        <label class="form-label fw-semibold">성적이의신청기간</label>
        <div class="d-flex align-items-center gap-2">
		  <div class="input-group input-group-sm">
		    <input type="text" id="S_SDATE" class="form-control datepicker" placeholder="시작일" autocomplete="off" readonly>
		    <span class="input-group-text"><i class="bi bi-calendar"></i></span>
		  </div>
		  <span>~</span>
		  <div class="input-group input-group-sm">
		    <input type="text" id="S_EDATE" class="form-control datepicker" placeholder="종료일" autocomplete="off" readonly>
		    <span class="input-group-text"><i class="bi bi-calendar"></i></span>
		  </div>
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

	$(function () {
		  $("#S_SDATE").datepicker({
		    dateFormat: "yy-mm-dd",
		    changeMonth: true,
		    changeYear: true,
		    showButtonPanel: true,
		    showOn: "button", // ✅ 버튼 클릭 시에만 열림
		    buttonText: "달력"
		  });
	
		  $("#S_EDATE").datepicker({
		    dateFormat: "yy-mm-dd",
		    changeMonth: true,
		    changeYear: true,
		    showButtonPanel: true,
		    showOn: "button",
		    buttonText: "달력"
		  });
		});
		
    //
	function submitPeriodChange() {
    	
		const startDate = $("#S_SDATE").val().replace(/-/g, "");
	    const endDate = $("#S_EDATE").val().replace(/-/g, "");
	    
	    if (!startDate || !endDate) {
	        alert("시작일과 종료일을 모두 입력하세요.");
	        return;
	    }
	    
	 // ✅ 시작일이 종료일보다 크면 경고 후 중단
	    if (startDate > endDate) {
	        alert("시작일은 종료일보다 같거나 더 이전이어야 합니다.");
	        return;
	    }
	    
	   
	 	// 콘솔 확인
	    console.log("전송될 selectedPeriodChangeData:", selectedPeriodChangeData);
	    console.log("선택된 시작일:", startDate);
	    console.log("선택된 종료일:", endDate);
	    
	    var ajaxOption = {
	        url: contextRoot + "/assessment/assessment/grade/updateSeongjuckDateChange2.do",
	        type: "POST",
	        data: {
	            psDaedae: selectedPeriodChangeData.psDaedae,
	            nyeondo: selectedPeriodChangeData.nyeondo,
	            gwajeongGb: selectedPeriodChangeData.gwajeongGb,
	            chasu: selectedPeriodChangeData.chasu,
	            gwamokCd: selectedPeriodChangeData.gwamokCd,
	            gwajeCd: selectedPeriodChangeData.gwajeCd,
	            sebuGwajeCd: selectedPeriodChangeData.sebuGwajeCd,
	            startDate: startDate,
	            endDate: endDate
	        },
	        success:  function(responseData) {
	        	selectListCallback02(responseData, {
	                startDate: startDate,
	                endDate: endDate
	            });
	        }
	    };
	    console.log("AJAX 요청 데이터9988:", ajaxOption.data);
	    
	    ajaxRequest(ajaxOption);
	}
    
    // AJAX 성공 콜백 함수
    function selectListCallback02(responseData, resultList) {
    	if (responseData.resultCode == "0") {
            alert("기간이 변경되었습니다.");

            // 모달 닫기 (Bootstrap 5 방식)
            const modalEl = document.getElementById('seongjuckDateChangeModal');
            const modalInstance = bootstrap.Modal.getInstance(modalEl);
            if (modalInstance) {
                modalInstance.hide();
            }
			
            const activeRow = assessmentStatusSubmitTask.grid02.activeRow; // 👈 그냥 직접 접근!
            console.log("popup에서 activeRow:", activeRow);

            const rowData = assessmentStatusSubmitTask.grid02.data.items[activeRow];
            assessmentStatusSubmitTask.selectList02(activeRow); // 함수도 직접 호출
            
	    }
	   }
	
	

</script>