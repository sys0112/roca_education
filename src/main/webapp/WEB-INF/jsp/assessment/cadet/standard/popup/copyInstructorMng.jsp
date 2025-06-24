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

<!-- 과정별 시간 편성 및 배점 복사 모달 -->
<div class="modal fade" id="copyInstructorMngModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal" style="max-width: 800px;">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">평가 담당교관 복사</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('copyInstructorMngModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="copyInstructorMngForm" id="copyInstructorMngForm">
							<input type="hidden" name="s_gwajeongGbNm" id="s_gwajeongGbNm" />
							<input type="hidden" name="c_gwajeongGbNm" id="c_gwajeongGbNm" />
							<input type="hidden" name="s_chasu" id="s_chasu" />
							<input type="hidden" name="c_chasu" id="c_chasu" />
							<div class="row mb-12">
								<div class="col-sm-3">
									<label for="s_year" class="form-label">기준 훈련년도</label>
									<input type="number" size="4" maxlength="4" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="기준 훈련년도 선택" />
								</div>
								<div class="col-sm-auto">
									<label for="s_gwajeongGb" class="form-label">과정구분</label>
									<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="기준 과정구분 선택"></select>
								</div>
								<div class="col-sm-auto">
									<label for="s_hunryeonChasu" class="form-label">기수</label>
									<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="기준 기수 선택"></select>
								</div>
								<div class="col-sm-auto">
									<label for="s_hunryeonChasu" class="form-label">교육대</label>
									<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
								</div>
								<div class="col-sm-auto">
									<label for="s_hunryeonChasu" class="form-label">중대</label>
									<select class="form-select form-select-sm" name="s_jungdaeGb" id="s_jungdaeGb" title="중대 선택"></select>
								</div>
							</div>
							<div class="row mb-12">
								<div class="col-sm-3">
									<label for="c_year" class="form-label">복사 훈련년도</label>
									<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="c_year" id="c_year" title="기준 훈련년도 선택" />
								</div>
								<div class="col-sm-auto">
									<label for="c_gwajeongGb" class="form-label">과정구분</label>
									<select class="form-select form-select-sm" name="c_gwajeongGb" id="c_gwajeongGb" title="복사 과정구분 선택"></select>
								</div>
								<div class="col-sm-auto">
									<label for="c_hunryeonChasu" class="form-label">기수</label>
									<select class="form-select form-select-sm" name="c_hunryeonChasu" id="c_hunryeonChasu" title="복사 훈련명 선택"></select>
								</div>
								<div class="col-sm-auto">
									<label for="s_hunryeonChasu" class="form-label">교육대</label>
									<select class="form-select form-select-sm" name="c_hunryeonGb" id="c_hunryeonGb" title="교육대 선택"></select>
								</div>
								<div class="col-sm-auto">
									<label for="s_hunryeonChasu" class="form-label">중대</label>
									<select class="form-select form-select-sm" name="c_jungdaeGb" id="c_jungdaeGb" title="중대 선택"></select>
								</div>
							</div>
							<div class="row mb-3">
								<div class="col-sm-12">
									<div class="small text-primary text-center">
										기준 훈련년도, 과정구분, 훈련명의 평가 담당교관이 모두 복사됩니다.
									</div>
								</div>
							</div>
						</form>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('copyInstructorMngModal');">취소</button>
				<button type="button" class="btn btn-primary confirm">복사</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#copyInstructorMngModal").on('shown.bs.modal', function() {
		const param = copyInstructorMngModal.paramItem;
		setInputFormat();
		// 현재 활성화된 탭의 DOM이 완전히 렌더링된 후 모달 처리
		$('#copyInstructorMngModal').find('#s_year').val(param.g_year);
		$('#copyInstructorMngModal').find('#s_gwajeongGb').val(param.g_gwajeongGb).trigger('change');
		$('#copyInstructorMngModal').find('#s_hunryeonGb').val(param.g_hunryeonGb).trigger('change');
		setTimeout(() => {
			$('#copyInstructorMngModal').find('#s_jungdaeGb').val(param.g_jungdaeGb);
			$('#copyInstructorMngModal').find('#s_hunryeonChasu').val(param.g_hunryeonChasu);
		}, 300);
	});	

	//---------------------------------------------------
	// 과정구분 Select 설정
	//---------------------------------------------------
	// 기준과정구분
    $('#copyInstructorMngModal').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#copyInstructorMngModal').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
	        	,labelField  : 'gisu'
		        ,s_year      : $('#copyInstructorMngModal').find("#s_year").val()
		        ,s_gwajeongGb: $('#copyInstructorMngModal').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
 	// 검색조건: 기준 연도 변경
	$('#copyInstructorMngModal').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#copyInstructorMngModal').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
        	,labelField  : 'gisu'
   	        ,s_year      : $('#copyInstructorMngModal').find("#s_year").val()
   	        ,s_gwajeongGb: $('#copyInstructorMngModal').find("#s_gwajeongGb").val()
   	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 기준 과정구분 변경
	$('#copyInstructorMngModal').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#copyInstructorMngModal').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
        	,labelField  : 'gisu'
   	        ,s_year      : $('#copyInstructorMngModal').find("#s_year").val()
   	        ,s_gwajeongGb: $('#copyInstructorMngModal').find("#s_gwajeongGb").val()
   	        ,optionLabel : "기수 선택"
		});
	});
	// 교육대구분
    $('#copyInstructorMngModal').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#copyInstructorMngModal').find('#s_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#copyInstructorMngModal').find("#s_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
			});
   		}
	});
 	// 검색조건: 교육대 변경
	$('#copyInstructorMngModal').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#copyInstructorMngModal').find('#s_jungdaeGb').setCommonCodeList({
	    	daeCd       : 'EE160'
    	    ,sayongYn	 : 'Y'
   	    	,item01      : $('#copyInstructorMngModal').find("#s_hunryeonGb").val()
    	    ,optionLabel : "중대 선택"
		});
	});
	// 복사과정구분
    $('#copyInstructorMngModal').find('#c_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#copyInstructorMngModal').find('#c_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
	        	,s_year      : $('#copyInstructorMngModal').find("#c_year").val()
		        ,s_gwajeongGb: $('#copyInstructorMngModal').find("#c_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
 	// 검색조건: 복사 연도 변경
	$('#copyInstructorMngModal').find("#c_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#copyInstructorMngModal').find('#c_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
        	,s_year      : $('#copyInstructorMngModal').find("#c_year").val()
	        ,s_gwajeongGb: $('#copyInstructorMngModal').find("#c_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 복사 과정구분 변경
	$('#copyInstructorMngModal').find("#c_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#copyInstructorMngModal').find('#c_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
        	,s_year      : $('#copyInstructorMngModal').find("#c_year").val()
	        ,s_gwajeongGb: $('#copyInstructorMngModal').find("#c_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 교육대구분
    $('#copyInstructorMngModal').find('#c_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#copyInstructorMngModal').find('#c_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#copyInstructorMngModal').find("#c_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
			});
   		}
	});
 	// 검색조건: 교육대 변경
	$('#copyInstructorMngModal').find("#c_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#copyInstructorMngModal').find('#c_jungdaeGb').setCommonCodeList({
	    	daeCd       : 'EE160'
    	    ,sayongYn	 : 'Y'
   	    	,item01      : $('#copyInstructorMngModal').find("#c_hunryeonGb").val()
    	    ,optionLabel : "중대 선택"
		});
	});
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#copyInstructorMngModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#copyInstructorMngModal').on('hidden.bs.modal', function() {
    	copyInstructorMngModal.reset();
    });
    
    // 복사 버튼
    $("#copyInstructorMngModal").find(".confirm").on('click', function() {
    	copyInstructorMngModal.confirm();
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

//==================================================
// 과정별 시간 편성 및 배점 복사 모달 인스턴스 변수
//==================================================
var copyInstructorMngModal = {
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
		copyInstructorMngModal.paramItem = item;
	},

	//---------------------------------------------------
	// 확인 버튼
	//---------------------------------------------------
	confirm : async function() {
		const $modal = $('#copyInstructorMngModal');
		// 값 설정
		$modal.find('#s_gwajeongGbNm').val($modal.find('#s_gwajeongGb option:checked').text());
		$modal.find('#c_gwajeongGbNm').val($modal.find('#c_gwajeongGb option:checked').text());
		$modal.find('#s_chasu').val($modal.find('#s_hunryeonChasu option:checked').text());
		$modal.find('#c_chasu').val($modal.find('#c_hunryeonChasu option:checked').text());

		const message = $modal.find('#s_gwajeongGb option:checked').text() + " " +
						$modal.find('#s_hunryeonChasu option:checked').text() +
						"의 평가 담당교관을 복사하시겠습니까?";
		try {
			// 첫 번째 확인 모달
			await showConfirmAsync("확인", message);
			// 1차 체크 요청
			const result = await $.ajax({
				url: contextRoot + "/assessment/cadet/standard/instructorMng/checkCopyInstructorMng.do",
				data: $modal.find('#copyInstructorMngForm').serializeFormData(),
				type: "post",
				dataType: "json"
			});
			$("#confirmModal").modal("hide");
			setTimeout(async () => {
			await copyInstructorMngModal.CopyInstructorMngCallback01(result);
			}, 100);
			    
		} catch (error) {
	        console.error("평가 담당교관 복사 체크 실패:", error);
	        dangerModal.show("오류", "평가 담당교관 복사 체크 중 오류가 발생했습니다.");
	    }
	},
	CopyInstructorMngCallback01 : async function(responseData) {
		const $modal = $('#copyInstructorMngModal');
		if (responseData.resultCode == "0") {
			try {
				const copyResult = await $.ajax({
					url : contextRoot + "/assessment/cadet/standard/instructorMng/copyInstructorMng.do",
					data: $modal.find('#copyInstructorMngForm').serializeFormData(),
					type : "post",
					dataType : "json"
				});
				
				await copyInstructorMngModal.CopyInstructorMngCallback02(copyResult);

			} catch (error){
				console.error("평가 담당교관 복사 실패:", error);
		        dangerModal.show("오류", "평가 담당교관 복사 중 오류가 발생했습니다.");
			}
		} else if (responseData.resultCode == "1") {
			try {
				$("#confirmModal").modal("hide"); // 혹시 안 닫혀 있으면 닫기
				
				await showConfirmAsync("확인", responseData.resultMsg);
				
	            const copyResult = await $.ajax({
	                url : contextRoot + "/assessment/cadet/standard/instructorMng/copyInstructorMng.do",
	                data: $modal.find('#copyInstructorMngForm').serializeFormData(),
	                type : "post",
	                dataType : "json"
	            });
	            await copyInstructorMngModal.CopyInstructorMngCallback02(copyResult);

			} catch (error){
				console.error("평가 담당교관 복사 실패:", error);
		        dangerModal.show("오류", "평가 담당교관 복사 중 오류가 발생했습니다.");
			}
		} else {
			console.log("111111111111111111111111");
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	CopyInstructorMngCallback02 : async function(responseData) {
		try {
	        if (responseData.resultCode == "0") {
	            await alertModal.show("확인", responseData.resultMsg);
	            setTimeout(function() {
	            	assessmentInstructorMng.selectList01();
	            }, 100);
	        } else {
	            await dangerModal.show("확인", responseData.resultMsg);
	        }
	    } catch (error) {
	    	console.error("평가 담당교관 복사 실패:", error);
	        dangerModal.show("오류", "평가 담당교관 복사 중 오류가 발생했습니다.");
	    }

		closeModalPopup("copyInstructorMngModal");
	},
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {

		copyInstructorMngModal.paramItem = null;
		copyInstructorMngModal.returnItem = null;
	}
};
	
</script>
