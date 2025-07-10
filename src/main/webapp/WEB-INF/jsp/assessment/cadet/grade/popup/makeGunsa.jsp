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
<div class="modal fade" id="makeGunsaModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
  <div class="modal-dialog modal-dialog-centered" style="max-width: 800px;">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" style="color: blue;">세부과제 성적 제출</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <div class="modal-body">
        <form name="submitRegisterTrainingForm" id="submitRegisterTrainingForm">
          <!-- 제목 -->
          <div class="mb-2">
            <h5 style="color: blue; font-weight: bold;">임관종합평가 대상자 생성</h5>
            <p style="color: red;" hidden>※ 임관종합평가 과목명 :</p>
          </div>

          <!-- 훈련 정보 테이블 -->
          <table class="table table-bordered align-middle text-center">
            <colgroup>
              <col style="width: 25%">
              <col style="width: 75%">
            </colgroup>
            <tbody>
              <tr>
                <td>훈련년도</td>
                <td><input type="text" class="form-control form-control-sm" name="s_year" id ="s_year" readonly></td>
              </tr>
              <tr>
                <td>훈련과정</td>
                <td><select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb"><option>- 선택 -</option></select></td>
              </tr>
              <tr>
                <td>훈련명</td>
                <td><select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu"><option>- 선택 -</option></select></td>
              </tr>
              <tr>
                <td>과목선택</td>
                <td><select class="form-select form-select-sm" name="s_gwamokCd" id="s_gwamokCd"><option>- 선택 -</option></select></td>
              </tr>
              <tr>
                <td>훈련과제</td>
                <td><select class="form-select form-select-sm" name="s_sebuGwajeCd" id="s_sebuGwajeCd"><option>- 선택 -</option></select></td>
              </tr>
              <tr>
                <td>선정기준</td>
                <td>
                  <div class="form-check form-check-inline">
                    <input class="form-check-input" type="radio" name="selectCriteria" value="1" checked>
                    <label class="form-check-label">총점 하위비율</label>
                  </div>
                  <div class="form-check form-check-inline">
                    <input class="form-check-input" type="radio" name="selectCriteria" value="2">
                    <label class="form-check-label">사격발수</label>
                  </div>
                  <div class="form-check form-check-inline">
                    <input class="form-check-input" type="radio" name="selectCriteria" value="3">
                    <label class="form-check-label">전 인원</label>
                  </div>
                </td>
              </tr>
              <tr>
                <td>비율</td>
                <td><input type="text" class="form-control form-control-sm d-inline w-auto" style="width: 100px;"> %</td>
              </tr>
            </tbody>
          </table>

        </form>
      </div>

      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">닫기</button>
        <button type="button" class="btn btn-primary confirm" id="confirm">처리</button>
      </div>
    </div>
  </div>
</div>


