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
          <button type="button" class="btn btn-primary btn-sm"><i class="bi bi-save"></i> 저장</button>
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
	
	//const count = $("#btnSubmitObjection").length;
	//console.log("버튼 존재 여부:", count); // 1 이상이면 있음, 0이면 없음
	
	// 모달 팝업 열림 이벤트
	$("#pointMngModal").on('shown.bs.modal', function() {
	
		
		/* $.ajax({
		    url: contextRoot + "/reserve/supervisor/support/charge/getSukbakInfo.do",
		    type: "post",
		    dataType: "json",
		    success: function (res) {
		      console.log("계좌 정보:", res);
		      if (res.resultList && res.resultList.length > 0) {
		          const item = res.resultList[0];
		          $("#bankName").val(item.item01);
		          $("#accountNumber").val(item.item02);
		        } else {
		          dangerModal.show("확인", "계좌 정보를 찾을 수 없습니다.");
		        }
		    },
		    error: function () {
		      dangerModal.show("오류", "계좌 정보를 불러오는 데 실패했습니다.");
		    }
		  }); */
		/* const param = pointMngModal.paramItem;
		
		console.log("param 상벌점", param); */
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
	
	
	$("#pointMngModal").find("#btnCancleObjection").on("click", function() {
		pointMngModal.submitObjection(true); // '취소' 동작임을 알려주는 플래그 전달
	});
	
	$(document).on("click", "#btnSubmit", function () {
		console.log("처리");
		pointMngModal.submitObjection();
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
	    const fromDate = $('#pointMngModal').find("#fromDate").val().replace(/-/g, '');
		const toDate = $('#pointMngModal').find("#toDate").val().replace(/-/g, '');
		if (!fromDate || !fromDate.trim()) {
			dangerModal.show("확인", "성적 이의신청 시작일자를 입력하세요.");
			return;
		}else if (!fromDate || !fromDate.trim()) {
			dangerModal.show("확인", "성적 이의신청 종료일자를 입력하세요.");
			return;
		}else if (fromDate > toDate){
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
		console.log("resultCode:", responseData.resultCode, typeof responseData.resultCode);
		if (responseData.resultCode == "-1") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			//pointMngModal.selectList01();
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
