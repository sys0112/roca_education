<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 교관/훈육관 권한 부여 모달 -->
<div class="modal fade" id="grantInstructorModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">교관/훈육관 권한 부여</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<form class="form-valid" name="grantInstructorForm" id="grantInstructorForm">
					<input type="hidden" name="gwajeongGb" id="gwajeongGb" />
					<input type="hidden" name="chasu" id="chasu" />
					<!-- 상단 영역 -->
					<div class="card mb-1">
						<div class="card-body" style="padding: 8px;">
							<div class="row mb-2">
								<div class="col-sm-4">
									<label for="nyeondo" class="form-label">훈련년도</label>
									<input type="text" class="form-control form-control-sm text-center" name="nyeondo" id="nyeondo" readonly />
								</div>
								<div class="col-sm-8">
									<label for="s_gwajeongGbNm" class="form-label">과정구분</label>
									<input type="text" class="form-control form-control-sm text-center" name="gwajeongGbNm" id="gwajeongGbNm" readonly />
								</div>
							</div>
							<div class="row mb-1">
								<div class="col-sm-12">
									<label for="s_chasuNm" class="form-label">훈련명</label>
									<input type="text" class="form-control form-control-sm text-center" name="hunryeonNm" id="hunryeonNm" readonly />
								</div>
							</div>
						</div>
					</div>
					
					<!-- 하단 영역 -->
					<div class="card mb-1">
						<div class="card-body" style="padding: 8px;">
							<div class="row mb-1">
								<div class="col-sm-12">
									<table class="table table-bordered border-secondary-subtle text-center align-middle" style="margin-bottom:0px;">
										<tr>
											<td class="table-primary" style="width: 110px;">권한부여기간</td>
											<td>
												<div class="input-group input-group-sm d-flex flex-a-c">
													<input type="text" class="form-control form-control-sm flatpickr date-num text-center" style="width: 66px;" name="startDt" id="startDt" />
													<input type="text" class="form-control form-control-sm time-num text-center" name="startTime" id="startTime" />
													&nbsp;~&nbsp;
													<input type="text" class="form-control form-control-sm flatpickr date-num text-center" style="width: 60px;" name="endDt" id="endDt" />
													<input type="text" class="form-control form-control-sm time-num text-center" name="endTime" id="endTime" />
												</div>
											</td>
										</tr>
									</table>
								</div>
							</div>
							<div class="row mb-1">
								<div class="col-sm-12">
									<div class="form-control form-control-sm">
										<div>1. 아래 메뉴에서 등록된 사용자에게 권한을 부여합니다.</div>
										<div style="text-indent: 20px;">- 입영훈련 교관 : 평가 > 과목/과제별 교관관리</div>
										<div style="text-indent: 20px;">- 입영훈련 훈육관 : 교육훈련 > 교육단 편성관리</div>
										<div style="text-indent: 20px;" class="mb-2">- 입영훈련 (여)훈육관 : 교육훈련 > 여후보생대대 훈육관</div>
										<!-- <div class="small text-danger">※ 제1교육단, 제2교육단 권한이 있는 사용자에게는 위 권한이 부여되지 않습니다.</div> -->
										<div>2. [초기화] 부여된 권한을 회수합니다.</div>
									</div>
								</div>
							</div>
							<div class="row align-items-center">
								<div class="col-12 d-flex" id="grantInstructorModal-myContainer">
									<div id="grantInstructorModal-myGrid" class="slick-container alpine-theme w-100"></div>
								</div>
							</div>
						</div>
					</div>
				</form>

			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal">닫기</button>
				<button type="button" class="btn btn-primary clear">초기화</button>
				<button type="button" class="btn btn-primary confirm">권한부여</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#grantInstructorModal").on('shown.bs.modal', function() {
		// input 포맷 설정
		setInputFormat();
		
		// Form flatpickr 설정
		flatpickr($('#grantInstructorModal').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true});
		
		// 파라미터값 할당
		$('#grantInstructorModal').find('#grantInstructorForm').setDataToFormModal(grantInstructorModal.paramItem);
		// 시작시간, 종료시간 설정
		$('#grantInstructorModal').find('#startTime').val("09:00");
		$('#grantInstructorModal').find('#endTime').val("23:59");
		
		// 조회
		grantInstructorModal.selectList();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#grantInstructorModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#grantInstructorModal').on('hidden.bs.modal', function() {
    	grantInstructorModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 초기화
	$("#grantInstructorModal").find(".clear").on("click", function() {
		grantInstructorModal.clear();
	});
	// 권한부여
	$("#grantInstructorModal").find(".confirm").on("click", function() {
		grantInstructorModal.grant();
	});
});