<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#makeGunsaModal").on('shown.bs.modal', function() {
		const param = makeGunsaModal.paramItem;
		// 1. input 값 세팅
		setInputFormat();

		// 모달 타이틀 설정
		//let s_year = "과목명 : " + param.s_year;
		//let s_gwajeongGb = "과제명 : " + param.s_gwajeongGb;
		$('#s_year').val(param.s_year);
		$('#s_gwajeongGb').val(param.s_gwajeongGb);
		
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
	
	// 과정구분
	$('#makeGunsaModal').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#makeGunsaModal').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#makeGunsaModal').find("#s_year").val()
		        ,s_gwajeongGb: $('#makeGunsaModal').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		},
	});
	
	// 과목구분
	$('#makeGunsaModal').find('#s_hunryeonChasu').setCommonCodeList({
	    callbackFunc : function() {
	    	// 훈련명 조회
		    $('#makeGunsaModal').find('#s_gwamokCd').setCommonCodeList({
		        url  	     	: contextRoot + "/assessment/cadet/grade/makeGunsaModal/selectGwamokList.do"
		        ,valueField  	: 'gwamokCd'
		        ,labelField  	: 'gwamokNm'
		        ,s_year      	: $('#makeGunsaModal').find("#s_year").val()
		        ,s_gwajeongGb	: $('#makeGunsaModal').find("#s_gwajeongGb").val()
		        ,s_hunryeonChasu: $('#makeGunsaModal').find("#s_hunryeonChasu").val()
		        ,optionLabel 	: "과목 선택"
			});
   		},
	});
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 훈련명 변경
	$('#makeGunsaModal').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#makeGunsaModal').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#makeGunsaModal').find("#s_year").val()
	        ,s_gwajeongGb: $('#makeGunsaModal').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과목 변경
	$('#makeGunsaModal').find("#s_hunryeonChasu").on("change", function(e) {
		// 훈련명 select 설정
	    $('#makeGunsaModal').find('#s_gwamokCd').setCommonCodeList({
	    	 url  	     	: contextRoot + "/assessment/cadet/grade/makeGunsaModal/selectGwamokList.do"
	        ,valueField  	: 'gwamokCd'
	        ,labelField  	: 'gwamokNm'
	        ,s_year      	: $('#makeGunsaModal').find("#s_year").val()
	        ,s_gwajeongGb	: $('#makeGunsaModal').find("#s_gwajeongGb").val()
	        ,s_hunryeonChasu: $('#makeGunsaModal').find("#s_hunryeonChasu").val()
	        ,optionLabel 	: "과목 선택"
		});
	});
	// 검색조건: 훈련과제 변경
	$('#makeGunsaModal').find("#s_gwamokCd").on("change", function(e) {
		// 훈련명 select 설정
	    $('#makeGunsaModal').find('#s_sebuGwajeCd').setCommonCodeList({
	    	 url  	     	: contextRoot + "/assessment/cadet/grade/makeGunsaModal/selectSebuGwajeList.do"
	        ,valueField  	: 'sebuGwajeCd'
	        ,labelField  	: 'sebuGwajeNm'
	        ,s_year      	: $('#makeGunsaModal').find("#s_year").val()
	        ,s_gwajeongGb	: $('#makeGunsaModal').find("#s_gwajeongGb").val()
	        ,s_hunryeonChasu: $('#makeGunsaModal').find("#s_hunryeonChasu").val()
	        ,s_gwamokCd		: $('#makeGunsaModal').find("#s_gwamokCd").val()
	        ,optionLabel 	: "훈련과제 선택"
		});
	});
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#makeGunsaModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#makeGunsaModal').on('hidden.bs.modal', function() {
    	makeGunsaModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
    
 	// 복사 버튼
    $("#makeGunsaModal").find(".confirm").on('click', function() {
    	makeGunsaModal.confirm();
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
// 교관/훈육관 권한 부여 모달 인스턴스 변수
//==================================================
var makeGunsaModal = {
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
		makeGunsaModal.paramItem = item;
		console.log(item, "zpzp");
	},
	


	//---------------------------------------------------
	// 처리 버튼
	//---------------------------------------------------
	confirm : async function() {
		const param = makeGunsaModal.paramItem;
        var s_year      	= $('#makeGunsaModal').find("#s_year").val();
        var s_gwajeongGb	= $('#makeGunsaModal').find("#s_gwajeongGb").val();
        var s_hunryeonChasu = $('#makeGunsaModal').find("#s_hunryeonChasu").val();
        var s_gwamokCd		= $('#makeGunsaModal').find("#s_gwamokCd").val();
        var s_sebuGwajeCd	= $('#makeGunsaModal').find("#s_sebuGwajeCd").val();
		console.log("gogogo", s_year, s_gwajeongGb, s_hunryeonChasu, s_gwamokCd, s_sebuGwajeCd);
		const $modal = $('#makeGunsaModal');
		if ($modal.find('#s_hunryeonChasu').val() == null || $modal.find('#s_hunryeonChasu').val() === "") {
			warningModal.show("확인", "훈련명을 선택하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$modal.find('#s_hunryeonChasu').focus();
			});
			return;
		}
		if ($modal.find('#s_gwamokCd').val() == null || $modal.find('#s_gwamokCd').val() === "") {
			warningModal.show("확인", "훈련과목을 선택하세요");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$modal.find('#s_gwamokCd').focus();
			});
			return;
		}
		ajaxRequest({
			url: contextRoot + "/assessment/cadet/grade/comprehensiveMng/daesangjaCheck.do",
			data: {
				s_year      	: $('#makeGunsaModal').find("#s_year").val(),
		        s_gwajeongGb	: $('#makeGunsaModal').find("#s_gwajeongGb").val(),
		        s_hunryeonChasu : $('#makeGunsaModal').find("#s_hunryeonChasu").val(),
		        s_gwamokCd		: $('#makeGunsaModal').find("#s_gwamokCd").val(),
		        s_sebuGwajeCd	: $('#makeGunsaModal').find("#s_sebuGwajeCd").val(),
		        s_pgHangmokCd   : param.pgHangmokCd,
			},
			success: function(responseData) {
				console.log("/'/'", responseData);
				console.log("/// 확인", responseData.resultList);
				const cnt = responseData.resultList?.[0] ?? 0;

				if (cnt> 0) {
					message = "과목의 대상자가 생성되었습니다.삭제 후 재생성하시겠습니까?";
				} else {
					message = "과목의 임관종합평가 대상자를 생성하시겠습니까?";
				}

				confirmModal.show("확인", message);
				$("#confirmModal").find(".confirm").off("click").on("click", function () {
					const ajaxOption = {
						url: contextRoot + "/assessment/cadet/grade/comprehensiveMng/imgwanJechul.do",
						data: {
							s_year      	: $('#makeGunsaModal').find("#s_year").val(),
					        s_gwajeongGb	: $('#makeGunsaModal').find("#s_gwajeongGb").val(),
					        s_hunryeonChasu : $('#makeGunsaModal').find("#s_hunryeonChasu").val(),
					        s_gwamokCd		: $('#makeGunsaModal').find("#s_gwamokCd").val(),
					        s_sebuGwajeCd	: $('#makeGunsaModal').find("#s_sebuGwajeCd").val(),
					        s_pgHangmokCd   : param.pgHangmokCd,
							adminYn: "${LoginUserVO.assessmentAdminYn}",
							userId: "${LoginUserVO.userId}"
						},
						success: makeGunsaModal.submitRegisterTrainingCallback01
					};
					ajaxRequest(ajaxOption);
				});
			}
		});
	},
	submitRegisterTrainingCallback01 : async function(responseData) {
		if (responseData.resultCode == "1") {
			alertModal.show("확인", responseData.resultMsg);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		makeGunsaModal.paramItem = null;
		makeGunsaModal.returnItem = null;
	},
	
};	
</script>
