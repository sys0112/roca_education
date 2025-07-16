<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
 
	<!-- Bootstrap 5 Modal 성적공개 창 -->
<div class="modal fade" id="homeChangeModal" tabindex="-1" aria-labelledby="gradePublishModalLabel" aria-hidden="true">
 <!-- 숙박 요금산정기준 변경 모달 -->
  <div class="modal-dialog modal-dialog-centered" style="max-width: 420px;">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">숙박 요금산정기준 변경</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
      </div>

      <div class="modal-body">
        <h5 class="text-center fw-bold" style="color: blue;">숙박 요금산정기준 변경</h5>

        <table class="table table-bordered mt-4 text-center align-middle">
          <thead class="table-primary">
            <tr>
              <th>요금기준</th>
              <th>금액</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td>기본요금</td>
              <td><input type="text" class="form-control form-control-sm text-end" id="baseFee" name="baseFee"></td>
            </tr>
            <tr>
              <td>추가요금 - 1박당</td>
              <td><input type="text" class="form-control form-control-sm text-end" id="extraFee" name="extraFee"></td>
            </tr>
          </tbody>
        </table>

        <div class="d-flex justify-content-center gap-2 mt-3">
          <button type="button" class="btn btn-primary btn-sm" id="btnSubmit" name="btnSubmit"><i class="bi bi-save"></i> 저장</button>
          <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal"><i class="bi bi-x-circle"></i> 취소</button>
        </div>
      </div>

      <div class="modal-footer justify-content-center">
        <small class="text-muted">육군학생군사학교</small>
      </div>
    </div>
  </div>


</div>


<script>
$(function() {
	
	let sukbakInfo = [];
	//const count = $("#btnSubmitObjection").length;
	//console.log("버튼 존재 여부:", count); // 1 이상이면 있음, 0이면 없음
	
	// 모달 팝업 열림 이벤트
	$("#homeChangeModal").on('shown.bs.modal', function() {
	
		 //숙박비기준변경
		 $.ajax({
		    url: contextRoot + "/reserve/supervisor/support/charge/getSukbakInfo.do",
		    type: "post",
		    dataType: "json",
		    success: function (res) {
	    	  console.log("숙박비 정보:", res);
	    	  if (res.resultList && res.resultList.length > 0) {
	    		homeChangeModal.sukbakInfo = res.resultList;
	    		console.log("전역변수 정보:", sukbakInfo);  
	    	    res.resultList.forEach(item => {
	    	      if (item.codeNm === "기본요금") {
	    	        $("#baseFee").val(item.item01);
	    	      } else if (item.codeNm === "추가요금-1박당") {
	    	        $("#extraFee").val(item.item01);
	    	      }
	    	    });
	    	  } else {
	    	    dangerModal.show("확인", "숙박비 정보를 찾을 수 없습니다.");
	    	  }
	    	},
	    	error: function () {
	    	  dangerModal.show("오류", "숙박비 정보를 불러오는 데 실패했습니다.");
	    	}
		  }); 
		// const param = homeChangeModal.paramItem;
		
		//console.log("param 상벌점", param); 
		setInputFormat();
		
		
		// 그리드 초기화
		//homeChangeModal.initGrid();

	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#homeChangeModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#homeChangeModal').on('hidden.bs.modal', function() {
    	homeChangeModal.reset();
    });
	
	
	$("#homeChangeModal").find("#btnCancleObjection").on("click", function() {
		homeChangeModal.submitObjection(true); // '취소' 동작임을 알려주는 플래그 전달
	});
	
	$(document).on("click", "#btnSubmit", function () {
		console.log("처리");
		homeChangeModal.submitObjection();
	});
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#homeChangeModal").find("#btnSearch").on("click", function() {
		//homeChangeModal.selectList();
	});
});



//==================================================
// 과목검색 모달 인스턴스 변수
//==================================================
var homeChangeModal = {
	//---------------------------------------------------
	// 리턴값 저장 변수
	//---------------------------------------------------
	returnItem : null,
	
	paramItem : null,

	//---------------------------------------------------
	// 저장 처리
	//---------------------------------------------------
	submitObjection: function () {
		console.log("//mm//");
		//const param = homeChangeModal.paramItem;
	    
		
	 // ✅ 현재 입력값
		const inputBaseFee = $("#baseFee").val()?.trim();
		const inputExtraFee = $("#extraFee").val()?.trim();
	
	 // ✅ 기존 값 비교용
		const originBaseFee = homeChangeModal.sukbakInfo.find(item => item.codeNm === "기본요금")?.item01?.trim() ?? "";
		const originExtraFee = homeChangeModal.sukbakInfo.find(item => item.codeNm === "추가요금-1박당")?.item01?.trim() ?? "";
	
	 // ✅ 둘 다 동일하면 저장할 내역 없음
		if (!inputBaseFee || !inputBaseFee.trim() && !inputExtraFee || !inputExtraFee.trim()) {
				dangerModal.show("확인", "저장할 내역이 없습니다");
				return;
		}
		if (inputBaseFee === originBaseFee && inputExtraFee === originExtraFee) {
		    dangerModal.show("확인", "수정된 내역이 없습니다.");
		    return;
		}
		  
		confirmModal.show("저장확인", "저장 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				
				var dataObj = {};
				/* formData.forEach(function(item) {
					dataObj[item.name] = item.value;
				}); */
				// 입력값 가져오기
				const baseFeeVal = $("#homeChangeModal").find("#baseFee").val();
				const extraFeeVal = $("#homeChangeModal").find("#extraFee").val();
				
				// 기존 sukbakInfo 복사 및 item01 값 수정
				const updatedSukbakInfo = homeChangeModal.sukbakInfo.map(item => {
				  const newItem = { ...item };  // 원본 훼손 방지 (deep copy)
				  if (item.codeNm === "기본요금") {
				    newItem.item01 = baseFeeVal;
				  } else if (item.codeNm === "추가요금-1박당") {
				    newItem.item01 = extraFeeVal;
				  }
				  return newItem;
				});
				
				dataObj["item01_old"] = updatedSukbakInfo;
				
				var data01 = [dataObj];
				
				var ajaxOption = {
					url : contextRoot + "/reserve/supervisor/support/charge/saveSukbak.do",
					data : {"dataList": JSON.stringify(data01)},
					type : "post",
	                dataType : "json",
					success : homeChangeModal.saveCallback01
				};
				ajaxRequest(ajaxOption);
			}); 
		
	},
	
	saveCallback01 : function(responseData) {
		console.log("resultCode:", responseData.resultCode, typeof responseData.resultCode);
		if (responseData.resultCode == "-1") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			//homeChangeModal.selectList01();
		} else {
			dangerModal.show("확인", "이미 공개된 성적입니다.");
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
		homeChangeModal.returnItem = {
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
		homeChangeModal.paramItem = item;

		//console.log(homeChangeModal.paramItem, "이의제기 파람");
	},
	
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {

		homeChangeModal.paramItem = null;
		homeChangeModal.returnItem = null;
	}
};
	
</script>
