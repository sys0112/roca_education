<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
 
<!-- 과목검색 모달 (gwamok_p) -->
<div class="modal fade" id="objectionTaskManageModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">이의제기</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1" id="objectionFormSection" style="max-width: 400px; margin: 0 auto; border: 1px solid #ccc;">
					  <div class="card-body" style="padding: 16px;">
					    
					    <div style="font-weight: bold; font-size: 16px; color: blue;">이의신청</div>
					    <p style="margin-top: 8px;">이의신청입니다.</p>
					
					    <form class="form-valid" name="objectionTaskManageModalForm" id="objectionTaskManageModalForm">
					      <table class="table borderless" style="width: 100%; margin-bottom: 16px;">
					        <tbody>
					          <tr>
					            <td style="width: 20%; vertical-align: top; padding-top: 8px;">신청사유</td>
					            <td>
					              <textarea
					                class="form-control"
					                id="sincheongSayu"
					                name="sincheongSayu"
					                rows="3"
					                placeholder="이의제기 내용을 입력하세요"
					                required
					                style="background-color: #ffffcc;"
					              ></textarea>
					            </td>
					          </tr>
					        </tbody>
					      </table>
					
					      <div class="text-center">
					        <button type="button" class="btn btn-light border me-2" id="btnSubmitObjection">
					         		 처리
					        </button>
					        <button type="button" class="btn btn-light border" id="btnCancleObjection">
					          		취소
					        </button>
					      </div>
					    </form>
					  </div>
					</div>

				
			</div>
			
			
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal">취소</button>
				<button type="button" class="btn btn-primary confirm">확인</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	
	//const count = $("#btnSubmitObjection").length;
	//console.log("버튼 존재 여부:", count); // 1 이상이면 있음, 0이면 없음
	
	// 모달 팝업 열림 이벤트
	$("#objectionTaskManageModal").on('shown.bs.modal', function() {
		
		const param = objectionTaskManageModal.paramItem;
		setInputFormat();
		
	
		// 그리드 초기화
		//objectionTaskManageModal.initGrid();

		// 조회
		//objectionTaskManageModal.selectList();
		$("#objectionTaskManageModal").find("input[name=s_gwamokNm]").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#objectionTaskManageModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#objectionTaskManageModal').on('hidden.bs.modal', function() {
    	objectionTaskManageModal.reset();
    });
	
	//$("#objectionTaskManageModal").find("#btnSubmit").on("click", function() {
	//	objectionTaskManageModal.submitList();
	//});
	
	$(document).on("click", "#btnSubmit", function () {
	    objectionTaskManageModal.submitList();
	});
	
	$(document).on("click", "#btnSubmitObjection", function () {
		  console.log("사유 ㅋㅋ");
		  objectionTaskManageModal.submitObjection();
	});
	
	
	$(document).on("click", "#btnSubmitObjection", function () {
    console.log("처리");
  	});
	
	$("#objectionTaskManageModal").find("#btnCancleObjection").on("click", function() {
		objectionTaskManageModal.submitObjection(true); // '취소' 동작임을 알려주는 플래그 전달
	});
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#objectionTaskManageModal").find("#btnSearch").on("click", function() {
		//objectionTaskManageModal.selectList();
	});
});



//==================================================
// 과목검색 모달 인스턴스 변수
//==================================================
var objectionTaskManageModal = {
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
		
		const param = objectionTaskManageModal.paramItem;
	    
	 // ✅ 입력값이 없을 경우 경고 모달 띄우기
	    const sayu = $('#objectionTaskManageModal').find("#sincheongSayu").val();
		if (!sayu || !sayu.trim()) {
			dangerModal.show("확인", "신청 사유를 입력해주세요.");
			return;
		}
		
		if (param.gubun = 'NO') {
			confirmModal.show("저장확인", "세부과제의 이의신청을 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/assessment/trainee/grade/manage/sincheong.do",
					data : {
						param,
						sayu,
						},
					success : objectionTaskManageModal.saveCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}else{
			confirmModal.show("저장확인", param.sebuGwajeNm, "의 이의신청을 하시겠습니까?");
		}

	},
	
	submitCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터000:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트000:", resultList);    // 결과 리스트 확인
		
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
		objectionTaskManageModal.returnItem = {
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
		objectionTaskManageModal.paramItem = item;

		console.log(objectionTaskManageModal.paramItem, "이의제기 파람");
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		//objectionTaskManageModal.initGrid();

		$("#objectionTaskManageModal").find("input[name=s_name]").val('');
		objectionTaskManageModal.returnItem = null;

		
		$("#objectionFormSection").hide();
		
	    // ✅ 총 건수 리셋
	    $('#objectionTaskManageModal').find('#rowCnt').html('<span class="me-2">총 0 건</span><button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="btnSubmit" id="btnSubmit">추가</button>');
	}
};
	
</script>
