<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
 
	<!-- Bootstrap 5 Modal 성적공개 창 -->
<div class="modal fade" id="gwanriChangeModal" tabindex="-1" aria-labelledby="gradePublishModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered" style="max-width: 400px;">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="accountModalLabel">중수관관리비 계좌변경</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
      </div>
      <div class="modal-body">
        <h5 style="text-align: center; color: blue; font-weight: bold;">중수관 관리비 계좌 변경</h5>
        
        <div class="mb-3 mt-4">
          <label for="bankName" class="form-label">은행명</label>
          <input type="text" class="form-control" id="bankName" name="bankName">
        </div>
        
        <div class="mb-3">
          <label for="accountNumber" class="form-label">계좌번호</label>
          <input type="text" class="form-control" id="accountNumber" name="accountNumber">
        </div>
        
        <div class="d-flex justify-content-center gap-2">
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
	
	//const count = $("#btnSubmitObjection").length;
	//console.log("버튼 존재 여부:", count); // 1 이상이면 있음, 0이면 없음
	
	// 모달 팝업 열림 이벤트
	$("#gwanriChangeModal").on('shown.bs.modal', function() {
	
		$.ajax({
		    url: contextRoot + "/reserve/supervisor/support/charge/getAccountInfo.do",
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
		  });
		
		//const param = gwanriChangeModal.paramItem;
		
		//console.log("param 상벌점", param);
		setInputFormat();
		
		
		// 그리드 초기화
		//gwanriChangeModal.initGrid();

	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#gwanriChangeModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#gwanriChangeModal').on('hidden.bs.modal', function() {
    	gwanriChangeModal.reset();
    });
	
	
	//$("#gwanriChangeModal").find("#btnCancleObjection").on("click", function() {
	//	gwanriChangeModal.submitObjection(true); // '취소' 동작임을 알려주는 플래그 전달
	//});
	
	$(document).on("click", "#btnSubmit", function () {
		console.log("처리");
		gwanriChangeModal.submitObjection();
	});
	
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	//$("#gwanriChangeModal").find("#btnSearch").on("click", function() {
		//gwanriChangeModal.selectList();
	//});
});



//==================================================
// 과목검색 모달 인스턴스 변수
//==================================================
var gwanriChangeModal = {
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
		
		const param = gwanriChangeModal.paramItem;
	    
	 // ✅ 입력값이 없을 경우 경고 모달 띄우기
	    const item1 = $('#gwanriChangeModal').find("#bankName").val();
		const item2= $('#gwanriChangeModal').find("#accountNumber").val();
		if (!item1 || !item1.trim()) {
			dangerModal.show("확인", "은행명을 입력하세요.");
			return;
		}
		if (!item2 || !item2.trim()) {
			dangerModal.show("확인", "계좌번호를 입력하세요.");
			return;
		}
		
		confirmModal.show("저장확인", "중수관 관리비 계좌를 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			
			//var formData = $("#detailForm").serializeArray();
			var dataObj = {};
			/* formData.forEach(function(item) {
				dataObj[item.name] = item.value;
			}); */
			dataObj["item1"] = $("#gwanriChangeModal").find("#bankName").val();
			dataObj["item2"] = $("#gwanriChangeModal").find("#accountNumber").val();
			
			var data01 = [dataObj];
			
			var ajaxOption = {
				url : contextRoot + "/reserve/supervisor/support/charge/saveGwanri.do",
				data : {"dataList": JSON.stringify(data01)},
				type : "post",
                dataType : "json",
                success : gwanriChangeModal.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
		
		
	},
	
	saveCallback01 : function(responseData) {
		console.log(responseData, "responseData/./");
		console.log("resultCode:", responseData.resultCode, typeof responseData.resultCode);
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			
			// 저장 성공이므로 재조회
			//gwanriChangeModal.selectList01();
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
		gwanriChangeModal.returnItem = {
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
		gwanriChangeModal.paramItem = item;

		//console.log(gwanriChangeModal.paramItem, "이의제기 파람");
	},
	
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {

		gwanriChangeModal.paramItem = null;
		gwanriChangeModal.returnItem = null;
	}
};
	
</script>
