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
    
	function selectListCallback02(responseData, resultList) {
	    if (responseData.resultCode == "0") {
	        alert("기간이 변경되었습니다.");

	        // 모달 닫기
	        const modalEl = document.getElementById('seongjuckDateChangeModal');
	        const modalInstance = bootstrap.Modal.getInstance(modalEl);
	        if (modalInstance) {
	            modalInstance.hide();
	        }

	        // ✅ 클릭한 rowIndex의 시작일자/종료일자만 수동으로 수정
	        const rowIndex = selectedRowIndex;
	        if (typeof rowIndex === "number") {
	            const rowData = assessmentStatusSubmitTask.data02[rowIndex];
	            const startDateFormatted = $("#S_SDATE").val().replace(/-/g, "");
	            const endDateFormatted = $("#S_EDATE").val().replace(/-/g, "");

	            rowData.gsStartDt = startDateFormatted;
	            rowData.gsEndDt = endDateFormatted;

	            // 수동으로 DataView 갱신
	            assessmentStatusSubmitTask.dataView02.updateItem(rowData.id, rowData);
	            
	         	// ✅ 화면 갱신
	            const rowIndexInGrid = assessmentStatusSubmitTask.dataView02.getIdxById(rowData.id);
	            assessmentStatusSubmitTask.grid02.invalidateRow(rowIndexInGrid);
	            assessmentStatusSubmitTask.grid02.render();

	            console.log("✔ 변경된 rowData:", rowData);
	        } else {
	            console.warn("❗ selectedRowIndex가 유효하지 않습니다.");
	        }
	    }
	}

	
	

</script>