//==================================================
// 교관/훈육관 권한 부여 모달 인스턴스 변수
//==================================================
var grantInstructorModal = {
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
		grantInstructorModal.paramItem = item;
	},

	//---------------------------------------------------
	// 그리드 초기화
	//---------------------------------------------------
	initGrid : function() {
		if (dataViewCommon) dataViewCommon.destroy();
		if (gridCommon) gridCommon.destroy();

		// 헤더 높이 조절
		optionsCommon.headerHeight = headerHeight;		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		optionsCommon.createPreHeaderPanel = true;		// 헤더 grouping 사용하는 경우 사용되는 패널

		columnsCommon = [
		  	{id: "soCd"		,name: "코드"		,field: "soCd"		,minWidth:  80	,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "codeNm"	,name: "권한명칭"	,field: "codeNm"	,minWidth: 200	,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#grantInstructorModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
	  	
		//---------------------------------------------------
		// wire up model events to drive the grid
		//---------------------------------------------------
		dataViewCommon.onRowsOrCountChanged.subscribe(function (e, args) {
			gridCommon.updateRowCount();
			gridCommon.render();
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		gridCommon.onDblClick.subscribe(function (e, args) {
		});
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
	selectList : function() {
		var ajaxOption = {
				url : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectInstructorAuthList.do",
				data : {},
				success : grantInstructorModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		// 그리드 초기화
		grantInstructorModal.initGrid();
		
		var data = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < data.length; i++){
			data[i].stat = "R";
			data[i].id = "id_" + i;
			data[i].no = i + 1;
			data[i].sort = data[i].sort || "";	// 숫자형 컬럼값 문자형으로 변환
		}
		dataViewCommon.beginUpdate();
		dataViewCommon.setItems(data);
		dataViewCommon.endUpdate();
		
		gridCommon.setFocus();
		gridCommon.invalidate();
	},
	
	//---------------------------------------------------
	// 리턴값 설정
	//---------------------------------------------------
	setReturnItem : function() {
		return true;
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		grantInstructorModal.initGrid();

		grantInstructorModal.returnItem = null;
	},
	
	//---------------------------------------------------
	// 초기화
	//---------------------------------------------------
	clear : function() {
		confirmModal.show("확인", "권한을 해제하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/basicinfo/createTrainingSchedule/clearInstructorAuth.do",
				data : $('#grantInstructorModal').find('#grantInstructorForm').serializeFormData(),
				success : grantInstructorModal.clearCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	clearCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("grantInstructorModal");
	},
	
	//---------------------------------------------------
	// 권한부여
	//---------------------------------------------------
	grant : function() {
		// 시작일자
		if ($("#grantInstructorModal").find("#startDt").val().trim() === "") {
			warningModal.show("확인", "시작일자를 입력 하십시오.");
			$("#grantInstructorModal").find("#startDt").focus();
			return;
		}
		// 시작시간
		if ($("#grantInstructorModal").find("#startTime").val().trim() === "") {
			warningModal.show("확인", "시작시간를 입력 하십시오.");
			$("#grantInstructorModal").find("#startTime").focus();
			return;
		}
		// 종료일자
		if ($("#grantInstructorModal").find("#endDt").val().trim() === "") {
			warningModal.show("확인", "종료일자를 입력 하십시오.");
			$("#grantInstructorModal").find("#endDt").focus();
			return;
		}
		// 종료시간
		if ($("#grantInstructorModal").find("#endTime").val().trim() === "") {
			warningModal.show("확인", "종료시간를 입력 하십시오.");
			$("#grantInstructorModal").find("#endTime").focus();
			return;
		}
		
		confirmModal.show("확인", "권한 기간 설정하시겠습니까?\n일정이 변경되는 경우 재부여가 필요합니다.");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/basicinfo/createTrainingSchedule/grantInstructorAuth.do",
				data : $('#grantInstructorModal').find('#grantInstructorForm').serializeFormData(),
				success : grantInstructorModal.grantCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	grantCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("grantInstructorModal");
	},
	
};
	
</script>
